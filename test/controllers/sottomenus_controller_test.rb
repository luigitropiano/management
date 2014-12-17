require 'test_helper'

class SottomenusControllerTest < ActionController::TestCase
  setup do
    @sottomenu = sottomenus(:one)
  end

  test "should get index" do
    get :index
    assert_response :success
    assert_not_nil assigns(:sottomenus)
  end

  test "should get new" do
    get :new
    assert_response :success
  end

  test "should create sottomenu" do
    assert_difference('Sottomenu.count') do
      post :create, sottomenu: { id_luogo: @sottomenu.id_luogo, mostra_sconti: @sottomenu.mostra_sconti, partner_hotel: @sottomenu.partner_hotel, posizione_sottomenu: @sottomenu.posizione_sottomenu }
    end

    assert_redirected_to sottomenu_path(assigns(:sottomenu))
  end

  test "should show sottomenu" do
    get :show, id: @sottomenu
    assert_response :success
  end

  test "should get edit" do
    get :edit, id: @sottomenu
    assert_response :success
  end

  test "should update sottomenu" do
    patch :update, id: @sottomenu, sottomenu: { id_luogo: @sottomenu.id_luogo, mostra_sconti: @sottomenu.mostra_sconti, partner_hotel: @sottomenu.partner_hotel, posizione_sottomenu: @sottomenu.posizione_sottomenu }
    assert_redirected_to sottomenu_path(assigns(:sottomenu))
  end

  test "should destroy sottomenu" do
    assert_difference('Sottomenu.count', -1) do
      delete :destroy, id: @sottomenu
    end

    assert_redirected_to sottomenus_path
  end
end
