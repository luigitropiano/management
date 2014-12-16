class Hotel
  include Mongoid::Document
  field :id_hotel, type: String
  field :codice_tema, type: String
  field :link_cover, type: String
  field :latitudine, type: Float
  field :longitudine, type: Float
  field :telefono, type: String
  field :mail, type: String
  field :sito, type: String
  field :lingua_default_informazioni, type: String
  field :lingua_default_slide, type: String
  embeds_one :slide, class_name: Slide_class 
end

class Slide_class
    include Mongoid::Document
    field :numero, type: Integer
    field :lingua, type: String
    field :link_slide, type: String
    embedded_in :hotel
end
