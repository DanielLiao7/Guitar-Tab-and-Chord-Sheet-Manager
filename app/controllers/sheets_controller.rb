class SheetsController < ApplicationController
  before_action :set_sheet, only: %i[ show edit update destroy ]
  before_action :set_song, :only => [ :index, :new, :create ]

  # GET /sheets or /sheets.json
  def index
    @sheets = @song.sheets
  end

  # GET /sheets/1 or /sheets/1.json
  def show
  end

  # GET /sheets/new
  def new
    @sheet = Sheet.new
  end

  # GET /sheets/1/edit
  def edit
  end

  # POST /sheets or /sheets.json
  def create
    @sheet = Sheet.new(sheet_params)
    @sheet.song = @song

    respond_to do |format|
      if @sheet.save
        format.html { redirect_to @sheet, notice: "Sheet was successfully created." }
        format.json { render :show, status: :created, location: @sheet }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @sheet.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /sheets/1 or /sheets/1.json
  def update
    respond_to do |format|
      if @sheet.update(sheet_params)
        format.html { redirect_to @sheet, notice: "Sheet was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @sheet }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @sheet.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /sheets/1 or /sheets/1.json
  def destroy
    @sheet.destroy!

    respond_to do |format|
      format.html { redirect_to sheets_path, notice: "Sheet was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

    def set_song
      @song = Song.find(params[:song_id])
    end

    # Use callbacks to share common setup or constraints between actions.
    def set_sheet
      @sheet = Sheet.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def sheet_params
      params.expect(sheet: [ :name, :sheet_type_id, :capo, :tuning, :key, :time_signature, :bpm, :notes, :content ])
    end
end
