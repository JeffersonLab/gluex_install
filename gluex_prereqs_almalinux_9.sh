#!/bin/bash
dnf -y update
dnf -y install epel-release
dnf -y install dnf-plugins-core
yum -y install https://repo.opensciencegrid.org/osg/24-main/osg-24-main-el9-release-latest.rpm
#dnf config-manager --set-enabled PowerTools
#dnf config-manager --set-enabled powertools
dnf config-manager --set-enabled crb
dnf install -y subversion wget gcc-c++ gcc-gfortran imake libXt-devel \
    openmotif-devel libXpm-devel python-unversioned-command \
    bzip2-devel tcsh python3-scons expat-devel \
    perl-XML-Simple perl-XML-Writer patch perl-File-Slurp git \
    mesa-libGLU-devel cmake \
    boost-devel gsl-devel glibc-langpack-en \
    libtool which bc nano cmake3 xrootd-client-libs xrootd-client \
    make libXi-devel python3-future \
    emacs gdb mariadb xterm python3-devel boost-python3-devel fmt-devel \
    libtirpc-devel mariadb-devel python3-mysqlclient xrootd-devel xrootd-client-devel \
    libnsl2-devel qt5 qt5-qtx11extras qt5-devel \
    python3-sqlalchemy python3-ply python3-click \
    apptainer htgettoken osg-ca-certs pelican \
    gfal2-all gfal2-util-scripts gfal2-plugin-xrootd python3-gfal2 python3-gfal2-util \
    hdf5-devel
pip install mysql-connector-python rucio-clients-gluex
cd /usr/include
if [[ ! -e freetype ]]; then
    ln -s freetype2/freetype freetype
fi
isDockerBuildkit(){
    local cgroup=/proc/1/cgroup
    [[ -f "$cgroup" ]] && grep -q '.*:cpuset:/docker/buildkit/' "$cgroup"
}
isKanikoBuild(){
    [[ -d "/kaniko" ]]
}
isBuildahBuild(){
    [[ "${GLUEX_BUILD_ENGINE:-}" == "buildah" || "${container:-}" == "buildah" ]]
}
if isDockerBuildkit || isKanikoBuild || isBuildahBuild; then source /gluex_install/gluex_prereqs_postprocessor.sh ; fi
