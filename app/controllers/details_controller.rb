class DetailsController < ApplicationController
  before_action :load_caller
  before_action :set_detail, only: [:show, :edit, :update, :destroy]
  before_filter :auth_user

  # GET /details
  # GET /details.json
  def index
    @details = @caller.details
  end

  # GET /details/1
  # GET /details/1.json
  def show
  end

  # GET /details/new
  def new
    @detail = @caller.details.build
  end

  # GET /details/1/edit
  def edit
  end

  # POST /details
  # POST /details.json
  def create
    @detail = @caller.details.build(detail_params)

    respond_to do |format|
      if @detail.save
        format.html { redirect_to [@caller, @detail], notice: 'Detail was successfully created.' }
        format.json { render :show, status: :created, location: @detail }
      else
        format.html { render :new }
        format.json { render json: @detail.errors, status: :unprocessable_entity }
      end
    end
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
    `mongoexport --jsonArray --db navigatoria --collection elements --out public/database/elementi.json`
    `mongoexport --jsonArray --db navigatoria --collection buttons --out public/database/bottoni.json`
  end

  # PATCH/PUT /details/1
  # PATCH/PUT /details/1.json
  def update
    respond_to do |format|
      if @detail.update(detail_params)
        format.html { redirect_to [@caller, @detail], notice: 'Detail was successfully updated.' }
        #format.json { render :show, status: :ok, location: @detail }
        format.json { head :no_content }
      else
        format.html { render :edit }
        format.json { render json: @detail.errors, status: :unprocessable_entity }
      end
    end
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
    `mongoexport --jsonArray --db navigatoria --collection elements --out public/database/elementi.json`
    `mongoexport --jsonArray --db navigatoria --collection buttons --out public/database/bottoni.json`
  end

  # DELETE /details/1
  # DELETE /details/1.json
  def destroy
    @detail.destroy
    respond_to do |format|
      #format.html { redirect_to details_url, notice: 'Detail was successfully destroyed.' }
      format.html { redirect_to hotel_url(@caller) } if @caller_type == "hotel"
      format.html { redirect_to button_url(@caller) } if @caller_type == "button"
      format.html { redirect_to element_url(@caller) } if @caller_type == "element"
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_detail
      @detail = @caller.details.find(params[:id])
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def detail_params
      params.require(:detail).permit(:lingua, :nome, :orari, :descrizione)
    end

    def load_caller
        if (params[:hotel_id]!= nil)
          @caller = Hotel.find(params[:hotel_id])
          @caller_type = "hotel"
        elsif (params[:button_id]!=nil)
          @caller = Button.find(params[:button_id])
          @caller_type = "button"
        elsif (params[:element_id]!=nil)
          @caller = Element.find(params[:element_id])
          @caller_type = "element"
        end
    end
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
    `mongoexport --jsonArray --db navigatoria --collection elements --out public/database/elementi.json`
    `mongoexport --jsonArray --db navigatoria --collection buttons --out public/database/bottoni.json`
end
