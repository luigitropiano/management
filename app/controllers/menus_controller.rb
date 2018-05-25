class MenusController < ApplicationController
    before_action :load_hotel
    before_action :set_menu, only: [:show, :edit, :update, :destroy]
    before_filter :auth_user

    # GET /menus
    # GET /menus.json
    def index
        @menus = @hotel.menus
        Hotel.each do |z|
            @tmpfix = z.menus.where(tipo: nil)
            @tmpfix.each do |t|
                t.tipo = "menu_principale"
                t.save
            end
        end
        Element.each do |e|
            if e.tipo == 'luogo'
                e.tipo = 'menu_principale'
                e.save
            end
            if e.tipo == 'monumento'
                e.tipo = 'luogo_interesse'
                e.save
            end
        end
        `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
        `mongoexport --jsonArray --db navigatoria --collection elements --out public/database/elementi.json`
    end

    # GET /menus/1
    # GET /menus/1.json
    def show
    end

    # GET /menus/new
    def new
        @menu = @hotel.menus.build
        $tipo = params[:tipo]
    end

    # GET /menus/1/edit
    def edit
    end

    # POST /menus
    # POST /menus.json
    def create
        respond_to do |format|
            if params[:apply_all] != nil 
                Hotel.each do |h|
                    if h.menus.find_by(id_menu_principale: menu_params[:id_menu_principale]) == nil     # se il menu che si vuole creare non esiste già nell'hotel
                        @current = h.menus.build(menu_params)
                        @current.posizione_menu_principale = shifta_last(h.menus, menu_params[:posizione_menu_principale], $tipo)
                        @current.tipo = $tipo
                        @current.save
                        if @current.save #uso if come fosse try in android
                        else
                            format.html { render :new }
                            format.json { render json: @current.errors, status: :unprocessable_entity }
                        end
                    end
                end
            else #se ho premuto create invece di applica a tutti
                shifta_on_create(@hotel.menus, menu_params[:posizione_menu_principale], $tipo)
                @menu = @hotel.menus.build(menu_params)
                @menu.tipo = $tipo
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
        `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
    end

    # PATCH/PUT /menus/1
    # PATCH/PUT /menus/1.json
    def update
        respond_to do |format|
            if params[:apply_all] != nil
                Hotel.each do |h|
                    @current = h.menus.find_by(id_menu_principale: @menu.id_menu_principale)
                    if @current != nil
                        @position=shifta_on_update(h.menus, @current.posizione_menu_principale, menu_params[:posizione_menu_principale], @current.tipo)
                        @current.posizione_menu_principale = @position
                        @current.update_attributes
                        #if @current.update_attributes(menu_params)
                        #else
                        #    format.html { render :edit }
                        #    format.json { render json: @current.errors, status: :unprocessable_entity }
                        #end
                    end
                end
                format.html { redirect_to hotel_menus_url(@hotel) }
                format.json { head :no_content }
            else 
                shifta_on_update(@hotel.menus, @menu.posizione_menu_principale, menu_params[:posizione_menu_principale], @current.tipo)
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
        `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
    end

    # DELETE /menus/1
    # DELETE /menus/1.json
    def destroy
        if params[:applica] != nil
            @id_menu = @menu.id_menu_principale
            Hotel.each do |h|
                @current = h.menus.find_by(id_menu_principale: @id_menu)
                if @current != nil
                    shifta_on_destroy(h.menus, @current.posizione_menu_principale, @current.tipo)
                    @current.destroy
                end
            end
        else 
            shifta_on_destroy(@hotel.menus, @menu.posizione_menu_principale, @menu.tipo)
            @menu.destroy
        end
        respond_to do |format|
            format.html { redirect_to hotel_menus_url(@hotel) }
            format.json { head :no_content }
        end
        `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
    end

    def shifta_on_create(classe, position, tipo) 
        @position=position.to_i
        @conflict = classe.find_by(tipo: tipo, posizione_menu_principale: @position)            # controlla la posizione
        if @conflict != nil                                                       # se non e' nil => recursion (controlla quella successiva) 
            @position += 1                                                          # e poi salva lì
            shifta_on_create(classe, @position, tipo)
            @conflict = classe.find_by(tipo: tipo, posizione_menu_principale: position.to_i)    # nota: questo position.to_i e' diverso da @position!
            @conflict.posizione_menu_principale += 1
            @conflict.save
        end
    end

    def shifta_on_update(classe, old_position, new_position, tipo) 
        @old_position = old_position
        @new_position = new_position.to_i
        if @new_position < @old_position
            shifta_on_create(classe, @new_position, tipo)  # sposta avanti tutto a partire da new_position
            shifta_on_destroy(classe, @old_position, tipo)  # risposta indietro tutto a partire da old_position
        elsif @new_position > @old_position
            while @old_position < @new_position and classe.find_by(tipo: tipo, posizione_menu_principale: @old_position + 1) != nil
                @conflict = classe.find_by(tipo: tipo, posizione_menu_principale: @old_position + 1)
                @conflict.posizione_menu_principale = @old_position
                @conflict.save
                @old_position += 1
            end
            if classe.find_by(tipo: tipo, posizione_menu_principale: @new_position) == nil
                return shifta_last(classe, @new_position, tipo)
            end
        end
        return @new_position
    end

    def shifta_last(classe, position, tipo)
        @prev = position.to_i - 1
        @conflict = classe.find_by(tipo: tipo, posizione_menu_principale: @prev)    # controlla posizione precedente
        if @conflict == nil and @prev > 0                       # se e' nil e maggiore di 0 => recursion
            shifta_last(classe, @prev, tipo)
        else                                                            # quando non e' più nil o e' 0 shifta_on_create per sicurezza (nel caso esce subito) 
            shifta_on_create(classe, position.to_i, tipo)                       # e ritorna la posizione in cui salvare
            return position.to_i
        end
    end

    def shifta_on_destroy(classe, position, tipo) 
        @next=position + 1
        @conflict = classe.find_by(tipo: tipo, posizione_menu_principale: @next)
        if @conflict != nil
            @position = position
            @conflict.posizione_menu_principale = @position
            @conflict.save
            shifta_on_destroy(classe, @next, tipo)
        end
    end

    private
    # Use callbacks to share common setup or constraints between actions.
    def set_menu
        @menu = @hotel.menus.find(params[:id])
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def menu_params
        params.require(:menu).permit(:id_menu_principale, :posizione_menu_principale, :tipo)
    end 

    def load_hotel
        @hotel = Hotel.find(params[:hotel_id])
    end

end
