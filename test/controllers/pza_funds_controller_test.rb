require "test_helper"

class PzaFundsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get pza_funds_index_url
    assert_response :success
  end

  test "should get show" do
    get pza_funds_show_url
    assert_response :success
  end

  test "should get new" do
    get pza_funds_new_url
    assert_response :success
  end

  test "should get create" do
    get pza_funds_create_url
    assert_response :success
  end

  test "should get edit" do
    get pza_funds_edit_url
    assert_response :success
  end

  test "should get update" do
    get pza_funds_update_url
    assert_response :success
  end

  test "should get destroy" do
    get pza_funds_destroy_url
    assert_response :success
  end
end
