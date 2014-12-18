json.array!(@buttons) do |button|
  json.extract! button, :id, :id_bottone, :tipo, :link_immagine
  json.url button_url(button, format: :json)
end
