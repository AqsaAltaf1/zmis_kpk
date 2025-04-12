require "test_helper"

class DistrictPaymentsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get district_payments_index_url
    assert_response :success
  end

  test "should get show" do
    get district_payments_show_url
    assert_response :success
  end

  test "should get new" do
    get district_payments_new_url
    assert_response :success
  end

  test "should get create" do
    get district_payments_create_url
    assert_response :success
  end

  test "should get edit" do
    get district_payments_edit_url
    assert_response :success
  end

  test "should get update" do
    get district_payments_update_url
    assert_response :success
  end

  test "should get destroy" do
    get district_payments_destroy_url
    assert_response :success
  end
end
