#import "@preview/cetz:0.3.2"
#import "@preview/cetz-plot:0.1.1"

#set page(width: auto, height: auto, margin: 1cm)


#let results = csv("../data/output.csv", row-type: array)
#let a = 0

// Extract and convert data
#let x_data = results.map(row => float(row.at(0)))
#let y_data = results.map(row => float(row.at(1)))

#let n_of_ticks = 5

#let x_max = x_data.at(x_data.len()-1)
#let x_0 = x_data.at(0)
#let x_range = x_max - x_0

#let x_tick_step = calc.round(x_range/n_of_ticks, digits: -5)

#let y_range = y_data.at(y_data.len()-1)-y_data.at(0)
#let y_tick_step = calc.round(y_range/n_of_ticks, digits: -4)
#if y_range < 0 {
  y_tick_step = calc.round(y_range/n_of_ticks, digits: -4)
} else {y_tick_step = 1e-6}

#cetz.canvas({
import cetz-plot: *
  plot.plot(
    size: (10,6), axes:("t", "h"), x-label:[Time (s)], y-label: [Specific Angular Momentum (km#super[3]s#super[-1])], x-tick-step: x_tick_step, y-tick-step: y_tick_step,
    {
      plot.add({
        for i in range(results.len()){
          ((x_data.at(i), y_data.at(i)),)
        }
      })
    }
  )
})