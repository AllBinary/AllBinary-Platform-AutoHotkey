; Generated Code Do Not Modify
; package org.allbinary.logic.io.file

class FileUtil extends JObject {
    f_logUtil := JNull
    f_directory := JNull
    f_logConfigTypeFactory := JNull
    f_commonStrings := JNull
    f_streamUtil := JNull
    f_WRITE_LABEL := JNull
    f_DATA_LABEL := JNull
    f_WRITE_METHOD := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FileUtil")
            return
        FileUtil.f_instance := FileUtil().jinit_FileUtil_0()
    }

    initFields_FileUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_directory := Directory.getInstance_0()
        this.f_logConfigTypeFactory := LogConfigTypeFactory.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_streamUtil := StreamUtil.getInstance_0()
        this.f_WRITE_LABEL := "Write file: "
        this.f_DATA_LABEL := " data: "
        this.f_WRITE_METHOD := "write"
    }
    static getInstance_0() {
        return FileUtil.f_instance
    }
    jinit_FileUtil_0() {
        this.jinit_JObject_0()
        this.initFields_FileUtil()
        return this
    }
    write_2_InputStream_AbFile(l_inputStream, l_file) {
        l_dataOutputStream := DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(l_file)
        this.write_2(l_inputStream, l_dataOutputStream)
    }
    write_2_InputStream_AbDataOutputStream(l_inputStream, l_dataOutputStream) {
        try {
            l_dataOutputStream := StreamUtil.getInstance_0().get_3(l_inputStream, l_dataOutputStream, JR.newArray(16384, 0))
            l_dataOutputStream.flush_0()
        } finally {
            StreamUtil.getInstance_0().close_1(l_dataOutputStream)
        }
    }
    write_3(l_inputStream, l_dataOutputStream, l_buffer) {
        try {
            l_dataOutputStream := StreamUtil.getInstance_0().get_3(l_inputStream, l_dataOutputStream, l_buffer)
            l_dataOutputStream.flush_0()
        } finally {
            StreamUtil.getInstance_0().close_1(l_dataOutputStream)
        }
    }
    copy_2_AbFileInputStream_AbDataOutputStream(l_dataInputStream, l_dataOutputStream) {
        try {
            l_dataOutputStream := StreamUtil.getInstance_0().get_3(l_dataInputStream, l_dataOutputStream, JR.newArray(16384, 0))
            l_dataOutputStream.flush_0()
        } finally {
            StreamUtil.getInstance_0().close_1(l_dataOutputStream)
            StreamUtil.getInstance_0().close_1(l_dataInputStream)
        }
    }
    fixPath_4(l_file, l_path, l_realPath, l_cloud) {
        l_beginIndex := JR.i32(l_file.getPath_0().indexOf_1(l_cloud) + l_cloud.length_0())
        l_endIndex := l_file.getPath_0().indexOf_1(l_file.getName_0())
        l_fixedPathString := (l_realPath.toFileSystemString_0() . l_file.getPath_0().substring_2(l_beginIndex, l_endIndex))
        l_fixedPath := AbPath().jinit_AbPath_2(l_fixedPathString, StringUtil.getInstance_0().f_EMPTY_STRING)
        this.f_directory.create_1(l_fixedPath)
        l_string := l_fixedPath.toFileSystemString_0()
        if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
            this.f_logUtil.putF_3(l_string, this, "fixPath")
        }
        l_outPath := AbPath().jinit_AbPath_2(l_string, l_file.getName_0())
        return l_outPath
    }
    copyToCloud_4_AbFile_AbPath_AbPath_String(l_file, l_path, l_realPath, l_cloud) {
        this.copyToCloud_6(l_file, l_path, l_realPath, l_cloud, false, false)
    }
    copyToCloud_6(l_file, l_path, l_realPath, l_cloud, l_overwriteNewer, l_overwriteAll) {
        try {
            l_outPath := this.fixPath_4(l_file, l_path, l_realPath, l_cloud)
            l_outFile := AbFile.createAbFileFromAbPath_1(l_outPath)
            if ((!this.copyPrepare_4(l_file, l_outFile, l_overwriteNewer, l_overwriteAll))) {
                return
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1("Out File: ")
                    l_stringBuffer.append_1(l_outFile.getPath_0())
                    l_stringBuffer.append_1(" In File: ")
                    l_stringBuffer.append_1(l_file.getPath_0())
                    l_stringBuffer.append_1(" to cloud.")
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), "copyToCloud")
                }
            }
            l_dataOutputStream := DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(l_outFile)
            l_fileInputStream := AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(l_file)
            this.copy_2(l_fileInputStream, l_dataOutputStream)
        } catch Any as jcaughtN74928e {
            jcaughtN74928 := JR.caught(jcaughtN74928e)
            if (JR.instanceOf(jcaughtN74928, "Exception")) {
                l_e := jcaughtN74928
            if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILEERROR)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Error Copying File File: ")
                l_stringBuffer.append_1(l_file.toString_0())
                l_stringBuffer.append_1(" to cloud.")
                this.f_logUtil.put_4(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), "copyToCloud", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN74928
            }
        }
    }
    copyToCloud_2(l_file, l_outFile) {
        this.copyToCloud_4(l_file, l_outFile, false, false)
    }
    copyToCloud_4_AbFile_AbFile_boolean_boolean(l_file, l_outFile, l_overwriteNewer, l_overwriteAll) {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((!this.copyPrepare_4(l_file, l_outFile, l_overwriteNewer, l_overwriteAll))) {
                return
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
                    l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                    l_stringBuffer.append_1("Out File: ")
                    l_stringBuffer.append_1(l_outFile.getPath_0())
                    l_stringBuffer.append_1(" In File: ")
                    l_stringBuffer.append_1(l_file.getPath_0())
                    l_stringBuffer.append_1(" to cloud.")
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), "copyToCloud")
                }
            }
            l_dataOutputStream := DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(l_outFile)
            l_fileInputStream := AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(l_file)
            this.copy_2(l_fileInputStream, l_dataOutputStream)
        } catch Any as jcaughtN76145e {
            jcaughtN76145 := JR.caught(jcaughtN76145e)
            if (JR.instanceOf(jcaughtN76145, "Exception")) {
                l_e := jcaughtN76145
            if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILEERROR)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Error Copying File File: ")
                l_stringBuffer.append_1(l_file.toString_0())
                l_stringBuffer.append_1(" to cloud.")
                this.f_logUtil.put_4(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), "copyToCloud", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN76145
            }
        }
    }
    copyPrepare_4(l_fromFile, l_toFile, l_overwriteNewer, l_overwriteAll) {
        if (l_toFile.exists_0()) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if (l_overwriteAll) {
                if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
                    l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                    l_stringBuffer.append_1("Overwriting File: ")
                    l_stringBuffer.append_1(l_toFile.getPath_0())
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), "copyFile")
                }
                l_toFile.delete_0()
                l_toFile.createNewFile_0()
            } else if (((l_toFile.lastModified_0() < l_fromFile.lastModified_0()) && l_overwriteNewer)) {
                if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
                    l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                    l_stringBuffer.append_1("Newer by: ")
                    l_stringBuffer.appendlong_1((l_fromFile.lastModified_0() - l_toFile.lastModified_0()))
                    l_stringBuffer.append_1("ms ")
                    l_stringBuffer.append_1("Copying File: ")
                    l_stringBuffer.append_1(l_toFile.getPath_0())
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), "copyFile")
                }
                l_toFile.delete_0()
                l_toFile.createNewFile_0()
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
                    l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                    l_stringBuffer.append_1("File Already Exists")
                    if (l_overwriteNewer) {
                        l_stringBuffer.append_1(" And Is Not Older")
                    } else {
                        l_stringBuffer.append_1(" And Not A In Overwrite Mode")
                    }
                    l_stringBuffer.append_1(CommonLabels.getInstance_0().f_COLON_SEP)
                    l_stringBuffer.append_1(l_toFile.getPath_0())
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), "copyFile")
                }
                return false
            }
        } else {
            l_toFile.createNewFile_0()
        }
        return true
    }
    copyFile_2(l_fromFile, l_toFile) {
        this.copyFile_4(l_fromFile, l_toFile, false, false)
    }
    copyFile_4(l_fromFile, l_toFile, l_overwriteNewer, l_overwriteAll) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Copying ")
                l_stringBuffer.appendlong_1(l_fromFile.length_0())
                l_stringBuffer.append_1(" bytes from File: ")
                l_stringBuffer.append_1(l_fromFile.getPath_0())
                l_stringBuffer.append_1(" to: ")
                l_stringBuffer.append_1(l_toFile.getPath_0())
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), "copyFile")
            }
            if ((!this.copyPrepare_4(l_fromFile, l_toFile, l_overwriteNewer, l_overwriteAll))) {
                return
            }
            l_dataOutputStream := DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(l_toFile)
            l_fileInputStream := AbFileInputStream.createFromAbFile_1(l_fromFile)
            this.copy_2(l_fileInputStream, l_dataOutputStream)
        } catch Any as jcaughtN78534e {
            jcaughtN78534 := JR.caught(jcaughtN78534e)
            if (JR.instanceOf(jcaughtN78534, "Exception")) {
                l_e := jcaughtN78534
            if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILEERROR)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Error Copying File fromFile: ")
                l_stringBuffer.append_1(l_fromFile.toString_0())
                l_stringBuffer.append_1(" to: ")
                l_stringBuffer.append_1(l_toFile.toString_0())
                this.f_logUtil.put_4(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), "copyFile", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN78534
            }
        }
    }
    static getNewDirectory_1(l_fromFile) {
        l_newDirectory := l_fromFile.getPath_0()
        l_separatorChar := FilePathData.getInstance_0().f_PATH_START
        if (AbIOSystem.getInstance_0().isType_1("com.vobject.appengine.java.io")) {
            l_separatorChar := AbPathData.getInstance_0().f_SEPARATOR
        }
        l_lastIndex := l_newDirectory.lastIndexOf_1(l_separatorChar)
        if ((l_lastIndex >= l_newDirectory.length_0())) {
            l_newDirectory := l_newDirectory.substring_2(0, JR.i32(l_newDirectory.length_0() - 1))
            l_lastIndex := l_newDirectory.lastIndexOf_1(l_separatorChar)
        }
        return l_newDirectory.substring_2(l_lastIndex, l_newDirectory.length_0())
    }
    copyDirectoryPortion_6(l_fromDirectoryAbPath, l_toDirectoryAbPath, l_overwriteNewer, l_overwriteAll, l_current, l_total) {
        l_file := AbFile.createAbFileFromAbPath_1(l_fromDirectoryAbPath)
        if ((!l_file.isDirectory_0())) {
            throw JR.throwable(Exception().jinit_Exception_1(("Not a directory: " . l_file.getPath_0())))
        }
        l_fileList := this.f_directory.search_2(l_file, true)
        l_size := l_fileList.size_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Searched: ")
        l_stringBuffer.append_1(l_file.getPath_0())
        l_stringBuffer.append_1(" Total: ")
        l_stringBuffer.appendint_1(l_size)
        l_portion := JR.i32(JR.idiv(l_size, l_total) + 1)
        l_start := JR.i32(l_portion * l_current)
        l_end := JR.i32(l_start + l_portion)
        if ((l_end > l_size)) {
            l_end := l_size
        }
        l_stringBuffer.append_1(" Section: ")
        l_stringBuffer.appendint_1(l_start)
        l_stringBuffer.append_1(" - ")
        l_stringBuffer.appendint_1(l_end)
        if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), "copySomeFilesToDirectory()")
        }
        l_nextFile := JNull
        l_index := l_start
        jforN80925 := true
        while ((jforN80925 ? (jforN80925 := false, true) : (l_index++, true)) && ((l_index < l_end))) {
            l_nextFile := l_fileList.get_1(l_index)
            if (l_nextFile.isDirectory_0()) {
            } else {
                l_path := AbPath().jinit_AbPath_2(l_nextFile.getPath_0(), StringUtil.getInstance_0().f_EMPTY_STRING).getPath_0()
                l_beginIndex := l_fromDirectoryAbPath.getPath_0().length_0()
                if ((l_path.indexOf_1(URLGLOBALS.getWebappPath_0()) < 0)) {
                    l_beginIndex := JR.i32(l_beginIndex - AbPath().jinit_AbPath_2(URLGLOBALS.getWebappPath_0(), StringUtil.getInstance_0().f_EMPTY_STRING).getPath_0().length_0())
                }
                l_newPath := (l_toDirectoryAbPath.toFileSystemString_0() . l_path.substring_1(l_beginIndex))
                l_toFile := AbFile.createAbFileFromAbPath_1(AbPath().jinit_AbPath_2(l_newPath, StringUtil.getInstance_0().f_EMPTY_STRING))
                this.copyFile_4(l_nextFile, l_toFile, l_overwriteNewer, l_overwriteAll)
            }
        }
    }
    copyDirectory_2(l_fromFile, l_to) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Copying Directory from: ")
                l_stringBuffer.append_1(l_fromFile.getPath_0())
                l_stringBuffer.append_1(" to: ")
                l_stringBuffer.append_1(l_to.getPath_0())
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), "copyDirectory")
            }
            l_newDirectory := FileUtil.getNewDirectory_1(l_fromFile)
            l_newDirectoryAbPath := AbPath().jinit_AbPath_2(((l_to.getPath_0() . AbPathData.getInstance_0().f_SEPARATOR) . l_newDirectory), StringUtil.getInstance_0().f_EMPTY_STRING)
            if ((!this.f_directory.create_1(l_newDirectoryAbPath))) {
                throw JR.throwable(Exception().jinit_Exception_1(("Failed to create directory: " . JR.str(l_newDirectoryAbPath))))
            }
            l_fileArray := FileWrapperUtil.wrapFiles_1(l_fromFile.listFiles_0())
            l_size := l_fileArray.Length
            if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Copying ")
                l_stringBuffer.appendint_1(l_size)
                l_stringBuffer.append_1(" files from: ")
                l_stringBuffer.append_1(l_fromFile.getPath_0())
                l_stringBuffer.append_1(" to: ")
                l_stringBuffer.append_1(l_to.getPath_0())
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), "copyDirectory")
            }
            l_file := JNull
            l_index := 0
            jforN82844 := true
            while ((jforN82844 ? (jforN82844 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_file := l_fileArray[l_index + 1]
                if (l_file.isFile_0()) {
                    this.copyFile_2(l_file, AbFile.createAbFilePathAndName_2(l_newDirectoryAbPath.toString_0(), l_file.getName_0()))
                } else if (l_file.isDirectory_0()) {
                    this.copyDirectory_2(l_file, AbFile.createAbFileFromAbPath_1(l_newDirectoryAbPath))
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1("File Copy Error"))
                }
            }
        } catch Any as jcaughtN81771e {
            jcaughtN81771 := JR.caught(jcaughtN81771e)
            if (JR.instanceOf(jcaughtN81771, "Exception")) {
                l_e := jcaughtN81771
            if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILEERROR)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Error Copying Directory fromFile: ")
                l_stringBuffer.append_1(l_fromFile.toString_0())
                l_stringBuffer.append_1(" to: ")
                l_stringBuffer.append_1(l_to.toString_0())
                this.f_logUtil.put_4(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), "copyDirectory", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN81771
            }
        }
    }
    copy_2_AbPath_AbPath(l_fromAbPath, l_to) {
        l_COPY := "copy"
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Copying AbPaths from: ")
                l_stringBuffer.append_1(l_fromAbPath.toString_0())
                l_stringBuffer.append_1(" to: ")
                l_stringBuffer.append_1(l_to.toString_0())
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), l_COPY)
            }
            if ((l_fromAbPath == JNull)) {
                throw JR.throwable(Exception().jinit_Exception_1("Cannot Copy From A Null Location"))
            }
            if ((l_to == JNull)) {
                throw JR.throwable(Exception().jinit_Exception_1("Cannot Copy To A Null Location"))
            }
            l_fromLocationFile := AbFile.createAbFileFromAbPath_1(l_fromAbPath)
            l_toLocationFile := AbFile.createAbFileFromAbPath_1(l_to)
            if (l_fromLocationFile.isFile_0()) {
                if (l_toLocationFile.isDirectory_0()) {
                    l_file := AbFile.createAbFileWithChild_2(l_toLocationFile, l_fromLocationFile.getName_0())
                    this.copyFile_2(l_fromLocationFile, l_file)
                    if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
                        l_stringBuffer := StringMaker().jinit_StringMaker_0()
                        l_stringBuffer.append_1("Copied file=")
                        l_stringBuffer.append_1(l_fromLocationFile.getName_0())
                        l_stringBuffer.append_1(" from: ")
                        l_stringBuffer.append_1(l_fromLocationFile.getPath_0())
                        l_stringBuffer.append_1(" to: ")
                        l_stringBuffer.append_1(l_toLocationFile.getPath_0())
                        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), l_COPY)
                    }
                } else {
                    this.copyFile_2(l_fromLocationFile, l_toLocationFile)
                    if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
                        l_stringBuffer := StringMaker().jinit_StringMaker_0()
                        l_stringBuffer.append_1("Copied file with new name ")
                        l_stringBuffer.append_1(" from: ")
                        l_stringBuffer.append_1(l_fromLocationFile.getPath_0())
                        l_stringBuffer.append_1(" to: ")
                        l_stringBuffer.append_1(l_toLocationFile.getPath_0())
                        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), l_COPY)
                    }
                }
            } else if ((l_fromLocationFile.isDirectory_0() && l_toLocationFile.isDirectory_0())) {
                if ((JR.eq(l_fromAbPath.toFileSystemString_0().charAt_1(JR.i32(l_fromAbPath.toFileSystemString_0().length_0() - 1)), JFile.f_separatorChar))) {
                    if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
                        this.f_logUtil.putF_3("Copying subdirectories", FileUtil.getInstance_0(), l_COPY)
                    }
                    l_fileArray := FileWrapperUtil.wrapFiles_1(l_fromLocationFile.listFiles_0())
                    l_index := 0
                    jforN84735 := true
                    while ((jforN84735 ? (jforN84735 := false, true) : (l_index++, true)) && ((l_index < l_fileArray.Length))) {
                        l_file := l_fileArray[l_index + 1]
                        if (l_file.isFile_0()) {
                            l_aFile := AbFile.createAbFileWithChild_2(l_toLocationFile, l_file.getName_0())
                            this.copyFile_2(l_file, l_aFile)
                        } else if (l_file.isDirectory_0()) {
                            this.copyDirectory_2(l_file, l_toLocationFile)
                        } else {
                            throw JR.throwable(Exception().jinit_Exception_1("File Copy Error"))
                        }
                    }
                    if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
                        this.f_logUtil.putF_3("Copied subdirectories", FileUtil.getInstance_0(), l_COPY)
                    }
                } else {
                    if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
                        this.f_logUtil.putF_3("Copyinhg directory", FileUtil.getInstance_0(), l_COPY)
                    }
                    this.copyDirectory_2(l_fromLocationFile, l_toLocationFile)
                    if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILE)) {
                        this.f_logUtil.putF_3("Copied directory", FileUtil.getInstance_0(), l_COPY)
                    }
                }
            }
            return true
        } catch Any as jcaughtN83642e {
            jcaughtN83642 := JR.caught(jcaughtN83642e)
            if (JR.instanceOf(jcaughtN83642, "Exception")) {
                l_e := jcaughtN83642
            if (LogConfigTypes.f_LOGGING.contains_1(this.f_logConfigTypeFactory.f_FILEERROR)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Error Copying fromAbPath: ")
                l_stringBuffer.append_1(l_fromAbPath.toString_0())
                l_stringBuffer.append_1(" to: ")
                l_stringBuffer.append_1(l_to.toString_0())
                this.f_logUtil.put_4(l_stringBuffer.toString_0(), FileUtil.getInstance_0(), l_COPY, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN83642
            }
        }
    }
    shouldSkip_2(l_file, l_skipFiles) {
        l_size := l_skipFiles.Length
        l_skipFile := JNull
        l_index := 0
        jforN86585 := true
        while ((jforN86585 ? (jforN86585 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_skipFile := l_skipFiles[l_index + 1]
            if ((l_file.getPath_0().compareTo_1(l_skipFile) == 0)) {
                return true
            }
        }
        return false
    }
    write_2_String_String(l_filePath, l_string) {
        l_dataOutputStream := JNull
        try {
            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_WRITE_LABEL).append_1(l_filePath).append_1(this.f_DATA_LABEL).append_1(l_string).toString_0(), this, this.f_WRITE_METHOD)
            l_fileInputStreamFactory := FileStreamFactory.getInstance_0()
            l_fileOutputStream := l_fileInputStreamFactory.getFileOutputStreamInstance_2(StringUtil.getInstance_0().f_EMPTY_STRING, l_filePath)
            l_dataOutputStream := AbDataOutputStream().jinit_AbDataOutputStream_1(l_fileOutputStream)
            l_dataOutputStream.write_3(l_string.getBytes_0(), 0, l_string.length_0())
            l_dataOutputStream.flush_0()
        } finally {
            StreamUtil.getInstance_0().close_1(l_dataOutputStream)
        }
    }
    loadFileAsList_3(l_file, l_max, l_byteArray1) {
        return FileUtil2.getInstance_0().loadFileAsList_3(l_file, l_max, l_byteArray1)
    }
    write_2(a1, a2) {
        if (JR.isStr(a1) && JR.isStr(a2))
            return this.write_2_String_String(a1, a2)
        if (JR.isA(a1, "InputStream") && JR.isA(a2, "AbFile"))
            return this.write_2_InputStream_AbFile(a1, a2)
        if (JR.isA(a1, "InputStream") && JR.isA(a2, "AbDataOutputStream"))
            return this.write_2_InputStream_AbDataOutputStream(a1, a2)
        return this.write_2_String_String(a1, a2)
    }
    copy_2(a1, a2) {
        if (JR.isA(a1, "AbFileInputStream") && JR.isA(a2, "AbDataOutputStream"))
            return this.copy_2_AbFileInputStream_AbDataOutputStream(a1, a2)
        if (JR.isA(a1, "AbPath") && JR.isA(a2, "AbPath"))
            return this.copy_2_AbPath_AbPath(a1, a2)
        return this.copy_2_AbFileInputStream_AbDataOutputStream(a1, a2)
    }
    copyToCloud_4(a1, a2, a3, a4) {
        if (JR.isA(a1, "AbFile") && JR.isA(a2, "AbFile") && JR.isBool(a3) && JR.isBool(a4))
            return this.copyToCloud_4_AbFile_AbFile_boolean_boolean(a1, a2, a3, a4)
        if (JR.isA(a1, "AbFile") && JR.isA(a2, "AbPath") && JR.isA(a3, "AbPath") && JR.isStr(a4))
            return this.copyToCloud_4_AbFile_AbPath_AbPath_String(a1, a2, a3, a4)
        return this.copyToCloud_4_AbFile_AbFile_boolean_boolean(a1, a2, a3, a4)
    }
}


