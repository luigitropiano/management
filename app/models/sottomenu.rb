class Sottomenu
  include Mongoid::Document
  include Mongoid::Attributes::Dynamic
  field :id_luogo, type: String
  field :posizione_sottomenu, type: Integer
#  validates_uniqueness_of :posizione_sottomenu
#  default_scope -> {asc(:posizione_sottomenu)}
  field :partner_hotel, type: Mongoid::Boolean
  field :mostra_sconti, type: Mongoid::Boolean
  embedded_in :menu, inverse_of: :sottomenus
end
