; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition.processors.input

class InputAutomationTypeJPanel extends JPanel {
    f_inputAutomationTypeJComboBox := JNull
    f_jLabel1 := JNull

    initFields_InputAutomationTypeJPanel() {
    }
    jinit_InputAutomationTypeJPanel_0() {
        this.jinit_JPanel_0()
        this.initFields_InputAutomationTypeJPanel()
        this.initComponents_0()
        return this
    }
    getInputAutomationTypeJComboBox_0() {
        return this.f_inputAutomationTypeJComboBox
    }
    setInputAutomationTypeJComboBox_1(l_inputAutomationTypeJComboBox) {
        this.f_inputAutomationTypeJComboBox := l_inputAutomationTypeJComboBox
    }
    initComponents_0() {
        this.f_inputAutomationTypeJComboBox := JComboBox().jinit_JComboBox_0()
        this.f_jLabel1 := JLabel().jinit_JLabel_0()
        this.f_inputAutomationTypeJComboBox.setModel_1(DefaultComboBoxModel().jinit_DefaultComboBoxModel_1(["DirectX", "DirectX 8", "Low Level", "Java Robot"]))
        this.f_jLabel1.setText_1("Input Type:")
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addComponent_1(this.f_jLabel1).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_inputAutomationTypeJComboBox, 0, 98, Short.f_MAX_VALUE)))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel1).addComponent_4(this.f_inputAutomationTypeJComboBox, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)))
    }
}


