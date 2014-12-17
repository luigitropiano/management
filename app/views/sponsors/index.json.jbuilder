json.array!(@sponsors) do |sponsor|
  json.extract! sponsor, :id, :id_luogo, :dimensione, :posizione
  json.url sponsor_url(sponsor, format: :json)
end
