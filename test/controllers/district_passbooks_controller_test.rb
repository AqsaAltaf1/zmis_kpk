require "test_helper"

class DistrictPassbooksControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get district_passbooks_index_url
    assert_response :success
  end

  test "should get show" do
    get district_passbooks_show_url
    assert_response :success
  end

  test "should get new" do
    get district_passbooks_new_url
    assert_response :success
  end

  test "should get create" do
    get district_passbooks_create_url
    assert_response :success
  end

  test "should get edit" do
    get district_passbooks_edit_url
    assert_response :success
  end

  test "should get update" do
    get district_passbooks_update_url
    assert_response :success
  end

  test "should get destroy" do
    get district_passbooks_destroy_url
    assert_response :success
  end
end
