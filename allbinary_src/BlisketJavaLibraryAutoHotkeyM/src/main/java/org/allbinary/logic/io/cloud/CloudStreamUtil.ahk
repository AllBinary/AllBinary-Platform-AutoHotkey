; Generated Code Do Not Modify
; package org.allbinary.logic.io

class CloudStreamUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CloudStreamUtil")
            return
        CloudStreamUtil.f_instance := CloudStreamUtil().jinit_CloudStreamUtil_0()
    }

    initFields_CloudStreamUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_CloudStreamUtil_0() {
        this.jinit_JObject_0()
        this.initFields_CloudStreamUtil()
        return this
    }
    static getInstance_0() {
        return CloudStreamUtil.f_instance
    }
    getFile_1(l_file) {
        l_inputStream := AbFileInputStream.createFromAbFile_1(l_file)
        l_available := l_inputStream.available_0()
        if ((l_available > 0)) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Cloud File Bytes: " . JR.str(l_available)), this, "processRequest()")
            }
        }
        return l_inputStream
    }
    getFileAnyWhere_1(l_file) {
        l_inputStream := AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(l_file)
        l_available := l_inputStream.available_0()
        if ((l_available > 0)) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Local File Bytes: " . JR.str(l_available)), this, "processRequest()")
            }
        } else {
            l_inputStream := AbFileInputStream.createFromAbFile_1(l_file)
            l_available := l_inputStream.available_0()
            if ((l_available > 0)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                    this.f_logUtil.putF_3(("Cloud File Bytes: " . JR.str(l_available)), this, "processRequest()")
                }
            }
        }
        return l_inputStream
    }
    getFileLocal_1(l_file) {
        l_inputStream := AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(l_file)
        l_available := l_inputStream.available_0()
        if ((l_available > 0)) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Local File Bytes: " . JR.str(l_available)), this, "processRequest()")
            }
        }
        return l_inputStream
    }
}


