; Generated Code Do Not Modify
; package org.allbinary.log

class FileLog extends JObject {
    static f_stringUtil := JNull
    static f_logLength := 33000000
    static f_logPath := "g:\log\"
    static f_extension := JNull
    static f_fileName := JNull
    static f_backupFileName := JNull
    static f_ORG_ALLBINARY := "org.allbinary: "
    static f_firstTime := true
    static f_logFile := JNull
    static f_logFileBak := JNull
    static f_fileOut := JNull
    static f_backupIndex := 0

    static __New() {
        if (this.Prototype.__Class != "FileLog")
            return
        FileLog.f_stringUtil := StringUtil.getInstance_0()
        FileLog.f_extension := JString.newString_1("dat")
        FileLog.f_fileName := JString.newString_1(("log." . FileLog.f_extension))
        FileLog.f_backupFileName := FileLog.f_fileName.concat_1(".bak")
        FileLog.f_logFile := JFile().jinit_JFile_2(FileLog.f_logPath, FileLog.f_fileName)
    }

    initFields_FileLog() {
    }
    jinit_FileLog_0() {
        this.jinit_JObject_0()
        this.initFields_FileLog()
        return this
    }
    static createLogFile_0() {
        try {
            FileLog.f_logFile := JFile().jinit_JFile_2(FileLog.f_logPath, FileLog.f_fileName)
            if ((!FileLog.f_firstTime)) {
                FileLog.f_fileOut := BufferedWriter().jinit_BufferedWriter_1(FileWriter().jinit_FileWriter_1(FileLog.f_logFile))
            } else {
                FileLog.f_firstTime := false
                l_raFile := RandomAccessFile().jinit_RandomAccessFile_2(FileLog.f_logFile, "rw")
                l_raFile.seek_1(l_raFile.length_0())
                FileLog.f_fileOut := BufferedWriter().jinit_BufferedWriter_1(FileWriter().jinit_FileWriter_1(l_raFile.getFD_0()))
            }
            l_canWrite := FileLog.f_logFile.canWrite_0()
            return l_canWrite
        } catch Any as jcaughtN68471e {
            jcaughtN68471 := JR.caught(jcaughtN68471e)
            if (JR.instanceOf(jcaughtN68471, "Exception")) {
                l_e := jcaughtN68471
            System.f_out.println_1(("Error Creating Log: " . JR.str(l_e)))
            return false
            } else {
                throw jcaughtN68471
            }
        }
    }
    static createLogFileBackup_0() {
        try {
            l_stringMaker := StringMaker().jinit_StringMaker_0()
            FileLog.f_logFileBak := JFile().jinit_JFile_2(FileLog.f_logPath, l_stringMaker.append_1(FileLog.f_backupFileName).append_1(CommonSeps.getInstance_0().f_PERIOD).appendint_1(FileLog.f_backupIndex).toString_0())
            while (FileLog.f_logFileBak.isFile_0()) {
                FileLog.f_backupIndex++
                l_stringMaker.delete_2(0, l_stringMaker.length_0())
                FileLog.f_logFileBak := JFile().jinit_JFile_2(FileLog.f_logPath, l_stringMaker.append_1(FileLog.f_backupFileName).append_1(CommonSeps.getInstance_0().f_PERIOD).appendint_1(FileLog.f_backupIndex).toString_0())
            }
            l_line := ""
            l_tmpOut := BufferedWriter().jinit_BufferedWriter_1(FileWriter().jinit_FileWriter_1(FileLog.f_logFileBak))
            l_tmpIn := BufferedReader().jinit_BufferedReader_1(FileReader().jinit_FileReader_1(FileLog.f_logFile))
            while (l_tmpIn.ready_0()) {
                l_line := l_tmpIn.readLine_0()
                l_tmpOut.write_3(l_line, 0, l_line.length_0())
                l_tmpOut.newLine_0()
            }
            l_tmpOut.flush_0()
            l_tmpOut.close_0()
            l_tmpIn.close_0()
            FileLog.f_logFile.delete_0()
            return true
        } catch Any as jcaughtN69014e {
            jcaughtN69014 := JR.caught(jcaughtN69014e)
            if (JR.instanceOf(jcaughtN69014, "Exception")) {
                l_e := jcaughtN69014
            System.f_out.println_1(("Error Creating Backup: " . JR.str(l_e)))
            return false
            } else {
                throw jcaughtN69014
            }
        }
    }
    static put_3_String_Any_String(l_specialMessage, l_anyType, l_functionName) {
        return FileLog.put_4(l_specialMessage, l_anyType, l_functionName, JNull)
    }
    static put_4_String_Any_String_Throwable(l_specialMessage, l_anyType, l_functionName, l_exception) {
        try {
            if ((FileLog.f_firstTime == true)) {
                FileLog.createLogFileBackup_0()
                if ((FileLog.createLogFile_0() == false)) {
                    return JString.newString_1("Log File Creation Error")
                }
            }
            l_length := FileLog.f_logFile.length_0()
            if ((l_length > FileLog.f_logLength)) {
                if (((!(FileLog.createLogFileBackup_0())) || (FileLog.createLogFile_0() == false))) {
                    return JString.newString_1("Couldn't Create a Backup file")
                }
            }
            l_className := JString.newString_1(FileLog.f_stringUtil.f_NULL_STRING)
            if ((l_functionName == JNull)) {
                l_functionName := JString.newString_1(FileLog.f_stringUtil.f_NULL_STRING)
            }
            if ((l_specialMessage == JNull)) {
                l_specialMessage := JString.newString_1(FileLog.f_stringUtil.f_NULL_STRING)
            }
            if ((JR.getClass(l_anyType).getName_0() != JNull)) {
                l_className := JString.newString_1(JR.getClass(l_anyType).getName_0())
            }
            l_message := LogFormatUtil.getInstance_0().get_4(l_className, l_functionName, l_specialMessage, l_exception)
            FileLog.f_fileOut.write_3(l_message, 0, l_message.length_0())
            FileLog.f_fileOut.newLine_0()
            FileLog.f_fileOut.flush_0()
            return JString.newString_1((FileLog.f_ORG_ALLBINARY . l_message))
        } catch Any as jcaughtN70121e {
            jcaughtN70121 := JR.caught(jcaughtN70121e)
            if (JR.instanceOf(jcaughtN70121, "Exception")) {
                l_e := jcaughtN70121
            return JString.newString_1(("Error: " . JR.str(l_e)))
            } else {
                throw jcaughtN70121
            }
        }
    }
    static put_3_String_String_String(l_specialMessage, l_className, l_functionName) {
        return FileLog.put_4(l_specialMessage, l_className, l_functionName, JNull)
    }
    static put_4_String_String_String_Exception(l_specialMessage, l_className, l_functionName, l_exception) {
        try {
            if ((FileLog.f_firstTime == true)) {
                FileLog.createLogFileBackup_0()
                if ((FileLog.createLogFile_0() == false)) {
                    return JString.newString_1("Log File Creation Error")
                }
            }
            l_length := FileLog.f_logFile.length_0()
            if ((l_length > FileLog.f_logLength)) {
                if (((!(FileLog.createLogFileBackup_0())) || (FileLog.createLogFile_0() == false))) {
                    return JString.newString_1("Couldn't Create a Backup file")
                }
            }
            if ((l_functionName == JNull)) {
                l_functionName := JString.newString_1(FileLog.f_stringUtil.f_NULL_STRING)
            }
            if ((l_specialMessage == JNull)) {
                l_specialMessage := JString.newString_1(FileLog.f_stringUtil.f_NULL_STRING)
            }
            l_message := LogFormatUtil.getInstance_0().get_4(l_className, l_functionName, l_specialMessage, l_exception)
            FileLog.f_fileOut.write_3(l_message, 0, l_message.length_0())
            FileLog.f_fileOut.newLine_0()
            FileLog.f_fileOut.flush_0()
            return JString.newString_1((FileLog.f_ORG_ALLBINARY . l_message))
        } catch Any as jcaughtN71298e {
            jcaughtN71298 := JR.caught(jcaughtN71298e)
            if (JR.instanceOf(jcaughtN71298, "Exception")) {
                l_e := jcaughtN71298
            return JString.newString_1(("Error: " . JR.str(l_e)))
            } else {
                throw jcaughtN71298
            }
        }
    }
    static getFilePath_0() {
        return (FileLog.f_logPath . FileLog.f_fileName)
    }
    static put_3(a1, a2, a3) {
        if (JR.isStr(a1) && JR.isStr(a2) && JR.isStr(a3))
            return this.put_3_String_String_String(a1, a2, a3)
        if (JR.isStr(a1) && JR.isStr(a3))
            return this.put_3_String_Any_String(a1, a2, a3)
        return this.put_3_String_String_String(a1, a2, a3)
    }
    static put_4(a1, a2, a3, a4) {
        if (JR.isStr(a1) && JR.isStr(a2) && JR.isStr(a3) && JR.isA(a4, "Exception"))
            return this.put_4_String_String_String_Exception(a1, a2, a3, a4)
        if (JR.isStr(a1) && JR.isStr(a3) && JR.isA(a4, "Throwable"))
            return this.put_4_String_Any_String_Throwable(a1, a2, a3, a4)
        return this.put_4_String_String_String_Exception(a1, a2, a3, a4)
    }
}


