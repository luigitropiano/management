class Slide
  include Mongoid::Document
  embedded_in :hotel, inverse_of: :slidetag
  field :array_slide, type: Array
end
