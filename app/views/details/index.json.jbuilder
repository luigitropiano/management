json.array!(@details) do |detail|
  json.extract! detail, :id, :lingua, :nome, :orari, :descrizione
  json.url detail_url(detail, format: :json)
end
