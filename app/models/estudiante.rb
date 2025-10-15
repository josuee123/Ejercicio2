# app/models/estudiante.rb
class Estudiante < ApplicationRecord
  # TDD: Para que los tests de carnet pasen (Presencia, Longitud 8, Unicidad)
  validates :carnet, presence: true, 
                     length: { is: 8 }, 
                     uniqueness: { case_sensitive: false }
  
  # Validación de Presencia para los demás campos
  validates :nombres, :apellidos, :carrera, presence: true
  
  # Validación de Email (Presencia, formato y unicidad)
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end