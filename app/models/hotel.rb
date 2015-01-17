class Hotel
  include Mongoid::Document
  include Mongoid::Paperclip
  field :id_hotel, type: String
  validates_uniqueness_of :id_hotel
  default_scope -> {asc(:id_hotel)}
  field :codice_tema, type: String, default: ->{ "Grigio" }
  field :link_cover, type: String
  field :latitudine, type: Float
  field :longitudine, type: Float
  field :telefono, type: String
  field :mail, type: String
  field :sito, type: String
  field :lingua_default_informazioni, type: String, default: ->{ "en" }
  field :lingua_default_slide, type: String, default: ->{ "en" }
  field :coordinates, :type => Array
  field :indirizzo, type: String
  include Geocoder::Model::Mongoid
  geocoded_by :indirizzo # can also be an IP address
  after_validation :geocode
  embeds_many :slides
  embeds_many :details
  embeds_many :menus
  embeds_many :sponsors, :cascade_callbacks => true
  accepts_nested_attributes_for :menus
  has_mongoid_attached_file :cover,
                            :url => "/database/img/:fingerprint.:content_type_extension",
                            :preserve_files => true,
                            :styles => {
                                        :original => '470x174!'
                                        } 
  validates_attachment_content_type :cover, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]
  validates_presence_of :codice_tema, :cover, :lingua_default_slide, :id_hotel, :lingua_default_informazioni, :indirizzo
end
