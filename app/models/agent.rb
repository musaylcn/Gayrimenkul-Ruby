class Agent < ApplicationRecord
    has_many :properties, dependent: :destroy
end