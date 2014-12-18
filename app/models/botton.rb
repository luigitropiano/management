class Botton
  include Mongoid::Document
  
  embeds_many :details

  field :id_bottone, type: String
  field :tipo, type: String
  field :link_immagine, type: String
end
