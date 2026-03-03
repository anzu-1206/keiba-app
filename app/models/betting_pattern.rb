class BettingPattern < ApplicationRecord
    validates :name, presence: true
    validates :count, presence: true
end
