class SessionsController < ApplicationController
  only_unauthenticated_access only: %i[ new create ]

  def new
  end

  def create
    if user = User.authenticate_by(params.permit(:email_address, :password))
      start_new_session_for(user)
      redirect_to after_authentication_url
    else
      flash[:email_address] = params.expect(:email_address)
      redirect_to login_path, alert: "Email atau Password yang anda berikan tidak valid"
    end
  end

  def destroy
    terminate_session
    redirect_to(login_path, status: :see_other)
  end
end
