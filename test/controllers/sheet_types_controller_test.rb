require "test_helper"

class SheetTypesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @sheet_type = sheet_types(:one)
  end

  test "should get index" do
    get sheet_types_url
    assert_response :success
  end

  test "should get new" do
    get new_sheet_type_url
    assert_response :success
  end

  test "should create sheet_type" do
    assert_difference("SheetType.count") do
      post sheet_types_url, params: { sheet_type: { type: @sheet_type.type } }
    end

    assert_redirected_to sheet_type_url(SheetType.last)
  end

  test "should show sheet_type" do
    get sheet_type_url(@sheet_type)
    assert_response :success
  end

  test "should get edit" do
    get edit_sheet_type_url(@sheet_type)
    assert_response :success
  end

  test "should update sheet_type" do
    patch sheet_type_url(@sheet_type), params: { sheet_type: { type: @sheet_type.type } }
    assert_redirected_to sheet_type_url(@sheet_type)
  end

  test "should destroy sheet_type" do
    assert_difference("SheetType.count", -1) do
      delete sheet_type_url(@sheet_type)
    end

    assert_redirected_to sheet_types_url
  end
end
