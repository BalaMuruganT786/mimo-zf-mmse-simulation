# Technical Report Summary — MIMO Wireless Communications

**Course:** `BECE318P — Wireless Communications Lab` (Winter Semester 2025–26)  
**Institution:** Vellore Institute of Technology (VIT)  
**Faculty Advisor:** Prof. Abhijit Bhowmick  
**Project Lead:** Bala Murugan T (`23BML0099`)  
**Team:** Ramani Srinivasan (`23BML0008`), V.R Ganapathy (`23BEC0374`), Meenakshi Sundaram (`23BEC0378`)

---

## 1. Core Concepts Covered

### 1.1 MIMO System & Channel Model
In an $M \times N$ MIMO system ($M$ transmit antennas, $N$ receive antennas), the baseband input-output relationship is modeled as:

$$y = H x + n$$

- $y \in \mathbb{C}^{N \times 1}$: Received signal vector  
- $H \in \mathbb{C}^{N \times M}$: Channel matrix where $h_{ij}$ captures attenuation, delay, and phase shift between transmit antenna $j$ and receive antenna $i$  
- $x \in \mathbb{C}^{M \times 1}$: Transmitted signal vector  
- $n \in \mathbb{C}^{N \times 1}$: Additive noise vector  

Instead of treating **multipath propagation** (reflection, diffraction, scattering) purely as a source of fading, MIMO exploits rich scattering to form independent spatial subchannels.

### 1.2 Spatial Multiplexing & Receiver Equalization
- **Spatial Multiplexing:** Splits high-rate data into independent streams transmitted simultaneously over separate antennas, scaling capacity linearly with $\min(M, N)$ under rich scattering.
- **Zero Forcing (ZF):** Applies the pseudoinverse $W_{\text{ZF}} = H^+$ to cancel inter-stream interference completely, at the cost of noise amplification when $H$ is poorly conditioned.
- **Minimum Mean Square Error (MMSE):** Minimizes overall MSE by incorporating noise variance $\sigma_n^2$ (or $1/\text{SNR}$) into $W_{\text{MMSE}} = (H^H H + \frac{1}{\text{SNR}} I)^{-1} H^H$, outperforming ZF in noisy environments.

### 1.3 Advanced MIMO Architectures
- **Singular Value Decomposition (SVD):** Factorizes $H = U \Sigma V^H$, transforming the coupled MIMO channel into independent parallel eigenchannels suitable for water-filling power allocation.
- **V-BLAST (Bell Labs Layered Space-Time):** Decodes streams sequentially using **Successive Interference Cancellation (SIC)**—detecting the strongest stream first, subtracting its contribution from $y$, and repeating for remaining layers.

### 1.4 Capacity & Diversity–Multiplexing Trade-off (DMT)
- **MIMO Channel Capacity:**
  $$C = \log_2 \det\!\left(I + \frac{\rho}{N_t} H H^H\right)$$
  where $\rho$ is SNR and $N_t$ is the number of transmit antennas.
- **DMT:** Balances **diversity gain** (transmitting redundant copies for reliability against fading) against **multiplexing gain** (transmitting independent streams for higher throughput).

### 1.5 Practical Deployment Considerations
- **Pilot-Based Channel Estimation:** Least Squares (LS) for low complexity vs. MMSE for higher accuracy using noise statistics; challenged by fast-fading channels.
- **Channel Correlation:** Insufficient antenna spacing, poor scattering, or strong line-of-sight reduce the rank of $H$; mitigated via antenna placement and polarization diversity.
- **Massive MIMO & Beamforming:** Scaling to tens/hundreds of base-station antennas enables narrow **analog, digital, and hybrid beamforming**, higher spectral/energy efficiency, and MU-MIMO—while introducing challenges such as **pilot contamination**, hardware cost, and baseband processing complexity.
- **5G & Beyond (6G):** Powers high-throughput, low-latency applications (autonomous vehicles, massive IoT, AR/VR), with AI/ML increasingly integrated for dynamic link adaptation.

---

## 2. Key Literature References

1. C. Huang, R. Mo, and C. Yuen, "Reconfigurable intelligent surface assisted multiuser MISO systems exploiting deep reinforcement learning," *IEEE Trans. Wireless Commun.*, vol. 20, no. 5, pp. 1–15, 2020.
2. C. Deng et al., "IEEE 802.11be: Wi-Fi 7 new challenges and opportunities," *IEEE Commun. Surveys Tuts.*, vol. 22, no. 4, pp. 2136–2166, 2020.
3. E. Björnson et al., "Massive MIMO is a reality—What is next? Five promising research directions for antenna arrays," *Digital Signal Processing*, vol. 94, pp. 3–20, 2020.
4. M. G. Amin, "Sparse arrays and MIMO signal processing advances," *IEEE Signal Process. Mag.*, vol. 38, no. 2, pp. 30–45, 2021.
5. J. Zhang et al., "Prospective multiple antenna technologies for beyond 5G," *IEEE J. Sel. Areas Commun.*, vol. 38, no. 8, pp. 1637–1660, 2021.
6. R. Khandekar and D. Sipal, "Design and analysis of mm-wave MIMO antenna with UWB AMC," *IEEE Antennas Wireless Propag. Lett.*, vol. 24, no. 1, pp. 1–5, 2025.
7. P. K. Kothavari et al., "Compact 2×2 MIMO antenna for 5G NR applications with high isolation," *AEU - Int. J. Electron. Commun.*, vol. 175, 2025.
8. M. Morsy et al., "CPW-fed four-element MIMO antenna array for sub-6 GHz 5G applications," *Electronics*, vol. 14, no. 18, 2025.
9. W. J. Zhu et al., "Beam-structured precoding for network massive MIMO systems via Hamiltonian-based optimization," *Science China Information Sciences*, vol. 69, 2026.
10. M. A. Haque et al., "Graphene-based terahertz MIMO antenna for 6G communication systems," *Scientific Reports*, vol. 16, 2026.

