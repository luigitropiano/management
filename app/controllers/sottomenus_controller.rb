class SottomenusController < ApplicationController
  before_action :load_variables
  before_action :set_sottomenu, only: [:show, :edit, :update, :destroy]
  before_filter :auth_user

  # GET /sottomenus
  # GET /sottomenus.json
  def index
    @sottomenus = @menu.sottomenus
  end

  # GET /sottomenus/1
  # GET /sottomenus/1.json
  def show
  end

  # GET /sottomenus/new
  def new
    @sottomenu = @menu.sottomenus.build
  end

  # GET /sottomenus/1/edit
  def edit
  end

  # POST /sottomenus
  # POST /sottomenus.json
  def create
    @sottomenu = @menu.sottomenus.build(sottomenu_params)

    respond_to do |format|
      if @sottomenu.save
        if params[:apply_all] == "applica a tutti"
            Hotel.each do |h|
                @menu1 = h.menus.find_by(id_menu_principale: @menu.id_menu_principale)
                if @menu1.sottomenus.build(menu_params).save #uso if come try in android
                else
                    format.html { render :new }
                    format.json { render json: @menu.errors, status: :unprocessable_entity }
                end
            end
        end
       #format.html { redirect_to [@hotel, @menu, @sottomenu], notice: 'Sottomenu was successfully created.' }
        format.html { redirect_to hotel_menu_sottomenus_url(@hotel, @menu) }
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
        if params[:apply_all] == "applica a tutti"
            Hotel.each do |h|
                @menu1 = h.menus.find_by(id_menu_principale: @menu.id_menu_principale)
                @sottomenu1 = @menu1.sottomenus.find_by(id_luogo: @sottomenu.id_luogo)
                if @sottomenu1.update_attributes(sottomenu_params)#uso if per sicurezza come try in android
                else
                    format.html { render :new }
                    format.json { render json: @menu.errors, status: :unprocessable_entity }
                end
            end
        end
        #format.html { redirect_to [@hotel, @menu, @sottomenu], notice: 'Sottomenu was successfully updated.' }
        format.html { redirect_to hotel_menu_sottomenus_url(@hotel, @menu) }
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
      format.html { redirect_to hotel_menu_sottomenus_url(@hotel, @menu) }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_sottomenu
      @sottomenu = @menu.sottomenus.find(params[:id])
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def sottomenu_params
      params.require(:sottomenu).permit(:id_luogo, :posizione_sottomenu, :partner_hotel, :mostra_sconti)
    end

    def load_variables
        @hotel = Hotel.find(params[:hotel_id])
        @menu = @hotel.menus.find(params[:menu_id])
    end
end
