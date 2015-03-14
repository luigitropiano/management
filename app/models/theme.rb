class Theme
  include Mongoid::Document
  field :codice_tema, type: Integer
  field :nome_tema, type: String
  field :sfondo_intestazione, type: String
  field :sfondo_corpo, type: String
  field :sfondo_sponsor, type: String
  field :gradiente_bottone_1, type: String
  field :gradiente_bottone_2, type: String
  field :gradiente_bottone_3, type: String
  field :sfondo_scritta_bottone, type: String
  field :sfondo_info_descrizione, type: String
  field :sfondo_info_chiare, type: String
  field :pattern_intestazione, type: String
  field :pattern_corpo, type: String
  field :pattern_sponsor, type: String
  field :pattern_bottone, type: String
  field :pattern_info_descrizione, type: String
end
