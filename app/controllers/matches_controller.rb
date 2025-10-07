class MatchesController < ApplicationController
  def index
    @matches = Match.includes(:winner, :loser).order(created_at: :desc)
  end

  def new
    @match = Match.new
    @players = Player.all
  end

  def create
    @match = Match.new(match_params)
    if @match.save
      redirect_to matches_path, notice: 'Match was successfully recorded.'
    else
      @players = Player.all
      render :new, status: :unprocessable_entity
    end
  end

  def leaderboard
    @players = Player.all.sort_by { |player| [-player.wins_count, player.losses_count] }
  end

  private

  def match_params
    params.require(:match).permit(:winner_id, :loser_id)
  end
end