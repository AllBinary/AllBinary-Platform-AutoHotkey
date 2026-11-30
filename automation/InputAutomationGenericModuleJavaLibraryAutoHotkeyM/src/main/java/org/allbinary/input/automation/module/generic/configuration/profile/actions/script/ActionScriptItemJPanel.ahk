; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

class ActionScriptItemJPanel extends JPanel {
    f_childActionScriptConditionJPanel := JNull
    f_newActionScriptConditionJPanel := JNull
    f_newActionScriptInputJPanel := JNull
    f_removeJPanel := JNull
    f_scriptItemJPanel := JNull

    initFields_ActionScriptItemJPanel() {
    }
    jinit_ActionScriptItemJPanel_0() {
        this.jinit_JPanel_0()
        this.initFields_ActionScriptItemJPanel()
        this.initComponents_0()
        return this
    }
    getNewActionScriptInputJPanel_0() {
        return this.f_newActionScriptInputJPanel
    }
    setNewActionScriptInputJPanel_1(l_newActionScriptInputJPanel) {
        this.f_newActionScriptInputJPanel := l_newActionScriptInputJPanel
    }
    getRemoveJPanel_0() {
        return this.f_removeJPanel
    }
    setRemoveJPanel_1(l_removeJPanel) {
        this.f_removeJPanel := l_removeJPanel
    }
    getScriptItemJPanel_0() {
        return this.f_scriptItemJPanel
    }
    setScriptItemJPanel_1(l_scriptItemJPanel) {
        this.f_scriptItemJPanel := l_scriptItemJPanel
    }
    getNewActionScriptConditionJPanel_0() {
        return this.f_newActionScriptConditionJPanel
    }
    setNewActionScriptConditionJPanel_1(l_newActionScriptConditionJPanel) {
        this.f_newActionScriptConditionJPanel := l_newActionScriptConditionJPanel
    }
    getChildActionScriptConditionJPanel_0() {
        return this.f_childActionScriptConditionJPanel
    }
    setChildActionScriptConditionJPanel_1(l_childActionScriptConditionJPanel) {
        this.f_childActionScriptConditionJPanel := l_childActionScriptConditionJPanel
    }
    initComponents_0() {
        this.f_newActionScriptInputJPanel := JPanel().jinit_JPanel_0()
        this.f_childActionScriptConditionJPanel := JPanel().jinit_JPanel_0()
        this.f_newActionScriptConditionJPanel := JPanel().jinit_JPanel_0()
        this.f_scriptItemJPanel := JPanel().jinit_JPanel_0()
        this.f_removeJPanel := JPanel().jinit_JPanel_0()
        this.f_newActionScriptInputJPanel.setLayout_1(GridLayout().jinit_GridLayout_2(1, 0))
        l_childActionScriptConditionJPanelLayout := GroupLayout().jinit_GroupLayout_1(this.f_childActionScriptConditionJPanel)
        this.f_childActionScriptConditionJPanel.setLayout_1(l_childActionScriptConditionJPanelLayout)
        l_childActionScriptConditionJPanelLayout.setHorizontalGroup_1(l_childActionScriptConditionJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 229, Short.f_MAX_VALUE))
        l_childActionScriptConditionJPanelLayout.setVerticalGroup_1(l_childActionScriptConditionJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 8, Short.f_MAX_VALUE))
        this.f_newActionScriptConditionJPanel.setLayout_1(GridLayout().jinit_GridLayout_2(1, 0))
        this.f_scriptItemJPanel.setLayout_1(GridLayout().jinit_GridLayout_2(1, 1))
        this.f_removeJPanel.setLayout_1(GridLayout().jinit_GridLayout_2(1, 1))
        this.f_removeJPanel.setMinimumSize_1(Dimension().jinit_Dimension_2(30, 20))
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addComponent_4(this.f_scriptItemJPanel, GroupLayout.f_PREFERRED_SIZE, 167, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_removeJPanel, GroupLayout.f_DEFAULT_SIZE, 56, Short.f_MAX_VALUE)).addComponent_4(this.f_newActionScriptInputJPanel, GroupLayout.f_DEFAULT_SIZE, 229, Short.f_MAX_VALUE).addComponent_4(this.f_newActionScriptConditionJPanel, GroupLayout.f_DEFAULT_SIZE, 229, Short.f_MAX_VALUE).addComponent_4(this.f_childActionScriptConditionJPanel, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_4(this.f_scriptItemJPanel, GroupLayout.f_DEFAULT_SIZE, 31, Short.f_MAX_VALUE).addComponent_5(this.f_removeJPanel, GroupLayout.f_Alignment.f_TRAILING, GroupLayout.f_DEFAULT_SIZE, 31, Short.f_MAX_VALUE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_childActionScriptConditionJPanel, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_newActionScriptConditionJPanel, GroupLayout.f_PREFERRED_SIZE, 28, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_newActionScriptInputJPanel, GroupLayout.f_PREFERRED_SIZE, 30, GroupLayout.f_PREFERRED_SIZE)))
    }
}


