Add-Type -TypeDefinition @'
using System.Runtime.InteropServices;
public class Mci {
    [DllImport("winmm.dll")]
    public static extern int mciSendString(string cmd, System.Text.StringBuilder ret, int retLen, System.IntPtr hwnd);
}
'@

$folder = "$HOME\.claude\sounds"
$f = (Get-ChildItem $folder -File | Get-Random).FullName

[Mci]::mciSendString("open `"$f`" type mpegvideo alias snd", $null, 0, [System.IntPtr]::Zero) | Out-Null
[Mci]::mciSendString("play snd wait", $null, 0, [System.IntPtr]::Zero) | Out-Null
[Mci]::mciSendString("close snd", $null, 0, [System.IntPtr]::Zero) | Out-Null
