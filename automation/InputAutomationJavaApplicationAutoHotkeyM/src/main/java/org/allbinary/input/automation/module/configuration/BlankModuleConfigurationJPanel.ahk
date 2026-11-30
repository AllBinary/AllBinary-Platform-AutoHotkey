; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.configuration

class BlankModuleConfigurationJPanel extends JPanel {
    f_jLabel1 := JNull

    initFields_BlankModuleConfigurationJPanel() {
    }
    jinit_BlankModuleConfigurationJPanel_0() {
        this.jinit_JPanel_0()
        this.initFields_BlankModuleConfigurationJPanel()
        this.initComponents_0()
        return this
    }
    initComponents_0() {
        this.f_jLabel1 := JLabel().jinit_JLabel_0()
        this.f_jLabel1.setText_1("No Configuration Available")
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_2(GroupLayout.f_Alignment.f_TRAILING, l_layout.createSequentialGroup_0().addContainerGap_2(231, Short.f_MAX_VALUE).addComponent_1(this.f_jLabel1).addGap_3(225, 225, 225)))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.f_jLabel1).addContainerGap_2(362, Short.f_MAX_VALUE)))
    }
}


