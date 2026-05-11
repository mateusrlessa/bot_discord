import Config

if config_env() != :test do
  token = System.get_env("DISCORD_BOT_TOKEN")

  if is_nil(token) or token == "" do
    raise "Defina a variavel de ambiente DISCORD_BOT_TOKEN antes de iniciar o bot."
  end

  config :nostrum,
    token: token,
    gateway_intents: [
      :guild_messages,
      :direct_messages,
      :message_content
    ]
end
