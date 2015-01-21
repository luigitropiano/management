class HotelsController < ApplicationController
  before_action :set_hotel, only: [:show, :edit, :update, :destroy]
  before_filter :auth_user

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
    @hotel=Hotel.new
  end
  # GET /hotels/1/edit
  def edit
  end

  # POST /hotels
  # POST /hotels.json
  def create
    #duplico l'hotel di default
    @hotel_default = Hotel.find_by(id_hotel: "mi-default")
    @hotel = Hotel.new(@hotel_default.attributes)
    @hotel._id = BSON::ObjectId.new
    @hotel.telefono = hotel_params[:telefono]
    @hotel.codice_tema = hotel_params[:codice_tema]
    @hotel.mail = hotel_params[:mail]
    @hotel.id_hotel = hotel_params[:id_hotel]
    @hotel.sito = hotel_params[:sito]
    @hotel.lingua_default_informazioni = hotel_params[:lingua_default_informazioni]
    @hotel.lingua_default_slide= hotel_params[:lingua_default_slide]
    @hotel.cover = hotel_params[:cover]
    @hotel.indirizzo = hotel_params[:indirizzo]
    @hotel.slides.each {|p| p._id = BSON::ObjectId.new}
    @hotel.details.each {|p| p._id = BSON::ObjectId.new}
    @hotel.menus.each {|p| p._id = BSON::ObjectId.new}
    @hotel.sponsors.each {|p| p._id = BSON::ObjectId.new}
    @hotel.codice_tema = "Grigio"
    @hotel.details.find_by(lingua: 'it').nome = hotel_params[:id_hotel]
    #Creo link cover dinamico per db
    if @hotel.cover?
        @estensione_cover = File.extname(@hotel.cover_file_name)
        @hotel.link_cover = "img/" + @hotel.cover_fingerprint + @estensione_cover
    end

    respond_to do |format|
      if @hotel.save
        #salva latitudine e longitudine dall'array coord in lat e lon di hotel
        @hotel.longitudine = @hotel.coordinates.to_a.first
        @hotel.latitudine= @hotel.coordinates.to_a.last
        #Creo l'id dinamico per db e ngrok
        if @hotel.id_hotel?
            @hotel.id_hotel = "mi-" + @hotel.id_hotel.gsub(/\s/,'_').downcase
        end
        if @hotel.save
            format.html { redirect_to @hotel, notice: 'Hotel was successfully created.' }
            format.json { render :show, status: :created, location: @hotel }
        else
            format.html { render :new }
            format.json { render json: @hotel.errors, status: :unprocessable_entity }
        end
        format.html { redirect_to @hotel, notice: 'Hotel was successfully created.' }
        format.json { render :show, status: :created, location: @hotel }
      else
        format.html { render :new }
        format.json { render json: @hotel.errors, status: :unprocessable_entity }
      end
    end

    # Export the json file after the hotel creation
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
  end

  # PATCH/PUT /hotels/1
  # PATCH/PUT /hotels/1.json
  def update
    respond_to do |format|
      if @hotel.update_attributes(hotel_params)
        @estensione_cover = File.extname(@hotel.cover_file_name)
        @hotel.link_cover = "img/" + @hotel.cover_fingerprint + @estensione_cover
        @hotel.longitudine = @hotel.coordinates.to_a.first
        @hotel.latitudine = @hotel.coordinates.to_a.last
        @hotel.save
        format.html { redirect_to @hotel, notice: 'Hotel was successfully updated.' }
        format.json { head :no_content }
      else
        format.html { render :edit }
        format.json { render json: @hotel.errors, status: :unprocessable_entity }
      end
    end

    # Export the json file after the hotel update
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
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
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_hotel
      @hotel = Hotel.find(params[:id])
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def hotel_params
      params.require(:hotel).permit(:id_hotel, :codice_tema, :link_cover, :latitudine, :longitudine, :telefono, :mail, :sito, :lingua_default_informazioni, :lingua_default_slide, :cover, :indirizzo, :coordinates)
    end
end
