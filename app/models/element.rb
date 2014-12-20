class Element
  include Mongoid::Document

  embeds_many :details
  embeds_many :slides
  embeds_many :coupons

  field :id_luogo, type: String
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
end
