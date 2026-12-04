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

    matrix = [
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
    ]

    probabilities = [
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
    ]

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

    matrix = [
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
    ]

    probabilities = [
      [[[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]],

      [[[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]],

      [[[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]],

      [[[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]
       [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]],
    ]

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

class LunarCalender
  ## Loans Words
  # Cochon Au Homard - French version of Lobsterpig.
  # Robusuta Buta    - Japanese version of Lobsterpig.

  ## Standard Beasts
  # Standard enemies the mad scientist will face on her journeys.

  ### Sea Creatures
  # The spirits of pirates whom reincarnated as lobster like pig-men.

  # Cochonbuta         - [ Feminine ] La Cousinees De Le Aragnee Cochon, combines boars and lobsters.
  # Robusuta Au Homard - [ Masculine ] Le Cousines De Le Aragnee Cochon, landlocked version of Cochonbuta.

  ### Wearbears / Bear-Men
  # Standard form of the bear-man in mythology.

  # Ursinehomme        - [ Masculine ] Male version of wearbears.
  # ursinefemme        - [ Feminine ] Female version of wearbears.

  ### Kumabatto De Les Ghoules
  # Bear-bats are the vampiric version of standard wearbears, and considered undead. Can be appeased through offering them protection in their human form, and you can gain rewards for kindness.

  # Kumabatto   - The king of bear-bats.
  # Ursinepiros - The scientific name for bear-bats.

  ### Other Undead
  # The Quantumcrufied - Undead creatures whom were once men, that come back as victims of quantum crusafiction.

  ## Lunar Phases
  def self.new_moon(plev, elev)
    player_sanity = 10 * plev
    player_hp     = 10 * plev
    player_atk    =  2 * plev
    player_heal   =  2 * plev

    enemy_sanity =  2 * elev
    enemy_hp     =  2 * elev
    enemy_atk    = 10 * elev # player gets 5 damage when factoring in healing rate.

    lunar_phase = "Le phase lunaire es Nouvelle Luna."
    
    lunar_phase
  end

  def self.waxing_crescent(plev, elev)
    player_sanity = 9 * plev
    player_hp     = 9 * plev
    player_atk    = 2 * plev
    player_heal   = 2 * plev

    enemy_sanity = 4 * elev
    enemy_hp     = 4 * elev
    enemy_atk    = 8 * elev

    lunar_phase = "Le phase lunaire es Croissant A La Cire."
  
    lunar_phase
  end

  def self.first_quarter(plev, elev)
    player_sanity = 7 * plev
    player_hp     = 7 * plev
    player_atk    = 2 * plev
    player_heal   = 2 * plev

    enemy_sanity = 6 * elev
    enemy_hp     = 6 * elev
    enemy_atk    = 6 * elev

    lunar_phase = "Le phase lunaire es Premier Trimestre."

    lunar_phase
  end

  def self.waxing_gibbous(plev, elev)
    player_sanity = 6 * plev
    player_hp     = 6 * plev
    player_atk    = 2 * plev
    player_heal   = 2 * plev

    enemy_sanity  = 8 * elev
    enemy_hp      = 8 * elev
    enemy_atk     = 4 * elev

    lunar_phase = "Le phase lunaire es Cire De Gibbous."

    lunar_phase
  end

  def self.full_moon(plev, elev)
    player_sanity = 4 * plev
    player_hp     = 4 * plev
    player_atk    = 2 * plev
    player_heal   = 2 * plev

    enemy_sanity = 10 * elev
    enemy_hp     = 10 * elev
    enemy_atk    =  2 * elev

    lunar_phase = "Le phase lunaire es Pleine Lune."

    lunar_phase
  end

  def self.waning_gibbous(plev, elev)
    player_sanity = 6 * plev
    player_hp     = 6 * plev
    player_atk    = 2 * plev
    player_heal   = 2 * plev

    enemy_sanity = 8 * elev
    enemy_hp     = 8 * elev
    enemy_atk    = 4 * elev

    lunar_phase = "Le phase lunaire es Evetement Gibbous."

    lunar_phase
  end

  def self.last_quarter(plev, elev)
    player_sanity = 7 * plev
    player_hp     = 7 * plev
    player_atk    = 2 * plev
    player_heal   = 2 * plev

    enemy_sanity = 4 * elev
    enemy_hp     = 4 * elev
    enemy_atk    = 6 * elev

    lunar_phase = "Le phase lunaire es Dernier trimestre."

    lunar_phase
  end

  def self.waning_crescent(plev, elev)
    player_sanity = 8 * plev
    player_hp     = 8 * plev
    player_atk    = 2 * plev
    player_heal   = 2 * plev

    enemy_sanity = 2 * elev
    enemy_hp     = 2 * elev
    enemy_atk    = 8 * elev

    lunar_phase = "Le phase lunaire es Aurfeur."

    lunar_phase
  end

  def self.lunar_cycle(current_phase, player_level, enemy_level)
    lunar_phases = [0, 1, 2, 3, 4, 5, 6, 7]

    # The current lunar phase mod 7
    current_phase  = current_phase % 7

    if    current_phase == lunar_phases[0]
      BequestCalender::LunarSeason.new_moon(player_level, enemy_level)
    elsif current_phase == lunar_phases[1]
      BequestCalender::LunarSeason.waxing_crescent(player_level, enemy_level)
    elsif current_phase == lunar_phases[2]
      BequestCalender::LunarSeason.first_quarter(player_level, enemy_level)
    elsif current_phase == lunar_phases[3]
      BequestCalender::LunarSeason.waxing_gibbous(player_level, enemy_level)
    elsif current_phase == lunar_phases[4]
      BequestCalender::LunarSeason.full_moon(player_level, enemy_level)
    elsif current_phase == lunar_phases[5]
      BequestCalender::LunarSeason.waning_gibbous(player_level, enemy_level)
    elsif current_phase == lunar_phases[6]
      BequestCalender::LunarSeason.last_quarter(player_level, enemy_level)
    elsif current_phase == lunar_phases[7]
      BequestCalender::LunarSeason.waning_crescent(player_level, enemy_level)
    end

    sleep 2.seconds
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
  define_method self.ne(first_noun, second_noun), BasicDSL.enc("Ne #{first_noun} ou #{second_noun}, ")
  define_method self.mais(third_noun), BasicDSL.enclg("mais c'est #{third_noun}.")

  ## Contrastif
  define_method      self.cette(noun, color), BasicDSL.enc("Cette #{noun} est #{color}. ")
  define_method   self.maisette(noun, color), BasicDSL.enc("Maisette #{noun} est #{color}. ")
  define_method self.sinon(noun, c1, c2, c3), BasicDSL.enclg("Sinon cette #{noun} n'est #{c1} ou #{c2}, mais c'est #{c3}.")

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
  define_method self.add(fn, sn), BasicDSL.enclg(fn + sn)
  define_method self.sub(fn, sn), BasicDSL.enclg(fn - sn)
  define_method self.div(fn, sn), BasicDSL.enclg(fn / sn)
  define_method self.mul(fn, sn), BasicDSL.enclg(fn * sn)
  define_method self.mod(fn, sn), BasicDSL.enclg(fn % sn)

  ## Complex Math
  define_method self.expo(fn, sn), BasicDSL.enclg(fn ** sn)
  define_method self.gcb(bit_size), BasicDSL.enclg(bit_size)
  define_method self.gcc(bit_size, channel_count), BasicDSL.enclg((bit_size ** 2) * channel_count)

  ### Convert probability to odds
  define_method self.cvo(probability, from_one), BasicDSL.enclg(BasicDSL.div(from_one, probability))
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
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.encrire(input), print input
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.encrireln(input), puts input

define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.ne2(first_noun, second_noun), print "Ne #{first_noun} ou #{second_noun}, "
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.mais2(first_noun, second_noun), puts "mais c'est #{third_noun}."

define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.cette2(noun, color), BasicDSL.enc("Cette #{noun} est #{color}. ")
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.maisette2(noun, color), BasicDSL.enc("Maisette #{noun} est #{color}. ")
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.sinon2(noun, c1, c2, c3), BasicDSL.enclg("Sinon cette #{noun} n'est #{c1} ou #{c2}, mais c'est #{c3}.")

define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.osv2(o, s, v), "(osv #{o} #{s} #{v})"
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.sov2(s, o, v), "(sov #{s} #{o} #{v})"
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.vos2(v, o, s), "(vos #{v} #{o} #{s})"

## Uncertain Use
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.vso2(v, o, s), "(vso #{v} #{s} #{o})"

## Lists
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.liste2(*indices), indices

## Specialized Types
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.pgramo2(o, s, v), "(obf #{o}, #{s}, #{v})"
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.ntupeo2(o, s, v), "(obf #{o}, #{s}, #{v})"
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.pgrams2(s, o, v), "(suf #{s}, #{o}, #{v})"
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.ntupes2(s, o, v), "(suf #{s}, #{o}, #{v})"
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.pgramv2(v, o, s), "(vof #{v}, #{o}, #{s})"
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.ntupev2(v, o, s), "(vof #{v}, #{o}, #{s})"

## Matrice
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.matrice2(a, b, c), [[[a, a, a], [a, a, b], [a, a, c]], [[b, b, a], [b, b, b], [b, b, c]], [[c, c, a], [c, c, b], [c, c, c]]]

### Selectors
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.row1_2(a, b, c), [a, b, c].sample
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.col1_2(a, b, c), [a, b, c].sample
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.arr1_2(a, b, c), [a, b, c].sample

## Color Science
#   p1 p2 p3 p4 p5 p6 p7
# r r1 r2 r3 r4 r5 r6 r7
# g g1 g2 g3 g4 g5 g6 g7
# b b1 b2 b3 b4 b5 b6 b7

# define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.color_science(), [[a1, b1, c1, d1, e1, f1, g1, h1, i1], [a2, b2, c2, d2, e2, f2, g2, h2, i2], [a3, b3, c3, d3, e3, f3, g3, h3, i3]]

## Color Selectors
# define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.color_row(a, b, c), [a, b, c].sample
# define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.color_col(a, b, c, d, e, fu, g, h, i), [a, b, c, d, e, fu, g, h, i].sample

## Liminal Selector
define_module_group NibaitoLanguage, BasicDSL, PrintingText, self.lim1_2(a, b), [a, b].sample

## Basic Math
define_module_group NibaitoLanguage, BasicDSL, PrintingMaths, self.add1_2(fn, sn), BasicDSL.enclg(fn + sn)
define_module_group NibaitoLanguage, BasicDSL, PrintingMaths, self.sub1_2(fn, sn), BasicDSL.enclg(fn - sn)
define_module_group NibaitoLanguage, BasicDSL, PrintingMaths, self.div1_2(fn, sn), BasicDSL.enclg(fn / sn)
define_module_group NibaitoLanguage, BasicDSL, PrintingMaths, self.mul1_2(fn, sn), BasicDSL.enclg(fn * sn)
define_module_group NibaitoLanguage, BasicDSL, PrintingMaths, self.mod1_2(fn, sn), BasicDSL.enclg(fn % sn)

## Complex Math
define_module_group NibaitoLanguage, BasicDSL, PrintingMaths, self.expo2(fn, sn), BasicDSL.enclg(fn ** sn)
define_module_group NibaitoLanguage, BasicDSL, PrintingMaths, self.gcb2(bit_size), BasicDSL.enclg(bit_size)
define_module_group NibaitoLanguage, BasicDSL, PrintingMaths, self.gcc2(bit_size, channel_count), BasicDSL.enclg((bit_size ** 2) * channel_count)

### Convert probability to odds
define_module_group NibaitoLanguage, BasicDSL, PrintingMaths, self.cvo1(probability, from_one), BasicDSL.enclg(BasicDSL.div(from_one, probability))

################################################################################################
#                            French Terms And Idioms That Might Change                         #
################################################################################################
define_module_group NibaitoLanguage, BasicDSL, FrenchLanguage, self.flaner(a, b), puts "Vous flaner pour #{a} a #{b}."
define_module_group NibaitoLanguage, BasicDSL, FrenchLanguage, self.buisaut(a, b), puts "Vous buisaut de #{a} a #{b}."

## To hold onto a rock ledge.
define_module_group NibaitoLanguage, BasicDSL, FrenchLanguage, self.entreintiwadano(a, b), puts "Vous entraintiwadano de #{a} a #{b}."
    
## Break into a portion of the estate of the Atana's at a specific location.
define_module_group NibaitoLanguage, BasicDSL, FrenchLanguage, self.entreintatana(a, b), puts "Vous entraint de #{a} a #{b}."

## Transfer blood from monster to maid.
define_module_group NibaitoLanguage, BasicDSL, FrenchLanguage, self.morsurenekku(a, b), puts "Vous manger ana nekku #{a}, souhaitez-vous transferer a #{b}?"
    
## Merci kill a specific dying monster.
define_module_group NibaitoLanguage, BasicDSL, FrenchLanguage, self.coup_de_grace(a), puts "Vous coupe un coupe de grace sur #{a}."

## Disarm trap at desired location.
define_module_group NibaitoLanguage, BasicDSL, FrenchLanguage, self.busokaijoplege(a, b), puts "Vous busokaiplege un plege #{a} #{b}."

## Exit current menu and switch to desired menu.
define_module_group NibaitoLanguage, BasicDSL, FrenchLanguage, self.viola(a), puts "Viola cette menu #{a}, ouvert #{b}."

## Play example scenes ahead of time to know what wrong paths are without risking MC's life.
define_module_group NibaitoLanguage, BasicDSL, FrenchLanguage, self.appel_du_vide(a, b), puts "En cette vide, vous mort en #{a}, par #{b}."

######################################################################################
#                            Empilation Command Structure                            #
######################################################################################
class EmpilationCommandStructure
  def self.ahuzacos(input, file_name)
    multibytes = input.split(" ")
    size_limit = multibytes.size
    index      = 0

    File.open("scripts/#{file_name}", "w") { |f|
      f.puts "cstack"

      size_limit.times do
        f.puts multibytes[index]

        index = index + 1
      end

      f.puts "pstack"
      f.puts "cstack"
    }
  end

  ######################################################################################
  #                                   Identity Management                              #
  ######################################################################################
  def self.nom(*phonemes)
    size_limit = phonemes.size
    index      = 0

    File.open("scripts/player/player_name.txt", "w") { |f|
      f.puts "cstack"

      size_limit.times do
        current_phoneme = phonemes[index]

        f.puts current_phoneme
      end

      f.puts "pstack"
      f.puts "cstack"
    }
  end

  def self.buttai(*phonemes)
    size_limit = phonemes.size
    index      = 0

    File.open("scripts/player/player_what.txt", "w") { |f|
      f.puts "cstack"

      size_limit.times do
        current_phoneme = phonemes[index]

        f.puts current_phoneme
      end

      f.puts "pstack"
      f.puts "cstack"
    }
  end

  def self.temps(*phonemes)
    size_limit = phonemes.size
    index      = 0

    File.open("scripts/player/player_when.txt", "w") { |f|
      f.puts "cstack"

      size_limit.times do
        current_phoneme = phonemes[index]

        f.puts current_phoneme
      end

      f.puts "pstack"
      f.puts "cstack"
    }
  end
end

def nibaito_script
  file_name = ARGV[0].to_s

  script      = File.read_lines("#{file_name}")
  total_lines = script.size.to_i
  index = 0

  total_lines.times do
    current_line = script[index]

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
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "-8"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "-7"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "-6"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "-5"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "-4"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "-3"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "-2"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "-1"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "0"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "1"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "2"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "3"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "4"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "5"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "6"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "7"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "8"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "9"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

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
  elsif statement ==     "pstack";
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
  elsif statement == "cstack"
    File.open("data/sstack/sstack.txt", "w") { |f| f.puts "" }
  elsif statement == "istack";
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
  elsif statement == "zstack"
    File.open("data/istack/istack.txt", "w") { |f| }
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
    elsif statement[0] == "(add"
      num1 = statement[1].to_i

      num2 = statement[2].tr ")", ""
      num2 = num2.to_i

      BasicDSL.add(num1, num2)
    elsif statement[0] == "(sub"
      num1 = statement[1].to_i

      num2 = statement[2].tr ")", ""
      num2 = num2.to_i

      BasicDSL.sub(num1, num2)
    elsif statement[0] == "(mul"
      num1 = statement[1].to_i

      num2 = statement[2].tr ")", ""
      num2 = num2.to_i

      BasicDSL.mul(num1, num2)
    elsif statement[0] == "(div"
      num1 = statement[1].to_i

      num2 = statement[2].tr ")", ""
      num2 = num2.to_i

      BasicDSL.div(num1, num2)
    elsif statement[0] == "(mod"
      num1 = statement[1].to_i

      num2 = statement[2].tr ")", ""
      num2 = num2.to_i

      BasicDSL.mod(num1, num2)
    elsif statement[0] == "(expo"
      num1 = statement[1].to_i

      num2 = statement[2].tr ")", ""
      num2 = num2.to_i

      BasicDSL.expo(num1, num2)

    elsif statement[0] == "(gcb"
      num1 = statement[1].tr ")", ""
      num1 = num1.to_i

      BasicDSL.gcb(num1)
    elsif statement[0] == "(gcc"
      num1 = statement[1].to_i

      num2 = statement[2].tr ")", ""
      num2 = num2.to_i

      BasicDSL.gcc(num1, num2)
    elsif statement[0] == "(cvo"
      probability = statement[1].to_i

      from_one = statement[2].tr ")", ""
      from_one = from_one.to_i

      BasicDSL.cvo(probability, from_one)

    ## Converting To Nibaito
    elsif statement[0] == "(ahu" # For channeling actual bytecode automatically.
      file_name = statement[1]

      first_phoneme = statement[2]
      second_phoneme = statement[3]
      third_phoneme = statement[4]
      fourth_phoneme = statement[5]
      fifth_phoneme = statement[6]
      sixth_phoneme = statement[7]
      seventh_phoneme = statement[8]

      BasicDSL.ahuzacos("#{first_phoneme} #{second_phoneme} #{third_phoneme} #{fourth_phoneme} #{fifth_phoneme} #{sixth_phoneme} #{seventh_phoneme}", file_name)

    ## Ahuzacos Logic
    elsif statement[0] == "(nema"
      first_noun  = statement[1]
      second_noun = statement[2]
      third_noun  = statement[3].tr ")", ""

      # Negates two nouns
      BasicDSL.ne(first_noun, second_noun)

      # Confirms one noun
      BasicDSL.mais(third_noun)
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
      BasicDSL.cette(first_noun, first_adjective)
      BasicDSL.maisette(second_noun, second_adjective)

      # Specifies the otherwise condition
      BasicDSL.sinon(third_noun, third_adj1, third_adj2, third_adj3)
    elsif statement[0] == "(osv"
      object  = statement[1]
      subject = statement[2]
      verb    = statement[3].tr ")", ""

      BasicDSL.enclg(BasicDSL.sov(object, subject, verb))
    elsif statement[0] == "(sov"
      subject = statement[1]
      object  = statement[2]
      verb    = statement[3].tr ")", ""

      BasicDSL.enclg(BasicDSL.sov(subject, object, verb))
    elsif statement[0] == "(vos"
      verb    = statement[1]
      object  = statement[2]
      subject = statement[3].tr ")", ""

      BasicDSL.enclg(BasicDSL.vos(verb, object, verb))

    ## Specialized Lists
    elsif statement[0] == "(pgramo"
      o = statement[1]
      s = statement[2]
      v = statement[3].tr ")", ""

      BasicDSL.pgramo(o, s, v)
    elsif statement[0] == "(pgrams"
      s = statement[1]
      o = statement[2]
      v = statement[3].tr ")", ""

      BasicDSL.pgrams(s, o, v)
    elsif statement[0] == "(pgramv"
      v = statement[1]
      o = statement[2]
      s = statement[3].tr ")", ""

      BasicDSL.pgramv(v, o, s)

    elsif statement[0] == "(ntupeo"
      o = statement[1]
      s = statement[2]
      v = statement[3].tr ")", ""

      BasicDSL.ntupeo(o, s, v)
    elsif statement[0] == "(ntupes"
      s = statement[1]
      o = statement[2]
      v = statement[3].tr ")", ""

      BasicDSL.ntupes(s, o, v)
    elsif statement[0] == "(ntupev"
      v = statement[1]
      o = statement[2]
      s = statement[3].tr ")", ""

      BasicDSL.ntupev(v, o, s)
    else
      puts "Erreur: Non fonction"
    end
  end
end
