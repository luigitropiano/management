class Coupon
  include Mongoid::Document

  embedded_in :element, inverse_of: :coupons

  field :lingua, type: String
  field :link_coupon, type: String
end
