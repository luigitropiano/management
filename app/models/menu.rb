class Menu
  include Mongoid::Document
  embedded_in :hotel, inverse_of: :menus
  field :id_menu_principale, type: String
  field :posizione_menu_principale, type: Integer
  #embeds_many :sottomenus
end
