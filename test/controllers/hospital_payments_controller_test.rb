require "test_helper"

class HospitalPaymentsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get hospital_payments_index_url
    assert_response :success
  end

  test "should get show" do
    get hospital_payments_show_url
    assert_response :success
  end

  test "should get new" do
    get hospital_payments_new_url
    assert_response :success
  end

  test "should get create" do
    get hospital_payments_create_url
    assert_response :success
  end

  test "should get edit" do
    get hospital_payments_edit_url
    assert_response :success
  end

  test "should get update" do
    get hospital_payments_update_url
    assert_response :success
  end

  test "should get destroy" do
    get hospital_payments_destroy_url
    assert_response :success
  end
end
