require "test_helper"

class NaturalCalamityFundsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get natural_calamity_funds_index_url
    assert_response :success
  end

  test "should get show" do
    get natural_calamity_funds_show_url
    assert_response :success
  end

  test "should get new" do
    get natural_calamity_funds_new_url
    assert_response :success
  end

  test "should get create" do
    get natural_calamity_funds_create_url
    assert_response :success
  end

  test "should get edit" do
    get natural_calamity_funds_edit_url
    assert_response :success
  end

  test "should get update" do
    get natural_calamity_funds_update_url
    assert_response :success
  end

  test "should get destroy" do
    get natural_calamity_funds_destroy_url
    assert_response :success
  end
end
