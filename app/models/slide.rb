class Slide
  include Mongoid::Document
  embedded_in :hotel, inverse_of: :slides
  embedded_in :element, inverse_of: :slides
  field :numero, type: Integer
  field :lingua, type: String
  field :link_slide, type:String
end
