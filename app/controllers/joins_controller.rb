class JoinsController < ApplicationController
  before_action :authenticate_user!

  def new
  end

  def create
    group = Group.find_by(invite_code: join_params[:invite_code])

    if group.nil?
      flash.now[:alert] = "招待コードが無効です。"
      render :new, status: :unprocessable_entity
      return
    end

    if current_user.groups.exists?
      redirect_to group_path(current_user.groups.first),
                  alert: "すでにグループに参加しています。"
      return
    end

    if group.users.count >= 2
      flash.now[:alert] = "このグループはすでに定員に達しています。"
      render :new, status: :unprocessable_entity
      return
    end

    GroupMember.create!(
      user: current_user,
      group: group
    )

    redirect_to group_path(group),
                notice: "グループに参加しました。"
  end

  private
  
  def join_params
    params.require(:join).permit(:invite_code)
  end
end
