class Theme
  include Mongoid::Document
  include Mongoid::Paperclip
  field :codice_tema, type: String
  validates_uniqueness_of :codice_tema
  default_scope -> {asc(:codice_tema)}
  field :nome_tema, type: String
  field :sfondo_intestazione, type: String
  field :sfondo_corpo, type: String
  field :sfondo_sponsor, type: String
  field :gradiente_bottone_1, type: String
  field :gradiente_bottone_2, type: String
  field :gradiente_bottone_3, type: String
  field :sfondo_scritta_bottone, type: String
  field :sfondo_info_descrizione, type: String
  field :sfondo_info_chiare, type: String
  field :pattern_intestazione, type: String
  field :pattern_corpo, type: String
  field :pattern_sponsor, type: String
  field :pattern_bottone, type: String
  field :pattern_info_descrizione, type: String

  has_mongoid_attached_file :intestazione,  
                            :preserve_files => true,
                            :url => "/database/img/:fingerprint.:extension"
  validates_attachment_content_type :intestazione, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

  has_mongoid_attached_file :corpo,  
                            :preserve_files => true,
                            :url => "/database/img/:fingerprint.:extension"
  validates_attachment_content_type :corpo, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

  has_mongoid_attached_file :sponsor,  
                            :preserve_files => true,
                            :url => "/database/img/:fingerprint.:extension"
  validates_attachment_content_type :sponsor, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

  has_mongoid_attached_file :bottone,  
                            :preserve_files => true,
                            :url => "/database/img/:fingerprint.:extension"
  validates_attachment_content_type :bottone, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

  has_mongoid_attached_file :info_descrizione,  
                            :preserve_files => true,
                            :url => "/database/img/:fingerprint.:extension"
  validates_attachment_content_type :info_descrizione, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

  validates_presence_of :codice_tema, :nome_tema
end
