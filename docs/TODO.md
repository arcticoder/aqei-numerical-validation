# TODO: aqei-numerical-validation

**Project Goal**: Publish computational physics findings as a standalone manuscript: hybrid symbolic-numeric pipeline for AQEI causal stability validation.

**Current Status (2026-02-22)**: Repository extracted from `aqei-bridge`. Python pipeline and Mathematica search operational. H₁ stability validated (100% invariance). Manuscript at 12 pages, needs citations and MATLAB/COMSOL sections.

---

## HIGH: Add Citations to Manuscript

Add bibliography entries to `papers/aqei-numerical-validation.tex` for the three real-world application areas documented in §5.5:

```latex
\bibitem{abbott2016ligo}
B.~P. Abbott et al. (LIGO/Virgo), \textit{Observation of Gravitational Waves from a Binary Black Hole Merger}, Phys. Rev. Lett. \textbf{116}, 061102 (2016).

\bibitem{alcubierre2008numerical}
M.~Alcubierre, \textit{Introduction to 3+1 Numerical Relativity}, Oxford University Press (2008).

\bibitem{gisin2002quantum}
N.~Gisin et al., \textit{Quantum cryptography}, Rev. Mod. Phys. \textbf{74}, 145 (2002).

\bibitem{ashby2003relativity}
N.~Ashby, \textit{Relativity in the Global Positioning System}, Living Rev. Relativ. \textbf{6}, 1 (2003).
```

Also update `\cite{}` commands in §5.5 subsections to reference these entries.

- **Estimated effort:** 30 minutes

---

## MEDIUM: MATLAB Lorentzian Flow Implementation

Implement the Lorentzian flow script for analog gravity simulations.

**File:** `matlab/LorentzianFlow.m`

**Steps:**
- [ ] Create `matlab/` directory
- [ ] Implement Ricci tensor (Symbolic Math Toolbox)
- [ ] ODE45 integration for metric evolution
- [ ] Test on Minkowski → perturbed metric
- [ ] Export JSON summary for pipeline integration

**Dependencies:** MATLAB R2025b with PDE Toolbox, Symbolic Math Toolbox

---

## MEDIUM: COMSOL Acoustic Horizon Model

Build analog gravity simulation in COMSOL.

**Files:**
- `comsol/AcousticHorizon.mph` (COMSOL GUI model)
- `comsol/AcousticHorizon.java` (Java API batch script)

**Steps:**
- [ ] Create `comsol/` directory
- [ ] Build 2D acoustic model in COMSOL GUI (Acoustics Module)
- [ ] Export Java API script for batch runs
- [ ] Validate against acoustic black hole solutions

**Dependencies:** COMSOL 6.4 with Acoustics Module

---

## LOW: Integration Pipeline

Build Python → MATLAB → COMSOL data exchange pipeline.

**Blocked by:** MATLAB and COMSOL implementations not yet done.

**Steps:**
- [ ] Design JSON schema for Python → MATLAB
- [ ] Create COMSOL parameter sweep script consuming MATLAB outputs
- [ ] Document in `docs/integration_pipeline.md`

---

## LOW: Additional Perturbation Families

Test H₁ invariance beyond FFT perturbations:
- [ ] Random edge deletion/addition
- [ ] Lorentz-boost-inspired shear perturbations
- [ ] Multi-scale wavelet perturbations (vs FFT low-pass)

---

## Completed

- ✅ H₁ stability sweep (100% invariance, ε∈[0.05,0.3], 100 trials)
- ✅ FFT perturbation implementation (`cmd_perturb_fft`)
- ✅ Mathematica AQEI constraint search (operational)
- ✅ Multi-ray Jaccard overlap analysis
- ✅ Manuscript draft `papers/aqei-numerical-validation.tex` (12 pages)
- ✅ §5.5 "Integration with Formal Verification" added to manuscript
- ✅ §5 "Real-World Applications" section in companion Lean paper
- ✅ Repository separated from `aqei-bridge` (February 22, 2026)
