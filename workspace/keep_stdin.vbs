Set WshShell = CreateObject("WScript.Shell")
WshShell.Run "cmd /c C:\Users\Administrator\AppData\Local\nodejs\lark-cli.cmd event consume im.message.receive_v1 --as bot", 0, False
