require "test_helper"

class Admin::Dashboard::ShowsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get admin_dashboard_shows_index_url
    assert_response :success
  end

  test "should get new" do
    get admin_dashboard_shows_new_url
    assert_response :success
  end

  test "should get create" do
    get admin_dashboard_shows_create_url
    assert_response :success
  end

  test "should get edit" do
    get admin_dashboard_shows_edit_url
    assert_response :success
  end

  test "should get update" do
    get admin_dashboard_shows_update_url
    assert_response :success
  end

  test "should get destroy" do
    get admin_dashboard_shows_destroy_url
    assert_response :success
  end
end
