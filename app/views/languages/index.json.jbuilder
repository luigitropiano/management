json.array!(@languages) do |language|
  json.extract! language, :id, :lingua, :numero, :nome, :link_bandiera
  json.url language_url(language, format: :json)
end
