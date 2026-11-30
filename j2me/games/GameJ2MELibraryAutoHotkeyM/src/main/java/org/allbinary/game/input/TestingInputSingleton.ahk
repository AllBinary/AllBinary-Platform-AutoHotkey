; Generated Code Do Not Modify
; package org.allbinary.game.input

class TestingInputSingleton extends AllBinaryGameLayer {
    static jinterfaces := " GameInputInterface "
    f_inputProcessorArray := JNull
    f_testInputPaintable := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TestingInputSingleton")
            return
        TestingInputSingleton.f_instance := TestingInputSingleton().jinit_TestingInputSingleton_0()
    }

    initFields_TestingInputSingleton() {
        this.f_inputProcessorArray := JR.newArray(InputFactory.getInstance_0().f_MAX, JNull)
        this.f_testInputPaintable := NullPaintable.getInstance_0()
    }
    static getInstance_0() {
        return TestingInputSingleton.f_instance
    }
    jinit_TestingInputSingleton_0() {
        this.jinit_AllBinaryGameLayer_3(StringUtil.getInstance_0().f_EMPTY_STRING, RectangleFactory.f_SINGLETON, ViewPosition.getInstanceD_0())
        this.initFields_TestingInputSingleton()
        GameInputProcessorUtil.init_1(this.f_inputProcessorArray)
        return this
    }
    initInputProcessors_0() {
    }
    initInputProcessorsForTestInput_1(l_aTestInputInterface) {
        l_testInputInterface := l_aTestInputInterface
        this.f_testInputPaintable := l_testInputInterface
        this.f_inputProcessorArray[Canvas.f_UP + 1] := TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1().jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_1(l_testInputInterface)
        this.f_inputProcessorArray[Canvas.f_DOWN + 1] := TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2().jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_1(l_testInputInterface)
        this.f_inputProcessorArray[Canvas.f_LEFT + 1] := TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3().jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_1(l_testInputInterface)
        this.f_inputProcessorArray[Canvas.f_RIGHT + 1] := TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4().jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_1(l_testInputInterface)
        this.f_inputProcessorArray[Canvas.f_KEY_NUM7 + 1] := TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5().jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_1(l_testInputInterface)
        this.f_inputProcessorArray[Canvas.f_KEY_NUM9 + 1] := TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6().jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_1(l_testInputInterface)
        GameInputProcessorUtil.init_1(this.f_inputProcessorArray)
    }
    processInputList_2(l_allbinaryLayerManager, l_list) {
        l_key := 0
        l_gameKeyEvent := JNull
        l_size := l_list.size_0()
        l_index := 0
        jforN78583 := true
        while ((jforN78583 ? (jforN78583 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_gameKeyEvent := (l_list.f_objectArray[l_index + 1])
            l_key := l_gameKeyEvent.getKey_0()
            this.f_inputProcessorArray[l_key + 1].processEvent_2(l_allbinaryLayerManager, GameKeyEvent.f_NONE)
        }
    }
    processInput_1(l_allbinaryLayerManager) {
        this.processInputList_2(l_allbinaryLayerManager, this.getGameKeyEventList_0())
        this.getGameKeyEventList_0().clear_0()
    }
    paint_1(l_graphics) {
        this.f_testInputPaintable.paint_1(l_graphics)
    }
    implmentsGameInputInterface_0() {
        return true
    }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1 extends GameInputProcessor {
    f_testInputInterface := JNull

    initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1() {
    }
        jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_1(l_testInputInterface) {
            this.jinit_GameInputProcessor_0()
            this.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1()
            this.f_testInputInterface := l_testInputInterface
            return this
        }
        processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
            this.f_testInputInterface.up_0()
        }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2 extends GameInputProcessor {
    f_testInputInterface := JNull

    initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2() {
    }
        jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_1(l_testInputInterface) {
            this.jinit_GameInputProcessor_0()
            this.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2()
            this.f_testInputInterface := l_testInputInterface
            return this
        }
        processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
            this.f_testInputInterface.down_0()
        }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3 extends GameInputProcessor {
    f_testInputInterface := JNull

    initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3() {
    }
        jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_1(l_testInputInterface) {
            this.jinit_GameInputProcessor_0()
            this.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3()
            this.f_testInputInterface := l_testInputInterface
            return this
        }
        processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
            this.f_testInputInterface.left_0()
        }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4 extends GameInputProcessor {
    f_testInputInterface := JNull

    initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4() {
    }
        jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_1(l_testInputInterface) {
            this.jinit_GameInputProcessor_0()
            this.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4()
            this.f_testInputInterface := l_testInputInterface
            return this
        }
        processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
            this.f_testInputInterface.right_0()
        }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5 extends GameInputProcessor {
    f_testInputInterface := JNull

    initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5() {
    }
        jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_1(l_testInputInterface) {
            this.jinit_GameInputProcessor_0()
            this.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5()
            this.f_testInputInterface := l_testInputInterface
            return this
        }
        processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
            this.f_testInputInterface.strafeLeft_0()
        }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 extends GameInputProcessor {
    f_testInputInterface := JNull

    initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6() {
    }
        jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_1(l_testInputInterface) {
            this.jinit_GameInputProcessor_0()
            this.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6()
            this.f_testInputInterface := l_testInputInterface
            return this
        }
        processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
            this.f_testInputInterface.strafeRight_0()
        }
}


