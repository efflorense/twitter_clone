class SessionsController < ApplicationController
  def new
    # просто показати форму входу
  end

  def create
    user = User.find_by(username: params[:username])
    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to tweets_path, notice: 'Успішний вхід!'
    else
      flash.now[:alert] = 'Невірний нік або пароль'
      render :new
    end
  end  

  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: 'Ви вийшли з акаунту'
  end
end
