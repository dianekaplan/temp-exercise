require 'rails_helper'

RSpec.describe 'Events', type: :system do
  before do
    @events = {
      future: FactoryBot.create(:event, scheduled_at: DateTime.current + 1.week),
      past: FactoryBot.create(:event, scheduled_at: DateTime.current - 1.week)
    }
    @user = FactoryBot.create :user
    visit new_user_session_path
    fill_in 'Username', with: @user.username
    fill_in 'Password', with: 'secret'
    click_on 'Submit'
  end

  describe '#index' do
    it 'displays expected future event information' do
      visit events_path
      within 'table.future tbody tr' do
        expect(page).to have_content(@events[:future].scheduled_at.in_time_zone('Eastern Time (US & Canada)').strftime('%m/%d/%Y %I:%M %p'))
        expect(page).to have_content(@events[:future].performer)
        expect(page).to have_content(@events[:future].content)
      end
    end

    it 'displays expected past event information' do
      visit events_path
      within 'table.past tbody tr' do
        expect(page).to have_content(@events[:past].scheduled_at.in_time_zone('Eastern Time (US & Canada)').strftime('%m/%d/%Y %I:%M %p'))
        expect(page).to have_content(@events[:past].performer)
        expect(page).to have_content(@events[:past].content)
      end
    end
  end

  describe '#destroy' do
    it 'successfully deletes a future event' do
      visit events_path
      within 'table.future tbody tr' do
        expect {
          click_on 'Delete'
          sleep 0.25
        }.to change(Event, :count).by(-1)
      end
    end

    it 'should not display delete link for past events' do
      visit events_path
      within 'table.past tbody tr' do
        expect(page).not_to have_link('Delete')
      end
    end
  end

  describe '#edit' do
    it 'successfully updates a future event with valid data' do
      visit events_path
      within 'table.future tbody tr' do
        click_on 'Edit'
      end

      expect(page).to have_content('Edit Event')

      fill_in 'Performer', with: 'Updated Performer'
      fill_in 'Content', with: 'Updated content for the event'
      click_on 'Update Event'

      expect(page).to have_content('Successfully updated event')
      expect(page).to have_content('Updated Performer')
      expect(page).to have_content('Updated content for the event')
    end

    it 'shows validation errors when updating with invalid data' do
      visit events_path
      within 'table.future tbody tr' do
        click_on 'Edit'
      end

      fill_in 'Performer', with: ''
      fill_in 'Content', with: ''
      click_on 'Update Event'

      expect(page).to have_content("can't be blank")
      expect(page).to have_content('Edit Event')
    end

    it 'does not display edit link for past events' do
      visit events_path
      within 'table.past tbody tr' do
        expect(page).not_to have_link('Edit')
      end
    end
  end
end
