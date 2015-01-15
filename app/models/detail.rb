class Detail
  include Mongoid::Document
  embedded_in :hotel, inverse_of: :details
  embedded_in :botton, inverse_of: :details
  embedded_in :element, inverse_of: :details
  field :lingua, type: String
  validates_uniqueness_of :lingua
  field :nome, type: String
  field :orari, type: String
  field :descrizione, type: String
end
