json.array!(@slides) do |slide|
  json.extract! slide, :id, :array_slide
  json.url slide_url(slide, format: :json)
end
