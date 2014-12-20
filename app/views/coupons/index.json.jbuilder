json.array!(@coupons) do |coupon|
  json.extract! coupon, :id, :lingua, :link_coupon
  json.url coupon_url(coupon, format: :json)
end
