class ElementsController < ApplicationController
  before_action :set_element, only: [:show, :edit, :update, :destroy]
  before_filter :auth_user

  # GET /elements
  # GET /elements.json
  def index
    @elements = Element.all
    # @elements = Element.order_by(:id_elemento => 'asc')
  end

  # GET /elements/1
  # GET /elements/1.json
  def show
  end

  # GET /elements/new
  def new
    @element = Element.new
  end

  # GET /elements/1/edit
  def edit
  end

  # POST /elements
  # POST /elements.json
  def create
    @element = Element.new(element_params)

    if @element.cover_file_name != nil
      @estensione_cover = File.extname(@element.cover_file_name)
      @element.link_cover = "img/" + @element.cover_fingerprint + @estensione_cover
    end

    if @element.sponsor_small_file_name != nil
      @estensione_sponsor_small= File.extname(@element.sponsor_small_file_name)
      @element.link_sponsor_small = "img/" + @element.sponsor_small_fingerprint + @estensione_sponsor_small
    end

#   if @element.sponsor_medium_file_name != nil
#     @estensione_sponsor_medium= File.extname(@element.sponsor_medium_file_name)
#     @element.link_sponsor_medium= "img/" + @element.sponsor_medium_fingerprint + @estensione_sponsor_medium
#   end

    if @element.sponsor_large_file_name != nil
      @estensione_sponsor_big= File.extname(@element.sponsor_large_file_name)
      @element.link_sponsor_big= "img/" + @element.sponsor_large_fingerprint + @estensione_sponsor_big
    end

    if @element.web_qr_file_name != nil
      @estensione_web_qr= File.extname(@element.web_qr_file_name)
      @element.link_web_qr= "img/" + @element.web_qr_fingerprint + @estensione_web_qr
    end

    if @element.map_qr_file_name != nil
      @estensione_map_qr= File.extname(@element.map_qr_file_name)
      @element.link_mappa_qr= "img/" + @element.map_qr_fingerprint + @estensione_map_qr
    end

    if @element.coupon_qr_file_name != nil
      @estensione_coupon_qr= File.extname(@element.coupon_qr_file_name)
      @element.link_coupon_qr= "img/" + @element.coupon_qr_fingerprint + @estensione_coupon_qr
    end

    #@element.id_elemento = element_params[:id_elemento].gsub(/\s/,'_').downcase
    @element.id_elemento = element_params[:id_elemento].parameterize(sep = '_')
    @element.details.new(lingua: 'it', nome: element_params[:id_elemento])

    respond_to do |format|
      if @element.save
        # @element.longitudine = @element.coordinates.to_a.first
        # @element.latitudine= @element.coordinates.to_a.last
        @element.save
        format.html { redirect_to @element, notice: 'Element was successfully created.' }
        format.json { render :show, status: :created, location: @element }
      else
        format.html { render :new }
        format.json { render json: @element.errors, status: :unprocessable_entity }
      end
    end

    # Export the json file after the element creation
    `mongoexport --jsonArray --db navigatoria --collection elements --out public/database/elementi.json`
  end

  # PATCH/PUT /elements/1
  # PATCH/PUT /elements/1.json
  def update
   respond_to do |format|
      if @element.update(element_params)

        if @element.cover_fingerprint != nil
        @estensione_cover = File.extname(@element.cover_file_name)
        @element.link_cover = "img/" + @element.cover_fingerprint + @estensione_cover
        end

        if @element.sponsor_small_file_name != nil
          @estensione_sponsor_small= File.extname(@element.sponsor_small_file_name)
          @element.link_sponsor_small = "img/" + @element.sponsor_small_fingerprint + @estensione_sponsor_small
        end

        if @element.sponsor_medium_file_name != nil
          @estensione_sponsor_medium= File.extname(@element.sponsor_medium_file_name)
          @element.link_sponsor_medium= "img/" + @element.sponsor_medium_fingerprint + @estensione_sponsor_medium
        end

        if @element.sponsor_large_file_name != nil
          @estensione_sponsor_big= File.extname(@element.sponsor_large_file_name)
          @element.link_sponsor_big= "img/" + @element.sponsor_large_fingerprint + @estensione_sponsor_big
        end

        if @element.web_qr_file_name != nil
          @estensione_web_qr= File.extname(@element.web_qr_file_name)
          @element.link_web_qr= "img/" + @element.web_qr_fingerprint + @estensione_web_qr
        end

        if @element.map_qr_file_name != nil
          @estensione_map_qr= File.extname(@element.map_qr_file_name)
          @element.link_mappa_qr= "img/" + @element.map_qr_fingerprint + @estensione_map_qr
        end

        if @element.coupon_qr_file_name != nil
          @estensione_coupon_qr= File.extname(@element.coupon_qr_file_name)
          @element.link_coupon_qr= "img/" + @element.coupon_qr_fingerprint + @estensione_coupon_qr
        end

        #@element.longitudine = @element.coordinates.to_a.first
        #@element.latitudine = @element.coordinates.to_a.last
        @element.save
        format.html { redirect_to @element, notice: 'Element was successfully updated.' }
        format.json { render :show, status: :ok, location: @element }
      else
        format.html { render :edit }
        format.json { render json: @element.errors, status: :unprocessable_entity }
      end
   end

   # Export the json file after the element update
   `mongoexport --jsonArray --db navigatoria --collection elements --out public/database/elementi.json`
  end

  # DELETE /elements/1
  # DELETE /elements/1.json
  def destroy
    Hotel.each do |h|
      h.menus.each do |m|
        if m.sottomenus.find_by(id_luogo: @element.id_elemento)!=nil
          m.sottomenus.find_by(id_luogo: @element.id_elemento).destroy
        end
      end
    end
    @element.destroy
    respond_to do |format|
      format.html { redirect_to elements_url, notice: 'Element was successfully destroyed.' }
      format.json { head :no_content }
    end

    # Export the json file after the element deletion
    `mongoexport --jsonArray --db navigatoria --collection elements --out public/database/elementi.json`
  end

  private
  # Use callbacks to share common setup or constraints between actions.
  def set_element
    @element = Element.find(params[:id])
  end

  # Never trust parameters from the scary internet, only allow the white list through.
  def element_params
    params.require(:element).permit(:id_elemento, :tipo, :dimensione_visuale, :link_cover, :link_sponsor_small, :link_sponsor_medium, :link_sponsor_big, :link_web_qr, :link_mappa_qr, :link_coupon_qr, :latitudine, :longitudine, :telefono, :mail, :sito, :lingua_default_informazioni, :lingua_default_slide, :lingua_default_coupon, :cover, :sponsor_small, :sponsor_medium, :sponsor_large, :web_qr, :map_qr, :coupon_qr, :indirizzo, :coordinates)
  end
end
