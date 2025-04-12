require "test_helper"

class GuzaraAllowanceMustahiqeenDetailsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get guzara_allowance_mustahiqeen_details_index_url
    assert_response :success
  end

  test "should get show" do
    get guzara_allowance_mustahiqeen_details_show_url
    assert_response :success
  end

  test "should get new" do
    get guzara_allowance_mustahiqeen_details_new_url
    assert_response :success
  end

  test "should get create" do
    get guzara_allowance_mustahiqeen_details_create_url
    assert_response :success
  end

  test "should get edit" do
    get guzara_allowance_mustahiqeen_details_edit_url
    assert_response :success
  end

  test "should get update" do
    get guzara_allowance_mustahiqeen_details_update_url
    assert_response :success
  end

  test "should get destroy" do
    get guzara_allowance_mustahiqeen_details_destroy_url
    assert_response :success
  end
end
