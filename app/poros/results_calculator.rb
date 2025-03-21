# app/poros/results_calculator.rb
class ResultsCalculator
  def initialize(params)
    @params = params
  end

  def cleanliness_grade
    total_hardness = @params[:total_hardness].to_i
    total_chlorine = @params[:total_chlorine].to_i
    free_chlorine = @params[:free_chlorine].to_i
    bromine = @params[:bromine].to_i
    total_alkalinity = @params[:total_alkalinity].to_i
    cyanuric_acid = @params[:cyanuric_acid].to_i
    ph = @params[:ph].to_i

    if total_hardness < 200 && total_chlorine > 3 && free_chlorine > 1 && bromine < 5 && total_alkalinity < 100 && cyanuric_acid < 50 && ph.between?(7, 7.8)
      A 
    elsif total_hardness < 300 && total_chlorine > 2 && free_chlorine > 0.5
      B
    elsif total_hardness > 300 || total_chlorine < 1
      C
    else
      D
    end
  end

  def feedback
    case cleanliness_grade
    when A
      "Great Job! No corrections needed."
    when B
      "Good, but make sure to monitor your chemical levels."
    when C
      "Risky, proceed with caution. You need to adjust your chemicals."
    when D
      "Unsafe, you need to take immediate action to fix your hot tub."
    end
  end

  def how_to_fix
    gallons_of_water = @params[:gallons_of_water].to_i
    chemicals = []
    
    if cleanliness_grade > 1
      chemicals << "Add 1 tablespoon of chlorine."
      chemicals << "Add 2 tablespoons of bromine."
      chemicals << "Adjust pH with 3 tablespoons of pH increaser."
    else
      chemicals << "No chemicals needed."
    end

    chemicals
  end
end
