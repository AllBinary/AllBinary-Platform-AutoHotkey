; Generated Code Do Not Modify
; package org.allbinary.logic.io.file.directory

class Directory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "Directory")
            return
        Directory.f_instance := Directory().jinit_Directory_0()
    }

    initFields_Directory() {
    }
    static getInstance_0() {
        return Directory.f_instance
    }
    jinit_Directory_0() {
        this.jinit_JObject_0()
        this.initFields_Directory()
        return this
    }
    create_1_AbPath(l_directoryAbPath) {
        return this.create_1(l_directoryAbPath.toFileSystemString_0())
    }
    remove_1_AbPath(l_existingDirectoryAbPath) {
        this.remove_1(l_existingDirectoryAbPath.toFileSystemString_0())
    }
    create_1_String(l_directory) {
        try {
            l_directoryFile := FileFactory.getInstance_0().getInstance_1(l_directory)
            if ((!l_directoryFile.isDirectory_0())) {
                PreLogUtil.put_3(("Creating Directories: " . l_directory), this, "create")
                if ((!l_directoryFile.mkdirs_0())) {
                    return false
                }
            }
            return true
        } catch Any as jcaughtN68656e {
            jcaughtN68656 := JR.caught(jcaughtN68656e)
            if (JR.instanceOf(jcaughtN68656, "Exception")) {
                l_e := jcaughtN68656
            PreLogUtil.putOE_4(("Error Creating Directories: " . l_directory), this, "create", l_e)
            return false
            } else {
                throw jcaughtN68656
            }
        }
    }
    remove_1_String(l_existingDirectory) {
        l_existingDirectoryFile := FileFactory.getInstance_0().getInstance_1(l_existingDirectory)
        if (l_existingDirectoryFile.isDirectory_0()) {
            if ((l_existingDirectoryFile.list_0().Length > 0)) {
                throw JR.throwable(Exception().jinit_Exception_1((("Did not remove category: " . l_existingDirectory) . " because files exist")))
            } else if (l_existingDirectoryFile.delete_0()) {
                PreLogUtil.put_3(("Successfully Removed: " . l_existingDirectory), "Directory", "remove")
            }
        } else {
            throw JR.throwable(Exception().jinit_Exception_1(("Category Directory Is Missing:" . l_existingDirectory)))
        }
    }
    search_2_FileFilter_AbFile(l_fileFilter, l_file) {
        return this.search_3(l_fileFilter, l_file, false)
    }
    search_3_FileFilter_AbFile_boolean(l_fileFilter, l_file, l_isRecursiveSearch) {
        l_fileList := BasicArrayListD().jinit_BasicArrayListD_0()
        l_recursiveFileList := JNull
        if (l_file.isDirectory_0()) {
            l_fileArray := l_file.listFilesFileFilter_1(l_fileFilter)
            if ((l_fileArray == JNull)) {
                return l_fileList
            }
            l_files := FileWrapperUtil.wrapFiles_1(l_fileArray)
            if ((l_files == JNull)) {
                return l_fileList
            }
            l_size := l_files.Length
            l_index := 0
            jforN69883 := true
            while ((jforN69883 ? (jforN69883 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_fileList.add_1(l_files[l_index + 1])
                if (l_isRecursiveSearch) {
                    l_recursiveFileList := this.search_3(l_fileFilter, l_files[l_index + 1], l_isRecursiveSearch)
                    l_fileList.addAllList_1(l_recursiveFileList)
                }
            }
        }
        return l_fileList
    }
    search_1(l_file) {
        return this.search_2(l_file, false)
    }
    search_2_AbFile_boolean(l_file, l_isRecursiveSearch) {
        l_fileList := BasicArrayListD().jinit_BasicArrayListD_0()
        l_recursiveFileList := JNull
        if (l_file.isDirectory_0()) {
            l_fileArray := l_file.listFiles_0()
            if ((l_fileArray == JNull)) {
                return l_fileList
            }
            l_files := FileWrapperUtil.wrapFiles_1(l_fileArray)
            if ((l_files == JNull)) {
                return l_fileList
            }
            l_index := 0
            jforN70622 := true
            while ((jforN70622 ? (jforN70622 := false, true) : (l_index++, true)) && ((l_index < l_files.Length))) {
                l_fileList.add_1(l_files[l_index + 1])
                if (l_isRecursiveSearch) {
                    l_recursiveFileList := this.search_2(l_files[l_index + 1], l_isRecursiveSearch)
                    l_fileList.addAllList_1(l_recursiveFileList)
                }
            }
        }
        return l_fileList
    }
    search_2_String_AbFile(l_searchValue, l_file) {
        return this.search_3(l_searchValue, l_file, false)
    }
    search_3_String_AbFile_boolean(l_searchValue, l_file, l_isRecursiveSearch) {
        l_fileList := BasicArrayListD().jinit_BasicArrayListD_0()
        l_recursiveFileList := JNull
        if (l_file.isDirectory_0()) {
            l_fileArray := l_file.listFiles_0()
            if ((l_fileArray == JNull)) {
                return l_fileList
            }
            l_files := FileWrapperUtil.wrapFiles_1(l_fileArray)
            if ((l_files == JNull)) {
                return l_fileList
            }
            l_index := 0
            jforN71369 := true
            while ((jforN71369 ? (jforN71369 := false, true) : (l_index++, true)) && ((l_index < l_files.Length))) {
                if ((l_files[l_index + 1].getPath_0().indexOf_1(l_searchValue) >= 0)) {
                    l_fileList.add_1(l_files[l_index + 1])
                }
                if (l_isRecursiveSearch) {
                    l_recursiveFileList := this.search_3(l_searchValue, l_files[l_index + 1], l_isRecursiveSearch)
                    l_fileList.addAllList_1(l_recursiveFileList)
                }
            }
        }
        return l_fileList
    }
    search_2_int_AbFile(l_level, l_file) {
        return this.search_3(l_level, l_file, false)
    }
    search_3_int_AbFile_boolean(l_level, l_file, l_isRecursiveSearch) {
        l_fileList := BasicArrayListD().jinit_BasicArrayListD_0()
        l_recursiveFileList := JNull
        if (l_file.isDirectory_0()) {
            l_fileArray := l_file.listFiles_0()
            if ((l_fileArray == JNull)) {
                return l_fileList
            }
            l_files := FileWrapperUtil.wrapFiles_1(l_fileArray)
            if ((l_files == JNull)) {
                return l_fileList
            }
            l_index := 0
            jforN72211 := true
            while ((jforN72211 ? (jforN72211 := false, true) : (l_index++, true)) && ((l_index < l_files.Length))) {
                l_fileList.add_1(l_files[l_index + 1])
                if ((l_level <= 0)) {
                    return l_fileList
                }
                l_recursiveFileList := this.search_3(JR.i32(l_level - 1), l_files[l_index + 1], l_isRecursiveSearch)
                l_fileList.addAllList_1(l_recursiveFileList)
            }
        }
        return l_fileList
    }
    create_1(a1) {
        if (JR.isStr(a1))
            return this.create_1_String(a1)
        if (JR.isA(a1, "AbPath"))
            return this.create_1_AbPath(a1)
        return this.create_1_String(a1)
    }
    remove_1(a1) {
        if (JR.isStr(a1))
            return this.remove_1_String(a1)
        if (JR.isA(a1, "AbPath"))
            return this.remove_1_AbPath(a1)
        return this.remove_1_String(a1)
    }
    search_2(a1, a2) {
        if (JR.isInt(a1) && JR.isA(a2, "AbFile"))
            return this.search_2_int_AbFile(a1, a2)
        if (JR.isStr(a1) && JR.isA(a2, "AbFile"))
            return this.search_2_String_AbFile(a1, a2)
        if (JR.isA(a1, "AbFile") && JR.isBool(a2))
            return this.search_2_AbFile_boolean(a1, a2)
        if (JR.isA(a1, "FileFilter") && JR.isA(a2, "AbFile"))
            return this.search_2_FileFilter_AbFile(a1, a2)
        return this.search_2_int_AbFile(a1, a2)
    }
    search_3(a1, a2, a3) {
        if (JR.isInt(a1) && JR.isA(a2, "AbFile") && JR.isBool(a3))
            return this.search_3_int_AbFile_boolean(a1, a2, a3)
        if (JR.isStr(a1) && JR.isA(a2, "AbFile") && JR.isBool(a3))
            return this.search_3_String_AbFile_boolean(a1, a2, a3)
        if (JR.isA(a1, "FileFilter") && JR.isA(a2, "AbFile") && JR.isBool(a3))
            return this.search_3_FileFilter_AbFile_boolean(a1, a2, a3)
        return this.search_3_int_AbFile_boolean(a1, a2, a3)
    }
}


