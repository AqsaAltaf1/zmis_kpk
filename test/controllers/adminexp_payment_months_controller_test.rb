require "test_helper"

class AdminexpPaymentMonthsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get adminexp_payment_months_index_url
    assert_response :success
  end

  test "should get show" do
    get adminexp_payment_months_show_url
    assert_response :success
  end

  test "should get new" do
    get adminexp_payment_months_new_url
    assert_response :success
  end

  test "should get create" do
    get adminexp_payment_months_create_url
    assert_response :success
  end

  test "should get edit" do
    get adminexp_payment_months_edit_url
    assert_response :success
  end

  test "should get update" do
    get adminexp_payment_months_update_url
    assert_response :success
  end

  test "should get destroy" do
    get adminexp_payment_months_destroy_url
    assert_response :success
  end
end
