class FoodLookup
  def self.call(name) = new(name).call
  def initialize(name) = @name = name.to_s.downcase.strip.gsub(/\s+/, " ").unicode_normalize(:nfc)
  def call
    normalized_name = @name
    Food.find_by("LOWER(name) = ?", normalized_name) || fetch_and_cache
  end

  private

  def fetch_and_cache
    data = OpenaiFoodClient.new.fetch(@name)
    Food.create!(name: @name, short_description: data[:short_description], long_description: data[:long_description], rating_id: data[:rating])
  end
end
