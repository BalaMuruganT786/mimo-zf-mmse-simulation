# 2×2 MIMO Wireless Receiver Simulation: Zero Forcing (ZF) vs. MMSE

![MATLAB](https://img.shields.io/badge/MATLAB-Simulation-0076A8?style=flat-square&logo=mathworks&logoColor=white)
![Domain](https://img.shields.io/badge/Wireless_Comms-2x2_MIMO-2EA44F?style=flat-square)
![Channel](https://img.shields.io/badge/Channel-Rayleigh_Fading-informational?style=flat-square)
![Course](https://img.shields.io/badge/VIT-BECE318P-blueviolet?style=flat-square)

> **TL;DR for Recruiters:** A Monte Carlo wireless communications simulation and technical study comparing **Zero Forcing (ZF)** and **Minimum Mean Square Error (MMSE)** linear equalizers in a **2×2 MIMO Rayleigh fading channel** ($10^5$ symbol transmissions per SNR point across `0–20 dB`). Built in MATLAB to quantify the classic interference-suppression vs. noise-amplification trade-off in spatial-multiplexing receivers.

---

## Project Ownership & Leadership

- **Project Lead & Core Developer — Bala Murugan T (`23BML0099`)**
  - Led and coordinated the 4-member project team for **BECE318P: Wireless Communications Lab** (VIT, Winter 2025–26).
  - Designed and implemented the **core MIMO system & receiver simulation logic** (BPSK spatial multiplexing, Rayleigh channel modeling, ZF pseudoinverse & MMSE regularized equalization).
  - Built and refined the **end-to-end SNR sweep & BER evaluation pipeline**, executed validation runs (`100,000` symbol vectors per SNR step), and published the final benchmark plots and seminar documentation.
- **Team Contributors:** Ramani Srinivasan (`23BML0008`), V.R Ganapathy (`23BEC0374`), Meenakshi Sundaram (`23BEC0378`)
- **Faculty Advisor:** Prof. Abhijit Bhowmick

---

## Why This Matters

Modern wireless standards (**4G LTE, 5G NR, Wi-Fi 6/7**) rely on **Multiple-Input Multiple-Output (MIMO)** spatial multiplexing to transmit parallel data streams over the same time-frequency resources without buying extra spectrum.

At the receiver, overlapping spatial streams must be separated reliably:
- **Zero Forcing (ZF)** completely nulls cross-stream interference by inverting the channel matrix, but severely **amplifies additive noise** whenever the channel matrix $H$ is ill-conditioned (deep fades).
- **MMSE** introduces an SNR-dependent regularization term ($\frac{1}{\text{SNR}} I$), trading a small amount of residual interference for dramatically lower noise enhancement—yielding **consistently lower Bit Error Rate (BER)** in realistic noisy channels.

---

## Simulation Pipeline & System Model

```mermaid
flowchart LR
    A["Random Bit Stream<br/>(2 Antennas, BPSK: ±1)"] --> B["2×2 Rayleigh Channel<br/>H ~ CN(0, 1)"]
    B --> C["AWGN & SNR Scaling<br/>y = √SNR · Hx + n"]
    C --> D["ZF Equalizer<br/>W_zf = pinv(H)"]
    C --> E["MMSE Equalizer<br/>W_mmse = (HᴴH + I/SNR)⁻¹Hᴴ"]
    D --> F["Hard-Decision Demod &<br/>BER Sweep (0–20 dB)"]
    E --> F
```

### Mathematical Formulation

1. **Received Signal Vector:**
   $$y = \sqrt{\rho}\, H x + n$$
   where $x \in \{-1, +1\}^2$ is the BPSK transmit vector, $H \in \mathbb{C}^{2 \times 2}$ has i.i.d. $\mathcal{CN}(0,1)$ entries, $n \sim \mathcal{CN}(0, I_2)$ is additive white Gaussian noise, and $\rho$ is the linear SNR.

2. **Zero Forcing (ZF) Equalizer:**
   $$W_{\text{ZF}} = H^{+} = \text{pinv}(H), \qquad \hat{x}_{\text{ZF}} = W_{\text{ZF}} y$$

3. **Minimum Mean Square Error (MMSE) Equalizer:**
   $$W_{\text{MMSE}} = \left(H^H H + \frac{1}{\rho} I_2\right)^{-1} H^H, \qquad \hat{x}_{\text{MMSE}} = W_{\text{MMSE}} y$$

---

## Simulation Configuration

| Parameter | Value | Description |
| :--- | :--- | :--- |
| **Antenna Configuration** | `2 × 2` MIMO | 2 transmit antennas, 2 receive antennas |
| **Modulation** | BPSK (`-1`, `+1`) | 1 bit/symbol per antenna (2 bits per MIMO symbol vector) |
| **Channel Model** | i.i.d. Rayleigh Flat Fading | Complex Gaussian entries normalized by $1/\sqrt{2}$ |
| **Noise Model** | Complex AWGN | Zero-mean circularly symmetric Gaussian noise |
| **SNR Sweep** | `0 : 2 : 20` dB | 11 SNR evaluation points |
| **Monte Carlo Trials** | `10^5` symbol vectors / SNR | `2 × 10^5` bits evaluated per SNR point (`2.2M` total bits) |
| **Receivers Compared** | ZF vs. MMSE | Linear interference cancellation vs. regularized equalization |

---

## Key Results & Insights

<p align="center">
  <img src="docs/ber_comparison.png" alt="2x2 MIMO Performance: Zero Forcing vs. MMSE" width="720"/>
</p>

From the MATLAB Monte Carlo BER vs. SNR evaluation (`0–20 dB`, `10^5` symbol vectors per point):

- **Consistent MMSE Advantage:** MMSE outperforms ZF at **every SNR point** tested from `0 dB` to `20 dB`.
- **Low-to-Mid SNR Gain:** At `0 dB`, MMSE achieves `BER = 0.0931` compared to ZF's `0.1459` (~36% lower bit error rate).
- **High-SNR Reliability:**
  - MMSE crosses $10^{-2}$ BER just past `10 dB` (`0.0081` at `12 dB`), whereas ZF requires `14 dB` (`0.0098`) to cross $10^{-2}$ (**~2.5–3 dB SNR gain** for MMSE).
  - At `20 dB`, MMSE reaches **`BER = 0.0013`** while ZF reaches **`0.0026`** (**2× fewer bit errors**).
- **Engineering Takeaway:** Because Rayleigh fading occasionally produces near-singular channel realizations $H$, pure channel inversion ($W_{\text{ZF}}$) blows up noise. Adding the $\frac{1}{\text{SNR}}I$ Tikhonov-style regularization in MMSE stabilizes matrix inversion and preserves link reliability.

<details>
<summary>Measured BER Data Table (MATLAB Output, N = 10⁵ Symbols / SNR)</summary>

| SNR (dB) | Zero Forcing (ZF) BER | MMSE BER |
| :---: | :---: | :---: |
| `0` | `0.1459` | `0.0931` |
| `2` | `0.1078` | `0.0642` |
| `4` | `0.0766` | `0.0438` |
| `6` | `0.0534` | `0.0296` |
| `8` | `0.0353` | `0.0193` |
| `10` | `0.0234` | `0.0126` |
| `12` | `0.0155` | `0.0081` |
| `14` | `0.0098` | `0.0053` |
| `16` | `0.0062` | `0.0032` |
| `18` | `0.0037` | `0.0018` |
| `20` | `0.0026` | `0.0013` |

</details>

---

## Repository Structure

```text
mimo-zf-mmse-simulation/
├── README.md                        # Project overview, math model, results & recruiter summary
├── LICENSE                          # MIT License
├── .gitignore                       # MATLAB / Octave build & temp file exclusions
├── src/
│   └── mimo_zf_vs_mmse.m            # Core 2x2 MIMO ZF vs. MMSE Monte Carlo simulation
└── docs/
    ├── ber_comparison.png           # High-res MATLAB BER vs. SNR plot (300 DPI)
    └── technical_report_summary.md  # Structured summary of MIMO theory, SVD, V-BLAST & 5G/6G study
```

---

## How to Run

### Using MATLAB
1. Clone or download this repository.
2. Open MATLAB and navigate to the repository root.
3. Run the simulation script:
   ```matlab
   run('src/mimo_zf_vs_mmse.m')
   ```
4. A semilog-y BER vs. SNR comparison plot (`2x2 MIMO Performance: Zero Forcing vs. MMSE`) will be generated automatically.

### Using GNU Octave (Open-Source Alternative)
```bash
octave --persist src/mimo_zf_vs_mmse.m
```

---

## Extended Theoretical Study

Beyond the core simulation, the project includes a structured technical study ([`docs/technical_report_summary.md`](docs/technical_report_summary.md)) covering:
- **Capacity Analysis:** $C = \log_2 \det\!\left(I + \frac{\rho}{N_t} H H^H\right)$ and linear spatial scaling
- **Singular Value Decomposition (SVD)** & parallel eigenmode power allocation
- **V-BLAST Architecture** (Successive Interference Cancellation)
- **Diversity–Multiplexing Trade-off (DMT)**
- **Pilot-Based Channel Estimation** (Least Squares vs. MMSE)
- **Channel Correlation, Massive MIMO, Hybrid Beamforming, and 5G/6G Evolution**

---

## License

This project is released under the [MIT License](LICENSE).

