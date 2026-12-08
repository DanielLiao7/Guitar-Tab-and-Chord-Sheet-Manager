module SheetsHelper
  def sheet_form_path(sheet)
    sheet.persisted? ? sheet_path(sheet) : song_sheets_path(@song)
  end
end
