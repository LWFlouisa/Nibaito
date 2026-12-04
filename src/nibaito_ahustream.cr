module CystalHost
  macro supermodule(top_module, sub_module, class_name, method_name, content)
    module {{top_module}}
      module {{sub_module}}
        class {{class_name}}
          def {{method_name}}
            {{content}}
          end
        end
      end
    end
  end
end

class BasicDSL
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

class Nibaito
  def self.nibaito_script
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

  def self.nibaito_repl
    system("clear")

    puts "Welcome to Nibaito, compiled on Linux."

    loop do
      print " >>> "; line = gets.not_nil!.chomp

      print " => "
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
    elsif statement == "Lva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Lve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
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
    elsif statement == "mwo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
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

      ## Converting To Nibaito
      elsif statement[0] == "(ahu4" # 16 Byte Code Stream
        first_phoneme   = statement[1]
        second_phoneme  = statement[2]
        third_phoneme   = statement[3]
        fourth_phoneme  = statement[4]
        file_name       = statement[6].tr ")", ""

        BasicDSL.ahuzacos("#{first_phoneme} #{second_phoneme} #{third_phoneme} #{fourth_phoneme}", file_name)

      elsif statement[0] == "(ahu5" # 20 Byte Code Stream
        first_phoneme   = statement[1]
        second_phoneme  = statement[2]
        third_phoneme   = statement[3]
        fourth_phoneme  = statement[4]
        fifth_phoneme   = statement[5]
        file_name       = statement[6].tr ")", ""

        BasicDSL.ahuzacos("#{first_phoneme} #{second_phoneme} #{third_phoneme} #{fourth_phoneme} #{fifth_phoneme}", file_name)

      elsif statement[0] == "(ahu6" # 24 Byte Code Stream
        first_phoneme   = statement[1]
        second_phoneme  = statement[2]
        third_phoneme   = statement[3]
        fourth_phoneme  = statement[4]
        fifth_phoneme   = statement[5]
        sixth_phoneme   = statement[6]
        file_name       = statement[7].tr ")", ""

        BasicDSL.ahuzacos("#{first_phoneme} #{second_phoneme} #{third_phoneme} #{fourth_phoneme} #{fifth_phoneme} #{sixth_phoneme}", file_name)

      elsif statement[0] == "(ahu7" # 28 Byte Code Stream
        first_phoneme   = statement[1]
        second_phoneme  = statement[2]
        third_phoneme   = statement[3]
        fourth_phoneme  = statement[4]
        fifth_phoneme   = statement[5]
        sixth_phoneme   = statement[6]
        seventh_phoneme = statement[7]
        file_name       = statement[8].tr ")", ""

        BasicDSL.ahuzacos("#{first_phoneme} #{second_phoneme} #{third_phoneme} #{fourth_phoneme} #{fifth_phoneme} #{sixth_phoneme} #{seventh_phoneme}", file_name)
      elsif statement[0] == "(ahu8" # 32 Byte Code Stream
        first_phoneme   = statement[1]
        second_phoneme  = statement[2]
        third_phoneme   = statement[3]
        fourth_phoneme  = statement[4]
        fifth_phoneme   = statement[5]
        sixth_phoneme   = statement[6]
        seventh_phoneme = statement[7]
        eighth_phoneme  = statement[8]
        file_name       = statement[9].tr ")", ""

        BasicDSL.ahuzacos("#{first_phoneme} #{second_phoneme} #{third_phoneme} #{fourth_phoneme} #{fifth_phoneme} #{sixth_phoneme} #{seventh_phoneme} #{eighth_phoneme}", file_name)
      elsif statement[0] == "(ahu9" # 36 Byte Code Stream
        first_phoneme   =  statement[1]
        second_phoneme  =  statement[2]
        third_phoneme   =  statement[3]
        fourth_phoneme  =  statement[4]
        fifth_phoneme   =  statement[5]
        sixth_phoneme   =  statement[6]
        seventh_phoneme =  statement[7]
        eighth_phoneme  =  statement[8]
        nineth_phoneme  =  statement[9]
        file_name       = statement[10].tr ")", ""

        BasicDSL.ahuzacos("#{first_phoneme} #{second_phoneme} #{third_phoneme} #{fourth_phoneme} #{fifth_phoneme} #{sixth_phoneme} #{seventh_phoneme} #{eighth_phoneme} #{nineth_phoneme}", file_name)
      elsif statement[0] == "(ahu10" # 40 Byte Code Stream
        first_phoneme   =  statement[1]
        second_phoneme  =  statement[2]
        third_phoneme   =  statement[3]
        fourth_phoneme  =  statement[4]
        fifth_phoneme   =  statement[5]
        sixth_phoneme   =  statement[6]
        seventh_phoneme =  statement[7]
        eighth_phoneme  =  statement[8]
        nineth_phoneme  =  statement[9]
        tenth_phoneme   = statement[10]
        file_name       = statement[11].tr ")", ""

        BasicDSL.ahuzacos("#{first_phoneme} #{second_phoneme} #{third_phoneme} #{fourth_phoneme} #{fifth_phoneme} #{sixth_phoneme} #{seventh_phoneme} #{eighth_phoneme} #{nineth_phoneme} #{tenth_phoneme}", file_name)
      else
        puts "Erreur: Non fonction"
      end
    end
  end
end
