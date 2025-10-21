# db/seeds.rb

# Temizlik
Transaction.destroy_all
Photo.destroy_all
Property.destroy_all
Agent.destroy_all
Client.destroy_all

puts "Veri tabanı temizlendi."

# 1. Ajanlar
agent1 = Agent.create!(name: "Ayşe Demir", license_id: "A1001")

# 2. Müşteriler
client1 = Client.create!(name: "Burak Kaya", phone: "530-1111")
client2 = Client.create!(name: "Cansu Ece", phone: "530-2222")

# 3. Mülkler
property1 = agent1.properties.create!(address: "Beşiktaş/İstanbul", price: 5500000.00, listing_type: "Satılık", bedrooms: 3)
property2 = agent1.properties.create!(address: "Çankaya/Ankara", price: 15000.00, listing_type: "Kiralık", bedrooms: 2)

# 4. Fotoğraflar
property1.photos.create!(url: "besiktas_on.jpg", description: "Ön cephe")

# 5. İşlemler (Transaction)
Transaction.create!(
  client: client1, 
  property: property1, 
  transaction_type: "Satış", 
  date: Date.today.ago(1.month), 
  amount: 5500000.00
)

puts "Test verileri başarıyla oluşturuldu."