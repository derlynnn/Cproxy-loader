-- Pathetic Proxy - Stub Loader
-- Cara pakai: taruh file ini di %LOCALAPPDATA%\Growtopia\scripts\ lalu jalankan lewat Executor Bothax.

local URL = "https://raw.githubusercontent.com/derlynnn/Cproxy-loader/main/Loader_enc"

local function log(msg)
    LogToConsole("`0[`cPathetic Proxy`0] " .. tostring(msg))
end

local ok, res = pcall(MakeRequest, URL, "GET")
if not ok or not res or type(res.content) ~= "string" or res.content == "" then
    log("`4Gagal mengunduh loader dari server. Cek koneksi lalu coba lagi.")
    return
end

local runOk, runErr = pcall(LoadEncrypt, res.content)
if not runOk then
    log("`4Gagal menjalankan loader: " .. tostring(runErr))
end
