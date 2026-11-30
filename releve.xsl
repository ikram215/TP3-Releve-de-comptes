<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:output method="html" indent="yes" encoding="UTF-8"/>
  <xsl:template match="/">
    <html>
      <body>
        <h2>Relevé de compte</h2>

        <ul>
          <li>RIB : <xsl:value-of select="releve/@RIB"/></li>
          <li>Date du relevé : <xsl:value-of select="releve/dateReleve"/></li>
          <li>Solde : <xsl:value-of select="releve/solde"/></li>
          <li>Période : dateDebut: <xsl:value-of select="releve/operations/@dateDebut"/> dateFin : <xsl:value-of select="releve/operations/@dateFin"/></li>
        </ul>

        <h3>Liste des opérations</h3>

        <table width="90%" border="1">
          <tr>
            <th>Type</th><th>Date</th><th>Montant</th><th>Description</th>
          </tr>

          <xsl:for-each select="releve/operations/operation">
            <tr>
              <td><xsl:value-of select="@type"/></td>
              <td><xsl:value-of select="@date"/></td>
              <td><xsl:value-of select="@montant"/></td>
              <td><xsl:value-of select="@description"/></td>
            </tr>
          </xsl:for-each>

          <tr>
            <td colspan="2">Total des débits</td>
            <td colspan="2"><xsl:value-of select="sum(releve/operations/operation[@type='DEBIT']/@montant)"/></td>
          </tr>
          <tr>
            <td colspan="2">Total des crédits</td>
            <td colspan="2"><xsl:value-of select="sum(releve/operations/operation[@type='CREDIT']/@montant)"/></td>
          </tr>
        </table>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
