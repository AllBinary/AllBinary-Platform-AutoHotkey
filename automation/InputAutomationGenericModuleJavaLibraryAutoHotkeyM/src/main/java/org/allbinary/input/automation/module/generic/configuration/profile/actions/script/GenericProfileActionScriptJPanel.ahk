; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

class GenericProfileActionScriptJPanel extends JPanel {
    static jinterfaces := " JTreeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_defaultMutableTreeNode := JNull
    f_genericProfileActionScript := JNull
    f_actionScriptJTree := JNull
    f_jScrollPane1 := JNull

    initFields_GenericProfileActionScriptJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_defaultMutableTreeNode := DefaultMutableTreeNode().jinit_DefaultMutableTreeNode_1("Root")
    }
    jinit_GenericProfileActionScriptJPanel_0() {
        this.jinit_JPanel_0()
        this.initFields_GenericProfileActionScriptJPanel()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.initComponents_0()
        return this
    }
    updateJTree_0() {
        l_defaultTreeModel := DefaultTreeModel().jinit_DefaultTreeModel_1(this.getGenericProfileActionScript_0())
        this.getActionScriptJTree_0().setModel_1(l_defaultTreeModel)
        this.repaint_0()
        this.f_logUtil.putF_3("Updated UI", this, "updateJTree")
    }
    getGenericProfileActionScript_0() {
        return this.f_genericProfileActionScript
    }
    setGenericProfileActionScript_1(l_genericProfileActionScript) {
        this.f_genericProfileActionScript := l_genericProfileActionScript
    }
    getActionScriptJTree_0() {
        return this.f_actionScriptJTree
    }
    setActionScriptJTree_1(l_actionScriptJTree) {
        this.f_actionScriptJTree := l_actionScriptJTree
    }
    initComponents_0() {
        this.f_jScrollPane1 := JScrollPane().jinit_JScrollPane_0()
        this.f_actionScriptJTree := JTree().jinit_JTree_0()
        this.setLayout_1(GridLayout().jinit_GridLayout_2(1, 0))
        this.f_actionScriptJTree.setPreferredSize_1(Dimension().jinit_Dimension_2(500, 500))
        this.f_actionScriptJTree.addMouseListener_1(GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1().jinit_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1_1(this))
        this.f_jScrollPane1.setViewportView_1(this.f_actionScriptJTree)
        this.add_1(this.f_jScrollPane1)
    }
    actionScriptJTreeMouseReleased_1(l_evt) {
        l_button := l_evt.getButton_0()
        if ((JR.eq(l_button, MouseEvent.f_BUTTON3))) {
            l_treePath := this.getActionScriptJTree_0().getSelectionPath_0()
            if ((l_treePath != JNull)) {
                l_anyType := l_treePath.getLastPathComponent_0()
                if (JR.instanceOf(l_anyType, "CustomTreeNodeInterface")) {
                    l_customTreeNodeInterface := l_anyType
                    l_jPopupMenu := l_customTreeNodeInterface.getJPopupMenu_0()
                    l_jPopupMenu.show_3(l_evt.getSource_0(), l_evt.getX_0(), l_evt.getY_0())
                }
            }
        }
    }
    actionScriptJTreeMouseClicked_1(l_evt) {
    }
}

class GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1 extends MouseAdapter {
    f_jouter := JNull

    initFields_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1() {
    }
        jinit_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_MouseAdapter_0()
            this.initFields_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        mouseClicked_1(l_evt) {
            this.f_jouter.actionScriptJTreeMouseClicked_1(l_evt)
        }
        mouseReleased_1(l_evt) {
            this.f_jouter.actionScriptJTreeMouseReleased_1(l_evt)
        }
}


