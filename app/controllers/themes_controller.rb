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
    @theme.codice_tema = Theme.count + 1
    @theme.save
    respond_with(@theme)
  end

  def update
    @theme.update(theme_params)
    respond_with(@theme)
  end

  def destroy
    shifta_on_destroy(Theme, @theme.codice_tema)
    @theme.destroy
    respond_with(@theme)
  end

  def shifta_on_destroy(classe, position) 
    @next=position + 1
    @conflict = classe.find_by(codice_tema: @next)
      if @conflict != nil
        @position = position
        @conflict.codice_tema = @position
        @conflict.save
        shifta_on_destroy(classe, @next)
      end
  end

  private
    def set_theme
      @theme = Theme.find(params[:id])
    end

    def theme_params
      params.require(:theme).permit(:codice_tema, :nome_tema, :sfondo_intestazione, :sfondo_corpo, :sfondo_sponsor, :gradiente_bottone_1, :gradiente_bottone_2, :gradiente_bottone_3, :sfondo_scritta_bottone, :sfondo_info_descrizione, :sfondo_info_chiare, :pattern_intestazione, :pattern_intestazione_file_name, :pattern_intestazione_content_type, :pattern_intestazione_file_size, :pattern_intestazione_fingerprint, :pattern_intestazione_updated_at, :pattern_corpo, :pattern_corpo_file_name, :pattern_corpo_content_type, :pattern_corpo_file_size, :pattern_corpo_fingerprint, :pattern_corpo_updated_at, :pattern_sponsor, :pattern_sponsor_file_name, :pattern_sponsor_content_type, :pattern_sponsor_file_size, :pattern_sponsor_fingerprint, :pattern_sponsor_updated_at, :pattern_bottone, :pattern_bottone_file_name, :pattern_bottone_content_type, :pattern_bottone_file_size, :pattern_bottone_fingerprint, :pattern_bottone_updated_at, :pattern_info_descrizione, :pattern_info_descrizione_content_type, :pattern_info_descrizione_file_size, :pattern_info_descrizione_fingerprint, :pattern_info_descrizione_updated_at)
    end
end
