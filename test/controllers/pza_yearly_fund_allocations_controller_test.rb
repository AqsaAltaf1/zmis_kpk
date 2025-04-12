require "test_helper"

class PzaYearlyFundAllocationsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get pza_yearly_fund_allocations_index_url
    assert_response :success
  end

  test "should get show" do
    get pza_yearly_fund_allocations_show_url
    assert_response :success
  end

  test "should get new" do
    get pza_yearly_fund_allocations_new_url
    assert_response :success
  end

  test "should get create" do
    get pza_yearly_fund_allocations_create_url
    assert_response :success
  end

  test "should get edit" do
    get pza_yearly_fund_allocations_edit_url
    assert_response :success
  end

  test "should get update" do
    get pza_yearly_fund_allocations_update_url
    assert_response :success
  end

  test "should get destroy" do
    get pza_yearly_fund_allocations_destroy_url
    assert_response :success
  end
end
