; Generated Code Do Not Modify
; package org.allbinary.input.automation

class ImageOutputData extends JObject {
    static f_SAVE_PATH := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageOutputData")
            return
        ImageOutputData.f_SAVE_PATH := StringMaker().jinit_StringMaker_0().append_1(System.getProperty_1("user.dir")).appendchar_1(FilePathData.getInstance_0().f_SEPARATORCHAR).append_1("saves").appendchar_1(FilePathData.getInstance_0().f_SEPARATORCHAR).toString_0()
    }

    initFields_ImageOutputData() {
    }
    jinit_ImageOutputData_0() {
        this.jinit_JObject_0()
        this.initFields_ImageOutputData()
        return this
    }
}


