json.array!(@elements) do |element|
  json.extract! element, :id, :id_luogo, :tipo, :dimensione_visuale, :link_cover, :link_sponsor_small, :link_sponsor_medium, :link_sponsor_big, :link_web_qr, :link_mappa_qr, :latitudine, :longitudine, :telefono, :mail, :sito, :lingua_default_informazioni, :lingua_default_slide, :lingua_default_coupon
  json.url element_url(element, format: :json)
end
