class LanguagesController < ApplicationController
  before_action :set_language, only: [:show, :edit, :update, :destroy]
  before_filter :auth_user

  # GET /languages
  # GET /languages.json
  def index
    @languages = Language.all
  end

  # GET /languages/1
  # GET /languages/1.json
  def show
  end

  # GET /languages/new
  def new
    @language = Language.new
  end

  # GET /languages/1/edit
  def edit
  end

  # POST /languages
  # POST /languages.json
  def create
    @language = Language.new(language_params)
    @estensione_bandiera= File.extname(@language.bandiera_file_name)
    @language.link_bandiera= "img/" + @language.bandiera_fingerprint + @estensione_bandiera
    shifta_on_create(Language, language_params[:numero])
 
    respond_to do |format|
      if @language.save
        #format.html { redirect_to @language, notice: 'Language was successfully created.' }
        format.html { redirect_to languages_url }
        format.json { render :show, status: :created, location: @language }
      else
        format.html { render :new }
        format.json { render json: @language.errors, status: :unprocessable_entity }
      end
    end

    # Export the json file after the language creation
    `mongoexport --jsonArray --db navigatoria --collection languages --out public/database/lingue.json`
  end

  # PATCH/PUT /languages/1
  # PATCH/PUT /languages/1.json
  def update
    respond_to do |format|
      shifta_on_update(Language, @language.numero, language_params[:numero])
      if @language.update(language_params)
        @estensione_bandiera= File.extname(@language.bandiera_file_name)
        @language.link_bandiera= "img/" + @language.bandiera_fingerprint + @estensione_bandiera
        @language.save
        #format.html { redirect_to @language, notice: 'Language was successfully updated.' }
        format.html { redirect_to languages_url }
        format.json { render :show, status: :ok, location: @language }
      else
        format.html { render :edit }
        format.json { render json: @language.errors, status: :unprocessable_entity }
      end
    end

    # Export the json file after the language update
    `mongoexport --jsonArray --db navigatoria --collection languages --out public/database/lingue.json`
  end

  # DELETE /languages/1
  # DELETE /languages/1.json
  def destroy
    shifta_on_destroy(Language, @language.numero)
    @language.destroy
    respond_to do |format|
      format.html { redirect_to languages_url, notice: 'Language was successfully destroyed.' }
      format.json { head :no_content }
    end

    # Export the json file after the language deletion
    `mongoexport --jsonArray --db navigatoria --collection languages --out public/database/lingue.json`
  end

  def shifta_on_create(classe, position) 
    @position=position.to_i
    @conflict = classe.find_by(numero: @position)            # controlla la posizione
      if @conflict != nil                                    # se non è nil => recursion (controlla quella successiva) 
        @position += 1                                       # e poi salva lì
        shifta_on_create(classe, @position)
        @conflict = classe.find_by(numero: position.to_i)   # nota: questo position.to_i e' diverso da @position!
        @conflict.numero += 1
        @conflict.save
      end
  end

  def shifta_on_update(classe, old_position, new_position) 
    @old_position = old_position
    @new_position = new_position.to_i
    if @new_position < @old_position
      shifta_on_create(classe, @new_position)  # sposta avanti tutto a partire da new_position
      shifta_on_destroy(classe, @old_position)  # risposta indietro tutto a partire da old_position
    elsif @new_position > @old_position
      while @old_position < @new_position and classe.find_by(numero: @old_position + 1) != nil
        @conflict = classe.find_by(numero: @old_position + 1)
        @conflict.numero = @old_position
        @conflict.save
        @old_position += 1
      end
      if classe.find_by(numero: @new_position) == nil
        return shifta_last(classe, @new_position)
      end
    end
    return @new_position
  end

  def shifta_last(classe, position)
    @prev = position.to_i - 1
    @conflict = classe.find_by(numero: @prev)    # controlla posizione precedente
    if @conflict == nil and position.to_i > 0                       # se è nil e maggiore di 0 => recursion
      shifta_last(classe, @prev)
    else                                                            # quando non è più nil o è 0 shifta_on_create per sicurezza (nel caso esce subito) 
      shifta_on_create(classe, position.to_i)                       # e ritorna la posizione in cui salvare
      return position.to_i
    end
  end

  def shifta_on_destroy(classe, position) 
    @next=position + 1
    @conflict = classe.find_by(numero: @next)
      if @conflict != nil
        @position = position
        @conflict.numero = @position
        @conflict.save
        shifta_on_destroy(classe, @next)
      end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_language
      @language = Language.find(params[:id])
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def language_params
      params.require(:language).permit(:lingua, :numero, :nome, :link_bandiera, :bandiera)
    end
end
