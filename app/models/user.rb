class User < ApplicationRecord
  include LoggingHelper

  has_secure_password
  has_many :sessions, dependent: :destroy

  after_initialize :defaults

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :email_address, :password, presence: true
  validates :email_address, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, confirmation: true, on: :create
  validate :password_validation

  def password_validation
    if self.password
      if (self.password.length < 8) || !(self.password.match?(/[A-Z]/)) || !(self.password.match?(/[a-z]/)) || !(self.password.match?(/\d/))
        errors.add(:password, "minimal terdiri dari 8 karakter, 1 huruf besar, 1 huruf kecil, dan 1 angka")
      end
    end
  end

  def defaults
    self.admin ||= "0"
  end
end
