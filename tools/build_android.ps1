param([string]$Out = "D:\usbs_build\android")
# Builds the UsbSerialForAndroid demo APK on this laptop, from a COPY of the project (never the repo folder).
#   powershell -ExecutionPolicy Bypass -File tools\build_android.ps1
# Output: <Out>\usbserialforandroid-demo-debugkey-<yyyyMMdd-HHmm>-<commit>.apk, a release build signed with Android's
# debug key (install it with: adb install -r <apk>).
# Toolchain (same as PO_1's tools/build_android.ps1): D:\Android\jdk17, D:\Android\sdk, and D:\Android\gm_user, a
# copy of GameMaker's user folder (licence + local_settings.json with the jdk / sdk / ndk paths), so the IDE's own
# settings stay untouched. Runtime 2024.14.4.268.
# Igor's release build stops at Gradle without a keystore ("path may not be null"): the script then removes the empty
# release signing from the generated Gradle project, signs with the debug key and runs assembleRelease itself.
$ErrorActionPreference = "Continue"  # PowerShell 5 turns a native tool's stderr into errors: failures are checked below
$repo = Split-Path $PSScriptRoot -Parent
$project = "$repo\source\UsbSerialForAndroid_gml"
$rt = "C:\ProgramData\GameMakerStudio2\Cache\runtimes\runtime-2024.14.4.268"
$igor = "$rt\bin\igor\windows\x64\Igor.exe"
$env:JAVA_HOME = "D:\Android\jdk17"; $env:ANDROID_HOME = "D:\Android\sdk"; $env:ANDROID_SDK_ROOT = "D:\Android\sdk"
$env:GRADLE_OPTS = "-Dorg.gradle.daemon=false"   # a leftover daemon kept Igor's log open (PO_1, 2026-11-26)

$stamp = Get-Date -Format "yyyyMMdd-HHmm"
$commit = (git -C $repo rev-parse --short HEAD 2>$null)
if (-not $commit) { $commit = "nocommit" } else { $commit = $commit.Trim() }
if (git -C $repo status --porcelain 2>$null) { $commit += "-dirty" }
$src = "$Out\src_$stamp"
New-Item -ItemType Directory -Force $src | Out-Null
robocopy $project $src /E /NFL /NDL /NJH /NJS /NP | Out-Null
$pkg = "com.kaguva.usbserialforandroid"

$log = "$Out\igor_$stamp.log"
Start-Process -WindowStyle Hidden "$env:ANDROID_HOME\platform-tools\adb.exe" "start-server"; Start-Sleep 3
Push-Location $src   # Igor writes output\<Project> under the folder it starts from: keep it in the copy
& $igor -j=8 "--project=$src\UsbSerialForAndroid.yyp" "--user=D:\Android\gm_user" "--runtimePath=$rt" "--cache=$src\_cache" "--temp=$src\_temp" "--config=Default" "--tf=$src\UsbSerialForAndroid.apk" -- Android Package *> $log
Pop-Location
$proj = "$src\_cache\android\Default"
$gradle = "$proj\$pkg\build.gradle"
if (-not (Test-Path $gradle)) { throw "Igor made no Gradle project: see $log" }
$g = [IO.File]::ReadAllText($gradle)
$g = [regex]::Replace($g, "(?s)\tsigningConfigs \{.*?\n    \}\r?\n", "", 1)
$g = $g.Replace("signingConfig signingConfigs.release", "")
$g = $g.Replace("getIsDefault().set(true)", "getIsDefault().set(true)`n`t`t`tsigningConfig signingConfigs.debug")
[IO.File]::WriteAllText($gradle, $g)
Remove-Item "$proj\$pkg\build\outputs\apk\release\*.apk" -ErrorAction SilentlyContinue
& cmd /c "`"$proj\gradle\gradlew.bat`" -p `"$proj`" assembleRelease" *>> $log
$apk = Get-ChildItem "$proj\$pkg\build\outputs\apk\release\*.apk" -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName
if (-not $apk) { throw "No APK: see $log" }
$final = "$Out\usbserialforandroid-demo-debugkey-$stamp-$commit.apk"
Copy-Item $apk $final
"APK: $final ($([math]::Round((Get-Item $final).Length/1MB, 1)) MB)"
"Log: $log"
