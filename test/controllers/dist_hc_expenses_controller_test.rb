require "test_helper"

class DistHcExpensesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get dist_hc_expenses_index_url
    assert_response :success
  end

  test "should get show" do
    get dist_hc_expenses_show_url
    assert_response :success
  end

  test "should get new" do
    get dist_hc_expenses_new_url
    assert_response :success
  end

  test "should get create" do
    get dist_hc_expenses_create_url
    assert_response :success
  end

  test "should get edit" do
    get dist_hc_expenses_edit_url
    assert_response :success
  end

  test "should get update" do
    get dist_hc_expenses_update_url
    assert_response :success
  end

  test "should get destroy" do
    get dist_hc_expenses_destroy_url
    assert_response :success
  end
end
