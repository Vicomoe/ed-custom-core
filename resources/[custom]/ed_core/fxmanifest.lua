fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'ed_core'
author 'Eric Development'
description 'Esqueleto base para servidor custom desde cero (ox_lib + oxmysql).'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua',
}

client_scripts {
    'client/cl_main.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/sv_main.lua',
}

dependencies {
    'oxmysql',
    'ox_lib',
}
