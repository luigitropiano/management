json.array!(@slides) do |slide|
  json.extract! slide, :id, :numero, :lingua, :link_slide
  json.url slide_url(slide, format: :json)
end
