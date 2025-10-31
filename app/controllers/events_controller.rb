class EventsController < ApplicationController
  before_action :authenticate_user!
  before_action :get_event, only: [ :edit, :update, :destroy ]

  def index
    @future_events, @past_events = Event.order(:scheduled_at).partition { |e| e.scheduled_at.future? }
  end

  def edit
    render :edit  # (Unnecessarily line, but explicit for clarity)
  end

  def update
    if @event.update(event_params)
      redirect_to events_path, notice: 'Successfully updated event.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event.destroy
    redirect_to events_path, notice: 'Successfully deleted event.'
  end

  private

  def get_event
    @event = Event.find(params[:id])
  end

  def event_params
    params.require(:event).permit(:performer, :scheduled_at, :content)
  end
end
