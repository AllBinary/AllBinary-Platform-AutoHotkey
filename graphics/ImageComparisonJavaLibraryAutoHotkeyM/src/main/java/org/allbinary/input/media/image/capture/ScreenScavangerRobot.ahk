; Generated Code Do Not Modify
; package org.allbinary.input.media.image.capture

class ScreenScavangerRobot extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull

    initFields_ScreenScavangerRobot() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_ScreenScavangerRobot_0() {
        this.jinit_JObject_0()
        this.initFields_ScreenScavangerRobot()
        return this
    }
    getScreenAsBufferedImages_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "getScreenAsBufferedImages")
        l_dimScreenSize := Toolkit.getDefaultToolkit_0().getScreenSize_0()
        l_rectScreenSize := Rectangle().jinit_Rectangle_1(l_dimScreenSize)
        l_robotHashtable := InputRobotFactory.getInstance_0().get_0()
        l_bufferedImageArray := JR.newArray(1, JNull)
        l_index := 0
        l_inputRobotInterface := l_robotHashtable.get_1("Java Robot")
        l_bufferedImageArray[l_index + 1] := l_inputRobotInterface.createScreenCapture_1(l_rectScreenSize)
        this.f_logUtil.putF_3("Finish", this, "getScreenAsBufferedImages")
        return l_bufferedImageArray
    }
}


