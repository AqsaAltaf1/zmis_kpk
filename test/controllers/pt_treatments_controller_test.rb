require "test_helper"

class PtTreatmentsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get pt_treatments_index_url
    assert_response :success
  end

  test "should get show" do
    get pt_treatments_show_url
    assert_response :success
  end

  test "should get new" do
    get pt_treatments_new_url
    assert_response :success
  end

  test "should get create" do
    get pt_treatments_create_url
    assert_response :success
  end

  test "should get edit" do
    get pt_treatments_edit_url
    assert_response :success
  end

  test "should get update" do
    get pt_treatments_update_url
    assert_response :success
  end

  test "should get destroy" do
    get pt_treatments_destroy_url
    assert_response :success
  end
end
