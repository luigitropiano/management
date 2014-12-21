class Slide
  include Mongoid::Document
  include Mongoid::Paperclip
  embedded_in :hotel, inverse_of: :slides
  embedded_in :element, inverse_of: :slides
  field :numero, type: Integer
  field :lingua, type: String
  field :link_slide, type:String
  has_mongoid_attached_file :image,  
                            :path => ":rails_root/public/system/:class/:id/:style/:basename.:extension",
                            :url => "/system/:class/:id/:style/:basename.:extension"
  validates_attachment_content_type :image, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]
end
