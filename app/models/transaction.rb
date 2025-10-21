class Transaction < ApplicationRecord
  belongs_to :client
  belongs_to :property
end