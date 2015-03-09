class Coupon
  include Mongoid::Document
  include Mongoid::Paperclip

  embedded_in :element, inverse_of: :coupons

  field :lingua, type: String
  validates_uniqueness_of :lingua
  field :testo, type: String

  field :link_coupon, type: String
  has_mongoid_attached_file :coupon,
                        #:path => ":rails_root/public/database/img/:class/:id/:style/:basename.:extension",
                        :preserve_files => true,
                        #:url => "/database/img/:class/:id/:style/:basename.:extension"
                        :url => "/database/img/:fingerprint.:content_type_extension"
validates_attachment_content_type :coupon, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

end
