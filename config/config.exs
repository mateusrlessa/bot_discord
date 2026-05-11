import Config

config :meu_bot,
  store_file: System.get_env("MEU_BOT_STORE_PATH") || "contacts.json",
  enable_consumer: config_env() != :test

config :nostrum,
  ffmpeg: nil
