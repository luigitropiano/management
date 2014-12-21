class Button
  include Mongoid::Document
  include Mongoid::Paperclip
  embeds_many :details
  field :id_bottone, type: String
  field :tipo, type: String
  field :link_immagine, type: String
#immagine da mettere dentro al bottone del menu,non si può sapere la grandezza.
  has_mongoid_attached_file :image,  
                            :path => ":rails_root/public/system/:class/:id/:style/:basename.:extension",
                            :url => "/system/:class/:id/:style/:basename.:extension"
  validates_attachment_content_type :image, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

end
