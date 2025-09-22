git clone https://luajit.org/git/luajit.git
pushd luajit
pushd src
msvcbuild static
popd
mkdir install
mkdir install\lua
copy src\luajit.exe install\luajit.exe
copy src\lua51.lib install\lua51.lib
cp -r src\jit install\lua\jit
popd