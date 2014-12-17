json.array!(@menus) do |menu|
  json.extract! menu, :id, :id_menu_principale, :posizione_menu_principale
  json.url menu_url(menu, format: :json)
end
