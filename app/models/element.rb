class Element
  include Mongoid::Document
  include Mongoid::Paperclip
  embeds_many :details
  embeds_many :slides
  embeds_many :coupons
  field :id_elemento, type: String
  field :tipo, type: String 
  field :dimensione_visuale, type: String
  field :link_cover, type: String
  field :link_sponsor_small, type: String
  field :link_sponsor_medium, type: String
  field :link_sponsor_big, type: String
  field :link_web_qr, type: String
  field :link_mappa_qr, type: String
  field :latitudine, type: String
  field :longitudine, type: String
  field :telefono, type: String
  field :mail, type: String
  field :sito, type: String
  field :lingua_default_informazioni, type: String
  field :lingua_default_slide, type: String
  field :lingua_default_coupon, type: String
  has_mongoid_attached_file :cover,
                            :path => ":rails_root/public/system/:class/:id/cover/:basename.:extension",
                            :url => "/system/:class/:id/cover/:basename.:extension",
                            :styles => {
                                        :original => '315x185!'
                                        #:original => ['1920x1680>', :jpg],
                                        #:small    => ['100x100#',   :jpg],
                                        #:medium   => ['250x250',    :jpg],
                                        #:large    => ['500x500>',   :jpg]
                                        } 
  validates_attachment_content_type :cover, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

  has_mongoid_attached_file :sponsor_small,
                            :path => ":rails_root/public/system/:class/:id/sponsor/small/:basename.:extension",
                            :url => "/system/:class/:id/sponsor/small/:basename.:extension",
                            :styles => {
                                        :original => '262x203!'
                                        #:original => ['1920x1680>', :jpg],
                                        #:small    => ['100x100#',   :jpg],
                                        #:medium   => ['250x250',    :jpg],
                                        #:large    => ['500x500>',   :jpg]
                                        } 
  validates_attachment_content_type :sponsor_small, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

  has_mongoid_attached_file :sponsor_medium,
                            :path => ":rails_root/public/system/:class/:id/sponsor/medium/:basename.:extension",
                            :url => "/system/:class/:id/sponsor/medium/:basename.:extension",
                            :styles => {
                                        :original => '565x130!'
                                        #:original => ['1920x1680>', :jpg],
                                        #:small    => ['100x100#',   :jpg],
                                        #:medium   => ['250x250',    :jpg],
                                        #:large    => ['500x500>',   :jpg]
                                        } 
  validates_attachment_content_type :sponsor_medium, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

  has_mongoid_attached_file :sponsor_large,
                            :path => ":rails_root/public/system/:class/:id/sponsor/large/:basename.:extension",
                            :url => "/system/:class/:id/sponsor/large/:basename.:extension",
                            :styles => {
                                        :original => '565x260!'
                                        #:original => ['1920x1680>', :jpg],
                                        #:small    => ['100x100#',   :jpg],
                                        #:medium   => ['250x250',    :jpg],
                                        #:large    => ['500x500>',   :jpg]
                                        } 
  validates_attachment_content_type :sponsor_large, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

  has_mongoid_attached_file :qr_web,
                            :path => ":rails_root/public/system/:class/:id/qr/web/:basename.:extension",
                            :url => "/system/:class/:id/qr/web/:basename.:extension",
                            :styles => {
                                        #:original => '565x260!'
                                        #:original => ['1920x1680>', :jpg],
                                        #:small    => ['100x100#',   :jpg],
                                        #:medium   => ['250x250',    :jpg],
                                        #:large    => ['500x500>',   :jpg]
                                        } 
  validates_attachment_content_type :qr_web, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

  has_mongoid_attached_file :qr_map,
                            :path => ":rails_root/public/system/:class/:id/qr/map/:basename.:extension",
                            :url => "/system/:class/:id/qr/map/:basename.:extension",
                            :styles => {
                                        #:original => '565x260!'
                                        #:original => ['1920x1680>', :jpg],
                                        #:small    => ['100x100#',   :jpg],
                                        #:medium   => ['250x250',    :jpg],
                                        #:large    => ['500x500>',   :jpg]
                                        } 
  validates_attachment_content_type :qr_map, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

end
