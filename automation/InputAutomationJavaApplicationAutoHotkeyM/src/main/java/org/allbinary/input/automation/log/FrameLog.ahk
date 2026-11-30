; Generated Code Do Not Modify
; package org.allbinary.input.automation.log

class FrameLog extends JObject {
    f_frame := JNull
    f_infoStringBuffer := JNull
    f_actionsStringBuffer := JNull
    static f_frameBytes := JNull
    static f_info := JNull
    static f_actions := JNull

    static __New() {
        if (this.Prototype.__Class != "FrameLog")
            return
        FrameLog.f_frameBytes := JString.newString_1("Frame: ").getBytes_0()
        FrameLog.f_info := JString.newString_1("Info: `n").getBytes_0()
        FrameLog.f_actions := JString.newString_1("Actions: `n").getBytes_0()
    }

    initFields_FrameLog() {
        this.f_infoStringBuffer := StringMaker().jinit_StringMaker_0()
        this.f_actionsStringBuffer := StringMaker().jinit_StringMaker_0()
    }
    jinit_FrameLog_1(l_frame) {
        this.jinit_JObject_0()
        this.initFields_FrameLog()
        this.f_frame := l_frame
        return this
    }
    addInfo_1(l_infoString) {
        this.f_infoStringBuffer.append_1(l_infoString)
    }
    addActions_1(l_vectorOfStrings) {
        l_size := l_vectorOfStrings.size_0()
        l_index := 0
        jforN67996 := true
        while ((jforN67996 ? (jforN67996 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.addAction_1(l_vectorOfStrings.get_1(l_index))
        }
    }
    addAction_1(l_action) {
        this.f_actionsStringBuffer.append_1(l_action)
        this.f_actionsStringBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
    }
    write_0() {
        l_filePathStringBuffer := StringMaker().jinit_StringMaker_0()
        l_filePathStringBuffer.append_1(ImageOutputData.f_SAVE_PATH)
        l_filePathStringBuffer.append_1(LongUtil.fillIn_1(this.f_frame.toString_0()))
        l_filePathStringBuffer.append_1(".txt")
        l_filePath := l_filePathStringBuffer.toString_0()
        l_fileOutputStream := FileOutputStream().jinit_FileOutputStream_1(JFile().jinit_JFile_1(l_filePath))
        l_fileOutputStream.write_1(FrameLog.f_frameBytes)
        l_fileOutputStream.write_1(this.getFrame_0().toString_0().getBytes_0())
        l_fileOutputStream.write_1(10)
        l_fileOutputStream.write_1(FrameLog.f_info)
        l_fileOutputStream.write_1(this.f_infoStringBuffer.toString_0().getBytes_0())
        l_fileOutputStream.write_1(10)
        l_fileOutputStream.write_1(FrameLog.f_actions)
        l_fileOutputStream.write_1(this.f_actionsStringBuffer.toString_0().getBytes_0())
        l_fileOutputStream.close_0()
    }
    getFrame_0() {
        return this.f_frame
    }
}


