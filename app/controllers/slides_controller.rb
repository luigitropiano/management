class SlidesController < ApplicationController
  before_action :load_hotel
  before_action :set_slide, only: [:show, :edit, :update, :destroy]

  # GET /slides
  # GET /slides.json
  def index
    @slides = @hotel.slides
  end

  # GET /slides/1
  # GET /slides/1.json
  def show
  end

  # GET /slides/new
  def new
    @slide = @hotel.slides.build
  end

  # GET /slides/1/edit
  def edit
  end

  # POST /slides
  # POST /slides.json
  def create
    @slide = @hotel.slides.build(slide_params)

    respond_to do |format|
      if @slide.save
        format.html { redirect_to [@hotel, @slide], notice: 'Slide was successfully created.' }
        format.json { render :show, status: :created, location: @slide }
      else
        format.html { render :new }
        format.json { render json: @slide.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /slides/1
  # PATCH/PUT /slides/1.json
  def update
    respond_to do |format|
      if @slide.update_attributes(slide_params)
        format.html { redirect_to [@hotel, @slide], notice: 'Slide was successfully updated.' }
        format.json { head :no_content }
      else
        format.html { render :edit }
        format.json { render json: @slide.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /slides/1
  # DELETE /slides/1.json
  def destroy
    @slide.destroy
    respond_to do |format|
      format.html { redirect_to hotel_slides_url(@hotel) }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_slide
      @slide = @hotel.slides.find(params[:id])
    end
    
    # Never trust parameters from the scary internet, only allow the white list through.
    def slide_params
      params.require(:slide).permit(:numero)
      params.require(:slide).permit(:lingua)
      params.require(:slide).permit(:link_slide)
    end
    
    def load_hotel
        @hotel = Hotel.find(params[:hotel_id])
    end
end
