; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition

class BasicProfileActionScriptCondition extends ProfileActionScriptItem {
    static jinterfaces := " ProfileActionScriptConditionInterface "
    f_logUtil := JNull
    f_profileActionProcessorInterfaceVector := JNull
    f_profileActionConditionInterfaceVector := JNull

    initFields_BasicProfileActionScriptCondition() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasicProfileActionScriptCondition_2(l_label, l_node) {
        this.jinit_ProfileActionScriptItem_2(l_label, l_node)
        this.initFields_BasicProfileActionScriptCondition()
        this.init_0()
        l_nodeList := l_node.getChildNodes_0()
        l_index := 0
        jforN72309 := true
        while ((jforN72309 ? (jforN72309 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
            l_actionItemNode := l_nodeList.item_1(l_index)
            if ((JR.eq(l_actionItemNode.getNodeType_0(), Node.f_ELEMENT_NODE))) {
                if ((l_actionItemNode.getNodeName_0().compareTo_1(GenericProfileActionScriptConditionData.f_NAME) == 0)) {
                    this.addCondition_1(ProfileActionScriptConditionFactory.getInstance_1(l_actionItemNode))
                } else if ((l_actionItemNode.getNodeName_0().compareTo_1(GenericProfileActionScriptInputData.f_NAME) == 0)) {
                    this.addProcessor_1(ProfileActionScriptInputFactory.getInstance_1(l_actionItemNode))
                } else if ((l_actionItemNode.getNodeName_0().compareTo_1(GenericProfileActionScriptOutputData.f_NAME) == 0)) {
                    this.addProcessor_1(ProfileActionScriptOutputFactory.getInstance_1(l_actionItemNode))
                }
            }
        }
        return this
    }
    addProcessorNodes_1(l_node) {
        l_nodeList := l_node.getChildNodes_0()
        l_index := 0
        jforN72935 := true
        while ((jforN72935 ? (jforN72935 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
            l_processorActionItemNode := l_nodeList.item_1(l_index)
            if ((l_processorActionItemNode.getNodeName_0().compareTo_1(GenericProfileActionScriptInputData.f_NAME) == 0)) {
                this.addProcessor_1(ProfileActionScriptInputFactory.getInstance_1(l_processorActionItemNode))
            } else if ((l_processorActionItemNode.getNodeName_0().compareTo_1(GenericProfileActionScriptOutputData.f_NAME) == 0)) {
                this.addProcessor_1(ProfileActionScriptOutputFactory.getInstance_1(l_processorActionItemNode))
            }
        }
    }
    jinit_BasicProfileActionScriptCondition_1(l_label) {
        this.jinit_ProfileActionScriptItem_1(l_label)
        this.initFields_BasicProfileActionScriptCondition()
        this.init_0()
        return this
    }
    init_0() {
        this.setProfileActionProcessorInterfaceVector_1(BasicArrayListD().jinit_BasicArrayListD_0())
        this.setProfileActionConditionInterfaceVector_1(BasicArrayListD().jinit_BasicArrayListD_0())
        this.getJPopupMenu_0().add_1(this.getConditionJPopupMenu_0())
        this.getJPopupMenu_0().add_1(this.getInputJPopupMenu_0())
        this.getJPopupMenu_0().add_1(this.getOutputJPopupMenu_0())
    }
    getConditionJPopupMenu_0() {
        l_jMenu := JMenu().jinit_JMenu_1(ProfileActionScriptItem.f_NEW_CONDITION)
        l_jMenuItemColorAt := JMenuItem().jinit_JMenuItem_1(ProfileActionScriptItem.f_NEW_COLOR_AT)
        l_jMenuItemAlways := JMenuItem().jinit_JMenuItem_1(ProfileActionScriptItem.f_NEW_ALWAYS)
        l_jMenuItemTimeInterval := JMenuItem().jinit_JMenuItem_1(ProfileActionScriptItem.f_NEW_TIME_INTERVAL)
        l_jMenuItemColorAt.addActionListener_1(this)
        l_jMenuItemAlways.addActionListener_1(this)
        l_jMenuItemTimeInterval.addActionListener_1(this)
        l_jMenu.add_1(l_jMenuItemColorAt)
        l_jMenu.add_1(l_jMenuItemAlways)
        l_jMenu.add_1(l_jMenuItemTimeInterval)
        return l_jMenu
    }
    getInputJPopupMenu_0() {
        l_jMenu := JMenu().jinit_JMenu_1(ProfileActionScriptItem.f_NEW_INPUT)
        l_jMenuItemKey := JMenuItem().jinit_JMenuItem_1(ProfileActionScriptItem.f_NEW_KEY_INPUT)
        l_jMenuItemMouse := JMenuItem().jinit_JMenuItem_1(ProfileActionScriptItem.f_NEW_MOUSE_INPUT)
        l_jMenuItemJoystick := JMenuItem().jinit_JMenuItem_1(ProfileActionScriptItem.f_NEW_JOYSTICK_INPUT)
        l_jMenuItemKey.addActionListener_1(this)
        l_jMenuItemMouse.addActionListener_1(this)
        l_jMenuItemJoystick.addActionListener_1(this)
        l_jMenu.add_1(l_jMenuItemKey)
        l_jMenu.add_1(l_jMenuItemMouse)
        l_jMenu.add_1(l_jMenuItemJoystick)
        return l_jMenu
    }
    getOutputJPopupMenu_0() {
        l_jMenu := JMenu().jinit_JMenu_1(ProfileActionScriptItem.f_NEW_OUTPUT)
        l_jMenuItemImage := JMenuItem().jinit_JMenuItem_1(ProfileActionScriptItem.f_NEW_IMAGE_OUTPUT)
        l_jMenuItemImage.addActionListener_1(this)
        l_jMenu.add_1(l_jMenuItemImage)
        return l_jMenu
    }
    addProcessor_1(l_profileActionProcessorInterface) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "addInput")
        this.getProfileActionProcessorInterfaceVector_0().add_1(l_profileActionProcessorInterface)
        this.add_1(l_profileActionProcessorInterface)
    }
    removeProcessor_1(l_profileActionProcessorInterface) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "removeInput")
        this.getProfileActionProcessorInterfaceVector_0().remove_1(l_profileActionProcessorInterface)
        this.remove_1(l_profileActionProcessorInterface)
    }
    removeCondition_1(l_profileActionScriptNodeInterface) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "removeCondition")
        this.getProfileActionConditionInterfaceVector_0().remove_1(l_profileActionScriptNodeInterface)
        this.remove_1(l_profileActionScriptNodeInterface)
    }
    addCondition_1(l_profileActionScriptNodeInterface) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "addCondition")
        this.getProfileActionConditionInterfaceVector_0().add_1(l_profileActionScriptNodeInterface)
        this.add_1(l_profileActionScriptNodeInterface)
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(GenericProfileActionScriptConditionData.f_NAME)
        l_profileActionConditionInterfaceVector := this.getProfileActionConditionInterfaceVector_0()
        l_size := l_profileActionConditionInterfaceVector.size_0()
        l_index := 0
        jforN75432 := true
        while ((jforN75432 ? (jforN75432 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_profileActionConditionInterface := l_profileActionConditionInterfaceVector.get_1(l_index)
            l_node.appendChild_1(l_profileActionConditionInterface.toXmlNode_1(l_document))
        }
        l_profileActionProcessorInterfaceVector := this.getProfileActionProcessorInterfaceVector_0()
        l_size2 := l_profileActionProcessorInterfaceVector.size_0()
        l_index := 0
        jforN75713 := true
        while ((jforN75713 ? (jforN75713 := false, true) : (l_index++, true)) && ((l_index < l_size2))) {
            l_profileActionProcessorInterface := l_profileActionProcessorInterfaceVector.get_1(l_index)
            l_node.appendChild_1(l_profileActionProcessorInterface.toXmlNode_1(l_document))
        }
        return l_node
    }
    getProfileActionConditionInterfaceVector_0() {
        return this.f_profileActionConditionInterfaceVector
    }
    setProfileActionConditionInterfaceVector_1(l_profileActionConditionInterfaceVector) {
        this.f_profileActionConditionInterfaceVector := l_profileActionConditionInterfaceVector
    }
    actionPerformed_1(l_actionEvent) {
        try {
            super.actionPerformed_1(l_actionEvent)
            if ((l_actionEvent.getActionCommand_0().compareTo_1(ProfileActionScriptItem.f_DELETE) == 0)) {
                if (JR.instanceOf(this.getParent_0(), "ProfileActionScriptNodeInterface")) {
                    l_profileActionScriptNodeInterface := this.getParent_0()
                    l_profileActionScriptNodeInterface.removeCondition_1(this)
                    JTreeInterfaceFactory.getInstance_0().getJTreeInterface_0().updateJTree_0()
                }
            } else if ((l_actionEvent.getActionCommand_0().compareTo_1(ProfileActionScriptItem.f_NEW_COLOR_AT) == 0)) {
                this.addCondition_1(ColorAtActionScriptCondition().jinit_ColorAtActionScriptCondition_0())
                this.updateTree_0()
            } else if ((l_actionEvent.getActionCommand_0().compareTo_1(ProfileActionScriptItem.f_NEW_ALWAYS) == 0)) {
                this.addCondition_1(AlwaysActionScriptCondition().jinit_AlwaysActionScriptCondition_0())
                this.updateTree_0()
            } else if ((l_actionEvent.getActionCommand_0().compareTo_1(ProfileActionScriptItem.f_NEW_TIME_INTERVAL) == 0)) {
                this.addCondition_1(TimeIntervalActionScriptCondition().jinit_TimeIntervalActionScriptCondition_0())
                this.updateTree_0()
            } else if ((l_actionEvent.getActionCommand_0().compareTo_1(ProfileActionScriptItem.f_NEW_KEY_INPUT) == 0)) {
                this.addProcessor_1(KeyboardActionScriptInput().jinit_KeyboardActionScriptInput_0())
                this.updateTree_0()
            } else if ((l_actionEvent.getActionCommand_0().compareTo_1(ProfileActionScriptItem.f_NEW_MOUSE_INPUT) == 0)) {
                this.addProcessor_1(MouseActionScriptInput().jinit_MouseActionScriptInput_0())
                this.updateTree_0()
            } else if ((l_actionEvent.getActionCommand_0().compareTo_1(ProfileActionScriptItem.f_NEW_IMAGE_OUTPUT) == 0)) {
                this.addProcessor_1(ImageActionScriptOutput().jinit_ImageActionScriptOutput_0())
                this.updateTree_0()
            }
        } catch Any as jcaughtN76097e {
            jcaughtN76097 := JR.caught(jcaughtN76097e)
            if (JR.instanceOf(jcaughtN76097, "Exception")) {
                l_e := jcaughtN76097
            this.f_logUtil.put_4("Error", this, "actionPerformed", l_e)
            } else {
                throw jcaughtN76097
            }
        }
    }
    getProfileActionProcessorInterfaceVector_0() {
        return this.f_profileActionProcessorInterfaceVector
    }
    setProfileActionProcessorInterfaceVector_1(l_profileActionProcessorInterfaceVector) {
        this.f_profileActionProcessorInterfaceVector := l_profileActionProcessorInterfaceVector
    }
    updateTree_0() {
        JTreeInterfaceFactory.getInstance_0().getJTreeInterface_0().updateJTree_0()
        l_treePath := TreePath().jinit_TreePath_1(this)
        JTreeInterfaceFactory.getInstance_0().getJTreeInterface_0().getActionScriptJTree_0().expandPath_1(l_treePath)
    }
    shouldProcess_1(l_frame) {
        l_profileActionConditionInterfaceVector := this.getProfileActionConditionInterfaceVector_0()
        l_size := l_profileActionConditionInterfaceVector.size_0()
        l_index := 0
        jforN77430 := true
        while ((jforN77430 ? (jforN77430 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_profileActionScriptConditionInterface := l_profileActionConditionInterfaceVector.get_1(l_index)
            if ((!l_profileActionScriptConditionInterface.shouldProcess_1(l_frame))) {
                return false
            }
        }
        return true
    }
    process_1(l_frame) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Start - Processing ").appendint_1(this.getProfileActionProcessorInterfaceVector_0().size_0()).append_1(" inputs").toString_0(), this, this.f_commonStrings.f_PROCESS)
        l_profileActionProcessorInterfaceVector := this.getProfileActionProcessorInterfaceVector_0()
        l_size := l_profileActionProcessorInterfaceVector.size_0()
        l_index := 0
        jforN77906 := true
        while ((jforN77906 ? (jforN77906 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_profileActionScriptProcessorInterface := l_profileActionProcessorInterfaceVector.get_1(l_index)
            l_profileActionScriptProcessorInterface.process_1(l_frame)
        }
    }
}


