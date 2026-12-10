--[[

Module for installing mepo development

Go to:

/ford1/share/gmao_SIteam/mepo-develop

and run:

uv sync

--]]


local name = "mepo"
local version = "develop"
local installdir = "/ford1/share/gmao_SIteam/mepo-develop"
local pkgdir = pathJoin(installdir,'.venv')

whatis([===[loads the mepo develop environment]===])

prepend_path{"PATH",pathJoin(pkgdir,"bin")}
