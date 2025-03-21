class User < ApplicationRecord
  has_secure_password

  before_save :downcase_email

  validates :first_name, :last_name, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: false }, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 6 }, if: -> { new_record? || !password.nil? }

  private

  def downcase_email
    self.email = email.downcase
  end
end
