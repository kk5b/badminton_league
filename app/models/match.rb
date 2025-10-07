class Match < ApplicationRecord
  belongs_to :winner, class_name: 'Player'
  belongs_to :loser, class_name: 'Player'

  validate :winner_and_loser_are_different

  private

  def winner_and_loser_are_different
    if winner_id == loser_id
      errors.add(:base, "A player cannot play against themselves")
    end
  end
end
