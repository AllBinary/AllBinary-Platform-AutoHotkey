; Generated Code Do Not Modify
; package org.allbinary.logic.io

class FileStreamFactory extends JObject {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "FileStreamFactory")
            return
        FileStreamFactory.f_SINGLETON := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_FileStreamFactory() {
    }
    static getInstance_0() {
        if ((JR.eq(FileStreamFactory.f_SINGLETON, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            FileStreamFactory.f_SINGLETON := FileStreamFactory().jinit_FileStreamFactory_0()
        }
        return FileStreamFactory.f_SINGLETON
    }
    jinit_FileStreamFactory_0() {
        this.jinit_JObject_0()
        this.initFields_FileStreamFactory()
        return this
    }
    getFileInputStreamInstance_2(l_path, l_fileName) {
        l_FILEABPATH := AbPath().jinit_AbPath_2(l_path, l_fileName)
        l_file := AbFile.createAbFileFromAbPath_1(l_FILEABPATH)
        return AbFileInputStream.createFromAbFile_1(l_file)
    }
    getFileOutputStreamInstance_2(l_path, l_fileName) {
        l_FILEABPATH := AbPath().jinit_AbPath_2(l_path, l_fileName)
        l_file := AbFile.createAbFileFromAbPath_1(l_FILEABPATH)
        if (l_file.exists_0()) {
            l_file.delete_0()
            l_file.createNewFile_0()
        }
        return AbFileOutputStream.createFromAbFile_1(l_file)
    }
    delete_2(l_path, l_fileName) {
        l_FILEABPATH := AbPath().jinit_AbPath_2(l_path, l_fileName)
        l_file := AbFile.createAbFileFromAbPath_1(l_FILEABPATH)
        l_file.delete_0()
    }
}


