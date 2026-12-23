<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" 
		xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
		xmlns:ns1="http://ithub.ru/namespace1"
		xmlns:ns2="http://ithub.ru/namespace2">


	<xsl:template match="/">
  	<html>
		<xsl:value-of select="/demo/@message" />
		<br/>
		<xsl:value-of select="/demo/ns1:test/@message" />
		<br/>
		<xsl:value-of select="/demo/ns2:test/@message" />
		</html>
	</xsl:template>

</xsl:stylesheet>
