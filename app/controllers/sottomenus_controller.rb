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
      if params[:apply_all] != nil
        Hotel.each do |h|
          @menu_h = h.menus.find_by(id_menu_principale: @menu.id_menu_principale)
          if @menu_h != nil
              @sottomenu_h = @menu_h.sottomenus.build(sottomenu_params) 
              @sottomenu_h.posizione_sottomenu = shifta_last(@menu_h.sottomenus, sottomenu_params[:posizione_sottomenu])
              if @sottomenu_h.save    #uso if come try in android
              else
                  format.html { render :new }
                  format.json { render json: @current.errors, status: :unprocessable_entity }
              end
          end
      end
      else      #se ho premuto create invece di applica a tutti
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
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
  end

  # PATCH/PUT /sottomenus/1
  # PATCH/PUT /sottomenus/1.json
  def update
    respond_to do |format|
      if params[:apply_all] != nil
        Hotel.each do |h|
          @menu_h = h.menus.find_by(id_menu_principale: @menu.id_menu_principale)
          if @menu_h != nil
            @sottomenu_h = @menu_h.sottomenus.find_by(id_luogo: @sottomenu.id_luogo)
            if @sottomenu_h != nil
                swap_position(@h_menu.sottomenus, @sottomenu_h.posizione_sottomenu, sottomenu_params[:posizione_sottomenu].to_i)
            end
          end
        end
      else
          swap_position(@menu.sottomenus, @sottomenu.posizione_sottomenu, sottomenu_params[:posizione_sottomenu].to_i)
      end
      if @sottomenu.update_attributes(sottomenu_params)      #uso if come try in android
      else
          format.html { render :new }
          format.json { render json: @current_p.errors, status: :unprocessable_entity }
      end
      format.html { redirect_to hotel_menu_sottomenus_url(@hotel, @menu) }
      format.json { head :no_content }
    end
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
  end

  # DELETE /sottomenus/1
  # DELETE /sottomenus/1.json
  def destroy
    if params[:applica] != nil 
        @id_sottomenu = @sottomenu.id_luogo #salvo l'id che se no andrebbe perso al destroy
        Hotel.each do |h|
           @temp = h.menus.find_by(id_menu_principale: @menu.id_menu_principale)
           @current = @temp.sottomenus.find_by(id_luogo: @id_sottomenu)
           if @current != nil
            shifta_on_destroy(@temp.sottomenus, @current.posizione_sottomenu)
            @current.destroy
           end
        end
    else 
        shifta_on_destroy(@menu.sottomenus, @sottomenu.posizione_sottomenu)
        @sottomenu.destroy
    end
    respond_to do |format|
      format.html { redirect_to hotel_menu_sottomenus_url(@hotel, @menu) }
      format.json { head :no_content }
    end
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
  end

  def shifta_on_create(classe, position) 
    @position=position.to_i
    @conflict = classe.find_by(posizione_sottomenu: @position)          # controlla la posizione
      if @conflict != nil                                               # se non è nil => recursion (controlla quella successiva)
        @position += 1                                                  # e poi salva lì
        shifta_on_create(classe, @position)
        @conflict = classe.find_by(posizione_sottomenu: position.to_i)  # nota: questo position.to_i e' diverso da @position!
        @conflict.posizione_sottomenu += 1
        @conflict.save
      end
  end

  def shifta_last(classe, position)
    @prev = position.to_i - 1
    @conflict = classe.find_by(posizione_sottomenu: @prev)          # controlla posizione precedente
    if @conflict == nil and @prev > 0                               # se è nil e maggiore di 0 => recursion
      shifta_last(classe, @prev)
    else                                                            # quando non è più nil o è 0 shifta_on_create per sicurezza (nel caso esce subito) 
      shifta_on_create(classe, position.to_i)                       # e ritorna la posizione in cui salvare
      return position.to_i
    end
  end

  def shifta_on_destroy(classe, position) 
    @next=position + 1
    @conflict = classe.find_by(posizione_sottomenu: @next)
      if @conflict != nil
        @position = position
        @conflict.posizione_sottomenu = @position
        @conflict.save
        shifta_on_destroy(classe, @next)
      end
  end

  def swap_position(classe, old_position, new_position)
      @current, @next, @prev = old_position, old_position + 1, old_position - 1
      if classe.find_by(posizione_sottomenu: new_position) == nil
          @position = shifta_last(classe, new_position)
          classe.find_by(posizione_sottomenu: @current).posizione_sottomenu = @position 
          shifta_on_destroy(classe, old_position)
      elsif new_position > old_position
          while @current != new_position and classe.find_by(posizione_sottomenu: @next) != nil
              @current_p = classe.find_by(posizione_sottomenu: @current)
              @next_p = classe.find_by(posizione_sottomenu: @next)
              @current_p.posizione_sottomenu, @next_p.posizione_sottomenu = @next_p.posizione_sottomenu, @current_p.posizione_sottomenu
              @current += 1
              @next = @current + 1
              if @next_p.update_attributes(sottomenu_params)      #uso if come try in android
              else
                format.html { render :new }
                format.json { render json: @current_p.errors, status: :unprocessable_entity }
              end
          end
      elsif new_position < old_position
          while @current != new_position and classe.find_by(posizione_sottomenu: @prev) != nil
              @current_p = classe.find_by(posizione_sottomenu: @current)
              @prev_p = classe.find_by(posizione_sottomenu: @prev)
              @current_p.posizione_sottomenu, @prev_p.posizione_sottomenu = @prev_p.posizione_sottomenu, @current_p.posizione_sottomenu
              @current -= 1
              @prev = @current - 1
              if @prev_p.update_attributes(sottomenu_params)      #uso if come try in android
              else
                format.html { render :new }
                format.json { render json: @current_p.errors, status: :unprocessable_entity }
              end
          end
      end
#      if @curent_p.update_attributes(sottomenu_params)      #uso if come try in android
#      else
#          format.html { render :new }
#          format.json { render json: @current_p.errors, status: :unprocessable_entity }
#      end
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

