Config = {}

-- Idioma por defecto del core (coincide con setr ox:locale en server.cfg)
Config.Locale = GetConvar('ox:locale', 'es')

-- Datos iniciales para jugadores nuevos
Config.StarterMoney = {
    cash = 500,
    bank = 2500,
}

Config.DefaultJob = {
    name = 'unemployed',
    grade = 0,
}

-- Punto de spawn inicial por defecto (Legion Square)
Config.DefaultSpawn = vec4(195.17, -933.77, 29.7, 144.5)
