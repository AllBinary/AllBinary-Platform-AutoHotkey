; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.motion

class TestInputForMotionRectanglesResultsWorker extends JObject {
    static jinterfaces := " MotionRectanglesResultsListener "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_index := 0
    f_running := false
    f_motionRectanglesVector := JNull

    initFields_TestInputForMotionRectanglesResultsWorker() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_TestInputForMotionRectanglesResultsWorker_0() {
        this.jinit_JObject_0()
        this.initFields_TestInputForMotionRectanglesResultsWorker()
        this.f_motionRectanglesVector := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    getMotionRectanglesVector_0() {
        return this.f_motionRectanglesVector
    }
    onMotionRectanglesImageComparisonResultsEvent_1(l_motionRectanglesImageComparisonResultsEvent) {
        this.getMotionRectanglesVector_0().add_1(l_motionRectanglesImageComparisonResultsEvent.getMotionRectangles_0())
        this.run_0()
    }
    onEvent_1(l_allBinaryEventObject) {
        this.onMotionRectanglesImageComparisonResultsEvent_1(l_allBinaryEventObject)
    }
    isRunning_0() {
        return this.f_running
    }
    setRunning_1(l_running) {
        this.f_running := l_running
    }
    run_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_RUN)
            this.setRunning_1(true)
            l_timeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(1000)
            l_timeHelper.setStartTimeTNT_0()
            l_motionRectangles := this.getMotionRectanglesVector_0().get_1(0)
            l_motionRectangleVector := l_motionRectangles.getVector_0()
            if ((l_motionRectangleVector.size_0() > 0)) {
                l_rectangle := l_motionRectangleVector.get_1(0)
                l_robotHashtable := InputRobotFactory.getInstance_0().get_0()
                l_inputTypeNameArray := l_robotHashtable.keySet_0().toArray_0()
                l_size := l_inputTypeNameArray.Length
                l_index := 0
                jforN76509 := true
                while ((jforN76509 ? (jforN76509 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_inputTypeNameString := l_inputTypeNameArray[l_index + 1]
                    l_inputRobotInterface := l_robotHashtable.get_1(l_inputTypeNameString)
                    l_inputRobotInterface.mouseMoveToTarget_1(l_rectangle)
                    if ((l_inputRobotInterface.getName_0().compareTo_1(TempInputRobotNames.f_DX_NAME) == 0)) {
                        l_inputRobotInterface.mousePress_1(InputEvent.f_BUTTON1_MASK)
                        JThread.sleep_1(300)
                        l_inputRobotInterface.mouseRelease_1(InputEvent.f_BUTTON1_MASK)
                        l_inputRobotInterface.mousePress_1(InputEvent.f_BUTTON2_MASK)
                        JThread.sleep_1(300)
                        l_inputRobotInterface.mouseRelease_1(InputEvent.f_BUTTON2_MASK)
                        l_inputRobotInterface.mousePress_1(InputEvent.f_BUTTON3_MASK)
                        JThread.sleep_1(300)
                        l_inputRobotInterface.mouseRelease_1(InputEvent.f_BUTTON3_MASK)
                        l_inputRobotInterface.keyPress_1(KeyEvent.f_VK_1)
                        JThread.sleep_1(300)
                        l_inputRobotInterface.keyRelease_1(KeyEvent.f_VK_1)
                        l_inputRobotInterface.keyPress_1(KeyEvent.f_VK_2)
                        JThread.sleep_1(300)
                        l_inputRobotInterface.keyRelease_1(KeyEvent.f_VK_2)
                        l_inputRobotInterface.keyPress_1(KeyEvent.f_VK_3)
                        JThread.sleep_1(300)
                        l_inputRobotInterface.keyRelease_1(KeyEvent.f_VK_3)
                        l_inputRobotInterface.keyPress_1(KeyEvent.f_VK_4)
                        JThread.sleep_1(300)
                        l_inputRobotInterface.keyRelease_1(KeyEvent.f_VK_4)
                        l_inputRobotInterface.keyPress_1(KeyEvent.f_VK_F1)
                        JThread.sleep_1(300)
                        l_inputRobotInterface.keyRelease_1(KeyEvent.f_VK_F1)
                    }
                }
            }
            this.f_index++
            this.getMotionRectanglesVector_0().remove_1(l_motionRectangles)
            this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_ELAPSED . JR.str(l_timeHelper.getElapsedTNT_0())), this, this.f_commonStrings.f_RUN)
            this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, this.f_commonStrings.f_RUN)
        } catch Any as jcaughtN75950e {
            jcaughtN75950 := JR.caught(jcaughtN75950e)
            if (JR.instanceOf(jcaughtN75950, "Exception")) {
                l_e := jcaughtN75950
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN75950
            }
        }
    }
}


