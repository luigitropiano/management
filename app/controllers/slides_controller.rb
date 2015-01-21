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
    shifta_on_create(@caller.slides, slide_params[:numero], slide_params[:lingua])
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
    `mongoexport --jsonArray --db navigatoria --collection elements --out public/database/elementi.json`
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
  end

  # PATCH/PUT /slides/1
  # PATCH/PUT /slides/1.json
  def update
    shifta_on_update(@caller.slides, @slide.numero, slide_params[:numero], @slide.lingua)
    respond_to do |format|
      if @slide.update_attributes(slide_params)
        @estensione_slide= File.extname(@slide.slide_file_name)
        @slide.link_slide= "img/" + @slide.slide_fingerprint + @estensione_slide
        @slide.save
        #format.html { redirect_to [@caller, @slide], notice: 'Slide was successfully updated.' }
        format.html { redirect_to hotel_slides_url(@caller), notice: 'Slide was successfully updated.' } if @caller_type == "hotel"
        format.html { redirect_to element_slides_url(@caller), notice: 'Slide was successfully updated.' } if @caller_type == "element"
        format.json { head :no_content }
      else
        format.html { render :edit }
        format.json { render json: @slide.errors, status: :unprocessable_entity }
      end
    end
    `mongoexport --jsonArray --db navigatoria --collection elements --out public/database/elementi.json`
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
  end

  # DELETE /slides/1
  # DELETE /slides/1.json
  def destroy
    shifta_on_destroy(@caller.slides, @slide.numero, @slide.lingua)
    @slide.destroy
    respond_to do |format|
      #format.html { redirect_to details_url, notice: 'Detail was successfully destroyed.' }
      format.html { redirect_to hotel_slides_url(@caller) } if @caller_type == "hotel"
      format.html { redirect_to element_slides_url(@caller) } if @caller_type == "element"
      format.json { head :no_content }
    end
    `mongoexport --jsonArray --db navigatoria --collection elements --out public/database/elementi.json`
    `mongoexport --jsonArray --db navigatoria --collection hotels --out public/database/hotel.json`
  end

  def shifta_on_create(classe, position, lang) 
    @position=position.to_i
    @conflict = classe.find_by(lang: lang, numero: @position)           # controlla la posizione                                  
      if @conflict != nil                                               # se non è nil => recursion (controlla quella successiva)
        @position += 1                                                  # e poi salva lì
        shifta_on_create(classe, @position, lang)                                                                                 
        @conflict = classe.find_by(lang: lang, numero: position.to_i)   # nota: questo position.to_i e' diverso da @position!
        @conflict.numero += 1
        @conflict.save
      end
  end

  def shifta_on_update(classe, old_position, new_position, lang) 
    @old_position = old_position
    @new_position = new_position.to_i
    if @new_position < @old_position
      shifta_on_create(classe, @new_position, lang)   # sposta avanti tutto a partire da new_position
      shifta_on_destroy(classe, @old_position, lang)  # risposta indietro tutto a partire da old_position
    elsif @new_position > @old_position
      while @old_position < @new_position and classe.find_by(lingua: lang, numero: @old_position + 1) != nil
        @conflict = classe.find_by(lingua: lang, numero: @old_position + 1)
        @conflict.numero = @old_position
        @conflict.save
        @old_position += 1
      end
      if classe.find_by(lingua: lang, numero: @new_position) == nil
        return shifta_last(classe, @new_position, lang)
      end
    end
    return @new_position
  end

  def shifta_last(classe, position, lang)
    @prev = position.to_i - 1
    @conflict = classe.find_by(lingua: lang, numero: @prev)         # controlla posizione precedente
    if @conflict == nil and position.to_i > 0                       # se è nil e maggiore di 0 => recursion
      shifta_last(classe, @prev, lang)
    else                                                            # quando non è più nil o è 0 shifta_on_create per sicurezza (nel caso esce subito) 
      shifta_on_create(classe, position.to_i, lang)                 # e ritorna la posizione in cui salvare
      return position.to_i
    end
  end

  def shifta_on_destroy(classe, position, lang) 
    @next=position + 1
    @conflict = classe.find_by(lingua: lang, numero: @next)
      if @conflict != nil
        @position = position
        @conflict.numero = @position
        @conflict.save
        shifta_on_destroy(classe, @next, lang)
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
