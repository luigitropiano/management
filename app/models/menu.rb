class Menu
  include Mongoid::Document
  embedded_in :hotel, inverse_of: :menus
  field :id_menu_principale, type: String
  validates_uniqueness_of :id_menu_principale
  field :posizione_menu_principale, type: Integer
  default_scope -> {asc(:posizione_menu_principale)}
  #validates_uniqueness_of :posizione_menu_principale
  field :tipo, type: String
  embeds_many :sottomenus
  accepts_nested_attributes_for :sottomenus
end
