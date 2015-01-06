class Hotel
  include Mongoid::Document
  include Mongoid::Paperclip
  field :id_hotel, type: String
  field :nome
  validates_uniqueness_of :id_hotel
  field :codice_tema, type: String
  field :link_cover, type: String
  field :latitudine, type: Float
  field :longitudine, type: Float
  field :telefono, type: String
  field :mail, type: String
  field :sito, type: String
  field :lingua_default_informazioni, type: String
  field :lingua_default_slide, type: String
  embeds_many :slides
  embeds_many :details
  embeds_many :menus
  embeds_many :sponsors, :cascade_callbacks => true
  accepts_nested_attributes_for :menus
  has_mongoid_attached_file :cover,
                            :url => "/system/:fingerprint.:content_type_extension",
                            :styles => {
                                        :original => '470x174!'
                                        } 
  validates_attachment_content_type :cover, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]
  #validates_presence_of :id_hotel, :codice_tema, :link_cover, :latitudine, :longitudine, :telefono, :mail, :sito, :lingua_default_slide, :lingua_default_informazioni
end
