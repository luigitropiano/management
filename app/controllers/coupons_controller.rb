class CouponsController < ApplicationController
  before_action :load_element
  before_action :set_coupon, only: [:show, :edit, :update, :destroy]
  before_filter :auth_user

  # GET /coupons
  # GET /coupons.json
  def index
    @coupons = @element.coupons
  end

  # GET /coupons/1
  # GET /coupons/1.json
  def show
  end

  # GET /coupons/new
  def new
    @coupon = @element.coupons.build
  end

  # GET /coupons/1/edit
  def edit
  end

  # POST /coupons
  # POST /coupons.json
  def create
    @coupon = @element.coupons.build(coupon_params)
    @estensione_coupon = File.extname(@coupon.coupon_file_name)
    @coupon.link_coupon = "img/" + @coupon.coupon_fingerprint + @estensione_coupon
 
    respond_to do |format|
      if @coupon.save
        #format.html { redirect_to [@element, @coupon], notice: 'Coupon was successfully created.' }
        format.html { redirect_to element_coupons_url(@element) }
        format.json { render :show, status: :created, location: @coupon }
      else
        format.html { render :new }
        format.json { render json: @coupon.errors, status: :unprocessable_entity }
      end
    end
    `mongoexport --jsonArray --db navigatoria --collection elements --out public/database/elementi.json`
  end

  # PATCH/PUT /coupons/1
  # PATCH/PUT /coupons/1.json
  def update
    respond_to do |format|
      if @coupon.update(coupon_params)
        @estensione_coupon = File.extname(@coupon.coupon_file_name)
        @coupon.link_coupon = "img/" + @coupon.coupon_fingerprint + @estensione_coupon
        @coupon.save
        #format.html { redirect_to [@element, @coupon], notice: 'Coupon was successfully updated.' }
        format.html { redirect_to element_coupons_url(@element) }
        format.json { render :show, status: :ok, location: @coupon }
      else
        format.html { render :edit }
        format.json { render json: @coupon.errors, status: :unprocessable_entity }
      end
    end
    `mongoexport --jsonArray --db navigatoria --collection elements --out public/database/elementi.json`
  end

  # DELETE /coupons/1
  # DELETE /coupons/1.json
  def destroy
    @coupon.destroy
    respond_to do |format|
      #format.html { redirect_to coupons_url, notice: 'Coupon was successfully destroyed.' }
      format.html { redirect_to element_coupons_url(@element) }
      format.json { head :no_content }
    end
    `mongoexport --jsonArray --db navigatoria --collection elements --out public/database/elementi.json`
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_coupon
      @coupon = @element.coupons.find(params[:id])
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def coupon_params
      params.require(:coupon).permit(:lingua, :testo, :link_coupon, :coupon)
    end

    def load_element
      @element = Element.find(params[:element_id])
    end
end
