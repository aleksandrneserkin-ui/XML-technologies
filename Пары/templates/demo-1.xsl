<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  
  <xsl:template match="/pricelist/book">
    <!--xsl:value-of select='title'/-->
    КНИГА
  </xsl:template>
  
  <xsl:template match="/pricelist/book[price > 200]">
    ДОРОГАЯ КНИГА
  </xsl:template>

</xsl:stylesheet>
