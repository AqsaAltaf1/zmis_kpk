require "test_helper"

class MustahiqeenPaymentsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get mustahiqeen_payments_index_url
    assert_response :success
  end

  test "should get show" do
    get mustahiqeen_payments_show_url
    assert_response :success
  end

  test "should get new" do
    get mustahiqeen_payments_new_url
    assert_response :success
  end

  test "should get create" do
    get mustahiqeen_payments_create_url
    assert_response :success
  end

  test "should get edit" do
    get mustahiqeen_payments_edit_url
    assert_response :success
  end

  test "should get update" do
    get mustahiqeen_payments_update_url
    assert_response :success
  end

  test "should get destroy" do
    get mustahiqeen_payments_destroy_url
    assert_response :success
  end
end
