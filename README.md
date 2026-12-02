# Engineering Calculator Pro
> **Master Software Engineering & Applied Science Computation Suite**  
> *A professional, modular, dark-themed engineering dashboard built with HTML5, CSS3, modern ES Modules, Math.js, Plotly.js, and Chart.js.*  
> **Author & Lead Engineer:** Eng. Salah Mohamud Yahye  
> **Copyright:** &copy; 2026 Engineering Calculator Pro. All rights reserved.

---

## 1. System Overview & Vision
**Engineering Calculator Pro** is an all-in-one mathematics, scientific, physics, and engineering calculator platform designed for engineering students, educators, practicing structural and civil engineers, and technical researchers.

- **Design Philosophy:** Premium dark engineering dashboard (`#080d1a`, `#111b30`, `#1e1b4b`) with high-contrast scientific typography, responsive layouts, accessible controls, and dedicated calculation cards.
- **Core Technology:**
  - Modern ES6 Modules (`import`/`export`)
  - [Math.js v13.2.0](https://mathjs.org/) for secure, non-`eval` symbolic parsing and mathematical evaluations
  - [Plotly.js v2.35.2](https://plotly.com/javascript/) for interactive 2D function graphs, pan, zoom, and PNG image export
  - [Chart.js v4.4.7](https://www.chartjs.org/) for statistical histograms, distributions, and structural Shear Force (SFD) & Bending Moment (BMD) beam diagrams
- **Privacy & Storage:** 100% client-side by default with zero login required. LocalStorage persists calculation history, pinned favorites, and custom precision settings, with complete JSON backup export and import.

---

## 2. Directory & Architecture Structure

```text
engineering-calculator-pro/
├── index.html                  # Main application dashboard shell
├── README.md                   # Complete architectural, formula, & usage manual
├── server.ps1                  # Pure PowerShell static HTTP development server
├── css/
│   ├── style.css               # Core CSS variables, resets, and typography
│   ├── layout.css              # App shell, sticky collapsible sidebar, topbar, grid
│   ├── components.css          # Buttons, forms, badges, modals, data tables, result cards
│   ├── modules.css             # Specialized styles for keypad, plots, matrix brackets, SVGs
│   ├── auth.css                # Authentication, profile dashboard, password meter, & toasts
│   └── responsive.css          # Breakpoints for desktop, tablet, and mobile devices
├── js/
│   ├── app.js                  # Master application orchestrator & settings modal
│   ├── auth.js                 # Authentication, user profile, registration, & Supabase cloud config
│   ├── navigation.js           # Router, sidebar drawer, and topbar quick search
│   ├── state.js                # Global reactive state store and event emitter
│   ├── storage.js              # Safe LocalStorage manager with JSON export/import
│   ├── validation.js           # Safe non-eval math evaluation, bounds parsing, formatters
│   ├── calculator/
│   │   └── scientific.js       # Module 1: Scientific & Basic Calculator
│   ├── graphing/
│   │   ├── graphStudio.js      # Module 2: Interactive Plotly graphing engine
│   │   └── analysis.js         # Numerical roots, extrema, asymptotes, & tangent lines
│   ├── algebra/
│   │   └── algebra.js          # Module 3: Expression simplification, expand, factor, 2x2 systems
│   ├── geometry/
│   │   └── geometry.js         # Module 4: 2D & 3D geometry with dynamic SVG previews
│   ├── trigonometry/
│   │   └── trigonometry.js     # Module 5: Right & oblique triangles, SSA cases, angle conversions
│   ├── calculus/
│   │   └── calculus.js         # Module 6: Derivatives, Simpson's 1/3 integration, RK4 ODE solver
│   ├── statistics/
│   │   └── statistics.js       # Module 7: Descriptive stats, frequency histograms, normal distribution
│   ├── matrix/
│   │   └── matrix.js           # Module 8: Dynamic 2x2 to 4x4 matrix operations & inverses
│   ├── equations/
│   │   └── solver.js           # Module 9: Bisection & Newton-Raphson iteration tables, 3x3 systems
│   ├── physics/
│   │   └── physics.js          # Module 10: SUVAT kinematics, projectiles, energy, Ohm's law, circuits
│   ├── civil-engineering/
│   │   └── civil.js            # Module 11: Concrete mix, SFD/BMD diagrams, soil mechanics, Manning hydraulics
│   ├── converter/
│   │   └── converter.js        # Module 12: 15-category real-time unit converter
│   ├── formulas/
│   │   └── formulaLibrary.js   # Module 13: Searchable formula database with worked examples
│   ├── function-families/
│   │   └── families.js         # Module 14: Visual educational library of 24+ function types
│   └── history/
│       └── history.js          # Module 15: Session & persistent calculation logs & favorites
├── data/
│   ├── units.js                # Definitions of 15 unit categories and conversion factors
│   ├── formulas.js             # Formula catalog with variables, SI units, and worked steps
│   └── function-families.js    # 24+ mathematical function curves definitions
└── tests/
    ├── math.test.js            # Core automated assertion test suite
    ├── test-runner.html        # Interactive in-browser visual test runner
    ├── test-math.ps1           # Standalone PowerShell test runner
    └── run-node-tests.mjs      # Node.js CLI test script
```

---

## 3. Comprehensive Module Inventory (All 15 Modules)

### Module 1: Scientific & Basic Calculator
- **Capabilities:** Arithmetic, brackets, percentages, power functions (`x^y`, `x²`), roots (`sqrt`, `cbrt`), factorials (`x!`), fundamental constants ($\pi$, $e$).
- **Functions:** Trigonometric (`sin`, `cos`, `tan`), inverse trigonometric (`asin`, `acos`, `atan`), and hyperbolic (`sinh`, `cosh`, `tanh`, `asinh`).
- **Angle Modes:** Dynamic `RAD` / `DEG` mode toggle with immediate re-evaluation.
- **Precision:** Precision settings from 2 to 12 decimal places.
- **Memory:** `MC`, `MR`, `M+`, `M-`, and `ans` memory recall.

### Module 2: Advanced Graphing Studio
- **Multi-Equation Studio:** Simultaneously enter, plot, color-code, show/hide, and delete equations ($y = 2x + 3$, $y = \sin(x)$, $y = x^2 - 4$, etc.).
- **Interactive Controls:** Smooth zoom, pan, window range bounds ($x_{min}, x_{max}, y_{min}, y_{max}$), reset view, and PNG export.
- **Analytical Inspector:**
  - High-density sampling for numerical roots ($x$-intercepts) via Bisection refinement
  - Local maxima and minima numerical detection
  - Estimation of window domain and range
  - Vertical and horizontal asymptote detection
  - Symbolic first & second derivatives via Math.js
  - **Dynamic Tangent Line Plotting:** Interactive tangent line and contact point rendered directly onto the Cartesian plot at any user-selected $x_0$.

### Module 3: Algebra Calculator
- **Simplification & Factoring:** Simplifies complex rational expressions, expands binomials, and factors standard quadratics.
- **Linear Solver:** Solves $a \cdot x + b = c$ with zero-coefficient and identity detection.
- **Quadratic Solver:** Solves $a \cdot x^2 + b \cdot x + c = 0$ displaying discriminant $\Delta = b^2 - 4ac$, vertex $(x_v, y_v)$, real solutions, or complex conjugate roots ($u \pm vi$).
- **Simultaneous 2×2 Systems:** Solves $a_1 x + b_1 y = c_1$ and $a_2 x + b_2 y = c_2$ using Cramer's determinant rule with inconsistency/dependency detection.
- **Linear Inequalities:** Solves $a \cdot x + b < c$, $a \cdot x + b \ge c$, correctly handling inequality operator reversal when dividing by negative numbers, and outputs interval notation.

### Module 4: Geometry Calculator (2D & 3D)
- **2D Shapes:** Circle, Rectangle, Triangle (Heron's formula), Trapezoid.
- **3D Solids:** Right Circular Cylinder, Right Circular Cone, Sphere, Rectangular Cuboid / Prism.
- **Dynamic SVGs:** Dynamic vector illustrations with dimension labels update in real time with user inputs.
- **Outputs:** Perimeter, circumference, area, total surface area, lateral area, volume, space diagonals, incircle and circumcircle radii.

### Module 5: Trigonometry Calculator
- **Right Triangle Solver:** Solves right triangles given any 2 sides or 1 side and 1 acute angle, rendering an interactive SVG triangle.
- **Oblique Triangle Solver:** Solves general triangles using the Law of Sines and Law of Cosines for SSS, SAS, ASA, and AAS.
- **Ambiguous Case (SSA):** Evaluates $h = b \cdot \sin(A)$ against side $a$. Detects whether 0, 1, or 2 distinct valid triangles exist, outputting both solutions when ambiguous.
- **Angle Unit Converter:** Converts between Degrees, Radians, Gradians, Revolutions, and computes Degrees-Minutes-Seconds (DMS) notation.

### Module 6: Calculus Calculator
- **Numerical & Symbolic Differentiation:** First derivative $f'(x_0)$ (slope) and second derivative $f''(x_0)$ (curvature) at point $x_0$.
- **Tangent & Normal Lines:** Automatically generates tangent $y = m(x - x_0) + y_0$ and normal $y = -\frac{1}{m}(x - x_0) + y_0$ linear equations.
- **Numerical Integration:** Evaluates $\int_a^b f(x)\,dx$ using Simpson's 1/3 Rule with $O(h^4)$ accuracy.
- **Numerical Limits:** Evaluates $\lim_{x \to c^-} f(x)$, $\lim_{x \to c^+} f(x)$, and bilateral convergence using infinitesimal step testing.
- **Differential Equations (ODE):** Solves initial value problems $\frac{dy}{dx} = f(x, y)$, $y(x_0) = y_0$ using the 4th-Order Runge-Kutta (RK4) method, outputting a complete step-by-step trajectory table.

### Module 7: Statistics and Probability
- **Descriptive Statistics:** Count ($n$), Sum ($\sum x$), Mean ($\bar{x}$), Median, Mode, Min, Max, Range, Quartiles ($Q_1, Q_3$), Interquartile Range ($IQR$), Sample Variance ($s^2$ with Bessel's $n-1$ correction), Sample Standard Deviation ($s$), and Population Standard Deviation ($\sigma$).
- **Interactive Visual Charts:** Dynamic frequency histograms and distribution pie charts powered by Chart.js.
- **Data Exchange:** One-click CSV file import and export.
- **Combinatorics:** Permutations ($nPr$) and combinations ($nCr$) with factorials.
- **Gaussian Normal Distribution:** $Z$-Score calculation, Probability Density Function ($PDF$), and Cumulative Distribution Function ($P(X \le x)$) via erf approximation.

### Module 8: Matrix Calculator
- **Matrix Dimensions:** Configurable $2 \times 2$ up to $4 \times 4$ dimensions for Matrix A and Matrix B.
- **Operations:**
  - Addition ($A + B$) and Subtraction ($A - B$) with strict dimension checks
  - Matrix Multiplication ($A \times B$) verifying inner dimensions
  - Scalar Multiplication ($k \times A$)
  - Matrix Transpose ($A^T$)
  - Determinant $\det(A)$ via Gaussian forward elimination
  - Inverse Matrix ($A^{-1}$) via Gauss-Jordan elimination on $[A \mid I]$
  - Matrix Rank calculation via row-echelon reduction

### Module 9: Dedicated Equation Solver
- **Newton-Raphson Method:** Solves non-linear equations $f(x) = 0$ with user-defined initial guess $x_0$, tolerance $\epsilon$, and maximum iterations. Outputs a full iteration table of $[n, x_n, f(x_n), f'(x_n), x_{n+1}, |\Delta x|]$.
- **Bisection Method:** Robust interval bracketing solver verifying the Intermediate Value Theorem ($f(a) \cdot f(b) \le 0$) with error bracket halving.
- **3×3 Simultaneous Linear Systems:** Solves $A \cdot X = B$ using Gaussian elimination with partial pivoting.

### Module 10: Physics Calculator
- **Mechanics:**
  - SUVAT Kinematic Solver: Solves constant linear acceleration equations given any 3 variables ($u, v, a, t, s$).
  - Projectile Motion: Launch velocity, elevation angle, and height $\to$ time of flight, peak apex height, horizontal range, and impact velocity.
  - Work, Energy & Power: Kinetic energy ($KE = \frac{1}{2}mv^2$), gravitational potential energy ($PE = mgh$), and total mechanical energy.
- **Electricity:**
  - Ohm's Law & Joule Heating: Voltage, current, resistance, and electrical power ($P = VI = I^2 R = V^2/R$).
  - Resistor Networks: Equivalent resistance for arbitrary lists of series and parallel resistors.

### Module 11: Civil Engineering Calculator
- **A. Construction Materials & Concrete Mix:**
  - Concrete volume for rectangular slabs, footings, and circular columns
  - Dry batch volume factor of **1.54** accounting for voids and compaction shrinkage
  - Nominal mix design grades: **M10** (1:3:6), **M15** (1:2:4), **M20** (1:1.5:3), and **M25** (1:1:2)
  - Outputs exact 50 kg cement bags, sand volume ($m^3$ and tons), coarse aggregate volume, and water requirement
- **B. Structural Engineering:**
  - Simply supported beams under Uniformly Distributed Load (UDL $w$) and point loads ($P$ at location $a$)
  - Reactions $R_A, R_B$, peak shear force $V_{max}$, and peak midspan moment $M_{max} = \frac{wL^2}{8}$
  - **Dynamic SFD & BMD Diagrams:** Renders real-time Shear Force and Bending Moment diagrams along the span using Chart.js
  - Axial member stress ($\sigma = P/A$), strain ($\epsilon = \sigma/E$), and elastic elongation ($\Delta L = \frac{PL}{AE}$)
- **C. Soil Mechanics:**
  - Geotechnical phase relationships: Porosity $n = \frac{e}{1+e}$, saturation $S = \frac{w \cdot G_s}{e}$, dry density $\rho_d = \frac{G_s \rho_w}{1+e}$, bulk density $\rho = \rho_d(1+w)$, and unit weights
- **D. Surveying:**
  - Whole Circle Bearing (WCB $0^\circ \to 360^\circ$) to Quadrantal / Reduced Bearing (RB: NE, SE, SW, NW)
  - Traverse coordinate increments: Latitude $= L \cos(\theta)$ and Departure $= L \sin(\theta)$
- **E. Hydraulics:**
  - Manning's open channel flow formula: $V = \frac{1}{n} R^{2/3} S^{1/2}$, Discharge $Q = V \cdot A$, and Froude Number ($Fr$) classifying subcritical, critical, or supercritical flow
- **F. Construction Estimation:**
  - Masonry brickwork quantities: Standard modular bricks ($190 \times 90 \times 90\text{ mm}$ with $10\text{ mm}$ mortar $\to 200 \times 100 \times 100\text{ mm}$), mortar cement-sand batches, 10% wastage factor, and plastering area

### Module 12: Unit Converter
- **15 Categories:** Length, Area, Volume, Mass, Time, Temperature, Speed, Acceleration, Force, Pressure, Energy, Power, Density, Flow Rate, and Angle.
- **Features:** 70+ accurate scientific conversion units, instant bidirectional conversion, one-click unit swap, clipboard copy, and search filter.

### Module 13: Searchable Formula Library
- **Database:** Curated library categorized by Algebra, Geometry, Trigonometry, Calculus, Statistics, Physics, and Civil Engineering.
- **Details:** Formula title, equation, explanation, variable definitions, SI units, and worked numerical examples.
- **Direct Navigation:** "Open Calculator →" button directly navigates to the associated operational tool.

### Module 14: Function Families Library
- **24+ Function Curves:** Constant, Linear, Quadratic, Cubic, Quartic, Higher-degree polynomial, Absolute value, Square root, Cube root, Reciprocal, Rational, Exponential, Natural logarithm, Sine, Cosine, Tangent, Secant, Cosecant, Cotangent, Inverse trigonometric (Arctan), Hyperbolic (sinh, cosh, tanh), Floor/Ceiling step functions, Signum, and Piecewise.
- **Details:** General equation, domain, range, derivatives, integrals, and physical engineering applications.
- **One-Click Send:** "Plot in Graphing Studio ↗" button loads the function curve directly into Graphing Studio.

### Module 15: History, Favorites & Persistence
- **Automatic Logging:** Automatically records calculations performed across the system with timestamp and module tags.
- **Starred Favorites:** Star any calculation or formula to pin it in the persistent favorites panel.
- **Backup & Restore:** Export full state to a standalone `.json` file and restore at any time.

---

## 4. Setup & Running the Application

### Option A: Pure PowerShell Local Server (No dependencies needed)
A zero-dependency HTTP server script is included in the project:
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File server.ps1 -Port 8080
```
Then open:
```text
http://localhost:8080/index.html
```

### Option B: Visual Studio Code Live Server
1. Open the project folder in VS Code.
2. Click **Go Live** on `index.html` via the Live Server extension.

### Option C: Any Static Web Server
```bash
# Python 3
python -m http.server 8080

# Node.js
npx serve .
```

---

## 5. Verification & Automated Test Suite

An automated test suite is included in `tests/`:
- **In-Browser Interactive Runner:** Open `http://localhost:8080/tests/test-runner.html` to run all assertions visually.
- **PowerShell Test Script:** Run `powershell -ExecutionPolicy Bypass -File tests/test-math.ps1`.

### Verification Test Summary
| Domain | Test Description | Expected | Verified | Result |
| :--- | :--- | :--- | :--- | :--- |
| **Units** | 1 km to meters | 1,000 m | 1,000 m | **PASS** |
| **Units** | 0°C to Kelvin | 273.15 K | 273.15 K | **PASS** |
| **Units** | -40°C to Fahrenheit | -40°F | -40°F | **PASS** |
| **Units** | 1 MPa to Pascals | $10^6$ Pa | $10^6$ Pa | **PASS** |
| **Algebra** | Linear Solver: $4x + 12 = 32$ | $x = 5$ | $x = 5$ | **PASS** |
| **Algebra** | Quadratic: $2x^2 - 4x - 6 = 0$ | $x_1 = 3, x_2 = -1$ | $3, -1$ | **PASS** |
| **Geometry** | Heron's Formula (3-4-5 Triangle) | $A = 6.0\text{ m}^2$ | $6.0\text{ m}^2$ | **PASS** |
| **Trigonometry**| Right Triangle ($a=6, b=8$) | $c = 10.0$ | $10.0$ | **PASS** |
| **Calculus** | Derivative $\frac{d}{dx}(x^3)$ at $x=2$ | $12.0$ | $12.0000$ | **PASS** |
| **Calculus** | Simpson 1/3: $\int_0^3 x^2\,dx$ | $9.0$ | $9.0000$ | **PASS** |
| **Statistics** | Sample Variance of $[10,20,30,40,50]$ | $s^2 = 250$ | $250.0$ | **PASS** |
| **Matrix** | 2×2 Determinant $\det\begin{pmatrix}1 & 2\\ 3 & 4\end{pmatrix}$ | $-2.0$ | $-2.0$ | **PASS** |
| **Civil** | Beam Reaction ($w=10, L=6$) | $R_A = 30\text{ kN}$ | $30.0\text{ kN}$ | **PASS** |
| **Civil** | Beam Max Moment $M_{max} = \frac{wL^2}{8}$ | $45\text{ kN}\cdot\text{m}$ | $45.0\text{ kN}\cdot\text{m}$ | **PASS** |
| **Civil** | Concrete Dry Batch Volume ($3.6 \times 1.54$) | $5.544\text{ m}^3$ | $5.544\text{ m}^3$ | **PASS** |
| **Physics** | Free-Fall SUVAT ($a=9.81, t=4\text{s}$) | $s = 78.48\text{ m}$ | $78.48\text{ m}$ | **PASS** |

---

## 6. Engineering Standards, Assumptions & Limitations

1. **Structural Engineering:**
   - Calculations use **Euler-Bernoulli simple beam theory** for prismatic, homogeneous, linearly elastic members under small deflections.
   - Secondary effects such as shear deformation (Timoshenko beam theory), torsional-flexural buckling, and axial load interactions are not included in the basic solver.
2. **Concrete Mix Design:**
   - Dry batch factor **1.54** is derived from standard practice (IS 456 / ACI 211) representing nominal void compaction.
   - Aggregate moisture absorption and sand bulking must be calibrated under actual quarry conditions before field batching.
3. **Soil Mechanics:**
   - Assumes three-phase idealization with complete grain contact without secondary creep.
4. **Hydraulics:**
   - Manning's equation assumes uniform, steady, subcritical or supercritical gravity flow without backwater curves.
5. **Numerical Analysis:**
   - Root finding and extrema identification are numerical estimates computed over the sampled window; they do not represent formal symbolic existence proofs.
6. **Safety Warning:**
   - *This software is an engineering calculation tool for academic, preliminary estimation, and checking purposes. Professional licensed engineering review is required for real-world structural, geotechnical, or safety-critical construction designs.*
