class SheetTypesController < ApplicationController
  before_action :set_sheet_type, only: %i[ show edit update destroy ]

  # GET /sheet_types or /sheet_types.json
  def index
    @sheet_types = SheetType.all
  end

  # GET /sheet_types/1 or /sheet_types/1.json
  def show
  end

  # GET /sheet_types/new
  def new
    @sheet_type = SheetType.new
  end

  # GET /sheet_types/1/edit
  def edit
  end

  # POST /sheet_types or /sheet_types.json
  def create
    @sheet_type = SheetType.new(sheet_type_params)

    respond_to do |format|
      if @sheet_type.save
        format.html { redirect_to @sheet_type, notice: "Sheet type was successfully created." }
        format.json { render :show, status: :created, location: @sheet_type }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @sheet_type.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /sheet_types/1 or /sheet_types/1.json
  def update
    respond_to do |format|
      if @sheet_type.update(sheet_type_params)
        format.html { redirect_to @sheet_type, notice: "Sheet type was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @sheet_type }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @sheet_type.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /sheet_types/1 or /sheet_types/1.json
  def destroy
    @sheet_type.destroy!

    respond_to do |format|
      format.html { redirect_to sheet_types_path, notice: "Sheet type was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_sheet_type
      @sheet_type = SheetType.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def sheet_type_params
      params.expect(sheet_type: [ :type ])
    end
end
