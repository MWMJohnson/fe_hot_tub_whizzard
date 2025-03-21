require 'rails_helper'

RSpec.describe User, type: :model do
  describe "validations" do
    subject { build(:user) }

    it { should validate_presence_of(:first_name) }
    it { should validate_presence_of(:last_name) }
    it { should validate_presence_of(:email) }
    it { should validate_uniqueness_of(:email).case_insensitive }
    it { should allow_value("test@example.com").for(:email) }
    it { should_not allow_value("invalid_email").for(:email) }
    it { should validate_length_of(:password).is_at_least(6) }
  end

  describe "secure password" do
    it "encrypts the password" do
      user = create(:user, password: "secure123")
  
      expect(user.authenticate("secure123")).to be_truthy
      expect(user.authenticate("wrongpassword")).to be_falsey
    end
  end
end
