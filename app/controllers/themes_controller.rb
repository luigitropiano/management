class ThemesController < ApplicationController
  before_action :set_theme, only: [:show, :edit, :update, :destroy]

  respond_to :html

  def index
    @themes = Theme.all
    respond_with(@themes)
  end

  def show
    respond_with(@theme)
  end

  def new
    @theme = Theme.new
    respond_with(@theme)
  end

  def edit
  end

  def create
    @theme = Theme.new(theme_params)
    @theme.codice_tema = theme_params[:nome_tema].gsub(/\s/,'_').downcase
    #@theme.codice_tema = Theme.count + 1
   
    if @theme.intestazione_file_name != nil
      @intestazione = File.extname(@theme.intestazione_file_name)
      @theme.pattern_intestazione = "img/" + @theme.intestazione_fingerprint + @intestazione
    end

    if @theme.corpo_file_name != nil
      @corpo = File.extname(@theme.corpo_file_name)
      @theme.corpo_intestazione = "img/" + @theme.corpo_fingerprint + @corpo
    end

    if @theme.sponsor_file_name != nil
      @sponsor = File.extname(@theme.sponsor_file_name)
      @theme.pattern_sponsor = "img/" + @theme.corpo_fingerprint + @sponsor
    end

    if @theme.bottone_file_name != nil
      @sponsor = File.extname(@theme.bottone_file_name)
      @theme.pattern_bottone = "img/" + @theme.bottone_fingerprint + @bottone
    end

    if @theme.info_descrizione_file_name != nil
      @info_descrizione = File.extname(@theme.info_descrizione_file_name)
      @theme.pattern_info_descrizione = "img/" + @theme.info_descrizione_fingerprint + @info_descrizione
    end

    @theme.save
    #respond_with(@theme)
    redirect_to themes_url
    
    # Export the json file after the language creation
    `mongoexport --jsonArray --db navigatoria --collection themes --out public/database/temi.json`
  end

  def update

    if @theme.update(theme_params)

      if @theme.intestazione_file_name != nil
        @intestazione = File.extname(@theme.intestazione_file_name)
        @theme.pattern_intestazione = "img/" + @theme.intestazione_fingerprint + @intestazione
      end

      if @theme.corpo_file_name != nil
        @corpo = File.extname(@theme.corpo_file_name)
        @theme.corpo_intestazione = "img/" + @theme.corpo_fingerprint + @corpo
      end

      if @theme.sponsor_file_name != nil
        @sponsor = File.extname(@theme.sponsor_file_name)
        @theme.pattern_sponsor = "img/" + @theme.corpo_fingerprint + @sponsor
      end

      if @theme.bottone_file_name != nil
        @sponsor = File.extname(@theme.bottone_file_name)
        @theme.pattern_bottone = "img/" + @theme.bottone_fingerprint + @bottone
      end

      if @theme.info_descrizione_file_name != nil
        @info_descrizione = File.extname(@theme.info_descrizione_file_name)
        @theme.pattern_info_descrizione = "img/" + @theme.info_descrizione_fingerprint + @info_descrizione
      end

      #respond_with(@theme)
      redirect_to themes_url
    end

    # Export the json file after the language creation
    `mongoexport --jsonArray --db navigatoria --collection themes --out public/database/temi.json`

  end

  def destroy
    #shifta_on_destroy(Theme, @theme.codice_tema)
    @theme.destroy
    respond_with(@theme)

    # Export the json file after the language creation
    `mongoexport --jsonArray --db navigatoria --collection themes --out public/database/temi.json`
  end

  #def shifta_on_destroy(classe, position) 
  #  @next=position + 1
  #  @conflict = classe.find_by(codice_tema: @next)
  #    if @conflict != nil
  #      @position = position
  #      @conflict.codice_tema = @position
  #      @conflict.save
  #      shifta_on_destroy(classe, @next)
  #    end
  #end

  private
    def set_theme
      @theme = Theme.find(params[:id])
    end

    def theme_params
      params.require(:theme).permit(:codice_tema, :nome_tema, :sfondo_intestazione, :sfondo_corpo, :sfondo_sponsor, :gradiente_bottone_1, :gradiente_bottone_2, :gradiente_bottone_3, :sfondo_scritta_bottone, :sfondo_info_descrizione, :sfondo_info_chiare, :pattern_intestazione, :pattern_corpo, :pattern_sponsor, :pattern_bottone, :pattern_info_descrizione, :intestazione, :corpo, :sponsor, :bottone, :info_descrizione)
    end
end
