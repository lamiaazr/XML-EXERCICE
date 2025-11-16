<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    exclude-result-prefixes="xs math"
    version="3.0">
    <?xml version="1.0" encoding="UTF-8"?>
    <xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
        
        <xsl:output method="html" indent="yes"/>
        
        <!-- Modèle principal -->
        <xsl:template match="/meteo">
            <html>
                <head>
                    <title>Météo - Températures</title>
                    <style>
                        table { border-collapse: collapse; width: 600px; }
                        th, td { border: 1px solid black; padding: 8px; text-align: center; }
                        th { background-color: #f2f2f2; }
                    </style>
                </head>
                
                <body>
                    <h1>Températures des villes</h1>
                    
                    <table>
                        <tr>
                            <th>Date</th>
                            <th>Ville</th>
                            <th>Température</th>
                        </tr>
                        
                        <!-- On parcourt les mesures -->
                        <xsl:for-each select="mesure">
                            <!-- Pour chaque ville de cette mesure -->
                            <xsl:for-each select="ville">
                                <tr>
                                    <!-- Affiche la date de la mesure -->
                                    <td><xsl:value-of select="../@date"/></td>
                                    
                                    <!-- Nom de la ville -->
                                    <td><xsl:value-of select="@nom"/></td>
                                    
                                    <!-- Température -->
                                    <td><xsl:value-of select="@temperature"/></td>
                                </tr>
                            </xsl:for-each>
                        </xsl:for-each>
                        
                    </table>
                </body>
            </html>
        </xsl:template>
        
    </xsl:stylesheet>
    
</xsl:stylesheet>