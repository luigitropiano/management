require 'test_helper'

class HotelsControllerTest < ActionController::TestCase
  setup do
    @hotel = hotels(:one)
  end

  test "should get index" do
    get :index
    assert_response :success
    assert_not_nil assigns(:hotels)
  end

  test "should get new" do
    get :new
    assert_response :success
  end

  test "should create hotel" do
    assert_difference('Hotel.count') do
      post :create, hotel: { codice_tema: @hotel.codice_tema, id_hotel: @hotel.id_hotel, latitudine: @hotel.latitudine, lingua_default_informazioni: @hotel.lingua_default_informazioni, lingua_default_slide: @hotel.lingua_default_slide, link_cover: @hotel.link_cover, longitudine: @hotel.longitudine, mail: @hotel.mail, sito: @hotel.sito, telefono: @hotel.telefono }
    end

    assert_redirected_to hotel_path(assigns(:hotel))
  end

  test "should show hotel" do
    get :show, id: @hotel
    assert_response :success
  end

  test "should get edit" do
    get :edit, id: @hotel
    assert_response :success
  end

  test "should update hotel" do
    patch :update, id: @hotel, hotel: { codice_tema: @hotel.codice_tema, id_hotel: @hotel.id_hotel, latitudine: @hotel.latitudine, lingua_default_informazioni: @hotel.lingua_default_informazioni, lingua_default_slide: @hotel.lingua_default_slide, link_cover: @hotel.link_cover, longitudine: @hotel.longitudine, mail: @hotel.mail, sito: @hotel.sito, telefono: @hotel.telefono }
    assert_redirected_to hotel_path(assigns(:hotel))
  end

  test "should destroy hotel" do
    assert_difference('Hotel.count', -1) do
      delete :destroy, id: @hotel
    end

    assert_redirected_to hotels_path
  end
end
