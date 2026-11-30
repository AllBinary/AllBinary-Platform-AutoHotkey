; Generated Code Do Not Modify
; package org.allbinary.game.input

class MotionJ2MEDefaultGameInputMapping extends PersistentInputMapping {

    initFields_MotionJ2MEDefaultGameInputMapping() {
    }
    jinit_MotionJ2MEDefaultGameInputMapping_0() {
        this.jinit_PersistentInputMapping_1(GamePersistanceStrings.getInstance_0().f_DEFAULT_INPUT_MAPPING_RECORD_ID)
        this.initFields_MotionJ2MEDefaultGameInputMapping()
        l_inputToGameKeyMapping := this.getInputMapping_0()
        l_gameKeyFactory := GameKeyFactory.getInstance_0()
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_UP, l_gameKeyFactory.f_KEY_NUM2)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_LEFT, l_gameKeyFactory.f_KEY_NUM4)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_RIGHT, l_gameKeyFactory.f_KEY_NUM6)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_DOWN, l_gameKeyFactory.f_KEY_NUM8)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM1, l_gameKeyFactory.f_GAME_A)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM3, l_gameKeyFactory.f_GAME_B)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM7, l_gameKeyFactory.f_GAME_C)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM9, l_gameKeyFactory.f_GAME_D)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_LEVEL_DOWN, l_gameKeyFactory.f_LEVEL_DOWN)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_LEVEL_UP, l_gameKeyFactory.f_LEVEL_UP)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_UP, l_gameKeyFactory.f_UP)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_DOWN, l_gameKeyFactory.f_DOWN)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_LEFT, l_gameKeyFactory.f_LEFT)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_RIGHT, l_gameKeyFactory.f_RIGHT)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_POUND, l_gameKeyFactory.f_KEY_POUND)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_STAR, l_gameKeyFactory.f_KEY_STAR)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM1, l_gameKeyFactory.f_KEY_NUM1)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM3, l_gameKeyFactory.f_KEY_NUM3)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM5, l_gameKeyFactory.f_KEY_NUM5)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM7, l_gameKeyFactory.f_KEY_NUM7)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM9, l_gameKeyFactory.f_KEY_NUM9)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM0, l_gameKeyFactory.f_KEY_NUM0)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM1, l_gameKeyFactory.f_FIRE)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_UP, TouchMotionGestureFactory.getInstance_0().f_UP)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_DOWN, TouchMotionGestureFactory.getInstance_0().f_DOWN)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_LEFT, TouchMotionGestureFactory.getInstance_0().f_LEFT)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_RIGHT, TouchMotionGestureFactory.getInstance_0().f_RIGHT)
        l_basicTouchInputFactory := BasicTouchInputFactory.getInstance_0()
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_UP, l_basicTouchInputFactory.f_UP)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_LEFT, l_basicTouchInputFactory.f_LEFT)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_RIGHT, l_basicTouchInputFactory.f_RIGHT)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_DOWN, l_basicTouchInputFactory.f_DOWN)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM0, l_basicTouchInputFactory.f_SPECIAL_BUTTON_FIVE)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM7, l_basicTouchInputFactory.f_SPECIAL_BUTTON_FOUR)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM9, l_basicTouchInputFactory.f_SPECIAL_BUTTON_THREE)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM1, l_basicTouchInputFactory.f_SPECIAL_BUTTON_TWO)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM3, l_basicTouchInputFactory.f_SPECIAL_BUTTON_ONE)
        l_inputToGameKeyMapping.add_2(l_gameKeyFactory.f_KEY_NUM2, l_basicTouchInputFactory.f_SPECIAL_BUTTON_SIX)
        return this
    }
}


