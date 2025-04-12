require "test_helper"

class GuzaraAllowanceMustahiqeensControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get guzara_allowance_mustahiqeens_index_url
    assert_response :success
  end

  test "should get show" do
    get guzara_allowance_mustahiqeens_show_url
    assert_response :success
  end

  test "should get new" do
    get guzara_allowance_mustahiqeens_new_url
    assert_response :success
  end

  test "should get create" do
    get guzara_allowance_mustahiqeens_create_url
    assert_response :success
  end

  test "should get edit" do
    get guzara_allowance_mustahiqeens_edit_url
    assert_response :success
  end

  test "should get update" do
    get guzara_allowance_mustahiqeens_update_url
    assert_response :success
  end

  test "should get destroy" do
    get guzara_allowance_mustahiqeens_destroy_url
    assert_response :success
  end
end
