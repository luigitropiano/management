require 'test_helper'

class ThemesControllerTest < ActionController::TestCase
  setup do
    @theme = themes(:one)
  end

  test "should get index" do
    get :index
    assert_response :success
    assert_not_nil assigns(:themes)
  end

  test "should get new" do
    get :new
    assert_response :success
  end

  test "should create theme" do
    assert_difference('Theme.count') do
      post :create, theme: { codice_tema: @theme.codice_tema, gradiente_bottone_1: @theme.gradiente_bottone_1, gradiente_bottone_2: @theme.gradiente_bottone_2, gradiente_bottone_3: @theme.gradiente_bottone_3, nome_tema: @theme.nome_tema, pattern_bottone: @theme.pattern_bottone, pattern_bottone_content_type: @theme.pattern_bottone_content_type, pattern_bottone_file_name: @theme.pattern_bottone_file_name, pattern_bottone_file_size: @theme.pattern_bottone_file_size, pattern_bottone_fingerprint: @theme.pattern_bottone_fingerprint, pattern_bottone_updated_at: @theme.pattern_bottone_updated_at, pattern_corpo: @theme.pattern_corpo, pattern_corpo_content_type: @theme.pattern_corpo_content_type, pattern_corpo_file_name: @theme.pattern_corpo_file_name, pattern_corpo_file_size: @theme.pattern_corpo_file_size, pattern_corpo_fingerprint: @theme.pattern_corpo_fingerprint, pattern_corpo_updated_at: @theme.pattern_corpo_updated_at, pattern_info_descrizione: @theme.pattern_info_descrizione, pattern_info_descrizione_content_type: @theme.pattern_info_descrizione_content_type, pattern_info_descrizione_file_size: @theme.pattern_info_descrizione_file_size, pattern_info_descrizione_fingerprint: @theme.pattern_info_descrizione_fingerprint, pattern_info_descrizione_updated_at: @theme.pattern_info_descrizione_updated_at, pattern_intestazione: @theme.pattern_intestazione, pattern_intestazione_content_type: @theme.pattern_intestazione_content_type, pattern_intestazione_file_name: @theme.pattern_intestazione_file_name, pattern_intestazione_file_size: @theme.pattern_intestazione_file_size, pattern_intestazione_fingerprint: @theme.pattern_intestazione_fingerprint, pattern_intestazione_updated_at: @theme.pattern_intestazione_updated_at, pattern_sponsor: @theme.pattern_sponsor, pattern_sponsor_content_type: @theme.pattern_sponsor_content_type, pattern_sponsor_file_name: @theme.pattern_sponsor_file_name, pattern_sponsor_file_size: @theme.pattern_sponsor_file_size, pattern_sponsor_fingerprint: @theme.pattern_sponsor_fingerprint, pattern_sponsor_updated_at: @theme.pattern_sponsor_updated_at, sfondo_corpo: @theme.sfondo_corpo, sfondo_info_chiare: @theme.sfondo_info_chiare, sfondo_info_descrizione: @theme.sfondo_info_descrizione, sfondo_intestazione: @theme.sfondo_intestazione, sfondo_scritta_bottone: @theme.sfondo_scritta_bottone, sfondo_sponsor: @theme.sfondo_sponsor }
    end

    assert_redirected_to theme_path(assigns(:theme))
  end

  test "should show theme" do
    get :show, id: @theme
    assert_response :success
  end

  test "should get edit" do
    get :edit, id: @theme
    assert_response :success
  end

  test "should update theme" do
    patch :update, id: @theme, theme: { codice_tema: @theme.codice_tema, gradiente_bottone_1: @theme.gradiente_bottone_1, gradiente_bottone_2: @theme.gradiente_bottone_2, gradiente_bottone_3: @theme.gradiente_bottone_3, nome_tema: @theme.nome_tema, pattern_bottone: @theme.pattern_bottone, pattern_bottone_content_type: @theme.pattern_bottone_content_type, pattern_bottone_file_name: @theme.pattern_bottone_file_name, pattern_bottone_file_size: @theme.pattern_bottone_file_size, pattern_bottone_fingerprint: @theme.pattern_bottone_fingerprint, pattern_bottone_updated_at: @theme.pattern_bottone_updated_at, pattern_corpo: @theme.pattern_corpo, pattern_corpo_content_type: @theme.pattern_corpo_content_type, pattern_corpo_file_name: @theme.pattern_corpo_file_name, pattern_corpo_file_size: @theme.pattern_corpo_file_size, pattern_corpo_fingerprint: @theme.pattern_corpo_fingerprint, pattern_corpo_updated_at: @theme.pattern_corpo_updated_at, pattern_info_descrizione: @theme.pattern_info_descrizione, pattern_info_descrizione_content_type: @theme.pattern_info_descrizione_content_type, pattern_info_descrizione_file_size: @theme.pattern_info_descrizione_file_size, pattern_info_descrizione_fingerprint: @theme.pattern_info_descrizione_fingerprint, pattern_info_descrizione_updated_at: @theme.pattern_info_descrizione_updated_at, pattern_intestazione: @theme.pattern_intestazione, pattern_intestazione_content_type: @theme.pattern_intestazione_content_type, pattern_intestazione_file_name: @theme.pattern_intestazione_file_name, pattern_intestazione_file_size: @theme.pattern_intestazione_file_size, pattern_intestazione_fingerprint: @theme.pattern_intestazione_fingerprint, pattern_intestazione_updated_at: @theme.pattern_intestazione_updated_at, pattern_sponsor: @theme.pattern_sponsor, pattern_sponsor_content_type: @theme.pattern_sponsor_content_type, pattern_sponsor_file_name: @theme.pattern_sponsor_file_name, pattern_sponsor_file_size: @theme.pattern_sponsor_file_size, pattern_sponsor_fingerprint: @theme.pattern_sponsor_fingerprint, pattern_sponsor_updated_at: @theme.pattern_sponsor_updated_at, sfondo_corpo: @theme.sfondo_corpo, sfondo_info_chiare: @theme.sfondo_info_chiare, sfondo_info_descrizione: @theme.sfondo_info_descrizione, sfondo_intestazione: @theme.sfondo_intestazione, sfondo_scritta_bottone: @theme.sfondo_scritta_bottone, sfondo_sponsor: @theme.sfondo_sponsor }
    assert_redirected_to theme_path(assigns(:theme))
  end

  test "should destroy theme" do
    assert_difference('Theme.count', -1) do
      delete :destroy, id: @theme
    end

    assert_redirected_to themes_path
  end
end
