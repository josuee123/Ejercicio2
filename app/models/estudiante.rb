# app/models/estudiante.rb
class Estudiante < ApplicationRecord
  # Novedad: Expresión regular para forzar el formato NN-NNNNN-N (10 caracteres)
  VALID_CARNET_REGEX = /\A\d{2}-\d{5}-\d{1}\z/

  validates :carnet, presence: true, 
                     # Ahora se valida por formato, la longitud se deduce de la Regex
                     format: { with: VALID_CARNET_REGEX, message: "debe tener el formato NN-NNNNN-N" },
                     uniqueness: { case_sensitive: false }
  
  validates :nombres, :apellidos, :carrera, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end