; Generated Code Do Not Modify
; package org.allbinary.game.commands

class GameCommandsFactory extends JObject {
    f_TOGGLE_FULLSCREEN := JNull
    f_TOGGLE_KEYBOARD := JNull
    f_SET_MENU_DISPLAYABLE := JNull
    f_APPLICATION_UPDATE := JNull
    f_DISPLAY_ABOUT := JNull
    f_OPEN_WEB_URL := JNull
    f_CLOSE_OPTIONS := JNull
    f_DISPLAY_OPTIONS := JNull
    f_START_TRACE := JNull
    f_STOP_TRACE := JNull
    f_DEFAULT_OPTIONS := JNull
    f_SHOW_GAME_CANVAS := JNull
    f_CLOSE_AND_SHOW_GAME_CANVAS := JNull
    f_QUIT_COMMAND := JNull
    f_RESTART_COMMAND := JNull
    f_DISPLAY_SAVE_FORM := JNull
    f_SAVE := JNull
    f_DISPLAY_LOAD_FORM := JNull
    f_LOAD_FILE := JNull
    f_DELETE_FILE := JNull
    f_EXIT_COMMAND := JNull
    f_EXIT_WITHOUT_PROGRESS_COMMAND := JNull
    f_START_COMMAND := JNull
    f_CONTINUE_COMMAND := JNull
    f_SELECT_COMMAND := JNull
    f_FEATURE_UPDATE := JNull
    f_BUY_COMMAND := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameCommandsFactory")
            return
        GameCommandsFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_GameCommandsFactory() {
        this.f_TOGGLE_FULLSCREEN := Command().jinit_Command_4("Toggle FullScreen", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_TOGGLE_KEYBOARD := Command().jinit_Command_4("Keyboard", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_SET_MENU_DISPLAYABLE := Command().jinit_Command_4("Set Menu Displayable", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_APPLICATION_UPDATE := Command().jinit_Command_4(CommonStrings.getInstance_0().f_UPDATE, StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_DISPLAY_ABOUT := Command().jinit_Command_4(CanvasStrings.getInstance_0().f_ABOUT, StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 2)
        this.f_OPEN_WEB_URL := Command().jinit_Command_4("Open Web URL", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 2)
        this.f_CLOSE_OPTIONS := Command().jinit_Command_4("Back", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_DISPLAY_OPTIONS := Command().jinit_Command_4(CanvasStrings.getInstance_0().f_OPTIONS, StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 2)
        this.f_START_TRACE := Command().jinit_Command_4("Start Trace", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_STOP_TRACE := Command().jinit_Command_4("Stop Trace", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_DEFAULT_OPTIONS := Command().jinit_Command_4("Default", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_SHOW_GAME_CANVAS := Command().jinit_Command_4("Back to Game", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_CLOSE_AND_SHOW_GAME_CANVAS := Command().jinit_Command_4("Back", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_QUIT_COMMAND := Command().jinit_Command_4("Quit", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_STOP, 1)
        this.f_RESTART_COMMAND := Command().jinit_Command_4("Restart", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 0)
        this.f_DISPLAY_SAVE_FORM := Command().jinit_Command_4("Save To", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 3)
        this.f_SAVE := Command().jinit_Command_4("Save", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 3)
        this.f_DISPLAY_LOAD_FORM := Command().jinit_Command_4("Load", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 3)
        this.f_LOAD_FILE := Command().jinit_Command_4("Load File", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 3)
        this.f_DELETE_FILE := Command().jinit_Command_4("Delete File", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_EXIT_COMMAND := Command().jinit_Command_4("Exit", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_EXIT, 2)
        this.f_EXIT_WITHOUT_PROGRESS_COMMAND := Command().jinit_Command_4("Exit Without Progress", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_EXIT, 2)
        this.f_START_COMMAND := Command().jinit_Command_4(CommonStrings.getInstance_0().f_START, StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_CONTINUE_COMMAND := Command().jinit_Command_4("Continue", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_SELECT_COMMAND := Command().jinit_Command_4("Select", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_FEATURE_UPDATE := Command().jinit_Command_4("Feature Update", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_BUY_COMMAND := Command().jinit_Command_4("BUY", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
    }
    static getInstance_0() {
        if ((JR.eq(GameCommandsFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            GameCommandsFactory.f_instance := GameCommandsFactory().jinit_GameCommandsFactory_0()
        }
        return GameCommandsFactory.f_instance
    }
    jinit_GameCommandsFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameCommandsFactory()
        return this
    }
}


