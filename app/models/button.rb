class Button
  include Mongoid::Document
  include Mongoid::Paperclip
  embeds_many :details
  field :id_bottone, type: String
  default_scope -> {asc(:id_bottone)}
  field :tipo, type: String
  field :link_immagine, type: String
#immagine da mettere dentro al bottone del menu,non si può sapere la grandezza.
  has_mongoid_attached_file :immagine,  
                            :preserve_files => true,
                            :url => "/database/img/:fingerprint.:extension"
  validates_attachment_content_type :immagine, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

end
