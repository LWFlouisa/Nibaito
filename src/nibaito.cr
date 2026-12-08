macro define_module_group(top_module, submodule, class_name, method_name, content)
  module {{top_module}}
    module {{submodule}}
      class {{class_name}}
        def {{method_name}}
          {{content}}
        end
      end
    end
  end
end

class LegacyML
  def self.generate_bounded_probability
    assumed_percentage = "0."

    alpha = ["c", "d", "e", "f", "g", "a", "b"]
  
    a = alpha.sample
    b = alpha.sample
    c = alpha.sample
    d = alpha.sample
    e = alpha.sample
    f = alpha.sample
    g = alpha.sample
  
    "#{assumed_percentage}#{c}#{d}#{e}#{f}#{g}#{a}#{b}"
  end

  def self.convert_to_piano_to_percent(fake_percent)
    # if number is 0.eaaaaf, convert to real percent
    real_percent = fake_percent.tr ".cdefgab", ".0123456"
    real_percent = real_percent.to_f

    real_percent
  end

  def self.hyper_statistics(a1, a2, b1, b2, c1, c2)
    a = [ a1, a2 ]
    b = [ b1, b2 ]
    c = [ c1, c2 ]
  
    d = convert_to_piano_to_percent(LegacyML.generate_bounded_probability)

    matrix = [[
      [[[a[0], c[0]],
        [a[0], a[0]],
        [a[0], a[0]]],
     
       [[a[0], b[0]],
        [a[0], a[0]],
        [b[0], a[0]]],

       [[a[0], a[0]],
        [a[0], a[0]],
        [c[0], a[0]]]],

      [[[b[0], c[0]],
        [b[0], b[0]],
        [a[0], b[0]]],

       [[b[0], b[0]],
        [b[0], b[0]],
        [b[0], b[0]]],
    
       [[b[0], a[0]],
        [b[0], b[0]],
        [c[0], b[0]]]],

      [[[c[0], c[0]],
        [c[0], c[0]],
        [a[0], c[0]]],
    
       [[c[0], b[0]],
        [c[0], c[0]],
        [b[0], c[0]]],
    
       [[c[0], a[0]],
        [c[0], c[0]],
        [c[0], c[0]]]],
    ], [
      [[[a[1], c[1]],
        [a[1], a[1]],
        [a[1], a[1]]],
     
       [[a[1], b[1]],
        [a[1], a[1]],
        [b[1], a[1]]],
     
       [[a[1], a[1]],
        [a[1], a[1]],
        [c[1], a[1]]]],
     
      [[[b[1], c[1]],
        [b[1], b[1]],
        [a[1], b[1]]],
    
       [[b[1], b[1]],
        [b[1], b[1]],
        [b[1], b[1]]],
    
       [[b[1], a[1]],
        [b[1], b[1]],
        [c[1], b[1]]]],

      [[[c[1], c[1]],
        [c[1], c[1]],
        [a[1], c[1]]],
    
       [[c[1], b[1]],
        [c[1], c[1]],
        [b[1], c[1]]],
    
       [[c[1], a[1]],
        [c[1], c[1]],
        [c[1], c[1]]]],
    ]]
  
    symbols               = matrix[0]
    descriptions          = matrix[1]

    mrow = [ -1, -2, -3 ].sample #[cur_row][cur_col][cur_arr][cur_sub] # for Int32
    mcol = [ -1, -2, -3 ].sample #[cur_row][cur_col][cur_arr][cur_sub] # for Int32
    marr = [ -1, -2, -3 ].sample #[cur_row][cur_col][cur_arr][cur_sub] # for Int32
    msub =     [ -1, -2 ].sample #[cur_row][cur_col][cur_arr][cur_sub] # for Int32

    row_options = [0, 1, 2]
    col_options = [0, 1, 2]
    arr_options = [0, 1, 2]
    sub_options = [0, 1]

    cur_row = row_options[mrow]
    cur_col = col_options[mcol]
    cur_arr = arr_options[msub]
    cur_sub = sub_options[msub]
  
    current_probability = 0.33 * 0.33 * 0.33 * 0.25
    current_label       = symbols[cur_row][cur_col][cur_arr][cur_sub]
    current_description = descriptions[cur_row][cur_col][cur_arr][cur_sub]
    current_information = "'#{current_label}', '#{current_description}'"
  
    File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
    File.write("data/statistics/label/current_information.txt",            current_information)
    File.write("data/statistics/description/current_description.txt",      current_description)
    File.write("data/statistics/symbol/current_label.txt",                 current_label)
  end
end

class MatrixTypes
  macro dmatrice(name, content)
    def {{name}}
      {{content}}
    end
  end

  dmatrice self.level_three(a, b, c), [[[a, a, a], [a, a, b], [a, a, c]], [[b, b, a], [b, b, b], [b, b, c]], [[c, c, a], [c, c, b], [c, c, c]]]
  dmatrice self.level_three_negative(a, b, c), [[[[a, a], [a, a], [a, a]], [[a, a], [a, a], [a, b]], [[c, a], [b, a], [a, c]]], [[[b, b], [b, b], [b, a]], [[b, b], [b, b], [b, b]], [[c, b], [b, b], [a, c]]], [[[c, c], [c, c], [c, a]], [[c, c], [c, c], [c, b]], [[c, c], [b, c], [a, c]]]]
end

class SelectorTypes
  macro selector_set(name, content)
    def {{name}}
      {{content}}
    end
  end

  # Basic Selectors
  selector_set self.row1(a, b, c), [a, b, c].sample
  selector_set self.col1(a, b, c), [a, b, c].sample
  selector_set self.arr1(a, b, c), [a, b, c].sample
  selector_set self.lim1(a, b),       [a, b].sample

  # Basic Two
  selector_set self.row2(a, b, c, d, e, f), [a, b, c, d, e, f].sample
  selector_set self.col2(a, b, c, d, e, f), [a, b, c, d, e, f].sample
  selector_set self.arr2(a, b, c, d, e, f), [a, b, c, d, e, f].sample

  # Edge Cases
  selector_set self.row3(a, b, c, d, e, f), [a, b, c, d, e, f].sample
  selector_set self.col3(a, b, c, d, e, f), [a, b, c, d, e, f].sample
end

## Inferences are based on five followup questions.
class TreeStructure
  def self.inference(p, *args)
    q1, q2, q3, q4, q5 = args

    case p
    when -0.0003..0.1250; puts q1
    when  0.1260..0.3330; puts q2
    when  0.3331..0.5659; puts q3
    when  0.5660..0.7500; puts q4
    when  0.7501..0.9999; puts q5
    else
      " [ I'm not sure the right question to ask. ]"
    end
  end
end

class ReinforcementStructures
  def self.loss
    current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
    current_information = File.read("data/statistics/label/current_information.txt")

    if current_probability > 0.999999999999999999
      current_probability = 0.9 / current_probability
    end
  
    case current_probability
    when -0.003921569000000000..0.287225000000000000
      "Im confident it is not [ #{current_information} ] as its only #{current_probability}."
    when 0.287225000000000001..0.522225000000000000
      "Im less unconfident it is not [ #{current_information} ] as its only #{current_probability}."
    when 0.522225000000000001..0.756112500000000000
      "Im almost sure it is [ #{current_information} ] because it has #{current_probability}."
    when 0.756112500000000001..0.999999999999999999
      "Im sure it is [ #{current_information} ] after all it has #{current_probability}."

    else
      "The probability is either to low or to large, so I cant determine exactly."
    end
  
    current_probability    = current_probability * 0.95
  
    File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
    File.write("data/statistics/label/current_information.txt",       current_information)
  end

  def self.gain
    current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
    current_information = File.read("data/statistics/label/current_information.txt")

    if current_probability > 0.999999999999999999
      current_probability = 0.9 / current_probability
    end
  
    case current_probability
    when -0.003921569000000000..0.287225000000000000
      "Im confident it is not [ #{current_information} ] as its only #{current_probability}."
    when 0.287225000000000001..0.522225000000000000
      "Im less unconfident it is not [ #{current_information} ] as its only #{current_probability}."
    when 0.522225000000000001..0.756112500000000000
      "Im almost sure it is [ #{current_information} ] because it has #{current_probability}."
    when 0.756112500000000001..0.999999999999999999
      "Im sure it is [ #{current_information} ] after all it has #{current_probability}."

    else
      "The probability is either to low or to large, so I cant determine exactly."
    end
  
    current_probability    = current_probability + 0.15
  
    File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
    File.write("data/statistics/label/current_information.txt",       current_information)
  end

  def self.dynamic_guillotine_allocation
    l1_reasses = "level one reasses"
    l2_reasses = "level two reasses"
    l3_reasses = "level tre reasses"
    l4_reasses = "level fro reasses"

    reward_model = [
      [[l1_reasses, l1_reasses, l1_reasses, l1_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l2_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l3_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l4_reasses]],
   
      [[l2_reasses, l2_reasses, l2_reasses, l1_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l2_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l3_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l4_reasses]],
   
      [[l3_reasses, l3_reasses, l3_reasses, l1_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l2_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l3_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l4_reasses]],
   
      [[l4_reasses, l4_reasses, l4_reasses, l1_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l2_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l3_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l4_reasses]],
    ]

    row_options = [0, 1, 2, 3]
    col_options = [0, 1, 2, 3]
    arr_options = [0, 1, 2, 3]

    cur_row = row_options.sample
    cur_col = col_options.sample
    cur_arr = arr_options.sample

    current_reward_structure = reward_model[cur_row][cur_col][cur_arr]

    if    current_reward_structure == l1_reasses;            ReinforcementStructures.loss
    elsif current_reward_structure == l2_reasses; 2.times do ReinforcementStructures.loss end
    elsif current_reward_structure == l3_reasses; 3.times do ReinforcementStructures.loss end
    elsif current_reward_structure == l4_reasses; 4.times do ReinforcementStructures.loss end
    else
      ReinforcementStructures.loss
    end
  end

  def self.dynamic_reward_allocation
    l1_reasses = "level one reasses"
    l2_reasses = "level two reasses"
    l3_reasses = "level tre reasses"
    l4_reasses = "level fro reasses"

    reward_model = [
      [[l1_reasses, l1_reasses, l1_reasses, l1_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l2_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l3_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l4_reasses]],
   
      [[l2_reasses, l2_reasses, l2_reasses, l1_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l2_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l3_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l4_reasses]],
   
      [[l3_reasses, l3_reasses, l3_reasses, l1_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l2_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l3_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l4_reasses]],
   
      [[l4_reasses, l4_reasses, l4_reasses, l1_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l2_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l3_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l4_reasses]],
    ]

    row_options = [0, 1, 2, 3]
    col_options = [0, 1, 2, 3]
    arr_options = [0, 1, 2, 3]

    cur_row = row_options.sample
    cur_col = col_options.sample
    cur_arr = arr_options.sample

    current_reward_structure = reward_model[cur_row][cur_col][cur_arr]

    if    current_reward_structure == l1_reasses;            ReinforcementStructures.gain
    elsif current_reward_structure == l2_reasses; 2.times do ReinforcementStructures.gain end
    elsif current_reward_structure == l3_reasses; 3.times do ReinforcementStructures.gain end
    elsif current_reward_structure == l4_reasses; 4.times do ReinforcementStructures.gain end
    else
      ReinforcementStructures.gain
    end
  end

  def self.dynamic_mode_switcher
    modes = [
      [["deposit", "deposit"], ["deposit", "extract"]],
      [["extract", "deposit"], ["extract", "extract"]],
    ]
  
    row_options = [0, 1]
    col_options = [0, 1]
    arr_options = [0, 1]

    cur_row = row_options.sample
    cur_col = col_options.sample
    cur_arr = arr_options.sample

    current_mode = modes[cur_row][cur_col][cur_arr]

    if    current_mode == "deposit"; ReinforcementStructures.dynamic_reward_allocation
    elsif current_mode == "extract"; ReinforcementStructures.dynamic_guillotine_allocation
    else
      ReinforcementStructures.dynamic_guillotine_allocation
    end
  end
end

###################################################################################################
#                                         Byte Predictor                                          #
###################################################################################################
# This drastically alters the machine learning implementation so that it can be used in the       #
# bytecode interpreter.                                                                           #
###################################################################################################
def bytepre(a1, a2, b1, b2, c1, c2)
  ## Labels
  labels = MatrixTypes.level_three_negative(a1, b1, c1)

  ## Descriptions
  descriptions = MatrixTypes.level_three_negative(a2, b2, c2)

  ## Probabilities
  probabilities = MatrixTypes.level_three_negative(-0.999, -0.125, 0.999)

  nrow = SelectorTypes.row1(-1, -2, -3)
  ncol = SelectorTypes.col1(-1, -2, -3)
  narr = SelectorTypes.arr1(-1, -2, -3)

  nlim = SelectorTypes.lim1(-1, -2)

  row = [0, 1, 2]
  col = [0, 1, 2]
  arr = [0, 1, 2]

  lim = [0, 1]

  active_row = row[nrow]
  active_col = col[ncol]
  active_arr = arr[narr]
  active_lim = lim[nlim]

  current_label        = labels[active_row][active_col][active_arr][active_lim]
  current_descriptions = descriptions[active_row][active_col][active_arr][active_lim]
  current_probability  = probabilities[active_row][active_col][active_arr][active_lim]

  converted_chances    = 1 / current_probability

  current_information  = "[#{current_label}, #{current_descriptions}]"

  print "#{current_information} #{current_probability}\n"

  converted_chances    = 1 / current_probability

  File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
  File.write("data/statistics/label/current_information.txt",       current_information)

  current_information = [current_label, current_descriptions, current_probability]
end

###################################################################################################
#                                  Floor Plan Prediction Algorithm                                #
###################################################################################################
# This is a floor plan prediction algorithm that allows you to predict what tile combination are  #
# likely to happen when all possible tiles are in superposition of each other. Which can also be  #
# used in tandem with Ocabesce to imagine new tile combination that get predicted by the baysian  #
# algorithm                                                                                       #
#                                                                                                 #
# The future plan is to have probabilities from this used to create more informed followup        #
# questions and base player stat progression and regressions on the current floor plan of specifc #
# vault layout.                                                                                   #
###################################################################################################
class FloorPlanPredictions
  def self.floor_plan_prediction(*args)
    a1, a2, a3, b1, b2, b3, c1, c2, c3 = args

    a = [a1, a2, a3]
    b = [b1, b2, b3]
    c = [c1, c2, c3]

    cur_row = SelectorTypes.row1(0, 1, 2)
    cur_col = SelectorTypes.col1(0, 1, 2)
    cur_arr = SelectorTypes.arr1(0, 1, 2)
    cur_lim = SelectorTypes.lim1(0, 1)

    base_one = MatrixTypes.level_three_negative(0.125,  0.3125, 0.999)[cur_row][cur_col][cur_arr][cur_lim]

    cur_row = SelectorTypes.row1(0, 1, 2)
    cur_col = SelectorTypes.col1(0, 1, 2)
    cur_arr = SelectorTypes.arr1(0, 1, 2)
    cur_lim = SelectorTypes.lim1(0, 1)

    base_two = MatrixTypes.level_three_negative( 0.125, 0.3125, 0.999)[cur_row][cur_col][cur_arr][cur_lim]

    cur_row = SelectorTypes.row1(0, 1, 2)
    cur_col = SelectorTypes.col1(0, 1, 2)
    cur_arr = SelectorTypes.arr1(0, 1, 2)
    cur_lim = SelectorTypes.lim1(0, 1)

    base_tre = MatrixTypes.level_three_negative(0.125,  0.3125, 0.999)[cur_row][cur_col][cur_arr][cur_lim]

    matrix = [MatrixTypes.level_three_negative(a[0], b[0], c[0]),
              MatrixTypes.level_three_negative(a[1], b[1], c[1]),
              MatrixTypes.level_three_negative(a[2], b[2], c[2])]

    cur_row = SelectorTypes.row1(0, 1, 2)
    cur_col = SelectorTypes.col1(0, 1, 2)
    cur_arr = SelectorTypes.arr1(0, 1, 2)
    cur_lim = SelectorTypes.lim1(0, 1)

    current_y = matrix[0][cur_row][cur_col][cur_arr][cur_lim]

    cur_row = SelectorTypes.row1(0, 1, 2)
    cur_col = SelectorTypes.col1(0, 1, 2)
    cur_arr = SelectorTypes.arr1(0, 1, 2)
    cur_lim = SelectorTypes.lim1(0, 1)

    current_x = matrix[1][cur_row][cur_col][cur_arr][cur_lim]

    cur_row = SelectorTypes.row1(0, 1, 2)
    cur_col = SelectorTypes.col1(0, 1, 2)
    cur_arr = SelectorTypes.arr1(0, 1, 2)
    cur_lim = SelectorTypes.lim1(0, 1)

    current_z = matrix[2][cur_row][cur_col][cur_arr][cur_lim]

    ## Current Information
    current_information = "[#{current_y}][#{current_x}][#{current_z}]"

    current_probability = base_one * base_two * base_tre

    # Predict counterfactual symbol
    File.write("data/statistics/symbol/current_label.txt",                 current_symbol)

    # Predict counterfactual score
    File.write("data/statistics/probability/current_probability.txt", current_probability)

    # Assign information as counterfactual label
    File.write("data/statistics/label/current_information.txt",            current_information)

    # Create counterfactual description
    File.write("data/statistics/description/current_description.txt",      current_description)

    puts [current_symbol, current_description, current_probability]

    [current_x, current_y, current_z]
  end
end

class LesMonofides
  def self.monofido(a1, a2, a3, b1, b2, b3,
                    c1, c2, c3, d1, d2, d3,
                    e1, e2, e3, f1, f2, f3,
                    g1, g2, g3, h1, h2, h3,
                    i1, i2, i3, j1, j2, j3,
                    k1, k2, k3, l1, l2, l3,
                    m1, m2, m3, n1, n2, n3,
                    o1, o2, o3, p1, p2, p3,
                    q1, q2, q3, r1, r2, r3,
                    s1, s2, s3, t1, t2, t3)

    matrix = [[
      [[a[0], f[0], i[0], h[0], e[0]],
       [j[0], b[0], g[0], d[0], n[0]],
       [o[0], k[0], c[0], m[0], r[0]],
       [s[0], p[0], l[0], q[0], t[0]]],

      [[s[0], p[0], l[0], q[0], t[0]],
       [a[0], f[0], i[0], h[0], e[0]],
       [j[0], b[0], g[0], d[0], n[0]],
       [o[0], k[0], c[0], m[0], r[0]]],

      [[o[0], k[0], c[0], m[0], r[0]],
       [s[0], p[0], l[0], q[0], t[0]],
       [a[0], f[0], i[0], h[0], e[0]],
       [j[0], b[0], g[0], d[0], n[0]]],

      [[j[0], b[0], g[0], d[0], n[0]],
       [o[0], k[0], c[0], m[0], r[0]],
       [s[0], p[0], l[0], q[0], t[0]],
       [a[0], f[0], i[0], h[0], e[0]]],
    ], [
      [[a[1], f[1], i[1], h[1], e[1]],
       [j[1], b[1], g[1], d[1], n[1]],
       [o[1], k[1], c[1], m[1], r[1]],
       [s[1], p[1], l[1], q[1], t[1]]],

      [[s[1], p[1], l[1], q[1], t[1]],
       [a[1], f[1], i[1], h[1], e[1]],
       [j[1], b[1], g[1], d[1], n[1]],
       [o[1], k[1], c[1], m[1], r[1]]],

      [[o[1], k[1], c[1], m[1], r[1]],
       [s[1], p[1], l[1], q[1], t[1]],
       [a[1], f[1], i[1], h[1], e[1]],
       [j[1], b[1], g[1], d[1], n[1]]],

      [[j[1], b[1], g[1], d[1], n[1]],
       [o[1], k[1], c[1], m[1], r[1]],
       [s[1], p[1], l[1], q[1], t[1]],
       [a[1], f[1], i[1], h[1], e[1]]],
    ], [
      [[a[2], f[2], i[2], h[2], e[2]],
       [j[2], b[2], g[2], d[2], n[2]],
       [o[2], k[2], c[2], m[2], r[2]],
       [s[2], p[2], l[2], q[2], t[2]]],

      [[s[2], p[2], l[2], q[2], t[2]],
       [a[2], f[2], i[2], h[2], e[2]],
       [j[2], b[2], g[2], d[2], n[2]],
       [o[2], k[2], c[2], m[2], r[2]]],

      [[o[2], k[2], c[2], m[2], r[2]],
       [s[2], p[2], l[2], q[2], t[2]],
       [a[2], f[2], i[2], h[2], e[2]],
       [j[2], b[2], g[2], d[2], n[2]]],

      [[j[2], b[2], g[2], d[2], n[2]],
       [o[2], k[2], c[2], m[2], r[2]],
       [s[2], p[2], l[2], q[2], t[2]],
       [a[2], f[2], i[2], h[2], e[2]]],
    ]]

    probabilities = [[
      [[0.05, 0.05, 0.05, 0.05, 0.05],
       [0.05, 0.05, 0.05, 0.05, 0.05],
       [0.05, 0.05, 0.05, 0.05, 0.05],
       [0.05, 0.05, 0.05, 0.05, 0.05]],

      [[0.05, 0.05, 0.05, 0.05, 0.05],
       [0.05, 0.05, 0.05, 0.05, 0.05],
       [0.05, 0.05, 0.05, 0.05, 0.05],
       [0.05, 0.05, 0.05, 0.05, 0.05]],

      [[0.05, 0.05, 0.05, 0.05, 0.05],
       [0.05, 0.05, 0.05, 0.05, 0.05],
       [0.05, 0.05, 0.05, 0.05, 0.05],
       [0.05, 0.05, 0.05, 0.05, 0.05]],

      [[0.05, 0.05, 0.05, 0.05, 0.05],
       [0.05, 0.05, 0.05, 0.05, 0.05],
       [0.05, 0.05, 0.05, 0.05, 0.05],
       [0.05, 0.05, 0.05, 0.05, 0.05]],
    ]]

    symbols           = matrix[0]
    established_canon = matrix[1]
    counterfactuals   = matrix[2]

    intervals = [-0.8991, -0.8982, -0.79865, -0.6991,
                    -0.5, -0.3750,  -0.1250,  0.1250,
                  0.3750,     0.5,   0.6991, 0.79865,
                  0.8982,  0.8991,  0.89955,  0.9000]

    row_options = [0, 1, 2, 3]
    col_options = [0, 1, 2, 3]
    arr_options = [0, 1, 2, 3, 4]

    cur_row = row_options.sample
    cur_col = col_options.sample
    cur_arr = arr_options.sample

    current_interval = intervals.sample

    current_symbol         = symbols[cur_row][cur_col][cur_arr]
    current_canon          = established_canon[cur_row][cur_col][cur_arr]
    current_counterfactual = counterfactuals[cur_row][cur_col][cur_arr]
    current_probability    = probabilities[cur_row][cur_col][cur_arr] * current_interval
  end

  def self.monofido_liminal(a1, a2, a3, b1, b2, b3,
                            c1, c2, c3, d1, d2, d3,
                            e1, e2, e3, f1, f2, f3,
                            g1, g2, g3, h1, h2, h3,
                            i1, i2, i3, j1, j2, j3,
                            k1, k2, k3, l1, l2, l3,
                            m1, m2, m3, n1, n2, n3,
                            o1, o2, o3, p1, p2, p3,
                            q1, q2, q3, r1, r2, r3,
                            s1, s2, s3, t1, t2, t3)

    matrix = [[
      [[[t[0], a[0]], [q[0], f[0]], [l[0], i[0]], [p[0], h[0]], [s[0], e[0]]],
       [[r[0], j[0]], [m[0], b[0]], [c[0], g[0]], [k[0], d[0]], [o[0], n[0]]],
       [[o[0], o[0]], [b[0], k[0]], [g[0], c[0]], [d[0], m[0]], [n[0], r[0]]],
       [[e[0], s[0]], [h[0], p[0]], [i[0], l[0]], [f[0], q[0]], [a[0], t[0]]]],

      [[[e[0], s[0]], [h[0], p[0]], [i[0], l[0]], [f[0], q[0]], [a[0], t[0]]],
       [[t[0], a[0]], [q[0], f[0]], [l[0], i[0]], [p[0], h[0]], [s[0], e[0]]],
       [[r[0], j[0]], [m[0], b[0]], [c[0], g[0]], [k[0], d[0]], [o[0], n[0]]],
       [[o[0], o[0]], [b[0], k[0]], [g[0], c[0]], [d[0], m[0]], [n[0], r[0]]]],

      [[[o[0], o[0]], [b[0], k[0]], [g[0], c[0]], [d[0], m[0]], [n[0], r[0]]],
       [[e[0], s[0]], [h[0], p[0]], [i[0], l[0]], [f[0], q[0]], [a[0], t[0]]],
       [[t[0], a[0]], [q[0], f[0]], [l[0], i[0]], [p[0], h[0]], [s[0], e[0]]],
       [[r[0], j[0]], [m[0], b[0]], [c[0], g[0]], [k[0], d[0]], [o[0], n[0]]]],

      [[[r[0], j[0]], [m[0], b[0]], [c[0], g[0]], [k[0], d[0]], [o[0], n[0]]],
       [[o[0], o[0]], [b[0], k[0]], [g[0], c[0]], [d[0], m[0]], [n[0], r[0]]],
       [[e[0], s[0]], [h[0], p[0]], [i[0], l[0]], [f[0], q[0]], [a[0], t[0]]],
       [[t[0], a[0]], [q[0], f[0]], [l[0], i[0]], [p[0], h[0]], [s[0], e[0]]]],
    ], [
      [[[t[1], a[1]], [q[1], f[1]], [l[1], i[1]], [p[1], h[1]], [s[1], e[1]]],
       [[r[1], j[1]], [m[1], b[1]], [c[1], g[1]], [k[1], d[1]], [o[1], n[1]]],
       [[o[1], o[1]], [b[1], k[1]], [g[1], c[1]], [d[1], m[1]], [n[1], r[1]]],
       [[e[1], s[1]], [h[1], p[1]], [i[1], l[1]], [f[1], q[1]], [a[1], t[1]]]],

      [[[e[1], s[1]], [h[1], p[1]], [i[1], l[1]], [f[1], q[1]], [a[1], t[1]]],
       [[t[1], a[1]], [q[1], f[1]], [l[1], i[1]], [p[1], h[1]], [s[1], e[1]]],
       [[r[1], j[1]], [m[1], b[1]], [c[1], g[1]], [k[1], d[1]], [o[1], n[1]]],
       [[o[1], o[1]], [b[1], k[1]], [g[1], c[1]], [d[1], m[1]], [n[1], r[1]]]],

      [[[o[1], o[1]], [b[1], k[1]], [g[1], c[1]], [d[1], m[1]], [n[1], r[1]]],
       [[e[1], s[1]], [h[1], p[1]], [i[1], l[1]], [f[1], q[1]], [a[1], t[1]]],
       [[t[1], a[1]], [q[1], f[1]], [l[1], i[1]], [p[1], h[1]], [s[1], e[1]]],
       [[r[1], j[1]], [m[1], b[1]], [c[1], g[1]], [k[1], d[1]], [o[1], n[1]]]],

      [[[r[1], j[1]], [m[1], b[1]], [c[1], g[1]], [k[1], d[1]], [o[1], n[1]]],
       [[o[1], o[1]], [b[1], k[1]], [g[1], c[1]], [d[1], m[1]], [n[1], r[1]]],
       [[e[1], s[1]], [h[1], p[1]], [i[1], l[1]], [f[1], q[1]], [a[1], t[1]]],
       [[t[1], a[1]], [q[1], f[1]], [l[1], i[1]], [p[1], h[1]], [s[1], e[1]]]],
    ], [
      [[[t[2], a[2]], [q[2], f[2]], [l[2], i[2]], [p[2], h[2]], [s[2], e[2]]],
       [[r[2], j[2]], [m[2], b[2]], [c[2], g[2]], [k[2], d[2]], [o[2], n[2]]],
       [[o[2], o[2]], [b[2], k[2]], [g[2], c[2]], [d[2], m[2]], [n[2], r[2]]],
       [[e[2], s[2]], [h[2], p[2]], [i[2], l[2]], [f[2], q[2]], [a[2], t[2]]]],

      [[[e[2], s[2]], [h[2], p[2]], [i[2], l[2]], [f[2], q[2]], [a[2], t[2]]],
       [[t[2], a[2]], [q[2], f[2]], [l[2], i[2]], [p[2], h[2]], [s[2], e[2]]],
       [[r[2], j[2]], [m[2], b[2]], [c[2], g[2]], [k[2], d[2]], [o[2], n[2]]],
       [[o[2], o[2]], [b[2], k[2]], [g[2], c[2]], [d[2], m[2]], [n[2], r[2]]]],

      [[[o[2], o[2]], [b[2], k[2]], [g[2], c[2]], [d[2], m[2]], [n[2], r[2]]],
       [[e[2], s[2]], [h[2], p[2]], [i[2], l[2]], [f[2], q[2]], [a[2], t[2]]],
       [[t[2], a[2]], [q[2], f[2]], [l[2], i[2]], [p[2], h[2]], [s[2], e[2]]],
       [[r[2], j[2]], [m[2], b[2]], [c[2], g[2]], [k[2], d[2]], [o[2], n[2]]]],

      [[[r[2], j[2]], [m[2], b[2]], [c[2], g[2]], [k[2], d[2]], [o[2], n[2]]],
       [[o[2], o[2]], [b[2], k[2]], [g[2], c[2]], [d[2], m[2]], [n[2], r[2]]],
       [[e[2], s[2]], [h[2], p[2]], [i[2], l[2]], [f[2], q[2]], [a[2], t[2]]],
       [[t[2], a[2]], [q[2], f[2]], [l[2], i[2]], [p[2], h[2]], [s[2], e[2]]]],
    ]]

    probabilities = [[
      [[[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]],

      [[[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]],

      [[[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]],

      [[[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]],
    ]]

    intervals = [-0.8991, -0.8982, -0.79865, -0.6991,
                    -0.5, -0.3750,  -0.1250,  0.1250,
                  0.3750,     0.5,   0.6991, 0.79865,
                  0.8982,  0.8991,  0.89955,  0.9000]

    symbols           = matrix[0]
    established_canon = matrix[1]
    counterfactuals   = matrix[2]

    row_options = [0, 1, 2, 3]
    col_options = [0, 1, 2, 3]
    arr_options = [0, 1, 2, 3, 4]
    lim_options = [0, 1]

    cur_row = row_options.sample
    cur_col = col_options.sample
    cur_arr = arr_options.sample
    cur_lim = lim_options.sample

    current_interval = intervals.sample

    current_symbol         = symbols[cur_row][cur_col][cur_arr][cur_lim]
    current_canon          = established_canon[cur_row][cur_col][cur_arr][cur_lim]
    current_counterfactual = counterfactuals[cur_row][cur_col][cur_arr][cur_lim]
    current_probability    = probabilities[cur_row][cur_col][cur_arr][cur_lim] * current_interval
  end
end

class LegacyDSL
  macro define_method(name, content)
    def {{name}}
      {{content}}
    end
  end

  define_method self.enc(input), print input
  define_method self.enclg(input), puts input

  ## Negation Logic
  define_method self.ne(first_noun, second_noun), LegacyDSL.enc("Ne #{first_noun} ou #{second_noun}, ")
  define_method self.mais(third_noun), LegacyDSL.enclg("mais c'est #{third_noun}.")

  ## Contrastif
  define_method      self.cette(noun, color), LegacyDSL.enc("Cette #{noun} est #{color}. ")
  define_method   self.maisette(noun, color), LegacyDSL.enc("Maisette #{noun} est #{color}. ")
  define_method self.sinon(noun, c1, c2, c3), LegacyDSL.enclg("Sinon cette #{noun} n'est #{c1} ou #{c2}, mais c'est #{c3}.")

  ## Basic Grammar
  define_method self.osv(o, s, v), "(osv #{o} #{s} #{v})"
  define_method self.sov(s, o, v), "(sov #{s} #{o} #{v})"
  define_method self.vos(v, o, s), "(vos #{v} #{o} #{s})"

  ## Uncertain Use
  define_method self.vso(v, o, s), "(vso #{v} #{s} #{o})"

  ## Lists
  define_method self.liste(*indices), indices

  ## Specialized Types
  define_method self.pgramo(o, s, v), "(obf #{o}, #{s}, #{v})"
  define_method self.ntupeo(o, s, v), "(obf #{o}, #{s}, #{v})"
  define_method self.pgrams(s, o, v), "(suf #{s}, #{o}, #{v})"
  define_method self.ntupes(s, o, v), "(suf #{s}, #{o}, #{v})"
  define_method self.pgramv(v, o, s), "(vof #{v}, #{o}, #{s})"
  define_method self.ntupev(v, o, s), "(vof #{v}, #{o}, #{s})"

  ## Matrice
  define_method self.matrice(a, b, c), [[[a, a, a], [a, a, b], [a, a, c]], [[b, b, a], [b, b, b], [b, b, c]], [[c, c, a], [c, c, b], [c, c, c]]]
  
  ### Selectors
  define_method self.row(a, b, c), [a, b, c].sample
  define_method self.col(a, b, c), [a, b, c].sample
  define_method self.arr(a, b, c), [a, b, c].sample

  ## Liminal Selector
  define_method self.lim(a, b), [a, b].sample

  ## Basic Math
  define_method self.add(fn, sn), LegacyDSL.enclg(fn + sn)
  define_method self.sub(fn, sn), LegacyDSL.enclg(fn - sn)
  define_method self.div(fn, sn), LegacyDSL.enclg(fn / sn)
  define_method self.mul(fn, sn), LegacyDSL.enclg(fn * sn)
  define_method self.mod(fn, sn), LegacyDSL.enclg(fn % sn)

  ## Complex Math
  define_method self.expo(fn, sn), LegacyDSL.enclg(fn ** sn)
  define_method self.gcb(bit_size), LegacyDSL.enclg(bit_size)
  define_method self.gcc(bit_size, channel_count), LegacyDSL.enclg((bit_size ** 2) * channel_count)

  ### Convert probability to odds
  define_method self.cvo(probability, from_one), LegacyDSL.enclg(LegacyDSL.div(from_one, probability))

  ## Player Mechanics
  define_method self.plure(player, enemy_name), LegacyDSL.enclg("#{player} has lured #{enemy_name} in their direction.")
  define_method self.pstun(player, enemy_name), LegacyDSL.enclg("#{player} has stunned #{enemy_name} temporarily.")
  define_method self.ptrap(player, enemy_name, location), LegacyDSL.enclg("#{player} has trapped #{enemy_name} in #{location}.")

  ## Gribatomaton Mechanics
  define_method self.plure(gribatoma, enemy_name), LegacyDSL.enclg("#{gribatoma} has lured #{enemy_name} in their direction.")
  define_method self.pstun(gribatoma, enemy_name), LegacyDSL.enclg("#{gribatoma} has stunned #{enemy_name} temporarily.")
  define_method self.ptrap(gribatoma, enemy_name, location), LegacyDSL.enclg("#{gribatoma} has trapped #{enemy_name} in #{location}.")

  ## Enemy Mechanics
  define_method self.plure(enemy_name, player), LegacyDSL.enclg("#{enemy_name} has lured #{player} in their direction.")
  define_method self.pstun(enemy_name, player), LegacyDSL.enclg("#{enemy_name} has stunned #{player} temporarily.")
  define_method self.ptrap(enemy_name, player, location), LegacyDSL.enclg("#{enemy_name} has trapped #{player} in #{location}.")

  ## Phoneme Color
  define_method self.phoneme_color(r, g, b), "\e[38;2;#{r};#{g};#{b}"
  define_method self.mpxg(string, color),         "#{color}#{string}"

  ## Number Color
  define_method self.num_color(r, g, b), "\e[38;2;#{r};#{g};#{b}"
  define_method self.mpxn(string, color),     "#{color}#{string}"

  # Create affichage tete haute
  def self.cath(symbol, description, offset)
    probabilities = [
      [[0.125, 0.125, 0.125],
       [0.125, 0.125, 0.375],
       [0.125, 0.125, 0.600]],

      [[0.375, 0.375, 0.125],
       [0.375, 0.375, 0.375],
       [0.375, 0.375, 0.600]],

      [[0.600, 0.600, 0.125],
       [0.600, 0.600, 0.375],
       [0.600, 0.600, 0.600]],
    ]

    row_options = [0, 1, 2]
    col_options = [0, 1, 2]
    arr_options = [0, 1, 2]

    cur_row = row_options.sample
    cur_col = col_options.sample
    cur_arr = arr_options.sample

    current_probability = probabilities[cur_row][cur_col][cur_arr] * offset

    current_information = [symbol, description, current_probability]

    print current_information[0]
    print " "
    print current_information[1]
    print " "
    print current_information[2]
    puts
  end
end

######################################################################################
#                                Extension Features                                  #
######################################################################################
module NibaitoExtensions
  class LinguaFranca
    ################################################################################################
    #                                     Standard Functions                                       #
    ################################################################################################
    def self.parle(phrase)
      sleep 2.seconds
  
      puts phrase
    end

    def self.bokette(phrase)
      sleep 2.seconds
  
      puts phrase
    end

    def self.cette(x, y)
      if x == ""
        puts "X is not provided."
    
        abort
      end
  
      if y == ""
        puts "X is not provided."

        abort
      end

      print "Cette #{x} es #{y}. "
    end

    def self.bokecette(x, y)
      if x == ""
        puts "X is not provided."
    
        abort
      end
  
      if y == ""
        puts "X is not provided."
    
        abort
      end

      sleep 2.seconds

      print "Cette #{x} es #{y}. "
    end

    def self.maisette(x, y)
      if x == ""
        puts "X is not provided."
    
        abort
      end
  
      if y == ""
        puts "X is not provided."

        abort
      end

      puts "Mais cette #{x} es ne #{y}."
    end

    def self.bokemaisette(x, y)
      if x == ""
        puts "X is not provided."
    
        abort
      end
  
      if y == ""
        puts "X is not provided."
    
        abort
      end

      sleep 2.seconds

      puts "Mais cette #{x} es ne #{y}."
    end

    def self.sinon(x, y, z)
      if x == ""
        puts "X is not provided."
    
        abort
      end
  
      if y == ""
        puts "X is not provided."
    
        abort
      end

      if z == ""
        puts "X is not provided."
    
        abort
      end

      puts "Sinon #{x} es ne #{y} ou #{z}."
    end

    def self.bokesinon(x, y, z)
      if x == ""
        puts "X is not provided."
    
        abort
      end
  
      if y == ""
        puts "X is not provided."
    
        abort
      end

      if z == ""
        puts "X is not provided."
    
        abort
      end

      sleep 2.seconds

      puts "Sinon #{x} es ne #{y} ou #{z}."
    end

    ################################################################################################
    #                                        File In / Out                                         #
    ################################################################################################
    def self.ouvert(a, b, c, d, e, g)
      File.open(a, "a") { |f|
        f.puts b
      }

      File.open(c, "a") { |f|
        f.puts d
      }

      File.open(e, "a") { |f|
        f.puts g
      }
    end
    
    # Moves the old file to an isolated directory. A is the old file name, B is the new directory.
    # C is equal to the old file name, D is the placehodler txt.
    def self.wabisab(a, b, c)
      wabisab("hello.txt", "hello", "hello.txt", "placeholder text")

      old_file = File.read(a)
      
      new_file = "#{old_file}"
      
      system("rm #{a}; mkdir #{b}")
      
      File.open("#{b}/#{a}", "w") { |f|
        f.puts new_file
      }
      
      File.open("#{c}", "w") { |f|
        f.puts d
      }
    end

    # The most extreme for of file destruction distinction from Wabisabi. Only use when files are actively dangerous.
    def self.yokai(a)
      system("shred #{a}; bzip2 #{a}; shred --force #{a}.bz2; trash #{a}.bz2")
    end
  end

  class AnalytiqueDSL
    def self.evaluate_malicious_users(e, f, g, h)
      user_percents = [[ e, f, g ], [ :version0p1p0, :version0p1p1, :version_all ]]

      github_clones = h

      human_users = [user_percents[0][0], user_percents[1][1]]
      bot_users   = [user_percents[0][1], user_percents[1][0]]
      malicious   = [user_percents[0][2], user_percents[1][2]]

      a = human_users
      b = bot_users
      c = malicious

      malicious_humans = [human_users[0] * malicious[0], human_users[1]]
      malicious_bots   = [bot_users[0]   * malicious[0], bot_users[1]]
  
      d = malicious_humans
      e = malicious_bots

      puts "[ #{malicious_humans[0]}, #{malicious_humans[1]} ] About #{malicious_humans[0] * 10} of malicious users are humans."
      puts "[ #{malicious_bots[0]}, #{malicious_bots[1]} ] About #{malicious_bots[0] * 10} of malicious users are bots."

      # [ 0.09889181074248685, version0p1p1 ] Nine percent of malicious users are humans
      # [ 0.06846356125751316, version0p1p0 ] Seven percent of malicious users are bots.

      # Result: 0.777777778 of users are malicious bots.

      user_types = [[
        [[a[0], a[0]], [a[0], b[0]], [a[0], c[0]], [a[0], d[0]], [a[0], e[0]]],
        [[b[0], a[0]], [b[0], b[0]], [b[0], c[0]], [b[0], d[0]], [b[0], e[0]]],
        [[c[0], a[0]], [c[0], b[0]], [c[0], c[0]], [c[0], d[0]], [c[0], e[0]]],
        [[d[0], a[0]], [d[0], b[0]], [d[0], c[0]], [d[0], d[0]], [d[0], e[0]]],
        [[e[0], a[0]], [e[0], b[0]], [e[0], c[0]], [e[0], d[0]], [e[0], e[0]]],
      ], [
        [[a[1], a[1]], [a[1], b[1]], [a[1], c[1]], [a[1], d[1]], [a[1], e[1]]],
        [[b[1], a[1]], [b[1], b[1]], [b[1], c[1]], [b[1], d[1]], [b[1], e[1]]],
        [[c[1], a[1]], [c[1], b[1]], [c[1], c[1]], [c[1], d[1]], [c[1], e[1]]],
        [[d[1], a[1]], [d[1], b[1]], [d[1], c[1]], [d[1], d[1]], [d[1], e[1]]],
        [[e[1], a[1]], [e[1], b[1]], [e[1], c[1]], [e[1], d[1]], [e[1], e[1]]],
      ]]

      ## Snatch the a random current version and probability
      #versions = user_types[1]
      #probabilities = user_types

      row_options = [0, 1, 2, 3, 4]
      col_options = [0, 1, 2, 3, 4]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_version     = user_types[1][cur_row][cur_col][cur_arr]
      current_probability = user_types[0][cur_row][cur_col][cur_arr]

      puts "[ #{current_version}, #{current_probability} ]"

      malicious_github_humans = [malicious_humans[0] / github_clones, user_percents[1][1]]
      malicious_github_bots   = [malicious_bots[0] / github_clones,   user_percents[1][0]]

      print "[ #{malicious_github_humans[0]}, #{malicious_github_humans[1]} ] About #{malicious_github_humans[0]} malicious github users are humans."; puts " "
      print "[ #{malicious_github_bots[0]}, #{malicious_github_bots[1]} ] About #{malicious_github_bots[0]} malicious github users are bots."; puts " "
    end

    def self.evaluate_github_visitors(a, b, c)
      get_revealed_traffic    = a / b.to_f
      get_cloaked_traffic     = 1 - get_revealed_traffic.to_f
  
      get_revealed_percentage = c

      get_revealed_malicious_ratio = get_revealed_traffic * get_revealed_percentage
      get_cloaked_malicious_ratio  = get_cloaked_traffic * get_revealed_percentage
    
      visitor_traffic = [[:cloaked_traffic, :revealed_traffic, :percentrage_revealed_malicious], [get_revealed_traffic, get_cloaked_traffic, get_revealed_percentage]]
  
      cloaked_probability  = [ visitor_traffic[0][0], visitor_traffic[1][0] ]
      revealed_probability = [ visitor_traffic[0][0], visitor_traffic[1][0] ]
  
      cloaked_malicious_users  = "The amount of cloaked malicious users are #{get_cloaked_malicious_ratio}."
      revealed_malicious_users = "The amount of revealed malicious users are #{get_revealed_malicious_ratio}."
  
      puts cloaked_malicious_users
      puts revealed_malicious_users
    end

    def self.evaluate_yt_stats(a, b, c, d, e, f, specified_percent)
      user_channels = [[:main_channel, :secondary_channel, :tertiary_channel], [a, c, e]]
  
      subscriber_count = [b, d, f]
  
      mc_human_users     = [user_channels[0][0], subscriber_count[0]]
      sc_human_users     = [user_channels[0][1], subscriber_count[1]]
      tc_human_users     = [user_channels[0][2], subscriber_count[2]]
 
      husers_mc = 1 - ( 1 / ( 166 * 0.55 ) )
      husers_sc = 1 - ( 1 / ( 87 * 0.55 ) )
      husers_tc = 1 - ( 1 / ( 17 * 0.55 ) )
  
      hbot_mc = 1 - husers_mc
      hbot_sc = 1 - husers_sc
      hbot_tc = 1 - husers_tc
 
      hmal_mc = hbot_mc * hbot_mc
      hmal_sc = hbot_sc * hbot_sc
      hmal_tc = hbot_tc * hbot_tc
  
      malicious_users_mc = 0.9 * ( specified_percent*mc_human_users[1] )
      malicious_users_sc = 0.9 * ( specified_percent*sc_human_users[1] )
      malicious_users_tc = 0.9 * ( specified_percent*tc_human_users[1] )
  
      puts "[ #{mc_human_users[0]} #{husers_mc}, #{hbot_mc} #{hmal_mc} ] The amount of malicious users is #{malicious_users_mc}"
      puts "[ #{sc_human_users[0]} #{husers_sc}, #{hbot_sc} #{hmal_sc} ] The amount of malicious users is #{malicious_users_sc}"
      puts "[ #{tc_human_users[0]} #{husers_tc}, #{hbot_tc} #{hmal_tc} ] The amount of malicious users is #{malicious_users_tc}"
    end

    def self.difference_in_traffic(a, b)
      differential_percent = a.to_f / b.to_f
  
      puts "The difference between Rubygems #{a} and Youtube #{b} is #{differential_percent} percent."
    end
  end
end

######################################################################################
#                                     Basic DSL                                      #
######################################################################################
# These are the basic tools for the general purpose aspects of the scripting system, #
# that don't cover more complex use cases. For now these are grouped into a module   #
# group for ease of organization.                                                    #
######################################################################################
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.encrire(input), print input
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.encrireln(input), puts input

define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.ne2(first_noun, second_noun), print "Ne #{first_noun} ou #{second_noun}, "
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.mais2(first_noun, second_noun), puts "mais c'est #{third_noun}."

define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.cette2(noun, color), SuccessorDSL.enc("Cette #{noun} est #{color}. ")
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.maisette2(noun, color), SuccessorDSL.enc("Maisette #{noun} est #{color}. ")
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.sinon2(noun, c1, c2, c3), SuccessorDSL.enclg("Sinon cette #{noun} n'est #{c1} ou #{c2}, mais c'est #{c3}.")

define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.osv2(o, s, v), "(osv #{o} #{s} #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.sov2(s, o, v), "(sov #{s} #{o} #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.vos2(v, o, s), "(vos #{v} #{o} #{s})"

## Uncertain Use
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.vso2(v, o, s), "(vso #{v} #{s} #{o})"

## Lists
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.liste2(*indices), indices

## Specialized Types
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.pgramo2(o, s, v), "(obf #{o}, #{s}, #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.ntupeo2(o, s, v), "(obf #{o}, #{s}, #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.pgrams2(s, o, v), "(suf #{s}, #{o}, #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.ntupes2(s, o, v), "(suf #{s}, #{o}, #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.pgramv2(v, o, s), "(vof #{v}, #{o}, #{s})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.ntupev2(v, o, s), "(vof #{v}, #{o}, #{s})"

## Matrice
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.matrice2(a, b, c), [[[a, a, a], [a, a, b], [a, a, c]], [[b, b, a], [b, b, b], [b, b, c]], [[c, c, a], [c, c, b], [c, c, c]]]

### Selectors
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.row1_2(a, b, c), [a, b, c].sample
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.col1_2(a, b, c), [a, b, c].sample
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.arr1_2(a, b, c), [a, b, c].sample

## Color Science
#   p1 p2 p3 p4 p5 p6 p7
# r r1 r2 r3 r4 r5 r6 r7
# g g1 g2 g3 g4 g5 g6 g7
# b b1 b2 b3 b4 b5 b6 b7

# define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.color_science(), [[a1, b1, c1, d1, e1, f1, g1, h1, i1], [a2, b2, c2, d2, e2, f2, g2, h2, i2], [a3, b3, c3, d3, e3, f3, g3, h3, i3]]

## Color Selectors
# define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.color_row(a, b, c), [a, b, c].sample
# define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.color_col(a, b, c, d, e, fu, g, h, i), [a, b, c, d, e, fu, g, h, i].sample

## Liminal Selector
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.lim1_2(a, b), [a, b].sample

## Basic Math
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.add1_2(fn, sn), SuccessorDSL.enclg(fn + sn)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.sub1_2(fn, sn), SuccessorDSL.enclg(fn - sn)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.div1_2(fn, sn), SuccessorDSL.enclg(fn / sn)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.mul1_2(fn, sn), SuccessorDSL.enclg(fn * sn)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.mod1_2(fn, sn), SuccessorDSL.enclg(fn % sn)

## Complex Math
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.expo2(fn, sn), SuccessorDSL.enclg(fn ** sn)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.gcb2(bit_size), SuccessorDSL.enclg(bit_size)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.gcc2(bit_size, channel_count), SuccessorDSL.enclg((bit_size ** 2) * channel_count)

### Convert probability to odds
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.cvo1(probability, from_one), SuccessorDSL.enclg(SuccessorDSL.div(from_one, probability))

################################################################################################
#                            French Terms And Idioms That Might Change                         #
################################################################################################
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.flaner(a, b), puts "Vous flaner pour #{a} a #{b}."
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.buisaut(a, b), puts "Vous buisaut de #{a} a #{b}."

## To hold onto a rock ledge.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.entreintiwadano(a, b), puts "Vous entraintiwadano de #{a} a #{b}."
    
## Break into a portion of the estate of the Atana's at a specific location.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.entreintatana(a, b), puts "Vous entraint de #{a} a #{b}."

## Transfer blood from monster to maid.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.morsurenekku(a, b), puts "Vous manger ana nekku #{a}, souhaitez-vous transferer a #{b}?"
    
## Merci kill a specific dying monster.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.coup_de_grace(a), puts "Vous coupe un coupe de grace sur #{a}."

## Disarm trap at desired location.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.busokaijoplege(a, b), puts "Vous busokaiplege un plege #{a} #{b}."

## Exit current menu and switch to desired menu.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.viola(a), puts "Viola cette menu #{a}, ouvert #{b}."

## Play example scenes ahead of time to know what wrong paths are without risking MC's life.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.appel_du_vide(a, b), puts "En cette vide, vous mort en #{a}, par #{b}."

######################################################################################
#                            Empilation Command Structure                            #
######################################################################################
class EmpilationCommandStructure
  def self.gennums
    numbers = [-9, -8, -7, -6, -5, -4, -3, -2, -1, -0,
                0,  1,  2,  3,  4,  5,  6,  7,  8,  9]

    new_number = numbers.sample

    new_number
  end

  def self.gennums2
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

  def self.gnu1(file_name, iv)
    iv = iv.to_i

    File.open(file_name, "a") { |f|
      f.print "iccran\n"

      iv.times do
        f.puts gennums
      end

      f.print "ienclg\n"
      f.print "iccran\n"
    }
  end

  def self.gnu2(file_name, iv)
    iv = iv.to_i

    File.open(file_name, "a") { |f|
      f.print "iccran\n"

      iv.times do
        f.puts gennums2
      end

      f.print "ienclg\n"
      f.print "iccran\n"
    }
  end

  def self.ahuzacos(input, file_name)
    multibytes = input.split(" ")
    size_limit = multibytes.size
    index      = 0

    File.open("scripts/#{file_name}", "w") { |f|
      f.print "sccran\n"

      size_limit.times do
        f.puts multibytes[index]

        index = index + 1
      end

      f.print "senclg\n"
      f.print "sccran\n"
    }
  end
end

def nibaito_script
  file_name = ARGV[0].to_s

  script      = File.read_lines("#{file_name}")
  total_lines = script.size.to_i
  index = 0

  total_lines.times do
    current_line = script[index].chomp

    nibaito(current_line)

    index = index + 1
  end
end

def nibaito_repl
  system("clear")

  puts "Welcome to Nibaito, compiled on Linux."

  loop do
    print " >>> "; line = gets.not_nil!.chomp

    nibaito(line)
  end
end

def nibaito(statement)
  ## Nibaito
  if    statement ==  "ba"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "be"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "bi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "bo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "bu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "co"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "cu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "da"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "de"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "di"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "do"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "du"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "fa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "fe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "fi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "fo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "fu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ga"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ge"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "gi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "go"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "gu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "he"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "hi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "hu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ke"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ki"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ko"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ku"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "qa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "qe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "qi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "qo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "qu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ta"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "te"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ti"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "to"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "tu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "va"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "vi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "vo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "vu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "wa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "we"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "wi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "wo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "wu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "za"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ze"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "zi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "zo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "zu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  ## Mitsubaito
  elsif statement == "jca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jvi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jvo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jvu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ece"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ecu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ema"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "emi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "emo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "emu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ema"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "emi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "emo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "emu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ena"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ene"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "enu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "evi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "evo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "evu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lhe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lhi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lhu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lvi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lvo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lvu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mhe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mhi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mhu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mwa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mwe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mwi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mwo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mwu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "pba"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "pbe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "pbi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "pbo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "pbu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dfa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dfe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dfi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dfo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sga"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sge"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sgi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sgo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sgu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "smi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "smo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "smu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "snu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "swe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "swi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "swo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "swu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "svi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "svo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "svu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  ## Nibaito Caps
  elsif statement ==  "Ba"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Be"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Bi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Bo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Bu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Co"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Cu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Da"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "De"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Di"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Do"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Du"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Fa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Fe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Fi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Fo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Fu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ga"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ge"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Gi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Go"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Gu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "He"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Hi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Hu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ke"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ki"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ko"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ku"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Qa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Qe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Qi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Qo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Qu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ta"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Te"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ti"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "To"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Tu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Va"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Vi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Vo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Vu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Wa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "We"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Wi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Wo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Wu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Za"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ze"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Zi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Zo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Zu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  ## Mitsubaito Caps
  elsif statement == "Jca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jvi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jvo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Ece"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Ecu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Ema"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Emi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Emo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Emu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Ema"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Emi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Emo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Emu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Ena"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Ene"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Enu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Evi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Evo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Evu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lhe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lhi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lhu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lvi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lvo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lvu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mhe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mhi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mhu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mwa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mwe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mwi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mwo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mwu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Pba"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Pbe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Pbi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Pbo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Pbu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dfa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dfe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dfi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dfo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sfa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sfe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sfi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sfo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sga"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sge"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sgi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sgo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sgu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Smi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Smo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Smu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Snu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Swe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Swi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Swo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Swu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Svi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Svo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Svu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  ## Non Latin Characters
  elsif statement == " "
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "::"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "."
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == ","
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == %Q(")
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == %Q([)
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == %Q(])
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "("
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == ")"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == %Q(=)
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == %Q(;)
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  ## Nombres
  elsif statement == "-9"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-8"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-7"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-6"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-5"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-4"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-3"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-2"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-1"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "0"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "1"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "2"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "3"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "4"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "5"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "6"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "7"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "8"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "9"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }

  # Function names
  elsif statement == "enc"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "enclg"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ne"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mais"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "cette"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "maisette"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sinon"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "pgram"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ntupe"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  elsif statement == "(ext)"
    abort

  ## Stack Mananagement
  elsif statement ==     "senc";
    old_sstack_index = 0
    old_sstack       = File.read_lines("data/sstack/sstack.txt")
    old_sstack_size  = old_sstack.size.to_i

    total_values = [] of String
    total_size   = 0
    total_index  = 0

    old_sstack_size.times do
    new_value = old_sstack[old_sstack_index]

    total_values = total_values.push(new_value)
      total_size = total_size + 1

      old_sstack_index = old_sstack_index + 1
    end

    total_size.times do
      print total_values[total_index].chomp

      total_index = total_index + 1
    end

    print " "
  elsif statement ==     "senclg";
    old_sstack_index = 0
    old_sstack       = File.read_lines("data/sstack/sstack.txt")
    old_sstack_size  = old_sstack.size.to_i

    total_values = [] of String
    total_size   = 0
    total_index  = 0

    old_sstack_size.times do
    new_value = old_sstack[old_sstack_index]

    total_values = total_values.push(new_value)
      total_size = total_size + 1

      old_sstack_index = old_sstack_index + 1
    end

    total_size.times do
      print total_values[total_index].chomp

      total_index = total_index + 1
    end

    puts " "
  elsif statement == "sccran"
    File.open("data/sstack/sstack.txt", "w") { |f| f.print "\n" }
  elsif statement == "ienc";
    old_istack_index = 0
    old_istack       = File.read_lines("data/istack/istack.txt")
    old_istack_size  = old_istack.size.to_i

    total_values = [] of Int64

    old_istack_size.times do
      new_value = old_istack[old_istack_index].strip
      new_value = new_value.to_i

      total_values = total_values.push(new_value)

      old_istack_index = old_istack_index + 1
    end

    print total_values.sum
    puts " "
  elsif statement == "ienclg";
    old_istack_index = 0
    old_istack       = File.read_lines("data/istack/istack.txt")
    old_istack_size  = old_istack.size.to_i

    total_values = [] of Int64

    old_istack_size.times do
      new_value = old_istack[old_istack_index].strip
      new_value = new_value.to_i

      total_values = total_values.push(new_value)

      old_istack_index = old_istack_index + 1
    end

    puts total_values.sum
  elsif statement == "fccran"
    File.open("data/fstack/fstack.txt", "w") { |f| f.print "\n" }
  elsif statement == "fenc"
    old_istack_index = 0
    old_istack       = File.read_lines("data/istack/istack.txt")
    old_istack_size  = old_istack.size.to_i

    total_values = [] of Int64

    old_istack_size.times do
      new_value = old_istack[old_istack_index].strip
      new_value = new_value.to_i

      total_values = total_values.push(new_value)

      old_istack_index = old_istack_index + 1
    end

    print LegacyDSL.div(1, total_values.sum)

    a = 1 / total_values.sum

    File.open("data/fstack/fstack.txt", "a") { |f|
      f.puts a
    }
  elsif statement == "fenclg"
    old_istack_index = 0
    old_istack       = File.read_lines("data/istack/istack.txt")
    old_istack_size  = old_istack.size.to_i

    total_values = [] of Int64

    old_istack_size.times do
      new_value = old_istack[old_istack_index].strip
      new_value = new_value.to_i

      total_values = total_values.push(new_value)

      old_istack_index = old_istack_index + 1
    end

    puts LegacyDSL.div(1, total_values.sum)

    a = 1 / total_values.sum

    File.open("data/fstack/fstack.txt", "a") { |f|
      f.puts a
    }
  elsif statement == "iccran"
    File.open("data/istack/istack.txt", "w") { |f| print " " }
  elsif statement == "mpx" # mwephexoka, ala phantom stack.
    old_sstack_index = 0
    old_sstack       = File.read_lines("data/sstack/sstack.txt")
    old_sstack_size  = old_sstack.size.to_i

    total_values = [] of String
    total_size   = 0
    total_index  = 0

    old_sstack_size.times do
    new_value = old_sstack[old_sstack_index]

    total_values = total_values.push(new_value)
      total_size = total_size + 1

      old_sstack_index = old_sstack_index + 1
    end

    total_size.times do
      print "\e[38;2;160;0;0m#{total_values[total_index].chomp}"

      total_index = total_index + 1
    end

    print "\e[38;2;255;255;255m"
  elsif statement == "mpxlg" # mwephexoka, ala phantom stack.
    old_sstack_index = 0
    old_sstack       = File.read_lines("data/sstack/sstack.txt")
    old_sstack_size  = old_sstack.size.to_i

    total_values = [] of String
    total_size   = 0
    total_index  = 0

    old_sstack_size.times do
    new_value = old_sstack[old_sstack_index]

    total_values = total_values.push(new_value)
      total_size = total_size + 1

      old_sstack_index = old_sstack_index + 1
    end

    total_size.times do
      print "\e[38;2;160;0;0m#{total_values[total_index].chomp}"

      total_index = total_index + 1
    end

    puts "\e[38;2;255;255;255m"
  else
    ####################################################################################################
    #                                      Primary Lisp Interpreter                                    #
    ####################################################################################################
    statement = statement.tr %Q("), %Q()
    statement = statement.tr ")", %Q()

    statement = statement.split(" ")
    final_token = statement[-1]
    subtoken    = final_token.split("")
      
    size_limit = statement.size.to_i 

    if    statement[0] == "#"
    elsif statement[0] == ";"
    elsif statement[0] == "//"
    elsif statement[0] == "--"
    elsif statement[0] == ""
    elsif statement[0] == "
"
    elsif statement[0] == "(shg" # sangehommage
      input = statement[1]

      File.open("data/player/player_input/input.txt", "w") { |f|
        f.puts
      }
    elsif statement[0] == "(add"
      num1 = statement[1].to_i

      num2 = statement[2].tr ")", ""
      num2 = num2.to_i

      LegacyDSL.add(num1, num2)
    elsif statement[0] == "(sub"
      num1 = statement[1].to_i

      num2 = statement[2].tr ")", ""
      num2 = num2.to_i

      LegacyDSL.sub(num1, num2)
    elsif statement[0] == "(mul"
      num1 = statement[1].to_i

      num2 = statement[2].tr ")", ""
      num2 = num2.to_i

      LegacyDSL.mul(num1, num2)
    elsif statement[0] == "(div"
      num1 = statement[1].to_i

      num2 = statement[2].tr ")", ""
      num2 = num2.to_i

      LegacyDSL.div(num1, num2)
    elsif statement[0] == "(mod"
      num1 = statement[1].to_i

      num2 = statement[2].tr ")", ""
      num2 = num2.to_i

      LegacyDSL.mod(num1, num2)
    elsif statement[0] == "(expo"
      num1 = statement[1].to_i

      num2 = statement[2].tr ")", ""
      num2 = num2.to_i

      LegacyDSL.expo(num1, num2)

    elsif statement[0] == "(gcb"
      num1 = statement[1].tr ")", ""
      num1 = num1.to_i

      LegacyDSL.gcb(num1)
    elsif statement[0] == "(gcc"
      num1 = statement[1].to_i

      num2 = statement[2].tr ")", ""
      num2 = num2.to_i

      LegacyDSL.gcc(num1, num2)
    elsif statement[0] == "(cvo"
      probability = statement[1].to_i

      from_one = statement[2].tr ")", ""
      from_one = from_one.to_i

      LegacyDSL.cvo(probability, from_one)

    elsif statement[0] == "(gnu1"
      file_name = statement[1]
      iv        = statement[2].tr ")", ""

      EmpilationCommandStructure.gnu1(file_name, iv)

    elsif statement[0] == "(gnu2"
      file_name = statement[1]
      iv        = statement[2].tr ")", ""

      EmpilationCommandStructure.gnu2(file_name, iv)
    elsif statement[0] == "(mpx"
      exact_bytes = statement[1].to_i

      if    exact_bytes == 1
        file_name     = statement[2]
        first_phoneme = statement[3].tr ")", ""

        File.open("scripts/#{file_name}.niba", "a") { |f|
          f.puts "sccran"
          f.puts first_phoneme
          f.puts "mpx"
        } 
      elsif exact_bytes == 2
        file_name      = statement[2]

        first_phoneme  = statement[3]
        second_phoneme = statement[4].tr ")", ""

        File.open("scripts/#{file_name}.niba", "a") { |f|
          f.puts "sccran"
          f.puts first_phoneme
          f.puts second_phoneme
          f.puts "mpx"
        }
      elsif exact_bytes == 3
        file_name      = statement[2]

        first_phoneme  = statement[3]
        second_phoneme = statement[4]
        third_phoneme  = statement[5].tr ")", ""

        File.open("scripts/#{file_name}.niba", "a") { |f|
          f.puts "sccran"
          f.puts first_phoneme
          f.puts second_phoneme
          f.puts third_phoneme
          f.puts "mpx"
        } 
      elsif exact_bytes == 4
        file_name      = statement[2]

        first_phoneme  = statement[3]
        second_phoneme = statement[4]
        third_phoneme  = statement[4]
        fourth_phoneme = statement[5].tr ")", ""

        File.open("scripts/#{file_name}.niba", "a") { |f|
          f.puts "sccran"
          f.puts first_phoneme
          f.puts second_phoneme
          f.puts third_phoneme
          f.puts fourth_phoneme
          f.puts "mpx"
        } 
      elsif exact_bytes == 5
        file_name      = statement[2]

        first_phoneme  = statement[3]
        second_phoneme = statement[4]
        third_phoneme  = statement[4]
        fourth_phoneme = statement[5]
        fifth_phoneme  = statement[6].tr ")", ""

        File.open("scripts/#{file_name}.niba", "a") { |f|
          f.puts "sccran"
          f.puts first_phoneme
          f.puts second_phoneme
          f.puts third_phoneme
          f.puts fourth_phoneme
          f.puts fifth_phoneme
          f.puts "mpx"
        } 
      elsif exact_bytes == 6
        file_name      = statement[2]

        first_phoneme  = statement[3]
        second_phoneme = statement[4]
        third_phoneme  = statement[4]
        fourth_phoneme = statement[5]
        fifth_phoneme  = statement[6]
        sixth_phoneme  = statement[7].tr ")", ""

        File.open("scripts/#{file_name}.niba", "a") { |f|
          f.puts "sccran"
          f.puts first_phoneme
          f.puts second_phoneme
          f.puts third_phoneme
          f.puts fourth_phoneme
          f.puts fifth_phoneme
          f.puts sixth_phoneme
          f.puts "mpx"
        } 
      elsif exact_bytes == 7
        file_name      = statement[2]

        first_phoneme   = statement[3]
        second_phoneme  = statement[4]
        third_phoneme   = statement[4]
        fourth_phoneme  = statement[5]
        fifth_phoneme   = statement[6]
        sixth_phoneme   = statement[7]
        seventh_phoneme = statement[8].tr ")", ""

        File.open("scripts/#{file_name}.niba", "a") { |f|
          f.puts "sccran"
          f.puts first_phoneme
          f.puts second_phoneme
          f.puts third_phoneme
          f.puts fourth_phoneme
          f.puts fifth_phoneme
          f.puts sixth_phoneme
          f.puts seventh_phoneme
          f.puts "mpx"
        } 
      elsif exact_bytes == 8
        file_name      = statement[2]

        first_phoneme   = statement[3]
        second_phoneme  = statement[4]
        third_phoneme   = statement[4]
        fourth_phoneme  = statement[5]
        fifth_phoneme   = statement[6]
        sixth_phoneme   = statement[7]
        seventh_phoneme = statement[8]
        eighth_phoneme  = statement[9].tr ")", ""

        File.open("scripts/#{file_name}.niba", "a") { |f|
          f.puts "sccran"
          f.puts first_phoneme
          f.puts second_phoneme
          f.puts third_phoneme
          f.puts fourth_phoneme
          f.puts fifth_phoneme
          f.puts sixth_phoneme
          f.puts seventh_phoneme
          f.puts eighth_phoneme
          f.puts "mpx"
        } 
      elsif exact_bytes == 9
        file_name      = statement[2]

        first_phoneme   = statement[3]
        second_phoneme  = statement[4]
        third_phoneme   = statement[4]
        fourth_phoneme  = statement[5]
        fifth_phoneme   = statement[6]
        sixth_phoneme   = statement[7]
        seventh_phoneme = statement[8]
        eighth_phoneme  = statement[9]
        nineth_phoneme  = statement[10].tr ")", ""

        File.open("scripts/#{file_name}.niba", "a") { |f|
          f.puts "sccran"
          f.puts first_phoneme
          f.puts second_phoneme
          f.puts third_phoneme
          f.puts fourth_phoneme
          f.puts fifth_phoneme
          f.puts sixth_phoneme
          f.puts seventh_phoneme
          f.puts eighth_phoneme
          f.puts nineth_phoneme
          f.puts "mpx"
        } 
      else
        puts "Erreur: Byte count is to small or large."
      end

    ## Second Generation Predictioneering
    #elsif statement[0] == "(phonemic"
    #  current_bytesize = statement[1].to_i

    #  if    current_bytesize == 2
    #    first_phoneme = 
    #  elsif current_bytesize == 3
    #  elsif current_bytesize == 4
    #  elsif current_bytesize == 5
    #  elsif current_bytesize == 6
    #  elsif current_bytesize == 7
    #  elsif current_bytesize == 8
    #  elsif current_bytesize == 9
    #  else
    #    LegacyDSL.enclg("Erreur: Byte size is to large or small.")
    #  end
    elsif statement[0] == "(gfloat"
      current_bytesize = statement[1].to_i

      if    current_bytesize == 1
        file_name = statement[2]

        first_integer = statement[2].tr ")", ""
        first_integer = first_integer.to_i

        File.open(file_name, "w") { |f|
          f.puts "fccran"
          f.puts first_integer
          f.puts "fenclg"
          f.puts "fccran"
        }
      elsif current_bytesize == 2
        file_name     = statement[2]
        first_integer = statement[3].to_i

        second_integer = statement[4].tr ")", ""
        second_integer = second_integer.to_i

        File.open(file_name, "w") { |f|
          f.puts "fccran"
          f.puts first_integer
          f.puts second_integer
          f.puts "fenclg"
          f.puts "fccran"
        }
      elsif current_bytesize == 3
        file_name      = statement[2]
        first_integer  = statement[3].to_i
        second_integer = statement[4].to_i

        third_integer = statement[5].tr ")", ""
        third_integer = third_integer.to_i

        File.open(file_name, "w") { |f|
          f.puts "fccran"
          f.puts first_integer
          f.puts second_integer
          f.puts third_integer
          f.puts "fenclg"
          f.puts "fccran"
        }
      elsif current_bytesize == 4
        file_name      = statement[2]
        first_integer  = statement[3].to_i
        second_integer = statement[4].to_i
        third_integer  = statement[5].to_i

        fourth_integer = statement[6].tr ")", ""
        fourth_integer = fourth_integer.to_i

        File.open(file_name, "w") { |f|
          f.puts "fccran"
          f.puts first_integer
          f.puts second_integer
          f.puts third_integer
          f.puts fourth_integer
          f.puts "fenclg"
          f.puts "fccran"
        }
      elsif current_bytesize == 5
        file_name      = statement[2]
        first_integer  = statement[3].to_i
        second_integer = statement[4].to_i
        third_integer  = statement[5].to_i
        fourth_integer = statement[6].to_i

        fifth_integer = statement[7].tr ")", ""
        fifth_integer = fifth_integer.to_i

        File.open(file_name, "w") { |f|
          f.puts "fccran"
          f.puts first_integer
          f.puts second_integer
          f.puts third_integer
          f.puts fourth_integer
          f.puts fifth_integer
          f.puts "fenclg"
          f.puts "fccran"
        }
      elsif current_bytesize == 6
        file_name      = statement[2]
        first_integer  = statement[3].to_i
        second_integer = statement[4].to_i
        third_integer  = statement[5].to_i
        fourth_integer = statement[6].to_i
        fifth_integer  = statement[7].to_i

        sixth_integer = statement[8].tr ")", ""
        sixth_integer = sixth_integer.to_i

        File.open(file_name, "w") { |f|
          f.puts "fccran"
          f.puts first_integer
          f.puts second_integer
          f.puts third_integer
          f.puts fourth_integer
          f.puts fifth_integer
          f.puts sixth_integer
          f.puts "fenclg"
          f.puts "fccran"
        }
      elsif current_bytesize == 7
        file_name      = statement[2]
        first_integer  = statement[3].to_i
        second_integer = statement[4].to_i
        third_integer  = statement[5].to_i
        fourth_integer = statement[6].to_i
        fifth_integer  = statement[7].to_i
        sixth_integer  = statement[8].to_i

        seventh_integer = statement[9].tr ")", ""
        seventh_integer = seventh_integer.to_i

        File.open(file_name, "w") { |f|
          f.puts "fccran"
          f.puts first_integer
          f.puts second_integer
          f.puts third_integer
          f.puts fourth_integer
          f.puts fifth_integer
          f.puts sixth_integer
          f.puts seventh_integer
          f.puts "fenclg"
          f.puts "fccran"
        }
      elsif current_bytesize == 8
        file_name       = statement[2]
        first_integer   = statement[3].to_i
        second_integer  = statement[4].to_i
        third_integer   = statement[5].to_i
        fourth_integer  = statement[6].to_i
        fifth_integer   = statement[7].to_i
        sixth_integer   = statement[8].to_i
        seventh_integer = statement[9].to_i

        eighth_integer = statement[10].tr ")", ""
        eighth_integer = eighth_integer.to_i

        File.open(file_name, "w") { |f|
          f.puts "fccran"
          f.puts first_integer
          f.puts second_integer
          f.puts third_integer
          f.puts fourth_integer
          f.puts fifth_integer
          f.puts sixth_integer
          f.puts seventh_integer
          f.puts eighth_integer
          f.puts "fenclg"
          f.puts "fccran"
        }
      elsif current_bytesize == 9
        file_name       = statement[2]
        first_integer   = statement[3].to_i
        second_integer  = statement[4].to_i
        third_integer   = statement[5].to_i
        fourth_integer  = statement[6].to_i
        fifth_integer   = statement[7].to_i
        sixth_integer   = statement[8].to_i
        seventh_integer = statement[9].to_i
        eighth_integer  = statement[10].to_i

        nineth_integer = statement[11].tr ")", ""
        nineth_integer = nineth_integer.to_i

        File.open(file_name, "w") { |f|
          f.puts "fccran"
          f.puts first_integer
          f.puts second_integer
          f.puts third_integer
          f.puts fourth_integer
          f.puts fifth_integer
          f.puts sixth_integer
          f.puts seventh_integer
          f.puts eighth_integer
          f.puts nineth_integer
          f.puts "fenclg"
          f.puts "fccran"
        }
      else
        LegacyDSL.enclg("Erreur: Byte size is to large or small.")
      end

    ## Ahuzacos Logic
    elsif statement[0] == "(nema"
      first_noun  = statement[1]
      second_noun = statement[2]
      third_noun  = statement[3].tr ")", ""

      # Negates two nouns
      LegacyDSL.ne(first_noun, second_noun)

      # Confirms one noun
      LegacyDSL.mais(third_noun)
    elsif statement[0] == "(cemase"
      first_noun      = statement[1]
      first_adjective = statement[2]

      second_noun      = statement[3]
      second_adjective = statement[4]

      third_noun = statement[5]
      third_adj1 = statement[6]
      third_adj2 = statement[7]
      third_adj3 = statement[8].tr ")", ""

      # Specifies that and but_that
      LegacyDSL.cette(first_noun, first_adjective)
      LegacyDSL.maisette(second_noun, second_adjective)

      # Specifies the otherwise condition
      LegacyDSL.sinon(third_noun, third_adj1, third_adj2, third_adj3)
    elsif statement[0] == "(osv"
      object  = statement[1]
      subject = statement[2]
      verb    = statement[3].tr ")", ""

      LegacyDSL.enclg(LegacyDSL.sov(object, subject, verb))
    elsif statement[0] == "(sov"
      subject = statement[1]
      object  = statement[2]
      verb    = statement[3].tr ")", ""

      LegacyDSL.enclg(LegacyDSL.sov(subject, object, verb))
    elsif statement[0] == "(vos"
      verb    = statement[1]
      object  = statement[2]
      subject = statement[3].tr ")", ""

      LegacyDSL.enclg(LegacyDSL.vos(verb, object, verb))

    ## Specialized Lists
    elsif statement[0] == "(pgramo"
      o = statement[1]
      s = statement[2]
      v = statement[3].tr ")", ""

      LegacyDSL.pgramo(o, s, v)
    elsif statement[0] == "(pgrams"
      s = statement[1]
      o = statement[2]
      v = statement[3].tr ")", ""

      LegacyDSL.pgrams(s, o, v)
    elsif statement[0] == "(pgramv"
      v = statement[1]
      o = statement[2]
      s = statement[3].tr ")", ""

      LegacyDSL.pgramv(v, o, s)

    elsif statement[0] == "(ntupeo"
      o = statement[1]
      s = statement[2]
      v = statement[3].tr ")", ""

      LegacyDSL.ntupeo(o, s, v)
    elsif statement[0] == "(ntupes"
      s = statement[1]
      o = statement[2]
      v = statement[3].tr ")", ""

      LegacyDSL.ntupes(s, o, v)
    elsif statement[0] == "(ntupev"
      v = statement[1]
      o = statement[2]
      s = statement[3].tr ")", ""

      LegacyDSL.ntupev(v, o, s)

    ##########################################################################################
    #                                     Current ML Systems                                 #
    ##########################################################################################
    # These are the most current models are more designed to work as native primitive        #
    # structures for the programming / scripting language. One of the reasons this is, is    #
    # that one of the tasks the more complex models will be is to manage and control these   #
    # simpler machine learning models.                                                       #
    ##########################################################################################
    # Machine Learning Mechanics
    elsif statement[0] == "(bpr"
      first_symbol      = statement[1]
      first_description = statement[2]

      second_symbol      = statement[3]
      second_description = statement[4]

      third_symbol       = statement[5]
      third_description  = statement[6]

      bytepre(first_symbol, first_description,
              second_symbol, second_description,
              third_symbol, third_description)
    elsif statement[0] == "(dms"
      search_limit = statement[1].tr ")", ""
      search_limit = search_limit.to_i

      search_limit.times do
        ReinforcementStructures.dynamic_mode_switcher
      end

      current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
      current_information = File.read("data/statistics/label/current_information.txt")

      first_odds = 1 / current_probability
      second_odds = 1 / (1 - current_probability)

      puts "#{current_information} is #{first_odds} in favor and #{second_odds} against."
    elsif statement[0] == "(cath"
      symbol      = statement[1]
      description = statement[2]

      offset = statement[3].tr ")", ""
      offset = offset.to_f

      if symbol.nil?
        puts "Error: No Symbol"

        abort
      end

      if description.nil?
        puts "Error: No Description"

        abort
      end

      if offset.nil?
        puts "Error: No Offset"

        abort
      end

      LegacyDSL.cath(symbol, description, offset)

    ##########################################################################################
    #                             Legacy Machine Learning Features                           #
    ##########################################################################################
    # These are the legacy machine learning features while I work on optimizing the way that #
    # they work under the hood.                                                              #
    ##########################################################################################
    elsif statement[0] == "(hlim"
      search_space = statement[1].to_i

      search_space.times do
        LegacyML.hyper_statistics(statement[2], statement[3],
                                  statement[4], statement[5],
                                  statement[6], statement[7])

        ReinforcementStructures.dynamic_mode_switcher
      end
    elsif statement[0] == "(suivi"
      p = File.read("data/statistics/probability/current_probability.txt").to_f

      question1 = statement[1]
      question2 = statement[2]
      question3 = statement[3]
      question4 = statement[4]
      question5 = statement[5].tr ")", ""

      TreeStructure.inference(p, question1,
                                 question2,
                                 question3,
                                 question4,
                                 question4)
    else
      puts "Erreur: Non fonction"
    end
  end
end
