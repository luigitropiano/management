class MenusController < ApplicationController
  before_action :load_hotel
  before_action :set_menu, only: [:show, :edit, :update, :destroy]
  before_filter :auth_user

  # GET /menus
  # GET /menus.json
  def index
    @menus = @hotel.menus
  end

  # GET /menus/1
  # GET /menus/1.json
  def show
  end

  # GET /menus/new
  def new
    @menu = @hotel.menus.build
  end

  # GET /menus/1/edit
  def edit
  end

  # POST /menus
  # POST /menus.json
  def create
    @menu = @hotel.menus.build(menu_params)
    respond_to do |format|
      if @menu.save
        if params[:apply_all] == "applica a tutti"
            Hotel.each do |h|
                if h.menus.build(menu_params).save #uso if per sicurezza come fosse try in android
                else
                    format.html { render :new }
                    format.json { render json: @menu.errors, status: :unprocessable_entity }
                end
            end
        end
        #format.html { redirect_to [@hotel, @menu], notice: 'Menu was successfully created.' }
        format.html { redirect_to hotel_menus_url(@hotel) }
        format.json { render :show, status: :created, location: @menu }
      else
        format.html { render :new }
        format.json { render json: @menu.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /menus/1
  # PATCH/PUT /menus/1.json
  def update
    respond_to do |format|
    @nome_menu_vecchio= @menu.id_menu_principale
      if @menu.update_attributes(menu_params)
        if params[:apply_all] == "applica a tutti"
            Hotel.each do |h|
                @menu1 = h.menus.find_by(id_menu_principale: @nome_menu_vecchio)
                @menu1.update_attributes(menu_params)
            end
        end
        #format.html { redirect_to [@hotel, @menu], notice: 'Menu was successfully updated.' }
        format.html { redirect_to hotel_menus_url(@hotel) }
        format.json { head :no_content }
      else
        format.html { render :edit }
        format.json { render json: @menu.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /menus/1
  # DELETE /menus/1.json
  def destroy
    @menu.destroy
    respond_to do |format|
      format.html { redirect_to hotel_menus_url(@hotel) }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_menu
      @menu = @hotel.menus.find(params[:id])
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def menu_params
      params.require(:menu).permit(:id_menu_principale, :posizione_menu_principale)
    end 

    def load_hotel
        @hotel = Hotel.find(params[:hotel_id])
    end

end
