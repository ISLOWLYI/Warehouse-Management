class InvitationsController < ApplicationController
  skip_before_action :authenticate_user!, only: [:accept, :complete]

  def accept
    @warehouse_user = WarehouseUser.find_by(invitation_token: params[:token])
    if @warehouse_user.nil?
      flash[:alert] = "Недействительная ссылка приглашения."
      redirect_to root_path and return
    end

    if @warehouse_user.active?
      flash[:notice] = "Приглашение уже принято."
      redirect_to new_user_session_path and return
    end

    @user = @warehouse_user.user
  end

  def complete
    @warehouse_user = WarehouseUser.find_by(invitation_token: params[:token])
    if @warehouse_user.nil?
      flash[:alert] = "Недействительная ссылка приглашения."
      redirect_to root_path and return
    end

    @user = @warehouse_user.user
    if @user.update(user_params)
      @warehouse_user.update!(active: true)
      flash[:notice] = "Аккаунт успешно создан. Теперь вы можете войти."
      redirect_to new_user_session_path
    else
      render :accept, status: :unprocessable_content
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :password, :password_confirmation)
  end
end
