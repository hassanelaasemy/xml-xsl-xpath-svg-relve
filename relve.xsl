<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:variable name="totalCredit">
        <xsl:value-of select="sum(/releve/operations/operation[@type='CREDIT']/@montant)"/>
    </xsl:variable>
    
    <xsl:variable name="totalDebit">
        <xsl:value-of select="sum(/releve/operations/operation[@type='DEBIT']/@montant)"/>
    </xsl:variable>
    
    <xsl:template match="/">
        <html>
            <head>
                <title>Relevé Bancaire - Analyse XSLT</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 20px; }
                    table { border-collapse: collapse; width: 100%; margin-bottom: 20px; }
                    th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
                    th { background-color: #f2f2f2; }
                    .total { font-weight: bold; padding: 10px; background-color: #e6e6ff; }
                    .credit { color: green; }
                    .debit { color: red; }
                </style>
            </head>
            <body>
                <h1>Relevé Bancaire</h1>
                
                <xsl:apply-templates select="releve"/>
                
                <h2>Totaux des Opérations</h2>
                <div class="total">
                    <p>Total des Opérations de **Crédit** : <span class="credit"><xsl:value-of select="$totalCredit"/></span></p>
                    <p>Total des Opérations de **Débit** : <span class="debit"><xsl:value-of select="$totalDebit"/></span></p>
                </div>
                
                <h2>Opérations de Type CREDIT</h2>
                <xsl:call-template name="afficherCredit"/>
            </body>
        </html>
    </xsl:template>
    
    <xsl:template match="releve">
        <p>
            **RIB** : <xsl:value-of select="@RIB"/><br/>
            **Date du Relevé** : <xsl:value-of select="dateReleve"/><br/>
            **Solde Initial** : <xsl:value-of select="solde"/>
        </p>
        
        <h3>Détail des Opérations</h3>
        <table>
            <tr>
                <th>Type</th>
                <th>Date</th>
                <th>Montant</th>
                <th>Description</th>
            </tr>
            <xsl:apply-templates select="operations/operation"/>
        </table>
    </xsl:template>
    
    <xsl:template match="operation">
        <tr>
            <td><xsl:value-of select="@type"/></td>
            <td><xsl:value-of select="@date"/></td>
            <td class="{translate(@type, 'CREDITDEBIT', 'creditdebit')}"><xsl:value-of select="@montant"/></td>
            <td><xsl:value-of select="@description"/></td>
        </tr>
    </xsl:template>
    
    <xsl:template name="afficherCredit">
        <table>
            <tr>
                <th>Date</th>
                <th>Montant</th>
                <th>Description</th>
            </tr>
            <xsl:for-each select="/releve/operations/operation[@type='CREDIT']">
                <tr>
                    <td><xsl:value-of select="@date"/></td>
                    <td class="credit"><xsl:value-of select="@montant"/></td>
                    <td><xsl:value-of select="@description"/></td>
                </tr>
            </xsl:for-each>
        </table>
    </xsl:template>
    
</xsl:stylesheet>