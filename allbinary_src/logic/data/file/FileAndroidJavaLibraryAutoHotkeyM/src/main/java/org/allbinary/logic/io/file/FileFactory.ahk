; Generated Code Do Not Modify
; package org.allbinary.logic.io.file

class FileFactory extends JObject {
    f_context := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "FileFactory")
            return
        FileFactory.f_SINGLETON := FileFactory().jinit_FileFactory_1(ResourceUtil.getInstance_0().getContext_0())
    }

    initFields_FileFactory() {
    }
    jinit_FileFactory_1(l_context) {
        this.jinit_JObject_0()
        this.initFields_FileFactory()
        this.f_context := l_context
        return this
    }
    static getInstance_0() {
        return FileFactory.f_SINGLETON
    }
    isFile_1(l_path) {
        try {
            this.f_context.openFileInput_1(l_path)
            return true
        } catch Any as jcaughtN68152e {
            jcaughtN68152 := JR.caught(jcaughtN68152e)
            if (JR.instanceOf(jcaughtN68152, "FileNotFoundException")) {
                l_e := jcaughtN68152
            return false
            } else {
                throw jcaughtN68152
            }
        }
    }
    getContext_0() {
        return this.f_context
    }
    getFile_1(l_filePath) {
        return AbFile.createAbFileFromRawPath_1(l_filePath)
    }
    getInstance_2(l_file, l_childFilePath) {
        return AbFile.createAbFileWithChild_2(l_file, l_childFilePath)
    }
}


