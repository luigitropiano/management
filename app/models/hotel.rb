class Hotel
  include Mongoid::Document
  include Mongoid::Paperclip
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
  embeds_many :slides
  embeds_many :details
  embeds_many :menus
  embeds_many :sponsors, :cascade_callbacks => true
  accepts_nested_attributes_for :menus
  has_mongoid_attached_file :image,
                            :path => ":rails_root/public/system/:class/:id/:style/:basename.:extension",
                            :url => "/system/:class/:id/:style/:basename.:extension",
                            :styles => {
                                        :cover_dimension => '470x174!'
                                        #:original => ['1920x1680>', :jpg],
                                        #:small    => ['100x100#',   :jpg],
                                        #:medium   => ['250x250',    :jpg],
                                        #:large    => ['500x500>',   :jpg]
                                        } 
  validates_attachment_content_type :image, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]
end
