class User < ApplicationRecord
  has_many :entries

  def password=(new_password)
    self["password"] = BCrypt::Password.create(new_password)
  end

  def authenticate(plain_text_password)
    BCrypt::Password.new(self["password"]) == plain_text_password
  end
end