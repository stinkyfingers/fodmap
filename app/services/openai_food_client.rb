require "net/http"

class OpenaiFoodClient
  def fetch(name)
    uri = URI("https://api.openai.com/v1/responses")

    ratings = Rating.all
    ratings_options = ratings.map do |rating|
      {
        id: rating.id,
        value: rating.value,
        description: rating.description
      }
    end
    schema = {
      type: "object",
      properties: {
        short_description: {
          type: "string",
          description: "A concise description, maximum 15 words."
        },
        long_description: {
          type: "string",
          description: "A detailed description of the food and its characteristics."
        },
        rating: {
          type: "integer",
          enum: ratings.map(&:id)
        }
      },
      required: [ "short_description", "long_description", "rating" ],
      additionalProperties: false
    }

    instructions = <<~PROMPT
      You are a medical professional and a nutrition expert.
      Analyze the degree to which this food item is FODMAP-safe.
      Provide a short, single-sentence description of your rationale (short_description).
      Provide a longer, as needed, description of findings (some complex or aggregate food
      items may have variable ingredients to note) (long_description).
      Available ratings: #{ratings_options.to_json}.
      Select exactly one rating. Use its ID.
    PROMPT

    request = Net::HTTP::Post.new(uri)
    request["Authorization"] = "Bearer #{ENV.fetch('OPENAI_API_KEY')}"
    request["Content-Type"] = "application/json"
    request.body = {
      model: "#{ENV.fetch('OPENAI_MODEL')}",
      instructions: instructions,
      input: name,
      text: {
        format: {
          type: "json_schema",
          name: "food_analysis",
          strict: true,
          schema: schema
        }
      }
    }.to_json

    response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(request)
    end

    raise "OpenAI error: #{response.body}" unless response.is_a?(Net::HTTPSuccess)

    body = JSON.parse(response.body, symbolize_names: true)
    message = body[:output]&.find do |item|
      item[:type] == "message" && item[:role] == "assistant"
    end
    content = message&.dig(:content)&.find do |item|
      item[:type] == "output_text"
    end
    raise "No text output from OpenAI" unless content

    JSON.parse(content[:text], symbolize_names: true)
  end
end
