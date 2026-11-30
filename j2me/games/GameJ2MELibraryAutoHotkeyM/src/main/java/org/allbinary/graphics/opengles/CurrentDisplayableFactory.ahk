; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles

class CurrentDisplayableFactory extends JObject {
    f_commonStrings := JNull
    f_canvasStrings := JNull
    f_stringUtil := JNull
    f_SET_DISPLAYABLE := JNull
    f_SET_RUNNABLE := JNull
    f_CLEAR_RUNNABLE := JNull
    f_SET_USED_RUNNABLE := JNull
    f_RUNNABLE_8 := JNull
    f_RUNNABLE_WAS_ALREADY_IN_USE := JNull
    f_DEFAULT_CHILD_NAME_LIST := JNull
    f_displayable := JNull
    f_openGlReadydisplayable := JNull
    f_runnable_0 := JNull
    f_usedRunnable := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CurrentDisplayableFactory")
            return
        CurrentDisplayableFactory.f_instance := CurrentDisplayableFactory().jinit_CurrentDisplayableFactory_0()
    }

    initFields_CurrentDisplayableFactory() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_canvasStrings := CanvasStrings.getInstance_0()
        this.f_stringUtil := StringUtil.getInstance_0()
        this.f_SET_DISPLAYABLE := "setDisplayable"
        this.f_SET_RUNNABLE := "setRunnable"
        this.f_CLEAR_RUNNABLE := "clearRunnable"
        this.f_SET_USED_RUNNABLE := "setUsedRunnable"
        this.f_RUNNABLE_8 := "Runnable: "
        this.f_RUNNABLE_WAS_ALREADY_IN_USE := "Runnable was already in use: "
        this.f_DEFAULT_CHILD_NAME_LIST := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_displayable := NullDisplayable.getInstance_0()
        this.f_openGlReadydisplayable := NullDisplayable.getInstance_0()
        this.f_runnable_0 := NullWaitGameRunnable.getInstance_0()
        this.f_usedRunnable := NullWaitGameRunnable.getInstance_0()
    }
    static getInstance_0() {
        return CurrentDisplayableFactory.f_instance
    }
    jinit_CurrentDisplayableFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CurrentDisplayableFactory()
        this.f_DEFAULT_CHILD_NAME_LIST.add_1(this.f_canvasStrings.f_ABOUT)
        this.f_DEFAULT_CHILD_NAME_LIST.add_1(this.f_canvasStrings.f_OPTIONS)
        this.f_DEFAULT_CHILD_NAME_LIST.add_1(GameInputMappingCanvas.f_NAME)
        this.f_DEFAULT_CHILD_NAME_LIST.add_1(GameInputMappingInstructionsCanvas.f_NAME)
        this.f_DEFAULT_CHILD_NAME_LIST.add_1(HighScoresCanvas.f_NAME)
        return this
    }
    setMyCanvas_1(l_displayable) {
        if (JR.instanceOf(this.f_displayable, "MyCanvas")) {
            if (l_displayable.hasChild_1(this.f_displayable)) {
                PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1("Child Displayable is already set for: ").append_1(this.f_stringUtil.toString_1(l_displayable)).toString_0(), this, this.f_SET_DISPLAYABLE)
                return
            }
        }
        this.setDisplayable_1(l_displayable)
    }
    setDisplayable_1(l_displayable) {
        this.f_displayable := l_displayable
        this.setOpenGlReadydisplayable_1(l_displayable)
    }
    setOpenGlReadydisplayable_1(l_openGlReadydisplayable) {
        this.f_openGlReadydisplayable := l_openGlReadydisplayable
        this.update_0()
    }
    getOpenGlReadydisplayable_0() {
        return this.f_openGlReadydisplayable
    }
    setRunnable_1(l_runnable) {
        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_RUNNABLE_8).append_1(this.f_stringUtil.toString_1(l_runnable)).toString_0(), this, this.f_SET_RUNNABLE)
        this.f_runnable_0 := l_runnable
        if ((!JR.eq(this.f_usedRunnable, this.f_runnable_0))) {
            this.update_0()
        } else {
            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_RUNNABLE_WAS_ALREADY_IN_USE).append_1(this.f_stringUtil.toString_1(l_runnable)).toString_0(), this, this.f_SET_RUNNABLE)
        }
    }
    clearRunnable_0() {
        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_RUNNABLE_8).append_1(this.f_stringUtil.toString_1(NullRunnable.getInstance_0())).toString_0(), this, this.f_CLEAR_RUNNABLE)
        this.setUsedRunnable_1(NullWaitGameRunnable.getInstance_0())
    }
    update_0() {
        if (true) {
            l_commonSeps := CommonSeps.getInstance_0()
            l_features := Features.getInstance_0()
            l_stringMaker := StringMaker().jinit_StringMaker_0()
            l_stringMaker.append_1(this.f_stringUtil.toString_1(this.f_openGlReadydisplayable))
            if ((SWTUtil.f_isSWT && (!l_features.isDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL)))) {
                PreLogUtil.put_3(l_stringMaker.append_1(l_commonSeps.f_SPACE).append_1(SWTUtil.f_SWT).append_1(l_commonSeps.f_SPACE).append_1(this.f_RUNNABLE_8).append_1(this.f_stringUtil.toString_1(NullRunnable.getInstance_0())).toString_0(), this, this.f_commonStrings.f_UPDATE)
                this.setUsedRunnable_1(NullWaitGameRunnable.getInstance_0())
            } else if (J2MEUtil.isHTML_0()) {
                PreLogUtil.put_3(l_stringMaker.append_1(l_commonSeps.f_SPACE).append_1(GraphicsStrings.getInstance_0().f_HTML).append_1(l_commonSeps.f_SPACE).append_1(this.f_RUNNABLE_8).append_1(this.f_stringUtil.toString_1(this.f_runnable_0)).toString_0(), this, this.f_commonStrings.f_UPDATE)
                this.setUsedRunnable_1(this.f_runnable_0)
            } else if (((JR.instanceOf(this.f_openGlReadydisplayable, "DemoCanvas") || JR.instanceOf(this.f_openGlReadydisplayable, "AllBinaryGameCanvas")) || l_features.isDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL))) {
                PreLogUtil.put_3(l_stringMaker.append_1(l_commonSeps.f_SPACE).append_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL.toString_0()).append_1(l_commonSeps.f_SPACE).append_1(this.f_RUNNABLE_8).append_1(this.f_stringUtil.toString_1(this.f_runnable_0)).toString_0(), this, this.f_commonStrings.f_UPDATE)
                this.setUsedRunnable_1(this.f_runnable_0)
            } else {
                PreLogUtil.put_3(l_stringMaker.append_1(this.f_RUNNABLE_8).append_1(this.f_stringUtil.toString_1(NullRunnable.getInstance_0())).toString_0(), this, this.f_commonStrings.f_UPDATE)
                this.setUsedRunnable_1(NullWaitGameRunnable.getInstance_0())
            }
        }
    }
    getDisplayable_0() {
        return this.f_displayable
    }
    getUsedRunnable_0() {
        return this.f_usedRunnable
    }
    setUsedRunnable_1(l_usedRunnable) {
        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_RUNNABLE_8).append_1(this.f_stringUtil.toString_1(this.f_runnable_0)).append_1(CommonSeps.getInstance_0().f_COLON_SEP).append_1(this.f_stringUtil.toString_1(l_usedRunnable)).toString_0(), this, this.f_SET_USED_RUNNABLE)
        this.f_usedRunnable := l_usedRunnable
    }
}


