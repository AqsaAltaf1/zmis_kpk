require "test_helper"

class DistHeadWiseFundsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get dist_head_wise_funds_index_url
    assert_response :success
  end

  test "should get show" do
    get dist_head_wise_funds_show_url
    assert_response :success
  end

  test "should get new" do
    get dist_head_wise_funds_new_url
    assert_response :success
  end

  test "should get create" do
    get dist_head_wise_funds_create_url
    assert_response :success
  end

  test "should get edit" do
    get dist_head_wise_funds_edit_url
    assert_response :success
  end

  test "should get update" do
    get dist_head_wise_funds_update_url
    assert_response :success
  end

  test "should get destroy" do
    get dist_head_wise_funds_destroy_url
    assert_response :success
  end
end
