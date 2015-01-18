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
    respond_to do |format|


        if params[:apply_all] == "applica a tutti"
            Hotel.each do |h|
                @menu1 = h.menus.find_by(id_menu_principale: @menu.id_menu_principale)
                @sottomenu1 = @menu1.sottomenus.build(menu_params) #uso if come try in android
                if @sottomenu1.save
                else
                    format.html { render :new }
                    format.json { render json: @sottomenu1.errors, status: :unprocessable_entity }
                end
            end
        else #se ho premuto create invece di applica a tutti
            shifta_on_create(@menu.sottomenus, sottomenu_params[:posizione_sottomenu])
            @sottomenu = @menu.sottomenus.build(sottomenu_params)
            if @sottomenu.save
            else
                format.html { render :new }
                format.json { render json: @sottomenu.errors, status: :unprocessable_entity }
            end
        end
        # se sono arrivato qui non ho avuto errori allora:
        format.html { redirect_to hotel_menu_sottomenus_url(@hotel, @menu) }
        format.json { render :show, status: :created, location: @sottomenu }
    end
  end

  # PATCH/PUT /sottomenus/1
  # PATCH/PUT /sottomenus/1.json
  def update
    respond_to do |format|
        if params[:apply_all] == "applica a tutti"
            Hotel.each do |h|
                @menu1 = h.menus.find_by(id_menu_principale: @menu.id_menu_principale)
                @sottomenu1 = @menu1.sottomenus.find_by(id_luogo: @sottomenu.id_luogo)
                if @sottomenu1.update_attributes(sottomenu_params)#uso if come try in android
                else
                    format.html { render :new }
                    format.json { render json: @sottomenu1.errors, status: :unprocessable_entity }
                end
            end
        else
            shifta_on_update(@menu.sottomenus, @sottomenu.posizione_sottomenu, sottomenu_params[:posizione_sottomenu])
            if @sottomenu.update_attributes(sottosottomenu_params)
            else
                format.html { render :new }
                format.json { render json: @sottomenu.errors, status: :unprocessable_entity }
            end
        end
        format.html { redirect_to hotel_menu_sottomenus_url(@hotel, @menu) }
        format.json { head :no_content }
    end
  end

  # DELETE /sottomenus/1
  # DELETE /sottomenus/1.json
  def destroy
    if params[:apply_all] == "applica a tutti"
        @id_sottomenu = @sottomenu.id_luogo #salvo l'id che se no andrebbe perso al destroy
        Hotel.each do |h|
           @menu1 = h.menus.find_by(id_menu_principale: @menu.id_menu_principale)
           @menu1.sottomenus.find_by(id_luogo: @id_sottomenu).destroy
        end
    else 
        shifta_on_destroy(@menu.sottomenus, @sottomenu.posizione_sottomenu)
        @sottomenu.destroy
    end
    respond_to do |format|
      format.html { redirect_to hotel_menu_sottomenus_url(@hotel, @menu) }
      format.json { head :no_content }
    end
  end

  def shifta_on_create(classe, position) 
    @position=position.to_i
    @conflict = classe.find_by(posizione_sottomenu: @position)
      if @conflict != nil
        @position += 1
        shifta_on_create(classe, @position)
        @conflict = classe.find_by(posizione_sottomenu: position.to_i)
        @conflict.posizione_sottomenu += 1
        @conflict.save
      end
  end

  def shifta_on_update(classe, old_position, new_position) 
    @old_position = old_position.to_i
    @new_position = new_position.to_i
    if @new_position < @old_position
      shifta_on_create(classe, @new_position)
    elsif @new_position > @old_position
      @i = @new_position - @old_position
      @i.times  {
      @conflict = classe.find_by(posizione_sottomenu: @old_position + 1)
      @conflict.posizione_sottomenu = @old_position
      @conflict.save
      @old_position += 1
      }
    end
  end

  def shifta_on_destroy(classe, position) 
    @next=position.to_i + 1
    @conflict = classe.find_by(posizione_sottomenu: @next)
      if @conflict != nil
        @position = position.to_i
        @conflict.posizione_sottomenu = @position
        @conflict.save
        shifta_on_destroy(classe, @next)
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
