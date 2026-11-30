; Generated Code Do Not Modify
; package org.allbinary.logic.communication.sql

class AbSqlTableUtil extends JObject {
    f_logUtil := JNull
    f_EXTENSION := JNull
    f_END := JNull
    f_SAVING_BACKUP_PATH := JNull
    f_FILE_LABEL := JNull
    f_METHOD_RESTORE_TABLE := JNull
    f_METHOD_BACKUP_TABLE := JNull
    f_METHOD_BACKUP_FILE := JNull
    f_METHOD_GET_OUTPUT_STREAM := JNull
    f_TABLE_CREATION_SUCCESS := JNull
    f_DROPPED_SUCCESS := JNull
    f_SAVING := JNull
    f_APPENDING := JNull
    f_TABLE_LABEL := JNull
    f_BACKUP_SUCCESS := JNull
    f_ERROR_CREATING := JNull
    f_TOTAL_LABEL := JNull
    f_SECTION_LABEL := JNull
    f_DASH := JNull
    f_PORTION_RESTORED := JNull
    f_specialCharArray := JNull
    f_NEW_LINE := JNull
    f_stringUtil := JNull
    f_commonStrings := JNull
    f_commonSeps := JNull
    f_sqlStrings := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AbSqlTableUtil")
            return
        AbSqlTableUtil.f_instance := AbSqlTableUtil().jinit_AbSqlTableUtil_0()
    }

    initFields_AbSqlTableUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_EXTENSION := ".adb"
        this.f_END := "')`n"
        this.f_SAVING_BACKUP_PATH := "Saving Backup: Path: "
        this.f_FILE_LABEL := " File: "
        this.f_METHOD_RESTORE_TABLE := "restoreTable()"
        this.f_METHOD_BACKUP_TABLE := "backupTable()"
        this.f_METHOD_BACKUP_FILE := "backupFile()"
        this.f_METHOD_GET_OUTPUT_STREAM := "getOutputStream()"
        this.f_TABLE_CREATION_SUCCESS := "Table Creation Successful: "
        this.f_DROPPED_SUCCESS := " Dropped Successfully"
        this.f_SAVING := "Saving: "
        this.f_APPENDING := "Appending: "
        this.f_TABLE_LABEL := "Table: "
        this.f_BACKUP_SUCCESS := " Backup Success"
        this.f_ERROR_CREATING := "Error Creating: "
        this.f_TOTAL_LABEL := " Total: "
        this.f_SECTION_LABEL := " Section: "
        this.f_DASH := " - "
        this.f_PORTION_RESTORED := " Portion Restored"
        this.f_specialCharArray := [10, 12, 13]
        this.f_NEW_LINE := "\n"
        this.f_stringUtil := StringUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_sqlStrings := SqlStrings.getInstance_0()
    }

    jinit_AbSqlTableUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AbSqlTableUtil()
        return this
    }
    static getInstance_0() {
        return AbSqlTableUtil.f_instance
    }
    getOutputStream_2(l_backupPath, l_tableName) {
        try {
            l_fileName := (l_tableName . this.f_EXTENSION)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3((this.f_SAVING . l_tableName), this, this.f_METHOD_GET_OUTPUT_STREAM)
            }
            l_backupFilePath := AbPath().jinit_AbPath_2(l_backupPath, l_fileName)
            l_backupFile := AbFile.createAbFile_1(l_backupFilePath)
            if (l_backupFile.exists_0()) {
                this.backupFile_3(l_backupFilePath, l_backupPath, l_tableName)
                l_backupFile.delete_0()
            }
            l_backupFile.createNewFile_0()
            l_outputStream := AbFileOutputStream().jinit_AbFileOutputStream_1(l_backupFile)
            return l_outputStream
        } catch Any as jcaughtN75111e {
            jcaughtN75111 := JR.caught(jcaughtN75111e)
            if (JR.instanceOf(jcaughtN75111, "Exception")) {
                l_e := jcaughtN75111
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4("Create File", this, this.f_METHOD_GET_OUTPUT_STREAM, l_e)
            }
            return JNull
            } else {
                throw jcaughtN75111
            }
        }
    }
    backupFile_3(l_path, l_backupPath, l_tableName) {
        try {
            l_calendar := Calendar.getInstance_0()
            l_timeLong := l_calendar.getTimeInMillis_0()
            l_time := l_timeLong.toString_0()
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_fileName := (l_tableName . this.f_EXTENSION)
            l_stringBuffer.append_1(l_backupPath)
            l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
            l_stringBuffer.append_1(l_time)
            l_backupAbPath := AbPath().jinit_AbPath_1(l_stringBuffer.toString_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1(this.f_SAVING_BACKUP_PATH)
                l_stringBuffer.append_1(l_backupAbPath.toFileSystemString_0())
                l_stringBuffer.append_1(this.f_FILE_LABEL)
                l_stringBuffer.append_1(l_fileName)
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_METHOD_BACKUP_FILE)
            }
            Directory.create_1(l_backupAbPath)
            l_backupFileBak := AbFile.createAbFile_1(l_backupAbPath.toFileSystemString_0())
            l_backupFileBak.createNewFile_0()
            FileUtil.getInstance_0().copy_2(l_path, l_backupAbPath)
            return true
        } catch Any as jcaughtN75806e {
            jcaughtN75806 := JR.caught(jcaughtN75806e)
            if (JR.instanceOf(jcaughtN75806, "Exception")) {
                l_e := jcaughtN75806
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_METHOD_BACKUP_FILE, l_e)
            }
            return false
            } else {
                throw jcaughtN75806
            }
        }
    }
    convertNewLines_1(l_value) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_index := 0
        l_lastIndex := 0
        while ((l_index < l_value.length_0())) {
            l_index := l_value.indexOf_2(this.f_specialCharArray[1], l_lastIndex)
            if ((l_index != JR.i32(-(1)))) {
                l_nextLine := l_value.substring_2(l_lastIndex, JR.i32(l_index - 1))
                l_stringBuffer.append_1(l_nextLine)
                l_stringBuffer.append_1(this.f_NEW_LINE)
                l_lastIndex := JR.i32(l_index + 1)
            } else {
                break
            }
        }
        if ((l_lastIndex < l_value.length_0())) {
            l_stringBuffer.append_1(l_value.substring_2(l_lastIndex, l_value.length_0()))
        }
        return l_stringBuffer.toString_0()
    }
    backupTable_1(l_abSqlTable) {
        l_tableName := l_abSqlTable.getTableName_0()
        try {
            l_count := 0
            l_sqlStatement := (this.f_sqlStrings.f_SELECT_ALL_FROM . l_tableName)
            l_path := (URLGLOBALS.getMainPath_0() . PATH_GLOBALS.getInstance_0().f_BACKUP_PATH)
            if ((!Directory.create_1(AbPath().jinit_AbPath_1(l_path)))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    this.f_logUtil.putF_3((this.f_ERROR_CREATING . l_path), this, this.f_METHOD_BACKUP_TABLE)
                }
            }
            l_rset := l_abSqlTable.executeSQLStatement_1(l_sqlStatement)
            l_rsmd := l_rset.getMetaData_0()
            l_colNum := l_rsmd.getColumnCount_0()
            l_QUERY_START := StringBuilder().jinit_StringBuilder_0().append_1(this.f_sqlStrings.f_INSERT_INTO).append_1(l_tableName).append_1(this.f_sqlStrings.f_VALUES).toString_0()
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_outputStream := this.getOutputStream_2(l_path, l_tableName)
            while (l_rset.next_0()) {
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1(l_QUERY_START)
                l_i := 1
                jforN78384 := true
                while ((jforN78384 ? (jforN78384 := false, true) : (l_i++, true)) && ((l_i < l_colNum))) {
                    l_value := l_rset.getString_1(l_i)
                    l_stringBuffer.append_1(this.convertNewLines_1(l_value))
                    l_stringBuffer.append_1(this.f_sqlStrings.f_SINGLE_QUOTE_COMMA_SEP)
                }
                l_stringBuffer.append_1(l_rset.getString_1(l_colNum))
                l_stringBuffer.append_1(this.f_END)
                l_sqlStatementLine := l_stringBuffer.toString_0()
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    this.f_logUtil.putF_3((this.f_APPENDING . l_sqlStatementLine), this, this.f_METHOD_BACKUP_TABLE)
                }
                l_outputStream.write_1(l_sqlStatementLine.getBytes_0())
            }
            StreamUtil.getInstance_0().close_1(l_outputStream)
            return ((this.f_TABLE_LABEL . l_tableName) . this.f_BACKUP_SUCCESS)
        } catch Any as jcaughtN77586e {
            jcaughtN77586 := JR.caught(jcaughtN77586e)
            if (JR.instanceOf(jcaughtN77586, "Exception")) {
                l_e := jcaughtN77586
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4("Backup Table Failed`nSQL Statement", this, this.f_METHOD_BACKUP_TABLE, l_e)
            }
            return ((this.f_TABLE_LABEL . l_tableName) . " Backup Failed")
            } else {
                throw jcaughtN77586
            }
        }
    }
    restoreTable_2(l_abSqlTable, l_portion) {
        l_tableName := l_abSqlTable.getTableName_0()
        try {
            l_path := (URLGLOBALS.getMainPath_0() . PATH_GLOBALS.getInstance_0().f_BACKUP_PATH)
            l_current := l_portion.getCurrent_0().intValue_0()
            if ((l_current == 0)) {
                if (Directory.create_1(AbPath().jinit_AbPath_1(l_path))) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                        this.f_logUtil.putF_3((this.f_ERROR_CREATING . l_path), this, this.f_METHOD_RESTORE_TABLE)
                    }
                }
            }
            l_backupFile := AbFile.createAbFile_2(l_path, (l_tableName . this.f_EXTENSION))
            l_bufferedLineReader := BufferedLineReader().jinit_BufferedLineReader_1(l_backupFile)
            l_size := l_bufferedLineReader.getSize_0()
            l_section := (JR.ldiv(l_size, l_portion.getTotal_0().intValue_0()) + 1)
            l_start := (l_section * l_current)
            l_end := (l_start + l_section)
            if ((l_end > l_size)) {
                l_end := l_size
            }
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_TOTAL_LABEL)
            l_stringBuffer.append_1(l_size)
            l_stringBuffer.append_1(this.f_SECTION_LABEL)
            l_stringBuffer.append_1(l_start)
            l_stringBuffer.append_1(this.f_DASH)
            l_stringBuffer.append_1(l_end)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_METHOD_RESTORE_TABLE)
            }
            l_bufferedLineReader.readUpToLines_1(l_start)
            l_line := this.f_stringUtil.f_EMPTY_STRING
            while (((l_bufferedLineReader.getCurrent_0() < l_end) && l_bufferedLineReader.ready_0())) {
                l_line := l_bufferedLineReader.readLine_0()
                if ((l_line.length_0() > 1)) {
                    l_abSqlTable.executeSQLStatement_1(l_line)
                }
            }
            l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
            l_stringBuffer.append_1(this.f_TABLE_LABEL)
            l_stringBuffer.append_1(l_tableName)
            l_stringBuffer.append_1(this.f_PORTION_RESTORED)
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN79291e {
            jcaughtN79291 := JR.caught(jcaughtN79291e)
            if (JR.instanceOf(jcaughtN79291, "Exception")) {
                l_e := jcaughtN79291
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4("Restore Table Failed`nSQL Statement", this, this.f_METHOD_RESTORE_TABLE, l_e)
            }
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_TABLE_LABEL)
            l_stringBuffer.append_1(l_tableName)
            l_stringBuffer.append_1(" Restoration Failed")
            return l_stringBuffer.toString_0()
            } else {
                throw jcaughtN79291
            }
        }
    }
}


