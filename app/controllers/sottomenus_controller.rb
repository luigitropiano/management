class SottomenusController < ApplicationController
  before_action :load_hotel
  before_action :set_sottomenu, only: [:show, :edit, :update, :destroy]

  # GET /sottomenus
  # GET /sottomenus.json
  def index
    @sottomenus = @hotel.sottomenus
  end

  # GET /sottomenus/1
  # GET /sottomenus/1.json
  def show
  end

  # GET /sottomenus/new
  def new
    @sottomenu = @hotel.sottomenus.build
    #@sottomenu = @hotel.sottomenus.build
  end

  # GET /sottomenus/1/edit
  def edit
  end

  # POST /sottomenus
  # POST /sottomenus.json
  def create
    @sottomenu = @hotel.sottomenus.build(sottomenu_params)

    respond_to do |format|
      if @sottomenu.save
        format.html { redirect_to [@verohotel, @hotel, @sottomenu], notice: 'Sottomenu was successfully created.' }
        format.json { render :show, status: :created, location: @sottomenu }
      else
        format.html { render :new }
        format.json { render json: @sottomenu.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /sottomenus/1
  # PATCH/PUT /sottomenus/1.json
  def update
    respond_to do |format|
      if @sottomenu.update_attributes(sottomenu_params)
        format.html { redirect_to [@verohotel, @hotel, @sottomenu], notice: 'Sottomenu was successfully updated.' }
        format.json { head :no_content }
      else
        format.html { render :edit }
        format.json { render json: @sottomenu.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /sottomenus/1
  # DELETE /sottomenus/1.json
  def destroy
    @sottomenu.destroy
    respond_to do |format|
      format.html { redirect_to hotel_menu_sottomenus_url(@verohotel, @hotel) }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_sottomenu
      @sottomenu = @hotel.sottomenus.find(params[:id])
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def sottomenu_params
      params.require(:sottomenu).permit(:id_luogo, :posizione_sottomenu, :partner_hotel, :mostra_sconti)
    end
    def load_hotel
       # @hotel = Hotel.menus_attributes = {
        #      "0" => { menu_id: params[:menu_id] }
       # }
        @hotel = Hotel.find(params[:hotel_id]).menus.find(params[:menu_id])
        @verohotel = Hotel.find(params[:hotel_id])
    #    @hotel = @hotel.find(params[:hotel_id])
    end



end
