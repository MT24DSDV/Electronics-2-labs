from pathlib import Path
import numpy as np
import matplotlib.pyplot as plt

HERE = Path(__file__).resolve().parent
OUT = HERE / "images" / "frequency_response.png"

VIN = 0.0504  # Vpp, scope input reading at 5 kHz

# hand readings from the sweep: (frequency in Hz, Vout in Vpp)
sweep = [
    (5e3, 2.033),
    (10e3, 2.02), (15e3, 2.02), (20e3, 2.02), (30e3, 2.01), (40e3, 1.99),
    (50e3, 1.97), (60e3, 1.95), (70e3, 1.92), (80e3, 1.90), (90e3, 1.86),
    (100e3, 1.83), (110e3, 1.79), (120e3, 1.76), (130e3, 1.72), (150e3, 1.55),
    (160e3, 1.52), (170e3, 1.49), (180e3, 1.48), (190e3, 1.47), (200e3, 1.46),
    (201e3, 1.45), (202e3, 1.45), (203e3, 1.42), (204e3, 1.42), (210e3, 1.39),
]

# scope captures at the cutoffs: (frequency in Hz, Vout in Vpp, Vin in Vpp)
fL_cap = (344, 1.407, 0.0511)
fH_cap = (215.6e3, 1.422, 0.0509)


def db(vout, vin):
    return 20 * np.log10(vout / vin)


fs = np.array([s[0] for s in sweep])
gs = db(np.array([s[1] for s in sweep]), VIN)
mid_db = gs[0]
target = mid_db - 3.01
gL = db(fL_cap[1], fL_cap[2])
gH = db(fH_cap[1], fH_cap[2])

plt.rcParams.update({"font.family": "serif", "font.size": 10, "mathtext.fontset": "cm"})
fig, ax = plt.subplots(figsize=(6.4, 3.6))

ax.semilogx([fL_cap[0], fs[0]], [gL, gs[0]], ls="--", lw=1, color="#1f4e79")
ax.semilogx(fs, gs, "o-", ms=3.5, lw=1.2, color="#1f4e79", label="Sweep (hand readings)")
ax.semilogx([fL_cap[0], fH_cap[0]], [gL, gH], "*", ms=10, color="#c0392b", label="Scope captures")

ax.axhline(mid_db, color="0.5", lw=0.8, ls=":", label=f"Mid-band {mid_db:.2f} dB")
ax.axhline(target, color="#c0392b", lw=0.8, ls="--", label=f"$-3$ dB level {target:.2f} dB")
ax.axvline(fL_cap[0], color="0.3", lw=0.8, ls="-.")
ax.axvline(fH_cap[0], color="0.3", lw=0.8, ls="-.")
ax.annotate(f"$f_L$ = {fL_cap[0]} Hz", (fL_cap[0], target), xytext=(6, -16),
            textcoords="offset points", fontsize=9)
ax.annotate(f"$f_H$ = {fH_cap[0] / 1e3:.1f} kHz", (fH_cap[0], target), xytext=(-82, -16),
            textcoords="offset points", fontsize=9)

ax.set_xlabel("Frequency (Hz)")
ax.set_ylabel("Gain $|v_{out}/v_s|$ (dB)")
ax.set_xlim(200, 3e5)
ax.set_ylim(target - 2, mid_db + 1)
ax.grid(True, which="both", lw=0.3, alpha=0.6)
ax.legend(loc="lower center", fontsize=8.5, frameon=False)
fig.tight_layout()

OUT.parent.mkdir(exist_ok=True)
fig.savefig(OUT, dpi=300)
print(f"Saved {OUT}")
print(f"Mid-band {mid_db:.2f} dB, -3 dB level {target:.2f} dB")
print(f"f_L capture {gL:.2f} dB, f_H capture {gH:.2f} dB")