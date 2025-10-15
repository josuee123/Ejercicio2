json.extract! estudiante, :id, :nombres, :apellidos, :carrera, :carnet, :email, :created_at, :updated_at
json.url estudiante_url(estudiante, format: :json)
