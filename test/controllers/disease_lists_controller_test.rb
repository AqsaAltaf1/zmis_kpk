require "test_helper"

class DiseaseListsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get disease_lists_index_url
    assert_response :success
  end

  test "should get show" do
    get disease_lists_show_url
    assert_response :success
  end

  test "should get new" do
    get disease_lists_new_url
    assert_response :success
  end

  test "should get create" do
    get disease_lists_create_url
    assert_response :success
  end

  test "should get edit" do
    get disease_lists_edit_url
    assert_response :success
  end

  test "should get update" do
    get disease_lists_update_url
    assert_response :success
  end

  test "should get destroy" do
    get disease_lists_destroy_url
    assert_response :success
  end
end
