json.array!(@sottomenus) do |sottomenu|
  json.extract! sottomenu, :id, :id_luogo, :posizione_sottomenu, :partner_hotel, :mostra_sconti
  json.url sottomenu_url(sottomenu, format: :json)
end
