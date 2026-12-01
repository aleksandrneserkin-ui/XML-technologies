<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

  <xsl:key name="Borisov" match="/courses/course" use="teachers/teacher"/>
  <xsl:key name="Themes" match="/courses/course" use="keywords/keyword"/>
  
    <xsl:template match="/">
    <html>
    <h1>Наши курсы</h1>
    <h3>Курсы, которые читает Борисов И.О.</h3>
    <ul>
      <xsl:apply-templates select="key('Borisov', 'Борисов И.О.')"/>
    </ul>
    <h3>Курсы, которые используют XML</h3>
    <ul>
      <xsl:apply-templates select="key('Themes', 'XML')"/>
    </ul>
    <h3>Курсы, которые читает Борисов И.О. и есть тема XSLT</h3>
    <ul>
      <xsl:apply-templates select="key('Borisov', 'Борисов И.О.')[keywords/keyword = 'XSLT']"/>
    </ul>
    </html>
    </xsl:template>
    
    <xsl:template match="course">
      <li>
        <xsl:value-of select="title"/>
      </li>
    </xsl:template>
    
</xsl:stylesheet>