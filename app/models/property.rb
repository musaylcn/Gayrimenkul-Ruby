class Property < ApplicationRecord
  belongs_to :agent
  has_many :photos, dependent: :destroy 
  has_many :transactions, dependent: :destroy 
  
  # N:M İlişkisi: Property, Transaction üzerinden Client'a ulaşır
  has_many :clients, through: :transactions
end