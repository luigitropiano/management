class SlidesController < ApplicationController
  before_action :load_caller
  before_action :set_slide, only: [:show, :edit, :update, :destroy]
  before_filter :auth_user

  # GET /slides
  # GET /slides.json
  def index
    @slides = @caller.slides
  end

  # GET /slides/1
  # GET /slides/1.json
  def show
  end

  # GET /slides/new
  def new
    @slide = @caller.slides.build
    $lingua = params[:lingua]
  end

  # GET /slides/1/edit
  def edit
  end

  # POST /slides
  # POST /slides.json
  def create
    @slide = @caller.slides.build(slide_params)
    @estensione_slide= File.extname(@slide.slide_file_name)
    @slide.link_slide= "img/" + @slide.slide_fingerprint + @estensione_slide
    @slide.lingua = $lingua

    respond_to do |format|
      if @slide.save
        format.html { redirect_to hotel_slides_url(@caller), notice: 'Slide was successfully created.' } if @caller_type == "hotel"
        format.html { redirect_to element_slides_url(@caller), notice: 'Slide was successfully created.' } if @caller_type == "element"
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
        #format.html { redirect_to [@caller, @slide], notice: 'Slide was successfully updated.' }
        format.html { redirect_to hotel_slides_url(@caller), notice: 'Slide was successfully updated.' } if @caller_type == "hotel"
        format.html { redirect_to element_slides_url(@caller), notice: 'Slide was successfully updated.' } if @caller_type == "element"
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
      #format.html { redirect_to details_url, notice: 'Detail was successfully destroyed.' }
      #format.html { redirect_to hotel_url(@caller) } if @caller_type == "hotel"
      #format.html { redirect_to element_url(@caller) } if @caller_type == "element"
      format.html { redirect_to [@caller, @slide] }       
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_slide
      @slide = @caller.slides.find(params[:id])
    end
    
    # Never trust parameters from the scary internet, only allow the white list through.
    def slide_params
      params.require(:slide).permit(:numero,:lingua,:link_slide,:slide)
    end
    
    def load_caller
        if (params[:hotel_id] != nil)
          @caller = Hotel.find(params[:hotel_id])
          @caller_type = "hotel"
        elsif (params[:element_id] != nil)
          @caller = Element.find(params[:element_id])
          @caller_type = "element"
        end
    end
end
