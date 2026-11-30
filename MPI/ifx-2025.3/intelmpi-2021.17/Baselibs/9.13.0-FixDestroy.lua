--[[

This was cloned with:

git clone -j 4 --recurse-submodules -b v9.13.0 https://github.com/GEOS-ESM/ESMA-Baselibs.git ESMA-Baselibs-9.13.0/src

and then I updated ESMF to fix/component-destroy

This was built using:

ml GEOSpyD/25.3.1-0/3.13 ifx/2025.3 intelmpi/2021.17

make -j6 install ESMF_COMM=intelmpi CONFIG_SETUP='ifx_2025.3-intelmpi_2021.17' |& tee makeinstall.ifx_2025.3-intelmpi_2021.17.log

--]]

family("Baselibs")

local compilername = "ifx-2025.3"
local mpiname = "intelmpi-2021.17"

local configsetup = "ifx_2025.3-intelmpi_2021.17"

local version = myModuleVersion()
--local baselibdir = "/ford1/share/gmao_SIteam/Baselibs/ESMA-Baselibs-" .. version
local baselibdir = "/ford1/share/gmao_SIteam/Baselibs/TmpBaselibs/ESMA-Baselibs-9.13.0-DestroyFix"
local pkgdir = pathJoin(baselibdir,"x86_64-pc-linux-gnu",configsetup)

-- Setup Modulepath for packages built by this MPI stack
local mroot = "/ford1/share/gmao_SIteam/lmodulefiles"
local mdir = pathJoin(mroot,"Baselibs",compilername,mpiname)
prepend_path("MODULEPATH", mdir)

setenv("BASEDIR",pkgdir)
setenv("basedir",pkgdir)
setenv("BASEBIN",pathJoin(pkgdir,"Linux/bin"))

prepend_path("PATH",pathJoin(pkgdir,"Linux/bin"))
prepend_path("LD_LIBRARY_PATH",pathJoin(pkgdir,"Linux/lib"))
prepend_path("DYLD_LIBRARY_PATH",pathJoin(pkgdir,"Linux/lib"))
prepend_path("MANPATH",pathJoin(pkgdir,"Linux/share/man"))

setenv("UDUNITS2_XML_PATH",pathJoin(pkgdir,"Linux/share/udunits/udunits2.xml"))
