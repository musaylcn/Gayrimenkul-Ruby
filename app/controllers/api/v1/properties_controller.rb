class Api::V1::PropertiesController < ApplicationController
    # GET /api/v1/properties
    def index
      # İlişkili verileri (Agent ve Photos) tek sorgu ile çekmek için 'includes' kullanıldı
      @properties = Property.all.includes(:agent, :photos) 
      render json: @properties, include: [:agent, :photos]
    end
  
    # GET /api/v1/properties/:id
    def show
      @property = Property.find(params[:id])
      # Ajan, Fotoğraflar ve İşlem Geçmişini (Müşteri detaylarıyla) dahil et
      render json: @property, include: [
        :agent, 
        :photos, 
        transactions: { 
          include: [:client] # İşlemin kiminle yapıldığını göster
        }
      ]
    rescue ActiveRecord::RecordNotFound
      render json: { error: "Mülk bulunamadı" }, status: :not_found
    end
  end