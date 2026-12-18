# herdr on Windows reads %APPDATA%\herdr\config.toml. Point it at
# ~/.config/herdr/config.toml, the same file as on Linux and macOS.
$path = Join-Path $HOME '.config\herdr\config.toml'

if ([Environment]::GetEnvironmentVariable('HERDR_CONFIG_PATH', 'User') -ne $path) {
    [Environment]::SetEnvironmentVariable('HERDR_CONFIG_PATH', $path, 'User')
    Write-Host "Set HERDR_CONFIG_PATH to $path. Restart herdr from a new terminal to use it."
}

$old = Join-Path $env:APPDATA 'herdr\config.toml'
if (Test-Path $old) {
    Write-Warning "$old is no longer read. Move anything you need into $path, then delete it."
}
