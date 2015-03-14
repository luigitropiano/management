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
      post :create, theme: { codice_tema: @theme.codice_tema, gradiente_bottone_1: @theme.gradiente_bottone_1, gradiente_bottone_2: @theme.gradiente_bottone_2, gradiente_bottone_3: @theme.gradiente_bottone_3, nome_tema: @theme.nome_tema, pattern_bottone: @theme.pattern_bottone, pattern_corpo: @theme.pattern_corpo, pattern_info_descrizione: @theme.pattern_info_descrizione, pattern_intestazione: @theme.pattern_intestazione, pattern_sponsor: @theme.pattern_sponsor, sfondo_corpo: @theme.sfondo_corpo, sfondo_info_chiare: @theme.sfondo_info_chiare, sfondo_info_descrizione: @theme.sfondo_info_descrizione, sfondo_intestazione: @theme.sfondo_intestazione, sfondo_scritta_bottone: @theme.sfondo_scritta_bottone, sfondo_sponsor: @theme.sfondo_sponsor }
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
    patch :update, id: @theme, theme: { codice_tema: @theme.codice_tema, gradiente_bottone_1: @theme.gradiente_bottone_1, gradiente_bottone_2: @theme.gradiente_bottone_2, gradiente_bottone_3: @theme.gradiente_bottone_3, nome_tema: @theme.nome_tema, pattern_bottone: @theme.pattern_bottone, pattern_corpo: @theme.pattern_corpo, pattern_info_descrizione: @theme.pattern_info_descrizione, pattern_intestazione: @theme.pattern_intestazione, pattern_sponsor: @theme.pattern_sponsor, sfondo_corpo: @theme.sfondo_corpo, sfondo_info_chiare: @theme.sfondo_info_chiare, sfondo_info_descrizione: @theme.sfondo_info_descrizione, sfondo_intestazione: @theme.sfondo_intestazione, sfondo_scritta_bottone: @theme.sfondo_scritta_bottone, sfondo_sponsor: @theme.sfondo_sponsor }
    assert_redirected_to theme_path(assigns(:theme))
  end

  test "should destroy theme" do
    assert_difference('Theme.count', -1) do
      delete :destroy, id: @theme
    end

    assert_redirected_to themes_path
  end
end
