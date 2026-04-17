class User
  attr_reader :id, :name, :role

  VALID_ROLES = ["student", "assistant"]

  def initialize(id:, name:, role:)
    @id = id
    @name = name
    @role = role

    unless VALID_ROLES.include?(role)
      raise BookingError, "Invalid role: #{role}"
    end
  end
end