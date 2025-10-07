class Player < ApplicationRecord
  validates :name, presence: true, uniqueness: true

  has_many :won_matches, class_name: 'Match', foreign_key: 'winner_id'
  has_many :lost_matches, class_name: 'Match', foreign_key: 'loser_id'

  def wins_count
    won_matches.count
  end

  def losses_count
    lost_matches.count
  end

  def total_matches
    wins_count + losses_count
  end

  def win_percentage
    return 0 if total_matches.zero?
    (wins_count.to_f / total_matches * 100).round(2)
  end
end
