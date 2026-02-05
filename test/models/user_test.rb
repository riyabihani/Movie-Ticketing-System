require "test_helper"

class UserTest < ActiveSupport::TestCase
  def setup
    @user = User.new(
      name: "Test User",
      username: "testuser",
      email: "test@example.com",
      password: "password123",
      phone_number: "1234567890",
      address: "123 Test Street"
    )
  end

  test "valid user" do
    assert @user.valid?
  end

  test "invalid without name" do
    @user.name = nil
    assert_not @user.valid?, "User is valid without a name"
  end

  test "invalid without username" do
    @user.username = nil
    assert_not @user.valid?, "User is valid without a username"
  end

  test "invalid with duplicate username" do
    @user.save
    duplicate_user = @user.dup
    duplicate_user.email = "different@example.com"
    assert_not duplicate_user.valid?, "User is valid with a duplicate username"
  end

  test "invalid without email" do
    @user.email = nil
    assert_not @user.valid?, "User is valid without an email"
  end

  test "invalid with duplicate email" do
    @user.save
    duplicate_user = @user.dup
    duplicate_user.username = "anotheruser"
    assert_not duplicate_user.valid?, "User is valid with a duplicate email"
  end

  test "invalid email format" do
    @user.email = "invalid_email"
    assert_not @user.valid?, "User is valid with an invalid email"
  end

  test "password too short" do
    @user.password = "123"
    assert_not @user.valid?, "User is valid with a short password"
  end

  test "phone number too short" do
    @user.phone_number = "12345"
    assert_not @user.valid?, "User is valid with a short phone number"
  end

  test "phone number too long" do
    @user.phone_number = "1234567890123456"
    assert_not @user.valid?, "User is valid with a long phone number"
  end

  test "address presence validation" do
    @user.address = nil
    assert_not @user.valid?, "User is valid without an address"
  end
end
