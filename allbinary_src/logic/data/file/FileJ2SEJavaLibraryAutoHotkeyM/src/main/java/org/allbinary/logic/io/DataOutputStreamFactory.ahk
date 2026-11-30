; Generated Code Do Not Modify
; package org.allbinary.logic.io

class DataOutputStreamFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DataOutputStreamFactory")
            return
        DataOutputStreamFactory.f_instance := DataOutputStreamFactory().jinit_DataOutputStreamFactory_0()
    }

    initFields_DataOutputStreamFactory() {
    }

    jinit_DataOutputStreamFactory_0() {
        this.jinit_JObject_0()
        this.initFields_DataOutputStreamFactory()
        return this
    }
    static getInstance_0() {
        return DataOutputStreamFactory.f_instance
    }
    getInstanceForAbFile_1(l_file) {
        l_idFileOutputStream := AbFileOutputStream.createFromAbFile_1(l_file)
        l_idOutData := AbDataOutputStream().jinit_AbDataOutputStream_1(l_idFileOutputStream)
        return l_idOutData
    }
    getInstance_2(l_filePath, l_fileName) {
        l_fileStreamFactory := FileStreamFactory.getInstance_0()
        l_fileOutputStream := l_fileStreamFactory.getFileOutputStreamInstance_2(l_filePath, l_fileName)
        l_idOutData := AbDataOutputStream().jinit_AbDataOutputStream_1(l_fileOutputStream)
        return l_idOutData
    }
}


