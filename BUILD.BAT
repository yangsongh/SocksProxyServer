@echo off

:: 解除文件占用
taskkill /im SocksProxyServer.exe /f >nul 2>&1

pyinstaller --distpath build\SocksProxyServer --workpath %PYINSTALLER_CACHE_DIR% --noconfirm SocksProxyServer.spec
copy assets\config_socks.jsonc build\SocksProxyServer\config_socks.jsonc
copy assets\Stop.lnk build\SocksProxyServer\Stop.lnk
