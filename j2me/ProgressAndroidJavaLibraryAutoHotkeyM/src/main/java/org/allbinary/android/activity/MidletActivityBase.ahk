; Generated Code Do Not Modify
; package org.allbinary.android.activity

class MidletActivityBase extends Activity {
    static jinterfaces := " GameFeatureListenerInterface GameInitializedListenerInterface SimpleProgressActivityInterface KeyInputViewCompositeInterface GenericMotionEventVerifyInterface "

    initFields_MidletActivityBase() {
    }

    jinit_MidletActivityBase_0() {
        this.jinit_Activity_0()
        this.initFields_MidletActivityBase()
        return this
    }
    onGameFeatureChange_1(l_gameFeatureEvent) {
    }
    onEvent_1(l_eventObject) {
    }
    onGameInitialized_1(l_gameInitializedEvent) {
    }
    onSetProgress_2(l_value, l_text) {
    }
    onDismissProgress_1(l_animationSequence) {
    }
    onShowProgress_2(l_indeterminate, l_animationSequence) {
    }
    getRootView_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getView_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    setKeyInputView_1(l_keyInputView) {
    }
    onGenericMotionEvent_1(l_event) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


