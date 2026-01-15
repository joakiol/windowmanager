SortByID(windows) {
    count := windows.Length
    for i, _ in windows {
        for j, _ in windows {
            if (windows[i] > windows[j]) {
                temp := windows[i]
                windows[i] := windows[j]
                windows[j] := temp
            }
        }
    }
    return windows
}

RemoveHwndByValue(hwndList, hwndToRemove) {
    for index, hwnd in hwndList {
        if hwnd = hwndToRemove {
            hwndList.RemoveAt(index)
            break  ; remove only first match
        }
    }
	return hwndList
}

FocusWindowByIndex(exeStatement, currentIndex, removeId) {
	windows := SortByID(WinGetList(exeStatement))
	windows := RemoveHwndByValue(windows, removeId)
	if currentIndex > windows.Length
		currentIndex := 1
	WinActivate(windows[currentIndex])
	currentIndex++
	return currentIndex
}

global mID := 0
#+m:: {
	global mID
	mID := WinGetID("A")
}
#m:: {
	global mID
	if WinExist("ahk_id " mID)
		WinActivate(mID)
	else
		mID := 0
}

global iID := 0
#+i:: {
	global iID
	iID := WinGetID("A")
}
#i:: {
	global iID
	if WinExist("ahk_id " iID)
		WinActivate(iID)
	else
		iID := 0
}

global TeamsIndex := 1
#t:: {
	if WinExist("ahk_exe ms-teams.exe") {
		global TeamsIndex
		TeamsIndex := FocusWindowByIndex("ahk_exe ms-teams.exe", TeamsIndex, mID)
	} else {
		Run("C:\Users\OLSEJO\AppData\Local\Microsoft\WindowsApps\ms-teams.exe")
	}
}

global FilesIndex := 1
#f:: {
	if WinExist("ahk_exe explorer.exe ahk_class CabinetWClass") {
		global FilesIndex
		FilesIndex := FocusWindowByIndex("ahk_exe explorer.exe ahk_class CabinetWClass", FilesIndex, 0)
	} else {
		Run("explorer.exe")
	}
}

global OutlookIndex := 1
#o:: {
	if WinExist("ahk_exe OUTLOOK.EXE ahk_class rctrl_renwnd32") {
		global OutlookIndex
		OutlookIndex := FocusWindowByIndex("ahk_exe OUTLOOK.EXE ahk_class rctrl_renwnd32", OutlookIndex, 0)
	} else {
		Run("C:\Program Files\Microsoft Office\root\Office16\OUTLOOK.EXE")
	}
}

global ShellIndex := 1
#s:: {
	if WinExist("ahk_exe WindowsTerminal.exe") {
		global ShellIndex
		ShellIndex := FocusWindowByIndex("ahk_exe WindowsTerminal.exe", ShellIndex, 0)
	} else {
		Run("C:\Users\OLSEJO\AppData\Local\Microsoft\WindowsApps\wt.exe")
	}
}
#+s:: {
	Run("C:\Users\OLSEJO\AppData\Local\Microsoft\WindowsApps\wt.exe")
}

global CodeIndex := 1
#v:: {
	if WinExist("ahk_exe Code.exe") {
		global CodeIndex
		CodeIndex := FocusWindowByIndex("ahk_exe Code.exe", CodeIndex, 0)
	} else {
	Run("C:\Users\OLSEJO\AppData\Local\Programs\Microsoft VS Code\Code.exe")
	}
}
#+v:: {
	Run("C:\Users\OLSEJO\AppData\Local\Programs\Microsoft VS Code\Code.exe")
}

global ChromeIndex := 1
#c:: {
	if WinExist("ahk_exe chrome.exe") {
		global ChromeIndex
		ChromeIndex := FocusWindowByIndex("ahk_exe chrome.exe", ChromeIndex, iID)
	} else {
	Run("C:\Program Files\Google\Chrome\Application\chrome.exe")
	}
}
#+c:: {
	Run("C:\Program Files\Google\Chrome\Application\chrome.exe")
}

global PPIndex := 1
#p:: {
	if WinExist("ahk_exe POWERPNT.exe") {
		global PPIndex
		PPIndex := FocusWindowByIndex("ahk_exe POWERPNT.exe", PPIndex, 0)
	} else {
	Run("C:\Program Files\Microsoft Office\root\Office16\POWERPNT.exe")
	}
}
#+p:: {
	Run("C:\Program Files\Microsoft Office\root\Office16\POWERPNT.exe")
}

#HotIf WinActive("ahk_exe chrome.exe")
<!1::^1
<!2::^2
<!3::^3
<!4::^4
<!5::^5
<!6::^6
<!7::^7
<!8::^8
<!9::^9
<!0::^0
#HotIf

!j:: {
	if WinActive("ahk_exe Code.exe") {
		Send("{Down}")
	} else if WinActive("ahk_exe chrome.exe") {
		Send("{WheelDown 1}")
	} else if WinActive("ahk_exe ms-teams.exe") {
		Send("{Down}")
	}
}

!k:: {
	if WinActive("ahk_exe Code.exe") {
		Send("{Up}")
	} else if WinActive("ahk_exe chrome.exe") {
		Send("{WheelUp 1}")
	} else if WinActive("ahk_exe ms-teams.exe") {
		Send("{Up}")
	}
}

!w:: {
	if WinActive("ahk_exe chrome.exe") {
		Send("^w")
	} else if WinActive("ahk_exe Code.exe") {
		Send("^{f4}")
	}
}

!e:: {
	if WinActive("ahk_exe Code.exe") {
		Send("^+e")
	} else if WinActive("ahk_exe ms-teams.exe") {
		Send("^3")
	}
}

!s:: {
	if WinActive("ahk_exe Code.exe") {
		Send("^s")
	}
}

!t:: {
	if WinActive("ahk_exe Code.exe") {
		Send("^+ø")
	} else if WinActive("ahk_exe chrome.exe") {
		Send("^t")
	}
}




#+q::ExitApp()
#+r::Reload()


;;#t::
;;IfWinExist, ahk_exe ms-teams.exe
;;{
;;    WinActivate, ahk_exe ms-teams.exe
;;}
;;else
;;{
;;    Run, "C:\Users\OLSEJO\AppData\Local\Microsoft\WindowsApps\ms-teams.exe"
;;}
;;return

;;#v::
;;IfWinExist, bug.n-9.0.2 - Visual Studio Code
;;{
;;    WinActivate
;;}
;;return
