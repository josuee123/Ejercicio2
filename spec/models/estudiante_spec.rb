# spec/models/estudiante_spec.rb

require 'rails_helper'

RSpec.describe Estudiante, type: :model do
  # Descomenta o elimina la línea pending:
  # pending "add some examples to (or delete) #{__FILE__}"

  # PRUEBAS PARA CARNET (Longitud y Unicidad)
  it { should validate_presence_of(:carnet) } 
  it { should validate_length_of(:carnet).is_equal_to(8) }
  it { should validate_uniqueness_of(:carnet).case_insensitive } 

  # PRUEBAS PARA PRESENCIA DE OTROS CAMPOS
  it { should validate_presence_of(:nombres) }
  it { should validate_presence_of(:apellidos) }
  it { should validate_presence_of(:carrera) }
  it { should validate_presence_of(:email) }
end
