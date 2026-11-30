; Generated Code Do Not Modify
; package org.allbinary.input

class DirectionalAnalogLocationInputProcessor extends AnalogLocationInputProcessor {
    static jinterfaces := " GameKeyEventSourceInterface "
    f_logUtil := JNull
    f_inputProcessorArray := JNull
    f_gameKeyFactory := JNull
    f_leftGameKeyEvent := JNull
    f_rightGameKeyEvent := JNull
    f_upGameKeyEvent := JNull
    f_downGameKeyEvent := JNull
    f_leftTriggerGameKeyEvent := JNull
    f_rightTriggerGameKeyEvent := JNull

    initFields_DirectionalAnalogLocationInputProcessor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_gameKeyFactory := GameKeyFactory.getInstance_0()
        this.f_leftGameKeyEvent := GameKeyEvent.f_NONE
        this.f_rightGameKeyEvent := GameKeyEvent.f_NONE
        this.f_upGameKeyEvent := GameKeyEvent.f_NONE
        this.f_downGameKeyEvent := GameKeyEvent.f_NONE
        this.f_leftTriggerGameKeyEvent := GameKeyEvent.f_NONE
        this.f_rightTriggerGameKeyEvent := GameKeyEvent.f_NONE
    }
    jinit_DirectionalAnalogLocationInputProcessor_1(l_inputProcessorArray) {
        this.jinit_AnalogLocationInputProcessor_0()
        this.initFields_DirectionalAnalogLocationInputProcessor()
        this.f_inputProcessorArray := l_inputProcessorArray
        try {
            this.f_leftGameKeyEvent := GameKeyEventFactory.getInstance_0().getInstanceForInput_2(this, this.f_gameKeyFactory.f_LEFT)
            this.f_rightGameKeyEvent := GameKeyEventFactory.getInstance_0().getInstanceForInput_2(this, this.f_gameKeyFactory.f_RIGHT)
            this.f_upGameKeyEvent := GameKeyEventFactory.getInstance_0().getInstanceForInput_2(this, this.f_gameKeyFactory.f_UP)
            this.f_downGameKeyEvent := GameKeyEventFactory.getInstance_0().getInstanceForInput_2(this, this.f_gameKeyFactory.f_DOWN)
            this.f_leftTriggerGameKeyEvent := GameKeyEventFactory.getInstance_0().getInstanceForInput_2(this, this.f_gameKeyFactory.f_KEY_NUM0)
            this.f_rightTriggerGameKeyEvent := GameKeyEventFactory.getInstance_0().getInstanceForInput_2(this, this.f_gameKeyFactory.f_KEY_NUM5)
        } catch Any as jcaughtN70167e {
            jcaughtN70167 := JR.caught(jcaughtN70167e)
            if (JR.instanceOf(jcaughtN70167, "Exception")) {
                l_e := jcaughtN70167
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN70167
            }
        }
        return this
    }
    process_2(l_allbinaryLayerManager, l_analogLocationInput) {
        try {
            l_customGPoint := JNull
            l_customGPoint := l_analogLocationInput.getCustomGPoint_0()
            l_x := l_customGPoint.getX_0()
            l_y := l_customGPoint.getY_0()
            l_leftTrigger := l_analogLocationInput.getLeftTrigger_0()
            l_rightTrigger := l_analogLocationInput.getRightTrigger_0()
            if ((l_x < 0)) {
                this.f_inputProcessorArray[this.f_leftGameKeyEvent.getKey_0() + 1].processAnalog_3(l_allbinaryLayerManager, this.f_leftGameKeyEvent, l_x)
            } else if ((l_x > 0)) {
                this.f_inputProcessorArray[this.f_rightGameKeyEvent.getKey_0() + 1].processAnalog_3(l_allbinaryLayerManager, this.f_rightGameKeyEvent, l_x)
            }
            if ((l_y < 0)) {
                this.f_inputProcessorArray[this.f_downGameKeyEvent.getKey_0() + 1].processAnalog_3(l_allbinaryLayerManager, this.f_downGameKeyEvent, l_y)
            } else if ((l_y > 0)) {
                this.f_inputProcessorArray[this.f_upGameKeyEvent.getKey_0() + 1].processAnalog_3(l_allbinaryLayerManager, this.f_upGameKeyEvent, l_y)
            }
            if ((l_leftTrigger > 0)) {
                this.f_inputProcessorArray[this.f_leftTriggerGameKeyEvent.getKey_0() + 1].processAnalog_3(l_allbinaryLayerManager, this.f_leftTriggerGameKeyEvent, l_leftTrigger)
            }
            if ((l_rightTrigger > 0)) {
                this.f_inputProcessorArray[this.f_rightTriggerGameKeyEvent.getKey_0() + 1].processAnalog_3(l_allbinaryLayerManager, this.f_rightTriggerGameKeyEvent, l_rightTrigger)
            }
        } catch Any as jcaughtN70790e {
            jcaughtN70790 := JR.caught(jcaughtN70790e)
            if (JR.instanceOf(jcaughtN70790, "Exception")) {
                l_e := jcaughtN70790
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4("Unable to process analog input", this, l_commonStrings.f_PROCESS, l_e)
            } else {
                throw jcaughtN70790
            }
        }
    }
    getSourceId_0() {
        return 0
    }
}


