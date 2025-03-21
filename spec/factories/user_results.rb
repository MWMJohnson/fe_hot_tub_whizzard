FactoryBot.define do
  factory :user_result do
    total_hardness { 1 }
    total_chlorine { 1 }
    free_chlorine { 1 }
    bromine { 1 }
    total_alkalinity { 1 }
    cyanuric_acid { 1 }
    ph { 1 }
    gallons_of_water { 1 }
    user { nil }
  end
end
