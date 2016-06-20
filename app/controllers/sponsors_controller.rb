class SponsorsController < ApplicationController
  before_action :load_hotel
  before_action :set_sponsor, only: [:show, :edit, :update, :destroy]
  before_filter :auth_user

  # GET /sponsors
  # GET /sponsors.json
  def index
    @sponsors = @hotel.sponsors
  end

  # GET /sponsors/1
  # GET /sponsors/1.json
  def show
  end

  # GET /sponsors/new
  def new
    @sponsor = @hotel.sponsors.build
  end

  # GET /sponsors/1/edit
  def edit
  end

  # POST /sponsors
  # POST /sponsors.json
  def create
    #Hotel.each.do |h|
      #@sponsor =h.sponsors.build(sponsor_params)
      #@sponsor.save
    #end
    @sponsor = @hotel.sponsors.build(sponsor_params)

    respond_to do |format|
      if @sponsor.save
        #format.html { redirect_to [@hotel, @sponsor], notice: 'Sponsor was successfully created.' }
        format.html { redirect_to hotel_sponsors_url(@hotel) }
        format.json { render :show, status: :created, location: @sponsor }
      else
        format.html { render :new }
        format.json { render json: @sponsor.errors, status: :unprocessable_entity }
      end
    end
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
  end

  # PATCH/PUT /sponsors/1
  # PATCH/PUT /sponsors/1.json
  def update
    respond_to do |format|
      if params[:apply_all] != nil
        Hotel.each do |h|
          @temp = h.sponsors.find_by(dimensione: @sponsor.dimensione, posizione: @sponsor.posizione)
          @temp.id_luogo = sponsor_params[:id_luogo]
          @temp.update_attributes
        end
        format.html { redirect_to hotel_sponsors_url(@hotel) }
        format.json {head :no_content}
      else
      	if @sponsor.update_attributes(sponsor_params)
      	  #format.html { redirect_to [@hotel, @sponsor], notice: 'Sponsor was successfully updated.' }
      	  format.html { redirect_to hotel_sponsors_url(@hotel) }
      	  #format.json { render :show, status: :ok, location: @sponsor }
      	  format.json {head :no_content}
      	else
      	  format.html { render :edit }
      	  format.json { render json: @sponsor.errors, status: :unprocessable_entity }
      	end
      end
    end
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
  end

  # DELETE /sponsors/1
  # DELETE /sponsors/1.json
  def destroy
    @sponsor.destroy
    respond_to do |format|
      #format.html { redirect_to sponsors_url, notice: 'Sponsor was successfully destroyed.' }
      format.html { redirect_to hotel_sponsors_url(@hotel) }
      format.json { head :no_content }
    end
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_sponsor
      @sponsor = @hotel.sponsors.find(params[:id])
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def sponsor_params
      params.require(:sponsor).permit(:id_luogo, :dimensione, :posizione)
    end

    def load_hotel
      @hotel = Hotel.find(params[:hotel_id])
    end
end


