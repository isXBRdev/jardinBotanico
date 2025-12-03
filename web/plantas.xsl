<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output encoding="utf-8" method="html" doctype-system="about:legacy-compat" />
    <!--
Autor: Xabier Díez Guelbenzu
Asignatura: LMGSI
Unidad: UD 4
Tarea: Tarea evaluativa 2 - XSLT
Fecha: 03/12/2025
-->


    <xsl:template match="/jardinBotanico">
        <html lang="es">

            <head>
                <link href="../css/estilo.css" rel="stylesheet" type="text/css" />
                <meta charset="utf-8" />
                <meta name="description" content="Página principal" />
                <title>titulo de la web</title>
            </head>

            <body>
                <header>
                    <img src="../img/logotipo.png" alt="Reservas" />
                    <a href="zonas.xml">Zonas</a>
                    <a href="plantas.xml">Plantas</a>
                    <a href="actividades.xml">Actividades</a>
                </header>

                <main id="jardinbotanico">
                    <h1>PLANTAS</h1>

                    <!-- Llamamos a la plantilla -->
                    <xsl:apply-templates select="plantas/planta"></xsl:apply-templates>
                </main>
                <footer>
                    <address>&#169; Desarrollado por info@birt.eus</address>
                </footer>
            </body>
        </html>
    </xsl:template>
    <xsl:template match="planta">
        <article class="articulo">
            <!-- buscamos la foto que coincida con el atributo -->
            <img class="imagen" src="../img/{@foto}" />
            <h2>
                <!-- enlace con el atributo familia -->
                <a href="https://es.wikipedia.org/wiki/{@familia}" target="_blank">
                    <xsl:value-of select="nombreComun" />
                </a>
            </h2>

            <!-- Ponemos la luminosidadm si es alta, añade una imagen que se llama como el valor de
            luminosidad -->
            <xsl:choose>
                <xsl:when test="luminosidad/text()='Alta'">
                    <img src="../img/{luminosidad}.png" class="alta-icono" />
                    <h3>
                        <xsl:value-of select="luminosidad" />
                    </h3>
                </xsl:when>
                <xsl:otherwise>
                    <h3>
                        <xsl:value-of select="luminosidad" />
                    </h3>
                </xsl:otherwise>
            </xsl:choose>
        </article>
    </xsl:template>
</xsl:stylesheet>