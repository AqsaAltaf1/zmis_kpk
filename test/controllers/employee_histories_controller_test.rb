require "test_helper"

class EmployeeHistoriesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get employee_histories_index_url
    assert_response :success
  end

  test "should get show" do
    get employee_histories_show_url
    assert_response :success
  end

  test "should get new" do
    get employee_histories_new_url
    assert_response :success
  end

  test "should get create" do
    get employee_histories_create_url
    assert_response :success
  end

  test "should get edit" do
    get employee_histories_edit_url
    assert_response :success
  end

  test "should get update" do
    get employee_histories_update_url
    assert_response :success
  end

  test "should get destroy" do
    get employee_histories_destroy_url
    assert_response :success
  end
end
