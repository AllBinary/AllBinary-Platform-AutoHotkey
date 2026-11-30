; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class GameInputMappingInstructionsCanvas extends GameCommandCanvas {
    f_drawStringUtil := JNull
    f_TITLE := JNull
    f_instructions := JNull
    f_colorFillPaintable := JNull
    f_anchor := 0
    static f_DISPLAY := JNull
    static f_CLOSE := JNull
    static f_NAME := "GameInputMappingInstructionsCanvas"

    static __New() {
        if (this.Prototype.__Class != "GameInputMappingInstructionsCanvas")
            return
        GameInputMappingInstructionsCanvas.f_DISPLAY := Command().jinit_Command_4("Help", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        GameInputMappingInstructionsCanvas.f_CLOSE := Command().jinit_Command_4("Close", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
    }

    initFields_GameInputMappingInstructionsCanvas() {
        this.f_drawStringUtil := DrawStringUtil.getInstance_0()
        this.f_TITLE := "Input Instructions"
        this.f_instructions := ["Add Input Mapping:", "1. Select the desired action by generating a currently defined input for a given action.", "(Example: Press the '1' key to select the Fire action)", "2. Make the newly desired input for the selected action.", "(Example: Press 'f' to add it to the selected action)", "Note: If the input is already mapped to another action then it will not be added. You", "will need to deleted from the other action before adding it to another.", "Warning: Not all keys map for a given platform and show as Unknown.", StringUtil.getInstance_0().f_EMPTY_STRING, "Remove Input Mapping:", "1. Select the desired action by generating a currently defined input for a given action.", "(Example: Press the key '1' to select the Fire action)", "2. Select a mapped input for the selected action.", "(Example: Press the key '1' to select the '1' key input for the selected Fire action)", "3. Press the Delete Key."]
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    jinit_GameInputMappingInstructionsCanvas_2(l_commandListener, l_allBinaryGameLayerManager) {
        this.jinit_GameCommandCanvas_4(l_commandListener, GameInputMappingInstructionsCanvas.f_NAME, l_allBinaryGameLayerManager.getBackgroundBasicColor_0(), l_allBinaryGameLayerManager.getForegroundBasicColor_0())
        this.initFields_GameInputMappingInstructionsCanvas()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.f_colorFillPaintable := ColorFillPaintableFactory.getInstance_0().getInstance_2(l_allBinaryGameLayerManager.getBackgroundBasicColor_0(), false)
        return this
    }
    initCommands_1(l_cmdListener) {
        this.removeAllCommands_0()
        this.addCommand_1(GameInputMappingInstructionsCanvas.f_CLOSE)
        this.setCommandListener_1(l_cmdListener)
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        this.f_colorFillPaintable.paint_1(l_graphics)
        l_halfWidth := this.f_displayInfo.getLastHalfWidth_0()
        l_beginWidth := ((l_graphics.getFont_0().stringWidth_1(this.f_TITLE) >> ((1) & 31)))
        l_graphics.setColor_1(this.f_foregroundColor)
        l_graphics.drawString_4(this.f_TITLE, JR.i32(l_halfWidth - l_beginWidth), this.f_fontHeight, this.f_anchor)
        this.f_drawStringUtil.drawCenterStrings_6(l_graphics, this.f_instructions, this.f_displayInfo.getLastWidth_0(), this.f_fontHeight, l_halfWidth, (3 * this.f_fontHeight))
        super.paint_1(l_graphics)
    }
}


