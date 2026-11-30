; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.properties

class PropertiesJPanel extends JPanel {
    f_rotateJButton := JNull
    f_copyVerticalJButton := JNull
    f_leftJButton := JNull
    f_rotateJPanel := JNull
    f_angleJTextField := JNull
    f_workAreaPropertiesJPanel := JNull
    f_modifierJPanel := JNull
    f_upJButton := JNull
    f_jPanel8 := JNull
    f_downJButton := JNull
    f_jPanel7 := JNull
    f_rightJButton := JNull
    f_copyHorizontalJButton := JNull

    initFields_PropertiesJPanel() {
    }
    jinit_PropertiesJPanel_0() {
        this.jinit_JPanel_0()
        this.initFields_PropertiesJPanel()
        this.initComponents_0()
        return this
    }
    set_1(l_panel) {
        this.f_workAreaPropertiesJPanel.add_1(l_panel)
        this.repaint_0()
    }
    initComponents_0() {
        this.f_workAreaPropertiesJPanel := JPanel().jinit_JPanel_0()
        this.f_modifierJPanel := JPanel().jinit_JPanel_0()
        this.f_copyVerticalJButton := JButton().jinit_JButton_0()
        this.f_copyHorizontalJButton := JButton().jinit_JButton_0()
        this.f_rotateJPanel := JPanel().jinit_JPanel_0()
        this.f_rotateJButton := JButton().jinit_JButton_0()
        this.f_angleJTextField := JTextField().jinit_JTextField_0()
        this.f_jPanel7 := JPanel().jinit_JPanel_0()
        this.f_upJButton := JButton().jinit_JButton_0()
        this.f_downJButton := JButton().jinit_JButton_0()
        this.f_jPanel8 := JPanel().jinit_JPanel_0()
        this.f_leftJButton := JButton().jinit_JButton_0()
        this.f_rightJButton := JButton().jinit_JButton_0()
        this.setLayout_1(GridLayout().jinit_GridLayout_2(2, 1))
        this.f_workAreaPropertiesJPanel.setLayout_1(GridLayout().jinit_GridLayout_0())
        this.add_1(this.f_workAreaPropertiesJPanel)
        this.f_modifierJPanel.setLayout_1(GridLayout().jinit_GridLayout_2(6, 0))
        this.f_copyVerticalJButton.setFont_1(Font().jinit_Font_3("Dialog", 0, 10))
        this.f_copyVerticalJButton.setText_1("Copy Vertical")
        this.f_modifierJPanel.add_1(this.f_copyVerticalJButton)
        this.f_copyHorizontalJButton.setFont_1(Font().jinit_Font_3("Dialog", 0, 10))
        this.f_copyHorizontalJButton.setText_1("Copy Horizontal")
        this.f_modifierJPanel.add_1(this.f_copyHorizontalJButton)
        this.f_rotateJPanel.setLayout_1(GridLayout().jinit_GridLayout_2(1, 2))
        this.f_rotateJButton.setFont_1(Font().jinit_Font_3("Dialog", 0, 10))
        this.f_rotateJButton.setText_1("Rotate")
        this.f_rotateJPanel.add_1(this.f_rotateJButton)
        this.f_angleJTextField.setText_1("Angle")
        this.f_rotateJPanel.add_1(this.f_angleJTextField)
        this.f_modifierJPanel.add_1(this.f_rotateJPanel)
        this.f_jPanel7.setLayout_1(GridLayout().jinit_GridLayout_2(1, 2))
        this.f_upJButton.setFont_1(Font().jinit_Font_3("Dialog", 0, 10))
        this.f_upJButton.setText_1("Up")
        this.f_jPanel7.add_1(this.f_upJButton)
        this.f_downJButton.setFont_1(Font().jinit_Font_3("Dialog", 0, 10))
        this.f_downJButton.setText_1("Down")
        this.f_jPanel7.add_1(this.f_downJButton)
        this.f_modifierJPanel.add_1(this.f_jPanel7)
        this.f_jPanel8.setLayout_1(GridLayout().jinit_GridLayout_2(1, 2))
        this.f_leftJButton.setFont_1(Font().jinit_Font_3("Dialog", 0, 10))
        this.f_leftJButton.setText_1("Left")
        this.f_jPanel8.add_1(this.f_leftJButton)
        this.f_rightJButton.setFont_1(Font().jinit_Font_3("Dialog", 0, 10))
        this.f_rightJButton.setText_1("Right")
        this.f_jPanel8.add_1(this.f_rightJButton)
        this.f_modifierJPanel.add_1(this.f_jPanel8)
        this.add_1(this.f_modifierJPanel)
    }
}


