; Generated Code Do Not Modify
; package org.allbinary.game.score.displayable

class HighScoreTextBox extends CustomTextBox {
    f_virtualKeyboardEventHandler := JNull
    f_highScoreUtil := JNull
    f_pleaseWait := JNull
    f_paintable := JNull
    f_submitted := false

    initFields_HighScoreTextBox() {
        this.f_virtualKeyboardEventHandler := VirtualKeyboardEventHandler.getInstance_0()
        this.f_pleaseWait := SimpleTextPaintable().jinit_SimpleTextPaintable_2(this.f_commonStrings.f_PLEASE_WAIT, BasicColorFactory.getInstance_0().f_WHITE)
        this.f_paintable := NullPaintable.getInstance_0()
        this.f_submitted := false
    }
    jinit_HighScoreTextBox_9(l_highScoresFactoryInterface, l_highScoresHelper, l_abeClientInformation, l_gameInfo, l_cmdListener, l_name, l_highScore, l_backgrounBasicColor, l_foregroundBasicColor) {
        this.jinit_CustomTextBox_8(l_cmdListener, "New High Score Enter Name:", l_name, 12, TextField.f_ANY, Font.getDefaultFont_0(), l_backgrounBasicColor, l_foregroundBasicColor)
        this.initFields_HighScoreTextBox()
        this.f_highScoreUtil := HighScoreUtil().jinit_HighScoreUtil_7(l_highScoresFactoryInterface, l_highScoresHelper, l_abeClientInformation, l_gameInfo, l_cmdListener, l_name, l_highScore)
        l_operatingSystemInterface := OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
        if (l_operatingSystemInterface.isOverScan_0()) {
            l_username := InApplicationPurchaseFactory.getInstance_0().getUserName_0()
            this.getTextFieldItem_0().setString_1(l_username)
        }
        return this
    }
    initCommands_1(l_cmdListener) {
        this.removeAllCommands_0()
        PostGameCommandFactory.getInstance_0().addCommands_1(this)
        this.addCommand_1(HighScoreUtil.f_SUBMIT_TEXTBOX_COMMAND)
        this.setCommandListener_1(l_cmdListener)
    }
    open_0() {
        this.f_virtualKeyboardEventHandler.open_0()
        this.f_paintable := NullPaintable.getInstance_0()
        super.open_0()
    }
    close_0() {
        this.f_virtualKeyboardEventHandler.close_0()
        this.f_paintable := this.f_pleaseWait
        this.f_repaintBehavior.onChangeRepaint_1(this)
        super.close_0()
        this.removeCommand_1(HighScoreUtil.f_SUBMIT_TEXTBOX_COMMAND)
        this.update_0()
        if (this.f_submitted) {
            this.f_highScoreUtil.saveHighScore_0()
        } else {
        }
        this.f_paintable := NullPaintable.getInstance_0()
        this.f_repaintBehavior.onChangeRepaint_1(this)
    }
    update_0() {
        l_name := this.getTextFieldItem_0().getString_0()
        this.f_highScoreUtil.update_1(l_name)
        super.update_0()
    }
    paint_1(l_graphics) {
        super.paint_1(l_graphics)
        this.f_paintable.paint_1(l_graphics)
    }
    saveHighScore_0() {
        this.f_highScoreUtil.saveHighScore_0()
    }
    submit_0() {
        this.f_highScoreUtil.submit_1(this)
    }
}


