class Slide
  include Mongoid::Document
  embedded_in :hotel, inverse_of: :slides
  field :array_slide, type: Array
end
