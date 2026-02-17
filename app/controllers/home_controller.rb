class HomeController < ApplicationController
  include SidebarData

  before_action :set_period, :set_sidebar_data, only: [ :index ]

  def index
  end
end
