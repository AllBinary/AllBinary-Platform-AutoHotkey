; Generated Code Do Not Modify
; package org.allbinary.game.score

class ScoreComparator extends JObject {
    static jinterfaces := " RecordComparator "
    f_logUtil := JNull
    f_isHighestBest := false

    initFields_ScoreComparator() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ScoreComparator_1(l_isHighestBest) {
        this.jinit_JObject_0()
        this.initFields_ScoreComparator()
        this.f_isHighestBest := l_isHighestBest
        return this
    }
    getBestScore_0() {
        return (this.f_isHighestBest ? Long.f_MAX_VALUE : 0)
    }
    compare_2(l_recordOne, l_recordTwo) {
        l_byteArrayInputStreamOne := ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_recordOne)
        l_inputStreamOne := DataInputStream().jinit_DataInputStream_1(l_byteArrayInputStreamOne)
        l_byteArrayInputStreamTwo := ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_recordTwo)
        l_inputStreamTwo := DataInputStream().jinit_DataInputStream_1(l_byteArrayInputStreamTwo)
        l_scoreOne := 0
        l_scoreTwo := 0
        try {
            l_inputStreamOne.readUTF_0()
            l_inputStreamTwo.readUTF_0()
            l_scoreOne := l_inputStreamOne.readLong_0()
            l_scoreTwo := l_inputStreamTwo.readLong_0()
        } catch Any as jcaughtN69728e {
            jcaughtN69728 := JR.caught(jcaughtN69728e)
            if (JR.instanceOf(jcaughtN69728, "EOFException")) {
                l_e := jcaughtN69728
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "compare", l_e)
            } else if (JR.instanceOf(jcaughtN69728, "IOException")) {
                l_e := jcaughtN69728
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "compare", l_e)
            } else if (JR.instanceOf(jcaughtN69728, "Exception")) {
                l_e := jcaughtN69728
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "compare", l_e)
            } else {
                throw jcaughtN69728
            }
        }
        if (this.f_isHighestBest) {
            return this.getHighTooLow_2(l_scoreOne, l_scoreTwo)
        } else {
            return this.getLowTooHigh_2(l_scoreOne, l_scoreTwo)
        }
    }
    getHighTooLow_2(l_scoreOne, l_scoreTwo) {
        if ((l_scoreOne > l_scoreTwo)) {
            return RecordComparator.f_PRECEDES
        } else if ((l_scoreOne < l_scoreTwo)) {
            return RecordComparator.f_FOLLOWS
        } else {
            return RecordComparator.f_EQUIVALENT
        }
    }
    getLowTooHigh_2(l_scoreOne, l_scoreTwo) {
        if ((l_scoreOne < l_scoreTwo)) {
            return RecordComparator.f_PRECEDES
        } else if ((l_scoreOne > l_scoreTwo)) {
            return RecordComparator.f_FOLLOWS
        } else {
            return RecordComparator.f_EQUIVALENT
        }
    }
}


