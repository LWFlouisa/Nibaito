## Create three Process objects with distinct ternary comparisons.
def cbound(x, interval1, interval2, first_interval, second_interval)
  x               = x.to_i
  interval1       = interval1.to_i
  interval2       = interval2.to_i
  first_interval  = first_interval.to_i
  second_interval = second_interval.to_i

  cette_nombre = Proc(Int32, Int32, String).new { | x, interval |
    x > interval ? "#{x} has reached the upper limit in growth." : "#{x} has not reached the upper limit in growth."
  }

  maisette_nombre = Proc(Int32, Int32, String).new { | x, interval |
    x < interval ? "#{x} has reached the lower limit in growth." : "#{x} has not reached the lower limit in growth."
  }

  sinon_nombre = Proc(Int32, Int32, Int32, String).new { | x, first_interval, second_interval |
    x > first_interval && x < second_interval ? "#{x} is floating between growth intervals #{first_interval} and #{second_interval}." : "#{x} is not floating between growth intervals #{first_interval} and #{second_interval}."
  }

  puts cette_nombre.call(x,    interval1)
  puts maisette_nombre.call(x, interval2)

  ## Otherwise condition
  puts sinon_nombre.call(x, first_interval, second_interval)
end

cbound(ARGV[0], ARGV[1], ARGV[2], ARGV[3], ARGV[4])
