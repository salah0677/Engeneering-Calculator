# Lightweight static HTTP server in pure PowerShell with safe .env injection
param([int]$Port = 8080)

$listener = New-Object System.Net.HttpListener
$prefix1 = "http://localhost:$Port/"
$prefix2 = "http://127.0.0.1:$Port/"

try { $listener.Prefixes.Add($prefix1) } catch {}
try { $listener.Prefixes.Add($prefix2) } catch {}

$listener.Start()
Write-Host "Server listening on $prefix1 and $prefix2"

$mimeTypes = @{
    ".html" = "text/html; charset=utf-8"
    ".js"   = "text/javascript; charset=utf-8"
    ".mjs"  = "text/javascript; charset=utf-8"
    ".css"  = "text/css; charset=utf-8"
    ".json" = "application/json; charset=utf-8"
    ".sql"  = "text/plain; charset=utf-8"
    ".svg"  = "image/svg+xml"
    ".png"  = "image/png"
    ".jpg"  = "image/jpeg"
    ".ico"  = "image/x-icon"
}

$root = (Get-Location).Path

function Get-PublicEnvPayload {
    param([string]$RootDir)
    $envFile = Join-Path $RootDir ".env"
    $allowedKeys = @("INSFORGE_BASE_URL", "INSFORGE_ANON_KEY", "INSFORGE_PROJECT_ID")
    $map = @{}
    foreach ($k in $allowedKeys) { $map[$k] = "" }

    if (Test-Path $envFile -PathType Leaf) {
        $lines = Get-Content -Path $envFile -Encoding UTF8
        foreach ($line in $lines) {
            $trimmed = $line.Trim()
            if ([string]::IsNullOrWhiteSpace($trimmed) -or $trimmed.StartsWith("#")) { continue }
            $idx = $trimmed.IndexOf("=")
            if ($idx -lt 1) { continue }
            $key = $trimmed.Substring(0, $idx).Trim()
            if ($allowedKeys -contains $key) {
                $val = $trimmed.Substring($idx + 1).Trim().Trim('"').Trim("'")
                $map[$key] = $val
            }
        }
    }

    $json = $map | ConvertTo-Json -Compress
    return "window.__ENV__ = Object.assign(window.__ENV__ || {}, $json);"
}

try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response

        $urlPath = $request.Url.LocalPath.TrimStart('/')
        if ([string]::IsNullOrWhiteSpace($urlPath)) { $urlPath = "index.html" }

        # Serve safe public runtime env vars for frontend SDK
        if ($urlPath -eq "env-config.js") {
            $jsBody = Get-PublicEnvPayload -RootDir $root
            $bytes = [System.Text.Encoding]::UTF8.GetBytes($jsBody)
            $response.StatusCode = 200
            $response.ContentType = "text/javascript; charset=utf-8"
            $response.ContentLength64 = $bytes.Length
            $response.AddHeader("Access-Control-Allow-Origin", "*")
            $response.AddHeader("Cache-Control", "no-cache, no-store, must-revalidate")
            if ($request.HttpMethod -ne "HEAD") {
                $response.OutputStream.Write($bytes, 0, $bytes.Length)
                $response.OutputStream.Flush()
            }
            try { $response.OutputStream.Close() } catch {}
            try { $response.Close() } catch {}
            continue
        }

        # Block direct access to .env files or secret files
        $leafName = [System.IO.Path]::GetFileName($urlPath).ToLower()
        if ($leafName -eq ".env" -or $leafName.StartsWith(".env.")) {
            $response.StatusCode = 403
            $msg = [System.Text.Encoding]::UTF8.GetBytes("Forbidden")
            $response.ContentLength64 = $msg.Length
            if ($request.HttpMethod -ne "HEAD") {
                $response.OutputStream.Write($msg, 0, $msg.Length)
                $response.OutputStream.Flush()
            }
            try { $response.OutputStream.Close() } catch {}
            try { $response.Close() } catch {}
            continue
        }

        $localPath = Join-Path $root $urlPath
        # Prevent directory traversal
        $fullPath = [System.IO.Path]::GetFullPath($localPath)
        if (-not $fullPath.StartsWith($root)) {
            $response.StatusCode = 403
            try { $response.Close() } catch {}
            continue
        }

        if (Test-Path $fullPath -PathType Leaf) {
            $ext = [System.IO.Path]::GetExtension($fullPath).ToLower()
            $mime = if ($mimeTypes.ContainsKey($ext)) { $mimeTypes[$ext] } else { "application/octet-stream" }
            $bytes = [System.IO.File]::ReadAllBytes($fullPath)
            
            $response.StatusCode = 200
            $response.ContentType = $mime
            $response.ContentLength64 = $bytes.Length
            $response.AddHeader("Access-Control-Allow-Origin", "*")
            $response.AddHeader("Cache-Control", "no-cache, no-store, must-revalidate")

            if ($request.HttpMethod -ne "HEAD") {
                $response.OutputStream.Write($bytes, 0, $bytes.Length)
                $response.OutputStream.Flush()
            }
        } else {
            $response.StatusCode = 404
            $msg = [System.Text.Encoding]::UTF8.GetBytes("File Not Found: $urlPath")
            $response.ContentLength64 = $msg.Length
            if ($request.HttpMethod -ne "HEAD") {
                $response.OutputStream.Write($msg, 0, $msg.Length)
                $response.OutputStream.Flush()
            }
        }
        try { $response.OutputStream.Close() } catch {}
        try { $response.Close() } catch {}
    }
} finally {
    $listener.Stop()
}
