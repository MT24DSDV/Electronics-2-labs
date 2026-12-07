#set page(paper: "us-letter", margin: 1in)
#set text(size: 11.5pt)
#set par(justify: true, leading: 0.8em, spacing: 1.4em)
#show heading.where(level: 2): it => {
  v(1.2em)
  block(below: 1em, text(size: 13pt, it))
}
#show math.equation.where(block: true): set block(above: 1.3em, below: 1.3em)
#set list(spacing: 1em)

#let kO = $"k"Omega$
#let pll = $parallel$

#align(center, text(size: 15pt, weight: "bold")[Common-Emitter Amplifier with \ Voltage-Current Feedback: Solution])

#v(1em)

#figure(
  image("figure1.png", width: 72%),
  caption: [Lab 4 pre-lab (Electronics II)],
) <fig1>

#v(1em)

*Given values*

- $R_L = 6.2 kO$, #h(1em) $R_C = 3.3 kO$, #h(1em) $R_E = 4.3 kO$
- $R_S = 3.3 kO$, #h(1em) $R_F = 680 kO$
- $C_1 = C_2 = C_3 = 10 mu"F"$
- $V_(C C) = 15 "V"$, #h(1em) $beta = 171$

*Assumptions*

- $V_(B E) = 0.7 "V"$
- $V_T = 26 "mV"$
- $r_o -> infinity$ (Early effect ignored)

#pagebreak()

== 1) DC analysis: $I_C$ and $g_m$

At DC all capacitors are open circuits. $C_1$ disconnects the input source and $R_S$ from the base, so the base is biased only through $R_F$ from the collector. $C_3$ is open, so $R_E$ is fully in the emitter path.

The current through $R_C$ is the collector current plus the base current that flows through $R_F$:

$ I_(R_C) = I_C + I_B = I_E = (beta + 1) I_B $

KVL from $V_(C C)$ through $R_C$, $R_F$, the base-emitter junction and $R_E$ to ground:

$ V_(C C) - I_E R_C - I_B R_F - V_(B E) - I_E R_E = 0 $

Substitute $I_E = (beta + 1) I_B$ and solve for $I_B$:

$ I_B = (V_(C C) - V_(B E)) / ((beta + 1)(R_C + R_E) + R_F) $

$ I_B = (15 - 0.7) / (172 dot (3.3 kO + 4.3 kO) + 680 kO) = (14.3 "V") / (1307.2 kO + 680 kO) = (14.3 "V") / (1987.2 kO) = 7.20 mu"A" $

The collector current is:

$ I_C = beta I_B = 171 times 7.20 mu"A" = bold(1.23 "mA") $

*Check the operating point:*

$ V_C = V_(C C) - I_E R_C = 15 - (1.238 "mA")(3.3 kO) = 10.92 "V" $

$ V_E = I_E R_E = (1.238 "mA")(4.3 kO) = 5.32 "V" $

$ V_B = V_C - I_B R_F = 10.92 - (7.20 mu"A")(680 kO) = 6.02 "V" $

$ V_(C E) = V_C - V_E = 5.59 "V" > V_(C E,"sat") $

The transistor is in the forward-active region.

*Small-signal parameters:*

$ g_m = I_C / V_T = (1.2305 "mA") / (26 "mV") = bold(47.3 "mS") $

$ r_pi = beta / g_m = 171 / (47.3 "mS") = 3.61 kO $

#pagebreak()

== 2) Feedforward and feedback paths

At the operating frequency the capacitors are nearly shorts:

- $C_1$ connects node $b$ directly to the base.
- $C_3$ grounds the emitter, so $R_E$ drops out of the AC circuit.
- $C_2$ puts $R_L$ in parallel with $R_C$ at the collector.

The circuit then separates into two paths:

- *Feedforward path:* the input current $i_"in"$ develops $v_pi$ across $R_S pll r_pi$ at the base. The transistor produces $g_m v_pi$, which flows through $R_C pll R_L$ to give $v_"out"$.

- *Feedback path:* $R_F$ connects the collector back to the base. It senses the output voltage (shunt connection at the output) and returns a current $i_F$ to the base (shunt connection at the input).

Voltage sensing with current mixing makes this *shunt-shunt (voltage-current) feedback*. The natural gain to describe it is a transimpedance, $v_"out" \/ i_"in"$.

#let head(x, y, dir) = {
  let s = 0.2cm
  let pts = if dir == "r" { ((x, y), (x - s, y - s / 2), (x - s, y + s / 2)) } else if dir == "l" { ((x, y), (x + s, y - s / 2), (x + s, y + s / 2)) } else { ((x, y), (x - s / 2, y + s), (x + s / 2, y + s)) }
  place(polygon(fill: black, ..pts))
}
#let ln(a, b) = place(line(start: a, end: b, stroke: 0.8pt))
#let blk(x, y, w, h, body) = place(dx: x, dy: y, rect(width: w, height: h, stroke: 0.8pt, align(center + horizon, body)))
#let lbl(x, y, body) = place(dx: x, dy: y, body)

#v(1.5em)

#figure(
  box(width: 13cm, height: 4.6cm, {
    // input
    lbl(0cm, 0.55cm, $i_"in"$)
    ln((0.8cm, 1cm), (2.15cm, 1cm)); head(2.15cm, 1cm, "r")
    // summing node
    place(dx: 2.15cm, dy: 0.65cm, circle(radius: 0.35cm, stroke: 0.8pt, align(center + horizon, $Sigma$)))
    lbl(1.75cm, 0.35cm, text(size: 9pt)[$+$])
    lbl(2.15cm, 1.45cm, text(size: 9pt)[$-$])
    // forward block
    ln((2.85cm, 1cm), (4cm, 1cm)); head(4cm, 1cm, "r")
    blk(4cm, 0.25cm, 5cm, 1.5cm, text(size: 9.5pt)[*Feedforward* (CE stage) \ $R_S pll r_pi -> g_m v_pi -> R_C pll R_L$])
    // output
    ln((9cm, 1cm), (11.6cm, 1cm)); head(11.6cm, 1cm, "r")
    lbl(11.8cm, 0.7cm, $v_"out"$)
    place(dx: 10.4cm, dy: 0.92cm, circle(radius: 0.08cm, fill: black))
    // feedback path
    ln((10.48cm, 1cm), (10.48cm, 3.3cm))
    ln((10.48cm, 3.3cm), (8.25cm, 3.3cm)); head(8.25cm, 3.3cm, "l")
    blk(4.75cm, 2.6cm, 3.5cm, 1.4cm, text(size: 9.5pt)[*Feedback:* $R_F$ \ $i_F = -v_"out" \/ R_F$])
    ln((4.75cm, 3.3cm), (2.5cm, 3.3cm))
    ln((2.5cm, 3.3cm), (2.5cm, 1.35cm)); head(2.5cm, 1.35cm, "u")
  }),
  caption: [Shunt-shunt feedback structure of the amplifier (capacitors shorted).],
)

#pagebreak()

== 3) 3 dB bandwidth using Miller's theorem

*Step 1: Base-to-collector gain.* $R_F$ bridges the base and collector, so we first need the gain across it. Let $R_D = R_C pll R_L$:

$ R_D = (3.3 kO times 6.2 kO) / (3.3 kO + 6.2 kO) = 2.15 kO $

KCL at the collector, with $v_b$ at the base and $v_c$ at the collector:

$ g_m v_b + v_c / R_D + (v_c - v_b) / R_F = 0 $

$ A_v = v_c / v_b = -(g_m - 1 / R_F)(R_D pll R_F) = -(47.3 "mS")(2.147 kO) = -101.6 $

*Step 2: Split $R_F$ with Miller's theorem.*

$ R_(F,"in") = R_F / (1 - A_v) = (680 kO) / 102.6 = 6.63 kO quad "(base to ground)" $

$ R_(F,"out") = R_F / (1 - 1 \/ A_v) = (680 kO) / 1.0098 = 673 kO quad "(collector to ground)" $

*Step 3: Resistance seen by each capacitor.* The only capacitors given are the coupling and bypass capacitors, so they set the lower 3 dB frequency. For each one, the other capacitors are treated as shorts.

$C_1$ sees $R_S$ in series with the base input resistance:

$ R_1 = R_S + (r_pi pll R_(F,"in")) = 3.3 kO + 2.34 kO = 5.64 kO $

$C_2$ sees $R_L$ in series with the collector output resistance:

$ R_2 = R_L + (R_C pll R_(F,"out")) = 6.2 kO + 3.28 kO = 9.48 kO $

$C_3$ sees $R_E$ in parallel with the resistance looking into the emitter:

$ R_3 = R_E pll (r_pi + R_S pll R_(F,"in")) / (beta + 1) = 4.3 kO pll (3.61 kO + 2.20 kO) / 172 = 33.6 Omega $

#block(breakable: false, width: 100%)[
*Step 4: Pole frequencies.*

#v(0.5em)
#align(center, table(
  columns: 3,
  stroke: 0.5pt,
  inset: 9pt,
  align: center + horizon,
  [*Capacitor*], [*Resistance seen*], [$f = 1 \/ (2 pi R C)$],
  [$C_1$], [$5.64 kO$], [$2.82 "Hz"$],
  [$C_2$], [$9.48 kO$], [$1.68 "Hz"$],
  [$C_3$], [$33.6 Omega$], [$474 "Hz"$],
))
]
#v(0.5em)

Using the short-circuit time constant method:

$ f_L approx f_1 + f_2 + f_3 = 2.82 + 1.68 + 474 approx bold(479 "Hz") $

The emitter bypass capacitor $C_3$ dominates because it sees a very small resistance. No transistor capacitances are given, so the passband extends from about $479 "Hz"$ up to the device-limited upper cutoff $f_H$.

*Simulation note:* LTspice gives $f_L = 323 "Hz"$ (see the LTspice check at the end). The Miller estimate is high because the short-circuit time constant method treats each capacitor separately, and the Miller split uses the midband gain, which is lower near $f_L$ where $C_3$ no longer fully bypasses $R_E$.

#pagebreak()

== 4) Open-loop transimpedance gain

To open the loop, include the loading of the feedback network on both sides:

- *Input side:* short the output ($v_"out" = 0$). $R_F$ then appears from the base to ground.
- *Output side:* short the input ($v_"in" = 0$). $R_F$ then appears from the collector to ground.

Open-loop input resistance:

$ R_"in,open" = R_S pll R_F pll r_pi = 3.3 kO pll 680 kO pll 3.61 kO = 1.72 kO $

Open-loop output resistance:

$ R_"out,open" = R_C pll R_L pll R_F = 3.3 kO pll 6.2 kO pll 680 kO = 2.15 kO $

The input current develops $v_pi = i'_"in" R_"in,open"$, and the output is $v'_"out" = -g_m v_pi R_"out,open"$. So:

$ A_(R,"open") = v'_"out" / i'_"in" = -g_m R_"in,open" R_"out,open" $

$ A_(R,"open") = -(47.3 "mS")(1.72 kO)(2.15 kO) = bold(-174.8 kO) $

== 5) Closed-loop gain

*Feedback factor.* With the input shorted, the current returned through $R_F$ is:

$ beta_F = i_F / v_"out" = -1 / R_F = -1 / (680 kO) = -1.47 mu"S" $

*Loop gain:*

$ A_(R,"open") beta_F = (-174.8 kO)(-1 / (680 kO)) = 0.257 $

*Closed-loop transimpedance:*

$ A_(R,"closed") = A_(R,"open") / (1 + A_(R,"open") beta_F) = (-174.8 kO) / (1 + 0.257) = bold(-139.1 kO) $

A direct nodal analysis of the full circuit gives $-139.05 kO$, which confirms the result.

#pagebreak()

== 6) Closed-loop input and output impedances

For shunt-shunt feedback, both shunt mixing at the input and shunt sensing at the output divide the open-loop impedance by $1 + A_(R,"open") beta_F = 1.257$.

*Input impedance:*

$ R_"in,closed" = R_"in,open" / (1 + A_(R,"open") beta_F) = (1.72 kO) / 1.257 = bold(1.37 kO) $

*Output impedance:*

$ R_"out,closed" = R_"out,open" / (1 + A_(R,"open") beta_F) = (2.15 kO) / 1.257 = bold(1.71 kO) $

*Consistency check.* Removing $R_S$ from $R_"in,closed"$ gives the impedance at node $b$:

$ R_"in,b" = (1 / R_"in,closed" - 1 / R_S)^(-1) = (1 / (1.37 kO) - 1 / (3.3 kO))^(-1) = 2.34 kO $

This matches the Miller result from part 3, $r_pi pll R_(F,"in") = 2.34 kO$.

#pagebreak()

== LTspice check

The circuit was simulated in LTspice with $beta = 171$ and $I_S = 2 "fA"$ (so that $V_(B E) approx 0.70 "V"$). A 1 A AC current source drives the input, so the output voltage in volts equals the transimpedance in ohms. A second run drives the output with the input source off to measure $R_"out,closed"$.

#v(0.5em)
#align(center, table(
  columns: 3,
  stroke: 0.5pt,
  inset: 9pt,
  align: center + horizon,
  [*Quantity*], [*Hand analysis*], [*LTspice*],
  [$I_C$], [$1.23 "mA"$], [$1.230 "mA"$],
  [$V_C$, $V_B$, $V_E$], [$10.92$, $6.02$, $5.32 "V"$], [$10.92$, $6.02$, $5.32 "V"$],
  [$A_(R,"closed")$ (20 kHz)], [$-139.1 kO$], [$-139.4 kO$ ($102.9 "dB"$, phase $-180 degree$)],
  [$R_"in,closed"$ (20 kHz)], [$1.37 kO$], [$1.365 kO$ ($62.7 "dB"$)],
  [$R_"out,closed"$ (20 kHz)], [$1.71 kO$], [$1.707 kO$ ($64.6 "dB"$)],
  [$f_L$], [$479 "Hz"$ (Miller estimate)], [$323 "Hz"$],
))
#v(0.5em)

The DC point, closed-loop gain and impedances agree within 0.3%. The small gain difference comes from LTspice using $V_T = 25.85 "mV"$ instead of $26 "mV"$.

=== Netlists

#show raw.where(block: true): set block(fill: luma(245), inset: 10pt, radius: 3pt, width: 100%)
#show raw: set text(size: 9pt)

*DC operating point* (`dc_check.cir`):

```spice
* Part 1: DC operating point
VCC vcc 0 15
I1 0 in 0
RS in 0 3.3k
C1 in b 10u
RF b c 680k
RC vcc c 3.3k
Q1 c b e QN
RE e 0 4.3k
C3 e 0 10u
C2 c out 10u
RL out 0 6.2k
.model QN NPN(BF=171 IS=2e-15)
.op
.end
```

*AC analysis* (`ac_check.cir`). Step $m = 0$ drives the input; step $m = 1$ drives the output with the input source off:

```spice
* Parts 3, 5, 6: AC response, closed-loop gain, Rin and Rout
* m=0: 1 A AC into the input. m=1: 1 A AC into the output (for Rout)
VCC vcc 0 15
I1 0 in AC {1-m}
RS in 0 3.3k
C1 in b 10u
RF b c 680k
RC vcc c 3.3k
Q1 c b e QN
RE e 0 4.3k
C3 e 0 10u
C2 c out 10u
RL out 0 6.2k
I2 0 out AC {m}
.model QN NPN(BF=171 IS=2e-15)
.step param m list 0 1
.ac dec 100 1 100k
.meas AC Amid FIND mag(V(out)) AT 20k
.meas AC Rin FIND mag(V(in)) AT 20k
.meas AC fL WHEN mag(V(out))=Amid/sqrt(2) RISE=1
.end
```

#pagebreak()

=== Plots

#figure(
  image("ltspice/gain_dB.png", width: 100%),
  caption: [Closed-loop transimpedance $V("out")$ and input impedance $V("in")$ in dB, step $m = 0$. Solid: magnitude; dotted: phase.],
)

#v(1em)

#figure(
  image("ltspice/gain_linear.png", width: 100%),
  caption: [Same as above on a linear scale. $V("out")$ settles at $139.4 kO$.],
)

#pagebreak()

#figure(
  image("ltspice/rout_dB.png", width: 100%),
  caption: [Output drive, step $m = 1$, in dB. $V("out")$ gives $R_"out,closed"$.],
)

#v(1em)

#figure(
  image("ltspice/rout_linear.png", width: 100%),
  caption: [Same as above on a linear scale. $V("out")$ settles at $1.71 kO$.],
)