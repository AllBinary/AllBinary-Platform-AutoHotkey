; Generated Code Do Not Modify
; package org.allbinary.logic.io.file

class AbFile extends JObject {
    static jinterfaces := " AbFileInterface "
    f_file := JNull
    static f_NULL_FILE := JNull

    static __New() {
        if (this.Prototype.__Class != "AbFile")
            return
        AbFile.f_NULL_FILE := AbFile.createAbFileFromRawPath_1(StringUtil.getInstance_0().f_EMPTY_STRING)
    }

    initFields_AbFile() {
    }
    static createAbFileWithChild_2(l_file, l_childPathName) {
        return AbFile().jinit_AbFile_1(JFile().jinit_JFile_2(l_file.getFile_0(), l_childPathName))
    }
    static createAbFile_1(l_filePath) {
        return AbFile().jinit_AbFile_1(JFile().jinit_JFile_1(AbPath().jinit_AbPath_2(l_filePath, StringUtil.getInstance_0().f_EMPTY_STRING).toFileSystemString_0()))
    }
    static createAbFilePathAndName_2(l_filePath, l_fileName) {
        return AbFile().jinit_AbFile_1(JFile().jinit_JFile_2(AbPath().jinit_AbPath_2(l_filePath, StringUtil.getInstance_0().f_EMPTY_STRING).toFileSystemString_0(), l_fileName))
    }
    static createAbFileFromAbPath_1(l_abPath) {
        return AbFile().jinit_AbFile_1(JFile().jinit_JFile_1(l_abPath.toFileSystemString_0()))
    }
    static createAbFileFromRawPath_1(l_filePath) {
        return AbFile().jinit_AbFile_1(JFile().jinit_JFile_1(l_filePath))
    }
    jinit_AbFile_1(l_file) {
        this.jinit_JObject_0()
        this.initFields_AbFile()
        this.f_file := l_file
        return this
    }
    getFile_0() {
        return this.f_file
    }
    getName_0() {
        return this.f_file.getName_0()
    }
    getParent_0() {
        return this.f_file.getParent_0()
    }
    getParentFile_0() {
        return this.f_file.getParentFile_0()
    }
    getPath_0() {
        return this.f_file.getPath_0()
    }
    isAbsolute_0() {
        return this.f_file.isAbsolute_0()
    }
    getAbsolutePath_0() {
        return this.f_file.getAbsolutePath_0()
    }
    getAbsoluteFile_0() {
        return this.f_file.getAbsoluteFile_0()
    }
    getCanonicalPath_0() {
        return this.f_file.getCanonicalPath_0()
    }
    getCanonicalFile_0() {
        return this.f_file.getCanonicalFile_0()
    }
    toURI_0() {
        return this.f_file.toURI_0()
    }
    canRead_0() {
        return this.f_file.canRead_0()
    }
    canWrite_0() {
        return this.f_file.canWrite_0()
    }
    exists_0() {
        return this.f_file.exists_0()
    }
    isDirectory_0() {
        return this.f_file.isDirectory_0()
    }
    isFile_0() {
        return this.f_file.isFile_0()
    }
    isHidden_0() {
        return this.f_file.isHidden_0()
    }
    lastModified_0() {
        return this.f_file.lastModified_0()
    }
    length_0() {
        return this.f_file.length_0()
    }
    createNewFile_0() {
        return this.f_file.createNewFile_0()
    }
    delete_0() {
        return this.f_file.delete_0()
    }
    deleteOnExit_0() {
        this.f_file.deleteOnExit_0()
    }
    list_0() {
        return this.f_file.list_0()
    }
    listWithFilter_1(l_filter) {
        return this.f_file.list_1(l_filter)
    }
    listFiles_0() {
        return this.f_file.listFiles_0()
    }
    listFilesFileNameFilter_1(l_filter) {
        return this.f_file.listFiles_1(l_filter)
    }
    listFilesFileFilter_1(l_filter) {
        return this.f_file.listFiles_1(l_filter)
    }
    mkdir_0() {
        return this.f_file.mkdir_0()
    }
    mkdirs_0() {
        return this.f_file.mkdirs_0()
    }
    renameTo_1(l_dest) {
        return this.f_file.renameTo_1(l_dest.getFile_0())
    }
    setLastModified_1(l_time) {
        return this.f_file.setLastModified_1(l_time)
    }
    setReadOnly_0() {
        return this.f_file.setReadOnly_0()
    }
    setWritable_2(l_writable, l_ownerOnly) {
        return this.f_file.setExecutable_2(l_writable, l_ownerOnly)
    }
    setWritable_1(l_writable) {
        return this.f_file.setWritable_1(l_writable)
    }
    setReadable_2(l_readable, l_ownerOnly) {
        return this.f_file.setReadable_2(l_readable, l_ownerOnly)
    }
    setReadable_1(l_readable) {
        return this.f_file.setReadable_1(l_readable)
    }
    setExecutable_2(l_executable, l_ownerOnly) {
        return this.f_file.setExecutable_2(l_executable, l_ownerOnly)
    }
    setExecutable_1(l_executable) {
        return this.f_file.setExecutable_1(l_executable)
    }
    canExecute_0() {
        return this.f_file.canExecute_0()
    }
    getTotalSpace_0() {
        return this.f_file.getTotalSpace_0()
    }
    getFreeSpace_0() {
        return this.f_file.getFreeSpace_0()
    }
    getUsableSpace_0() {
        return this.f_file.getUsableSpace_0()
    }
    compareTo_1(l_pathname) {
        return this.f_file.compareTo_1(l_pathname)
    }
    equals_1(l_obj) {
        return TsUtil.getInstance_0().equalsNotstring_2(this.f_file, l_obj)
    }
    hashCode_0() {
        return this.f_file.hashCode_0()
    }
    toString_0() {
        return this.f_file.toString_0()
    }
}


