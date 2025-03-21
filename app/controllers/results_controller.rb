class ResultsController < ApplicationController

  def index
    @results = ResultsCalculator.new(result_params)

  end


  def result_params
    params.require(:user_result).permit(
      :total_hardness, :total_chlorine, :free_chlorine, :bromine, :total_alkalinity,
      :cyanuric_acid, :ph, :gallons_of_water
    )
  end
end