<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  
  <xsl:template match="/">
    <html>
      <head>
        <title>Наши книги</title>
      </head>
      <body>
        <h1>Наши книги</h1>
        <xsl:apply-templates 
            select="/pricelist/book[position() mod 2 = 0]" mode="green"/>
        <xsl:apply-templates 
            select="/pricelist/book[position() mod 2 != 0]" mode="red"/>
      </body>
    </html>
  </xsl:template>
  
  <xsl:template match="book" mode="red">
    <div style="color:red">
      <xsl:value-of select='title'/>
    </div>
  </xsl:template>
  
  <xsl:template match="book" mode="green">
    <div style="color:green">
      <xsl:value-of select='title'/>
    </div>
  </xsl:template>
  
</xsl:stylesheet>