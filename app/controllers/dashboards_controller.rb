class DashboardsController < ApplicationController
  before_action :authenticate_user!

  def index
    @group = current_user.groups.first
  end
end
