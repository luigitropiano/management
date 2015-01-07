class HotelsController < ApplicationController
  before_action :set_hotel, only: [:show, :edit, :update, :destroy]

  # GET /hotels
  # GET /hotels.json
  def index
    @hotels = Hotel.all
  end

  # GET /hotels/1
  # GET /hotels/1.json
  def show
  end

  # GET /hotels/new
  def new
    @hotel = Hotel.new
  end

  # GET /hotels/1/edit
  def edit
  end

  # POST /hotels
  # POST /hotels.json
  def create
    @hotel = Hotel.new(hotel_params)
    ##Creo link cover dinamico per db
    if @hotel.cover?
        @estensione_cover = File.extname(@hotel.cover_file_name)
        @hotel.link_cover = "img/" + @hotel.cover_fingerprint + @estensione_cover
    end
    ##Creo l'id dinamico per db e ngrok
    if @hotel.nome?
        @nome=@hotel.nome.gsub(/\s/,'_')
        @i=Hotel.count + 1
        @id_hotel = @i.to_s + "-mi-" + @nome 
        @hotel.id_hotel = @id_hotel
    end
    respond_to do |format|
      if @hotel.save
        @sponsor = @hotel.sponsors.build()
        @sponsor.id_luogo="acqua_e_sale"
        @sponsor.dimensione="b"
        @sponsor.save
        format.html { redirect_to @hotel, notice: 'Hotel was successfully created.' }
        format.json { render :show, status: :created, location: @hotel }
      else
        format.html { render :new }
        format.json { render json: @hotel.errors, status: :unprocessable_entity }
      end
    end

    # Export the json file after the hotel creation
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/json/hotel.json`
  end

  # PATCH/PUT /hotels/1
  # PATCH/PUT /hotels/1.json
  def update
    respond_to do |format|
      if @hotel.update_attributes(hotel_params)
        format.html { redirect_to @hotel, notice: 'Hotel was successfully updated.' }
        format.json { head :no_content }
      else
        format.html { render action :edit }
        format.json { render json: @hotel.errors, status: :unprocessable_entity }
      end
    end

    # Export the json file after the hotel update
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/json/hotel.json`
  end

  # DELETE /hotels/1
  # DELETE /hotels/1.json
  def destroy
    @hotel.destroy
    respond_to do |format|
      format.html { redirect_to hotels_url, notice: 'Hotel was successfully destroyed.' }
      format.json { head :no_content }
    end

    # Export the json file after the hotel deletion
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/json/hotel.json`
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_hotel
      @hotel = Hotel.find(params[:id])
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def hotel_params
      params.require(:hotel).permit(:id_hotel, :codice_tema, :link_cover, :latitudine, :longitudine, :telefono, :mail, :sito, :lingua_default_informazioni, :lingua_default_slide, :cover, :nome)
    end
end
