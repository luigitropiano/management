class Coupon
  include Mongoid::Document
  include Mongoid::Paperclip

  embedded_in :element, inverse_of: :coupons

  field :lingua, type: String
  validates_uniqueness_of :lingua
  field :testo, type: String

end
