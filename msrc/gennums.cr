def gennums
  numbers = [-9, -8, -7, -6, -5, -4, -3, -2, -1, -0,
              0,  1,  2,  3,  4,  5,  6,  7,  8,  9]

  new_number = numbers.sample

  new_number
end

def gennums2
  numbers = [-9, -8, -7, -6, -5, -4, -3, -2, -1, -0,
              0,  1,  2,  3,  4,  5,  6,  7,  8,  9]

  a = numbers.sample
  b = numbers.sample
  c = numbers.sample

  matrix = [
    [[a, a, a],
     [a, a, b],
     [a, a, c]],

    [[b, b, a],
     [b, b, b],
     [b, b, c]],

    [[c, c, a],
     [c, c, b],
     [c, c, c]],
  ]

  row_options = [0, 1, 2]
  col_options = [0, 1, 2]
  arr_options = [0, 1, 2]

  cur_row = row_options.sample
  cur_col = col_options.sample
  cur_arr = arr_options.sample

  current_value = matrix[cur_row][cur_col][cur_arr]

  current_value
end


print "File Name: "
file_name = gets.not_nil!.chomp

print "Interval Value: "
iv        = gets.not_nil!.chomp.to_i

File.open(file_name, "a") { |f|
  f.print "zstack\n"

  iv.times do
    f.print "#{gennums2}\n"
  end

  f.print "istack\n"
  f.print "zstack\n"
}
