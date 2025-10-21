class Client < ApplicationRecord
    has_many :transactions, dependent: :destroy 
    
    # N:M İlişkisi: Client, Transaction üzerinden Property'ye ulaşır
    has_many :properties, through: :transactions
  end