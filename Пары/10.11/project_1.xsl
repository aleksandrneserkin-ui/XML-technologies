<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:template match="/timeTable">
    Комплекс Курская: всего занятий
    <xsl:value-of select="count(lessons/lesson[@complex='КУ'])"/>
    Комплекс ВДНХ: всего занятий
    <xsl:value-of select="count(lessons/lesson[@complex='BT'])"/>
    Занятий в 10:00
    <xsl:value-of select="count(lessons/lesson[time='10:00'])"/>
    Первое занятие: <xsl:value-of select="lessons/lesson[1]/thema"/>
    состоялось <xsl:value-of select="lessons/lesson[1]/date"/>
    Последнее занятие: <xsl:value-of select="lessons/lesson[last()]/thema"/>
    состоялось <xsl:value-of select="lessons/lesson[last()]/date"/>
    Занятие по DTD <xsl:value-of select="count(lessons/lesson/thema[contains(., 'DTD')])"/>
    Чётных занятий на курской
    <xsl:value-of select="count(lessons/lesson[position() mod 2 = 0][@complex='КУ'])"/>
    Нечётных занятий на ВДНХ
    <xsl:value-of select="count(lessons/lesson[position() mod 2 != 0 and @complex='BT'])"/>
  </xsl:template>
</xsl:stylesheet>
