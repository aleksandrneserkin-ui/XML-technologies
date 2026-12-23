<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

  <xsl:template match="/items">
    <xsl:comment>Всего элементов: <xsl:value-of select="count(element)"/></xsl:comment>
    <goods>
      <xsl:apply-templates select="element"/>
    </goods>
  </xsl:template>
  
  <xsl:template match="element">
    <xsl:element name="{@name}">
      <xsl:value-of select="@value"/>
    </xsl:element>
  </xsl:template>
</xsl:stylesheet>
