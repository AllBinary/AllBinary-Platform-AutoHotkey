; Generated Code Do Not Modify
; package org.allbinary.business.installer

class DynamicInitDb extends InitDb {

    initFields_DynamicInitDb() {
    }
    jinit_DynamicInitDb_1(l_abeClientInformation) {
        this.jinit_InitDb_0()
        this.initFields_DynamicInitDb()
        this.setHelper_1(InitDbHelperFactory.getInstance_1(l_abeClientInformation))
        return this
    }
    jinit_DynamicInitDb_2(l_abeClientInformation, l_databaseConnectionInfoInterface) {
        this.jinit_InitDb_0()
        this.initFields_DynamicInitDb()
        this.setHelper_1(InitDbHelperFactory.getInstance_2(l_abeClientInformation, l_databaseConnectionInfoInterface))
        return this
    }
}


