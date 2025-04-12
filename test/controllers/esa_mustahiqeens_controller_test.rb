require "test_helper"

class EsaMustahiqeensControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get esa_mustahiqeens_index_url
    assert_response :success
  end

  test "should get show" do
    get esa_mustahiqeens_show_url
    assert_response :success
  end

  test "should get new" do
    get esa_mustahiqeens_new_url
    assert_response :success
  end

  test "should get create" do
    get esa_mustahiqeens_create_url
    assert_response :success
  end

  test "should get edit" do
    get esa_mustahiqeens_edit_url
    assert_response :success
  end

  test "should get update" do
    get esa_mustahiqeens_update_url
    assert_response :success
  end

  test "should get destroy" do
    get esa_mustahiqeens_destroy_url
    assert_response :success
  end
end
