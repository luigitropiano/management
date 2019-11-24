class Element
  include Mongoid::Document
  include Mongoid::Paperclip
  embeds_many :details
  embeds_many :slides
  embeds_many :coupons
  field :indirizzo, type: String
  field :coordinates, :type => Array
  include Geocoder::Model::Mongoid
  geocoded_by :indirizzo # can also be an IP address
  after_validation :geocode
  field :id_elemento, type: String
  default_scope -> {asc(:id_elemento)}
  validates_uniqueness_of :id_elemento
  field :tipo, type: String 
  field :dimensione_visuale, type: String
  field :link_cover, type: String
  field :link_sponsor_small, type: String
  field :link_sponsor_medium, type: String
  field :link_sponsor_big, type: String
  field :link_web_qr, type: String
  field :link_mappa_qr, type: String
  field :link_coupon_qr, type: String
  field :latitudine, type: String
  field :longitudine, type: String
  field :telefono, type: String
  field :mail, type: String
  field :sito, type: String
  field :lingua_default_informazioni, type: String
  field :lingua_default_slide, type: String
  field :lingua_default_coupon, type: String
  has_mongoid_attached_file :cover,
                            :url => "/database/img/:fingerprint.:extension",
                            :preserve_files => true,
                            :styles => {
                                        :original => '315x185!'
                                        } 
  validates_attachment_content_type :cover, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

  has_mongoid_attached_file :sponsor_small,
                            :url => "/database/img/:fingerprint.:extension",
                            :preserve_files => true,
                            :styles => {
                                        :original => '262x203!'
                                        } 
  validates_attachment_content_type :sponsor_small, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

  has_mongoid_attached_file :sponsor_medium,
                            :url => "/database/img/:fingerprint.:extension",
                            :preserve_files => true,
                            :styles => {
                                        :original => '565x130!'
                                        } 
  validates_attachment_content_type :sponsor_medium, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

  has_mongoid_attached_file :sponsor_large,
                            :url => "/database/img/:fingerprint.:extension",
                            :preserve_files => true,
                            :styles => {
                                        :original => '565x260!'
                                        } 
  validates_attachment_content_type :sponsor_large, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

  has_mongoid_attached_file :web_qr,
                            :preserve_files => true,
                            :url => "/database/img/:fingerprint.:extension"
  validates_attachment_content_type :web_qr, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

  has_mongoid_attached_file :map_qr,
                            :preserve_files => true,
                            :url => "/database/img/:fingerprint.:extension"
  validates_attachment_content_type :map_qr, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

  has_mongoid_attached_file :coupon_qr,
                            :preserve_files => true,
                            :url => "/database/img/:fingerprint.:extension"
  validates_attachment_content_type :coupon_qr, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]


  validates_presence_of :id_elemento, :cover, :lingua_default_slide, :indirizzo, :tipo, :lingua_default_informazioni
end
