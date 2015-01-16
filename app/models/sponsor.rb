class Sponsor
  include Mongoid::Document

  embedded_in :hotel, inverse_of: :sponsors

  field :id_luogo, type: String
  field :dimensione, type: String
  field :posizione, type: Integer
  default_scope -> {asc(:posizione)}
end
