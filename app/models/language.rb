class Language
  include Mongoid::Document
  include Mongoid::Paperclip
  field :lingua, type: String
  field :numero, type: Integer
  default_scope -> {asc(:numero)}
  field :nome, type: String
  field :link_bandiera, type: String
  has_mongoid_attached_file :bandiera,
                            :preserve_files => true,
                            :url => "/database/img/:fingerprint.:extension"#,
                            #:styles => {
                            #            :original => '470x174!'
                            #            } 
 
  validates_attachment_content_type :bandiera, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]
end
