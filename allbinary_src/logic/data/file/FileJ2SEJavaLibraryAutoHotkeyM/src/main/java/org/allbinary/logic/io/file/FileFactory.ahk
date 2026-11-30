; Generated Code Do Not Modify
; package org.allbinary.logic.io.file

class FileFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FileFactory")
            return
        FileFactory.f_instance := FileFactory().jinit_FileFactory_0()
    }

    initFields_FileFactory() {
    }

    jinit_FileFactory_0() {
        this.jinit_JObject_0()
        this.initFields_FileFactory()
        return this
    }
    static getInstance_0() {
        return FileFactory.f_instance
    }
    getInstance_1(l_filePath) {
        return AbFile.createAbFileFromRawPath_1(l_filePath)
    }
    getInstance_2(l_file, l_childFilePath) {
        return AbFile.createAbFileWithChild_2(l_file, l_childFilePath)
    }
    isFile_1(l_path) {
        l_file := AbFile.createAbFile_1(l_path)
        if (l_file.exists_0()) {
            return true
        } else {
            return false
        }
    }
}


