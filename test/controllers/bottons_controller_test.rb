require 'test_helper'

class BottonsControllerTest < ActionController::TestCase
  setup do
    @botton = bottons(:one)
  end

  test "should get index" do
    get :index
    assert_response :success
    assert_not_nil assigns(:bottons)
  end

  test "should get new" do
    get :new
    assert_response :success
  end

  test "should create botton" do
    assert_difference('Botton.count') do
      post :create, botton: { id_bottone: @botton.id_bottone, link_immagine: @botton.link_immagine, tipo: @botton.tipo }
    end

    assert_redirected_to botton_path(assigns(:botton))
  end

  test "should show botton" do
    get :show, id: @botton
    assert_response :success
  end

  test "should get edit" do
    get :edit, id: @botton
    assert_response :success
  end

  test "should update botton" do
    patch :update, id: @botton, botton: { id_bottone: @botton.id_bottone, link_immagine: @botton.link_immagine, tipo: @botton.tipo }
    assert_redirected_to botton_path(assigns(:botton))
  end

  test "should destroy botton" do
    assert_difference('Botton.count', -1) do
      delete :destroy, id: @botton
    end

    assert_redirected_to bottons_path
  end
end
