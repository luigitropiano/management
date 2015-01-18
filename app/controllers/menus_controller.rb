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
    respond_to do |format|
        if params[:apply_all] == "applica a tutti"
            Hotel.each do |h|
                @menu1 = h.menus.build(menu_params)
                if @menu1.save #uso if come fosse try in android
                else
                    format.html { render :new }
                    format.json { render json: @menu1.errors, status: :unprocessable_entity }
                end
            end
        else #se ho premuto create invece di applica a tutti
            shifta_on_create(@hotel.menus, menu_params[:posizione_menu_principale])
            @menu = @hotel.menus.build(menu_params)
            if @menu.save
            else
                format.html { render :new }
                format.json { render json: @menu.errors, status: :unprocessable_entity }
            end
        end
        # se sono arrivato qui non ho avuto errori allora:
        format.html { redirect_to hotel_menus_url(@hotel) }
        format.json { render :show, status: :created, location: @menu }
    end
  end

  # PATCH/PUT /menus/1
  # PATCH/PUT /menus/1.json
  def update
    respond_to do |format|
        if params[:apply_all] == "applica a tutti"
            Hotel.each do |h|
                @menu1 = h.menus.find_by(id_menu_principale: @menu.id_menu_principale)
                if @menu1.update_attributes(menu_params)
                else
                    format.html { render :edit }
                    format.json { render json: @menu1.errors, status: :unprocessable_entity }
                end 
            end
            format.html { redirect_to hotel_menus_url(@hotel) }
            format.json { head :no_content }
        else 
            shifta_on_update(@hotel.menus, @menu.posizione_menu_principale, menu_params[:posizione_menu_principale])
            if @menu.update_attributes(menu_params)
            else
                format.html { render :edit }
                format.json { render json: @menu.errors, status: :unprocessable_entity }
            end
        end
        # se sono arrivato qui non ho avuto errori allora:
        format.html { redirect_to hotel_menus_url(@hotel) }
        format.json { head :no_content }
    end
  end

  # DELETE /menus/1
  # DELETE /menus/1.json
  def destroy
    if params[:apply_all] == "applica a tutti"
        @id_menu = @menu.id_menu_principale
        Hotel.each do |h|
            h.menus.find_by(id_menu_principale: @id_menu).destroy
        end
    else 
        shifta_on_destroy(@hotel.menus, @menu.posizione_menu_principale)
        @menu.destroy
    end
    respond_to do |format|
      format.html { redirect_to hotel_menus_url(@hotel) }
      format.json { head :no_content }
    end
  end

  def shifta_on_create(classe, position) 
    @position=position.to_i
    @conflict = classe.find_by(posizione_menu_principale: @position)
      if @conflict != nil
        @position += 1
        shifta_on_create(classe, @position)
        @conflict = classe.find_by(posizione_menu_principale: position.to_i)
        @conflict.posizione_menu_principale += 1
        @conflict.save
      end
  end

#  def shifta(classe, position) 
#    @classe=classe
#    @position=position.to_i
#    @classe.each do |a|
#      if a.posizione_menu_principale >= @position
#        a.posizione_menu_principale += 1
#        a.save
#      end
#    end
#  end

  def shifta_on_update(classe, old_position, new_position) 
    @old_position = old_position.to_i
    @new_position = new_position.to_i
    if @new_position < @old_position
      shifta_on_create(classe, @new_position)
    elsif @new_position > @old_position
      @i = @new_position - @old_position
      @i.times  {
      @conflict = classe.find_by(posizione_menu_principale: @old_position + 1)
      @conflict.posizione_menu_principale = @old_position
      @conflict.save
      @old_position += 1
      }
    end
  end

  def shifta_on_destroy(classe, position) 
    @next=position.to_i + 1
    @conflict = classe.find_by(posizione_menu_principale: @next)
      if @conflict != nil
        @position = position.to_i
        @conflict.posizione_menu_principale = @position
        @conflict.save
        shifta_on_destroy(classe, @next)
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
