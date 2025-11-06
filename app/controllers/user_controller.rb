class UserController < ApplicationController
  include LoggingHelper

  only_unauthenticated_access only: %i[ new create ]

  def new
  end

  def create
    user = User.new(params.permit(:email_address, :password, :password_confirmation, :admin))
    if user.save
      redirect_to login_path, notice: "Silakan masuk menggunakan akun yang baru saja anda buat"
    else
      flash[:errors] = user.errors.full_messages
      flash[:email_address] = params.expect(:email_address)
      redirect_to register_path, alert: "Gagal membuat akun karena error:"
    end
  end
end
