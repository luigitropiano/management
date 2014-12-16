json.array!(@hotels) do |hotel|
  json.extract! hotel, :id, :id_hotel, :codice_tema, :link_cover, :latitudine, :longitudine, :telefono, :mail, :sito, :lingua_default_informazioni, :lingua_default_slide
  json.url hotel_url(hotel, format: :json)
end
