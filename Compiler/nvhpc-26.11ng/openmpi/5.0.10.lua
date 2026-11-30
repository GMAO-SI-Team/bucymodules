--[[

Built with:

module load nvhpc/26.11ng

mkdir build-nvhpc-nompi-26.11ng && cd build-nvhpc-nompi-26.11ng

../configure --disable-wrapper-rpath --disable-wrapper-runpath \
      CC=nvc CXX=nvc++ FC=nvfortran \
      CFLAGS='-fPIC' FCFLAGS='-fPIC' \
      --with-pmix=internal --with-hwloc=internal --with-libevent=internal \
      --prefix=/ford1/share/gmao_SIteam/MPI/openmpi/5.0.10/nvhpc-nompi-26.11ng |& tee configure.nvhpc-nompi-26.11ng.log

mv config.log config.nvhpc-nompi-26.11ng.log
make -j4 |& tee make.nvhpc-nompi-26.11ng.log
make install |& tee makeinstall.nvhpc-nompi-26.11ng.log
make check |& tee makecheck.nvhpc-nompi-26.11ng.log

--]]

family("MPI")
prereq("nvhpc/26.11ng")

local compilername = "nvhpc-nompi-26.11ng"
local version = "5.0.10"
local siteamdir = "/ford1/share/gmao_SIteam"
local pkgdir = pathJoin(siteamdir,"MPI","openmpi",version,compilername)

-- Setup Modulepath for packages built by this MPI stack
local mroot = "/ford1/share/gmao_SIteam/lmodulefiles"
local mdir = pathJoin(mroot,"MPI/nvhpc-26.11ng",("openmpi-"..version))
prepend_path("MODULEPATH", mdir)

setenv("OPENMPI",pkgdir)
setenv("MPIHOME",pkgdir)
setenv("MPI_HOME",pkgdir)

prepend_path("PATH",pathJoin(pkgdir,"bin"))
prepend_path("LD_LIBRARY_PATH",pathJoin(pkgdir,"lib"))
prepend_path("LIBRARY_PATH",pathJoin(pkgdir,"lib"))
prepend_path("INCLUDE",pathJoin(pkgdir,"include"))
prepend_path("MANPATH",pathJoin(pkgdir,"share/man"))
