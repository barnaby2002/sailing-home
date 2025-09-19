#import "@preview/cetz:0.3.4"
#import "@preview/cetz-plot:0.1.1"
#import "@preview/lilaq:0.2.0" as lq

#show lq.selector(lq.legend): set table(columns: 4)

// #let element-plot = it => {
//   show: lq.set-diagram(
//     cycle: (
//       it => {set lq.style(fill: gradient.linear(..color.map.plasma).sample(10%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.plasma).sample(16.7%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.plasma).sample(23.3%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.plasma).sample(30%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.plasma).sample(36.7%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.plasma).sample(43.3%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.plasma).sample(50%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.plasma).sample(56.7%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.plasma).sample(63.3%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.plasma).sample(70%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.plasma).sample(76.7%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.plasma).sample(83.3%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.plasma).sample(90%)); it},
//     ),
//   )
//   it
// }

// Get data files
#let (t0, e0, i0, a0, p0) = lq.load-txt(read("data/GSAT0209 (GALILEO 12)_orbital_elements_boom_0.00_m.csv"))
#let (t1, e1, i1, a1, p1) = lq.load-txt(read("data/GSAT0209 (GALILEO 12)_orbital_elements_boom_10.00_m.csv"))
#let (t2, e2, i2, a2, p2) = lq.load-txt(read("data/GSAT0209 (GALILEO 12)_orbital_elements_boom_20.00_m.csv"))
#let (t3, e3, i3, a3, p3) = lq.load-txt(read("data/GSAT0209 (GALILEO 12)_orbital_elements_boom_30.00_m.csv"))
#let (t4, e4, i4, a4, p4) = lq.load-txt(read("data/GSAT0209 (GALILEO 12)_orbital_elements_boom_40.00_m.csv"))
#let (t5, e5, i5, a5, p5) = lq.load-txt(read("data/GSAT0209 (GALILEO 12)_orbital_elements_boom_50.00_m.csv"))
#let (t6, e6, i6, a6, p6) = lq.load-txt(read("data/GSAT0209 (GALILEO 12)_orbital_elements_boom_60.00_m.csv"))
#let (t7, e7, i7, a7, p7) = lq.load-txt(read("data/GSAT0209 (GALILEO 12)_orbital_elements_boom_70.00_m.csv"))
#let (t8, e8, i8, a8, p8) = lq.load-txt(read("data/GSAT0209 (GALILEO 12)_orbital_elements_boom_80.00_m.csv"))
#let (t9, e9, i9, a9, p9) = lq.load-txt(read("data/GSAT0209 (GALILEO 12)_orbital_elements_boom_90.00_m.csv"))
#let (t10, e10, i10, a10, p10)= lq.load-txt(read("data/GSAT0209 (GALILEO 12)_orbital_elements_boom_100.00_m.csv"))
#let (t11, e11, i11, a11, p11)= lq.load-txt(read("data/GSAT0209 (GALILEO 12)_orbital_elements_boom_110.00_m.csv"))
#let (t12, e12, i12, a12, p12)= lq.load-txt(read("data/GSAT0209 (GALILEO 12)_orbital_elements_boom_120.00_m.csv"))

#figure({
  // show: element-plot

  lq.diagram(
    width: 10cm,
    height: 3cm,
    xlabel: [Time (years)],
    ylabel: [Eccentricity],
    lq.plot(t0, e0, label: "0 m"),
    lq.plot(t1, e1, label: "10 m"),
    lq.plot(t2, e2, label: "20 m"),
    lq.plot(t3, e3, label: "30 m"),
    lq.plot(t4, e4, label: "40 m"),
    lq.plot(t5, e5, label: "50 m"),
    lq.plot(t6, e6, label: "60 m"),
    lq.plot(t7, e7, label: "70 m"),
    lq.plot(t8, e8, label: "80 m"),
    lq.plot(t9, e9, label: "90 m"),
    lq.plot(t10, e10, label: "100 m"),
    lq.plot(t11, e11, label: "110 m"),
    lq.plot(t12, e12, label: "120 m"),
    legend: (position: (100% + .5em, 0%)),
  )}, caption: [Eccentricity of GSAT0209 (GALILEO 12) with different boom lengths]
) <ecc>

#figure({
  // show: element-plot
  lq.diagram(
    width: 10cm,
    height: 3cm,
    xlabel: [Time (years)],
    ylabel: [Inclination (#math.degree)],
    lq.plot(t0, i0, label: "0 m"),
    lq.plot(t1, i1, label: "10 m"),
    lq.plot(t2, i2, label: "20 m"),
    lq.plot(t3, i3, label: "30 m"),
    lq.plot(t4, i4, label: "40 m"),
    lq.plot(t5, i5, label: "50 m"),
    lq.plot(t6, i6, label: "60 m"),
    lq.plot(t7, i7, label: "70 m"),
    lq.plot(t8, i8, label: "80 m"),
    lq.plot(t9, i9, label: "90 m"),
    lq.plot(t10,i10, label: "100 m"),
    lq.plot(t11,i11, label: "110 m"),
    lq.plot(t12,i12, label: "120 m"),
    legend: (position: (100% + .5em, 0%)),
  )}, caption: [Inclination of GSAT0209 (GALILEO 12) with different boom lengths]
) <inc>

#figure({
  // show: element-plot
  lq.diagram(
    width: 10cm,
    height: 3cm,
    xlabel: [Time (years)],
    ylabel: [Semi-Major Axis (km)],
    lq.plot(t0, a0, label: "0 m"),
    lq.plot(t1, a1, label: "10 m"),
    lq.plot(t2, a2, label: "20 m"),
    lq.plot(t3, a3, label: "30 m"),
    lq.plot(t4, a4, label: "40 m"),
    lq.plot(t5, a5, label: "50 m"),
    lq.plot(t6, a6, label: "60 m"),
    lq.plot(t7, a7, label: "70 m"),
    lq.plot(t8, a8, label: "80 m"),
    lq.plot(t9, a9, label: "90 m"),
    lq.plot(t10,a10, label: "100 m"),
    lq.plot(t11,a11, label: "110 m"),
    lq.plot(t12,a12, label: "120 m"),
    legend: (position: (100% + .5em, 0%)),
  )}, caption: [Semi-Major Axis of GSAT0209 (GALILEO 12) with different boom lengths]
) <sma>
#figure({
  // show: element-plot
  lq.diagram(
    width: 10cm,
    height: 3cm,
    xlabel: [Time (years)],
    ylabel: [Periapsis (km)],
    lq.plot(t0, p0, label: "0 m"),
    lq.plot(t1, p1, label: "10 m"),
    lq.plot(t2, p2, label: "20 m"),
    lq.plot(t3, p3, label: "30 m"),
    lq.plot(t4, p4, label: "40 m"),
    lq.plot(t5, p5, label: "50 m"),
    lq.plot(t6, p6, label: "60 m"),
    lq.plot(t7, p7, label: "70 m"),
    lq.plot(t8, p8, label: "80 m"),
    lq.plot(t9, p9, label: "90 m"),
    lq.plot(t10,p10,label: "100 m"),
    lq.plot(t11,p11,label: "110 m"),
    lq.plot(t12,p12,label: "120 m"),
    legend: (position: (100% + .5em, 0%)),
  )}, caption: [Periapsis of GSAT0209 (GALILEO 12) with different boom lengths]
) <per>

// Update the Starlink data plots with the same changes
#let (t0, e0, i0, a0, p0) = lq.load-txt(read("data/STARLINK-1132_orbital_elements_boom_0.00_m.csv"))
#let (t1, e1, i1, a1, p1) = lq.load-txt(read("data/STARLINK-1132_orbital_elements_boom_5.00_m.csv"))
#let (t2, e2, i2, a2, p2) = lq.load-txt(read("data/STARLINK-1132_orbital_elements_boom_10.00_m.csv"))
#let (t3, e3, i3, a3, p3) = lq.load-txt(read("data/STARLINK-1132_orbital_elements_boom_15.00_m.csv"))
#let (t4, e4, i4, a4, p4) = lq.load-txt(read("data/STARLINK-1132_orbital_elements_boom_20.00_m.csv"))
#let (t5, e5, i5, a5, p5) = lq.load-txt(read("data/STARLINK-1132_orbital_elements_boom_25.00_m.csv"))
#let (t6, e6, i6, a6, p6) = lq.load-txt(read("data/STARLINK-1132_orbital_elements_boom_30.00_m.csv"))
#let (t7, e7, i7, a7, p7) = lq.load-txt(read("data/STARLINK-1132_orbital_elements_boom_35.00_m.csv"))
#let (t8, e8, i8, a8, p8) = lq.load-txt(read("data/STARLINK-1132_orbital_elements_boom_40.00_m.csv"))

// #let element-plot = it => {
//   show: lq.set-diagram(
//     cycle: (
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(10%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(20%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(30%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(40%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(50%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(60%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(70%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(80%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(90%)); it},
//     ),
//   )
//   it
// }
 
#figure({
  // show: element-plot
  lq.diagram(
    width: 10cm,
    height: 3cm,
    xlabel: [Time (years)],
    ylabel: [Eccentricity],
    lq.plot(t0, e0, label: "0 m"),
    lq.plot(t1, e1, label: "5 m"),
    lq.plot(t2, e2, label: "10 m"),
    lq.plot(t3, e3, label: "15 m"),
    lq.plot(t4, e4, label: "20 m"),
    lq.plot(t5, e5, label: "25 m"),
    lq.plot(t6, e6, label: "30 m"),
    lq.plot(t7, e7, label: "35 m"),
    lq.plot(t8, e8, label: "40 m"),
    legend: (position: (100% + .5em, 0%)),
  )}, caption: [Eccentricity of STARLINK-1132 with different boom lengths],
) <ecc2>

#figure({
  // show: element-plot
  lq.diagram(
    width: 10cm,
    height: 3cm,
    xlabel: [Time (years)],
    ylabel: [Inclination (#math.degree)],
    lq.plot(t0, i0, label: "0 m"),
    lq.plot(t1, i1, label: "5 m"),
    lq.plot(t2, i2, label: "10 m"),
    lq.plot(t3, i3, label: "15 m"),
    lq.plot(t4, i4, label: "20 m"),
    lq.plot(t5, i5, label: "25 m"),
    lq.plot(t6, i6, label: "30 m"),
    lq.plot(t7, i7, label: "35 m"),
    lq.plot(t8, i8, label: "40 m"),
    legend: (position: (100% + .5em, 0%)),
  )}, caption: [Inclination of STARLINK-1132 with different boom lengths]
) <inc2>

#figure({
  // show: element-plot
  lq.diagram(
    width: 10cm,
    height: 3cm,
    xlabel: [Time (years)],
    ylabel: [Semi-Major Axis (km)],
    lq.plot(t0, a0, label: "0 m"),
    lq.plot(t1, a1, label: "5 m"),
    lq.plot(t2, a2, label: "10 m"),
    lq.plot(t3, a3, label: "15 m"),
    lq.plot(t4, a4, label: "20 m"),
    lq.plot(t5, a5, label: "25 m"),
    lq.plot(t6, a6, label: "30 m"),
    lq.plot(t7, a7, label: "35 m"),
    lq.plot(t8, a8, label: "40 m"),
    legend: (position: (100% + .5em, 0%)),
  )}, caption: [Semi-Major Axis of STARLINK-1132 with different boom lengths]
) <sma2>
#figure({
  // show: element-plot
  lq.diagram(
    width: 10cm,
    height: 3cm,
    xlabel: [Time (years)],
    ylabel: [Periapsis (km)],
    lq.plot(t0, p0, label: "0 m"),
    lq.plot(t1, p1, label: "5 m"),
    lq.plot(t2, p2, label: "10 m"),
    lq.plot(t3, p3, label: "15 m"),
    lq.plot(t4, p4, label: "20 m"),
    lq.plot(t5, p5, label: "25 m"),
    lq.plot(t6, p6, label: "30 m"),
    lq.plot(t7, p7, label: "35 m"),
    lq.plot(t8, p8, label: "40 m"),
    legend: (position: (100% + .5em, 0%)),
  )}, caption: [Periapsis of STARLINK-1132 with different boom lengths]
) <per2>
