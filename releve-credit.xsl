<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:output method="html" indent="yes" encoding="UTF-8"/>
  <xsl:template match="/">
    <html>
      <body>
        <h2>Opérations de type CREDIT</h2>

        <p>RIB : <xsl:value-of select="releve/@RIB"/></p>

        <table width="90%" border="1">
          <tr>
            <th>Date</th><th>Montant</th><th>Description</th>
          </tr>

          <xsl:for-each select="releve/operations/operation[@type='CREDIT']">
            <tr>
              <td><xsl:value-of select="@date"/></td>
              <td><xsl:value-of select="@montant"/></td>
              <td><xsl:value-of select="@description"/></td>
            </tr>
          </xsl:for-each>
        </table>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
