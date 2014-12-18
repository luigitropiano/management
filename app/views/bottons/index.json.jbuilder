json.array!(@bottons) do |botton|
  json.extract! botton, :id, :id_bottone, :tipo, :link_immagine
  json.url botton_url(botton, format: :json)
end
