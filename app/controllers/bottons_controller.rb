class BottonsController < ApplicationController
  before_action :set_botton, only: [:show, :edit, :update, :destroy]

  # GET /bottons
  # GET /bottons.json
  def index
    @bottons = Botton.all
  end

  # GET /bottons/1
  # GET /bottons/1.json
  def show
  end

  # GET /bottons/new
  def new
    @botton = Botton.new
  end

  # GET /bottons/1/edit
  def edit
  end

  # POST /bottons
  # POST /bottons.json
  def create
    @botton = Botton.new(botton_params)

    respond_to do |format|
      if @botton.save
        format.html { redirect_to @botton, notice: 'Botton was successfully created.' }
        format.json { render :show, status: :created, location: @botton }
      else
        format.html { render :new }
        format.json { render json: @botton.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /bottons/1
  # PATCH/PUT /bottons/1.json
  def update
    respond_to do |format|
      if @botton.update(botton_params)
        format.html { redirect_to @botton, notice: 'Botton was successfully updated.' }
        format.json { render :show, status: :ok, location: @botton }
      else
        format.html { render :edit }
        format.json { render json: @botton.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /bottons/1
  # DELETE /bottons/1.json
  def destroy
    @botton.destroy
    respond_to do |format|
      format.html { redirect_to bottons_url, notice: 'Botton was successfully destroyed.' }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_botton
      @botton = Botton.find(params[:id])
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def botton_params
      params.require(:botton).permit(:id_bottone, :tipo, :link_immagine)
    end
end
