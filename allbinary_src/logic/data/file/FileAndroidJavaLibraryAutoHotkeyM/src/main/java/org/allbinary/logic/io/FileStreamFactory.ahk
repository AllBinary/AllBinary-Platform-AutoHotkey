; Generated Code Do Not Modify
; package org.allbinary.logic.io

class FileStreamFactory extends JObject {
    f_context := JNull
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
            FileStreamFactory.f_SINGLETON := FileStreamFactory().jinit_FileStreamFactory_1(ResourceUtil.getInstance_0().getContext_0())
        }
        return FileStreamFactory.f_SINGLETON
    }
    jinit_FileStreamFactory_1(l_context) {
        this.jinit_JObject_0()
        this.initFields_FileStreamFactory()
        this.f_context := l_context
        return this
    }
    getFileInputStreamInstance_2(l_path, l_fileName) {
        return AbFileInputStream().jinit_AbFileInputStream_1(this.getContext_0().openFileInput_1(l_fileName))
    }
    getFileOutputStreamInstance_2(l_path, l_fileName) {
        l_context := this.getContext_0()
        l_context.deleteFile_1(l_fileName)
        return AbFileOutputStream().jinit_AbFileOutputStream_1(l_context.openFileOutput_2(l_fileName, 0))
    }
    delete_2(l_path, l_fileName) {
        this.getContext_0().deleteFile_1(l_fileName)
    }
    getContext_0() {
        return this.f_context
    }
}


