class GroupsController < ApplicationController
  before_action :authenticate_user!
  before_action :redirect_if_group_exists, only: [:new, :create]
  
  def new
  end

  def create
    group = Group.new

    if group.save
      GroupMember.create!(
        user: current_user,
        group: group
      )

      redirect_to group_path(group),
                  notice: "グループを作成しました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @group = current_user.groups.first
  end

  private
  def redirect_if_group_exists
    if current_user.groups.exists?
      redirect_to group_path(current_user.groups.first),
                  alert: "すでにグループに参加しています。"
    end
  end
end