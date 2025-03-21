class SessionsController < ApplicationController
  def new
    
  end

  def create
    user = User.find_by(email: login_params[:email])
    if user&.authenticate(login_params[:password])
      flash[:success] = "Welcome, #{user.first_name}!"
      session[:user_id] = user.id
      redirect_to "/"
    else
      flash[:error] = "Sorry, your credentials are bad."
      redirect_to login_path
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: "You have successfully logged out."
  end

  private
  def login_params
    params.permit(:email, :password)  
  end
end