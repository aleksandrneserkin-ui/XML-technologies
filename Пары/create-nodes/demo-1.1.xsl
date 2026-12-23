<?xml version="1.0" encoding="UTF-8" ?>
<!--DOCTYPE xsl:stylesheet [
  <!ENTITY nbsp "&#160;">
]-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

	<xsl:template match="/">
    <xsl:apply-templates select="/pricelist/book" />
  </xsl:template>
	
	<xsl:template match="book">
	  <xsl:comment>Книга № <xsl:value-of select="position()"/></xsl:comment>
	  <div>
	    Книга: 
	    <xsl:value-of select="author"/>
	    <xsl:text> </xsl:text>
      <xsl:value-of select="title"/>
      <xsl:text disable-output-escaping="yes"><![CDATA[&copy;]]></xsl:text>
	  </div>
  </xsl:template>
</xsl:stylesheet>