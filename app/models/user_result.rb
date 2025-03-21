class UserResult < ApplicationRecord
  belongs_to :user
  validates 
    :total_hardness, 
    :total_chlorine, 
    :free_chlorine, 
    :bromine, 
    :total_alkalinity, 
    :cyanuric_acid, 
    :ph, 
    presence: true

end
