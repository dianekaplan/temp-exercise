class HomeController < ApplicationController
  def index
    @future_events = Event.future.order(:scheduled_at)
  end
end
