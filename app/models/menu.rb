class Menu
  include Mongoid::Document
  embedded_in :hotel, inverse_of: :menus
  field :id_menu_principale, type: String
  field :posizione_menu_principale, type: Integer
  #default_scope -> {asc(:posizione_menu_principale)}
  #default_scope -> { order_by(:posizione_menu_principale => :asc) }
  validates_uniqueness_of :posizione_menu_principale
  embeds_many :sottomenus
  accepts_nested_attributes_for :sottomenus
end
