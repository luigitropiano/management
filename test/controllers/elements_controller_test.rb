require 'test_helper'

class ElementsControllerTest < ActionController::TestCase
  setup do
    @element = elements(:one)
  end

  test "should get index" do
    get :index
    assert_response :success
    assert_not_nil assigns(:elements)
  end

  test "should get new" do
    get :new
    assert_response :success
  end

  test "should create element" do
    assert_difference('Element.count') do
      post :create, element: { dimensione_visuale: @element.dimensione_visuale, id_luogo: @element.id_luogo, latitudine: @element.latitudine, lingua_default_coupon: @element.lingua_default_coupon, lingua_default_informazioni: @element.lingua_default_informazioni, lingua_default_slide: @element.lingua_default_slide, link_cover: @element.link_cover, link_mappa_qr: @element.link_mappa_qr, link_sponsor_big: @element.link_sponsor_big, link_sponsor_medium: @element.link_sponsor_medium, link_sponsor_small: @element.link_sponsor_small, link_web_qr: @element.link_web_qr, longitudine: @element.longitudine, mail: @element.mail, sito: @element.sito, telefono: @element.telefono, tipo: @element.tipo }
    end

    assert_redirected_to element_path(assigns(:element))
  end

  test "should show element" do
    get :show, id: @element
    assert_response :success
  end

  test "should get edit" do
    get :edit, id: @element
    assert_response :success
  end

  test "should update element" do
    patch :update, id: @element, element: { dimensione_visuale: @element.dimensione_visuale, id_luogo: @element.id_luogo, latitudine: @element.latitudine, lingua_default_coupon: @element.lingua_default_coupon, lingua_default_informazioni: @element.lingua_default_informazioni, lingua_default_slide: @element.lingua_default_slide, link_cover: @element.link_cover, link_mappa_qr: @element.link_mappa_qr, link_sponsor_big: @element.link_sponsor_big, link_sponsor_medium: @element.link_sponsor_medium, link_sponsor_small: @element.link_sponsor_small, link_web_qr: @element.link_web_qr, longitudine: @element.longitudine, mail: @element.mail, sito: @element.sito, telefono: @element.telefono, tipo: @element.tipo }
    assert_redirected_to element_path(assigns(:element))
  end

  test "should destroy element" do
    assert_difference('Element.count', -1) do
      delete :destroy, id: @element
    end

    assert_redirected_to elements_path
  end
end
