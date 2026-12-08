// ELG3136 Electronics II, Lab 4: Voltage-Current Feedback
// Compile from this folder:  typst compile Lab4_report.typ
// Pictures are in ./images, LTspice netlists in ./sim

#set document(title: "ELG3136 Lab 4: Voltage-Current Feedback")
#set page(
  paper: "us-letter",
  margin: (x: 2.2cm, y: 2.1cm),
  numbering: "1",
  header: context {
    if counter(page).get().first() > 1 {
      set text(8.5pt, fill: luma(110))
      [ELG3136 Electronics II #h(1fr) Lab 4: Voltage-Current Feedback]
    }
  },
)
#set text(font: "New Computer Modern", size: 10.5pt)
#set par(justify: true, leading: 0.6em, spacing: 0.9em)
#set heading(numbering: "1.1")
#show heading.where(level: 1): set text(13pt)
#show heading: set block(above: 1.3em, below: 0.7em)
#set math.equation(numbering: "(1)")
#set figure(gap: 0.55em)
#show figure.caption: set text(9pt)
#show figure.where(kind: table): set figure.caption(position: top)
#set list(indent: 0.4em, spacing: 0.7em)
#show "≈": it => text(font: "New Computer Modern Math", it)
#show table: set par(justify: false)

// Three-rule table with light row banding
#let rtable(columns: (), header: (), align-first: left, ..cells) = {
  let n = columns.len()
  let rows = calc.ceil(cells.pos().len() / n) + 1
  table(
    columns: columns,
    inset: (x: 6pt, y: 4.5pt),
    align: (x, y) => if x == 0 { align-first + horizon } else { center + horizon },
    stroke: (x, y) => (
      top: if y == 0 { 0.8pt } else if y == 1 { 0.5pt } else { none },
      bottom: if y == rows - 1 { 0.8pt } else { none },
    ),
    fill: (x, y) => if y > 0 and calc.even(y) { luma(245) },
    table.header(..header.map(h => strong(h))),
    ..cells.pos(),
  )
}
#let nm = text(fill: luma(110))[not measured]
#let na = text(fill: luma(110))[n/a]
#let kO = $"kΩ"$

// ---------------------------------------------------------------- title
#align(center)[
  #text(9.5pt, fill: luma(90))[ELG3136 Electronics II · Laboratory 4]
  #v(1pt)
  #text(17pt, weight: "bold")[Common-Emitter Amplifier with \ Voltage-Current Feedback]
  #v(1pt)
  #text(11pt)[Lab report]
]
#v(4pt)
#table(
  columns: (auto, 1fr, auto, 1fr),
  stroke: none,
  inset: (x: 4pt, y: 5pt),
  align: (left + bottom, left + bottom, left + bottom, left + bottom),
  [Name], [Marcel Traore], [Student ID], [\#300379484],
  [Name], [Tian Li ], [Student ID], [\#300303671],
  [Experiment date], [December 1, 2026], [Submission date], [December 7, 2026],
)
#v(4pt)
= Introduction
The measured mid-band gain was 40.34 V/V at 5 kHz, 4.3% below the predicted 42.15 V/V. The measured cutoffs are $f_L = 344$ Hz and $f_H = 215.6$ kHz, for a bandwidth of about 215 kHz.

= Objectives
- Identify the feedback topology and find the closed-loop transimpedance and input and output resistances.
- Measure the mid-band gain and the 3-dB frequencies, and compare them with hand analysis and LTspice.

= Pre-lab summary
The bias gives $I_C = 1.23$ mA, $g_m = 47.3$ mS and $r_pi = 3.61 #kO$. $R_F$ senses the output voltage and returns a current to the base, so the feedback is shunt-shunt. With $A_(R,"open") = -174.8 #kO$ and $beta_F = -1 \/ R_F$, the loop gain is 0.257 and
$ A_(R,"closed") = A_(R,"open") / (1 + A_(R,"open") beta_F) = -139.1 #kO. $
The generator drives node $b$ through $R_S$, so $i_"in" = v_s \/ R_S$ and the voltage gain is
$ A_v = v_"out" / v_s = A_(R,"closed") / R_S = -42.15 "V/V". $
The pre-lab lower cutoff is 479 Hz (Miller estimate) and 323 Hz (LTspice). No transistor capacitances are given, so $f_H$ is not predicted.

= Circuit and setup
#figure(image("images/figure1.png", width: 55%), caption: [Lab 4 circuit from the pre-lab.]) <fig-circuit>

The generator was set to a 50.00 mVpp, 5 kHz sine in High Z mode (@fig-5k). CH1 (yellow) measures the generator voltage $v_s$ and CH2 (green) measures $v_"out"$. Both channels were AC coupled with averaging on.

= Results
== Mid-band gain
At 5 kHz the scope shows 50.4 mVpp input and 2.033 Vpp output (@fig-5k):
$ abs(A_"5 kHz") = (2.033 "V") / (50.4 "mV") = 40.34 "V/V" quad (32.11 "dB"). $

#figure(grid(columns: (1fr, 1fr), gutter: 10pt, align: horizon,
  image("images/gen_5khz.png", width: 100%),
  image("images/scope_5khz.png", width: 100%),
), caption: [Mid-band at 5 kHz. Left: generator set to a 50.00 mVpp sine in High Z mode. Right: 50.4 mVpp input and 2.033 Vpp output.]) <fig-5k>

== Cutoff frequencies
As in Lab 3, at a 3-dB frequency the output falls to 0.707 of its mid-band value:
$ v_"out,3dB" = 0.707 times abs(A_v) times v_"in" approx 0.707 times 40 "V/V" times 50 "mVpp" = 1.41 "Vpp". $
We raised the frequency from 5 kHz until the output fell to about 1.41 Vpp, then repeated this below 5 kHz. We also recorded the output from 10 kHz to 210 kHz to show the trend of the response (@fig-bode).

- *Upper cutoff:* 1.422 Vpp at 215.6 kHz with 50.9 mVpp input (@fig-344, right), a gain of 27.94 V/V, 3.19 dB below mid-band.
- *Lower cutoff:* 1.407 Vpp at 344 Hz with 51.1 mVpp input (@fig-344), a gain of 27.53 V/V, 3.32 dB below mid-band.

The bandwidth is $"BW" = f_H - f_L approx 215.3$ kHz.

#figure(grid(columns: (1fr, 1fr), gutter: 10pt, align: horizon,
  image("images/scope_344hz.png", width: 100%),
  image("images/scope_215khz.png", width: 100%),
), caption: [Left: lower cutoff at 344 Hz, 1.407 Vpp output. Right: upper cutoff at 215.6 kHz, 1.422 Vpp output.]) <fig-344>

#figure(image("images/frequency_response.png", width: 85%),
  caption: [Measured frequency response. Circles are hand readings from the sweep with a 50.4 mVpp input assumed. Stars are the scope captures at 344 Hz and 215.6 kHz, which set $f_L$ and $f_H$. The sweep reads slightly low near 200 kHz, so it shows the trend only.]) <fig-bode>

= Comparison of results
#figure(rtable(
  columns: (1.5fr, 1.1fr, 1.1fr, 1.1fr),
  header: ([Quantity], [Hand analysis], [LTspice], [Bench]),
  [$abs(v_"out" \/ v_s)$], [42.15 V/V], [42.24 V/V], [40.34 V/V],
  [Mid-band level], [32.50 dB], [32.51 dB], [32.11 dB],
  [Lower cutoff $f_L$], [≈ 479 Hz], [323 Hz], [344 Hz],
  [Upper cutoff $f_H$], [#na], [#na], [215.6 kHz],
  [Bandwidth], [#na], [#na], [≈ 215.3 kHz],
), caption: [Comparison of hand analysis, LTspice and bench results.]) <tab-compare>

= Discussion
- *Gain.* The bench gain is 4.3% below theory, likely from the real transistor's $beta$ and resistor tolerances. The feedback reduces this sensitivity by a factor of 1.257.
- *Lower cutoff.* The bench $f_L$ is 6.5% above LTspice. The Miller estimate is high because it treats each capacitor separately. $C_3$ dominates because it sees only about 34 Ω.
- *Upper cutoff.* No $f_H$ was predicted. It is lower than in Lab 3 (295 kHz) because the base is now driven through $R_S = 3.3 #kO$ instead of the 50 Ω generator. Probe and breadboard capacitance also lower it.

= Conclusion
The shunt-shunt feedback gives a closed-loop gain of −42.15 V/V from the generator. The bench gain was 40.34 V/V, 4.3% below theory. The measured cutoffs are $f_L = 344$ Hz and $f_H = 215.6$ kHz, and $f_L$ agrees with LTspice within 6.5%.

#pagebreak(weak: true)
#set heading(numbering: none)
= Appendix: LTspice netlists
#set text(7pt)
#columns(2, gutter: 14pt)[
  *DC operating point* (`sim/dc_check.cir`)
  #raw(read("sim/dc_check.cir"), block: true)
  #colbreak()
  *AC analysis* (`sim/ac_check.cir`). Step $m = 0$ drives the input; step $m = 1$ drives the output with the input source off.
  #raw(read("sim/ac_check.cir"), block: true)
]