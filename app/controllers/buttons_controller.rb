class ButtonsController < ApplicationController
  before_action :set_button, only: [:show, :edit, :update, :destroy]
  before_filter :auth_user

  # GET /buttons
  # GET /buttons.json
  def index
    @buttons = Button.all
  end

  # GET /buttons/1
  # GET /buttons/1.json
  def show
  end

  # GET /buttons/new
  def new
    @button = Button.new
  end

  # GET /buttons/1/edit
  def edit
  end

  # POST /buttons
  # POST /buttons.json
  def create
    @button = Button.new(button_params)
    @estensione_immagine = File.extname(@button.immagine_file_name)
    @button.link_immagine= "img/" + @button.immagine_fingerprint + @estensione_immagine
    #@button.tipo = "menu_principale"
    @button.tipo = button_params[:tipo]
    @button.id_bottone = button_params[:id_bottone].gsub(/\s/,'_').downcase
    @button.details.new(lingua: 'it', nome: button_params[:id_bottone])

    respond_to do |format|
      if @button.save
        format.html { redirect_to buttons_url, notice: 'button was successfully created.' }
        format.json { render :show, status: :created, location: @button }
      else
        format.html { render :new }
        format.json { render json: @button.errors, status: :unprocessable_entity }
      end
    end

    # Export the json file after the button creation
    `mongoexport --jsonArray --db navigatoria --collection buttons --out public/database/bottoni.json`
  end

  # PATCH/PUT /buttons/1
  # PATCH/PUT /buttons/1.json
  def update
    respond_to do |format|
      if @button.update(button_params)
        @estensione_immagine = File.extname(@button.immagine_file_name)
        @button.link_immagine= "img/" + @button.immagine_fingerprint + @estensione_immagine
        @button.save
        format.html { redirect_to buttons_url, notice: 'button was successfully updated.' }
        format.json { render :show, status: :ok, location: @button }
      else
        format.html { render :edit }
        format.json { render json: @button.errors, status: :unprocessable_entity }
      end
    end

    # Export the json file after the button update
    `mongoexport --jsonArray --db navigatoria --collection buttons --out public/database/bottoni.json`
  end

  # DELETE /buttons/1
  # DELETE /buttons/1.json
  def destroy
    Hotel.each do |h|
      @temp = h.menus.find_by(id_menu_principale: @button.id_bottone)
      @temp.destroy if @temp != nil
    end
    @button.destroy
    respond_to do |format|
      format.html { redirect_to buttons_url, notice: 'button was successfully destroyed.' }
      format.json { head :no_content }
    end

    # Export the json file after the button deletion
    `mongoexport --jsonArray --db navigatoria --collection buttons --out public/database/bottoni.json`
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_button
      @button = Button.find(params[:id])
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def button_params
      params.require(:button).permit(:id_bottone, :tipo, :link_immagine, :immagine)
    end
end
