; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition

class ProfileActionScriptConditionInterface extends JObject {
    static jinterfaces := " ProfileActionScriptNodeInterface CustomTreeNodeInterface ProfileActionScriptItemInterface "

    jinit_ProfileActionScriptConditionInterface_0() {
        return this
    }
    addProcessor_1(l_profileActionProcessorInterface) {
        throw JR.abstractMethod("addProcessor")
    }
    removeProcessor_1(l_profileActionProcessorInterface) {
        throw JR.abstractMethod("removeProcessor")
    }
    shouldProcess_1(l_frame) {
        throw JR.abstractMethod("shouldProcess")
    }
}


