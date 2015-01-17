class Slide
  include Mongoid::Document
  include Mongoid::Paperclip
  embedded_in :hotel, inverse_of: :slides
  embedded_in :element, inverse_of: :slides
  field :numero, type: Integer
  field :lingua, type: String
  #default_scope -> { order_by(:numero => :asc) }
  field :link_slide, type:String
  has_mongoid_attached_file :slide,  
                            :preserve_files => true,
                            :url => "/database/img/:fingerprint.:extension"
  validates_attachment_content_type :slide, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]
end
