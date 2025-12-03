<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:output encoding="utf-8" method="html" doctype-system="about:legacy-compat" />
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

				<main>
					<h1>ZONAS</h1>
					<table>
						<tr>
							<th>ZONA</th>
							<th>Ubicación</th>
							<th>Horario</th>
						</tr>
						<!-- Llamamos a la plantilla -->
							<xsl:apply-templates select="zonas/zona[substring(horarioapertura,1,2)&lt;='10']"></xsl:apply-templates>
					</table>
				</main>
				<footer>
					<address>&#169; Desarrollado por info@birt.eus</address>
				</footer>
			</body>
		</html>
	</xsl:template>

	<!-- Creamos la plantilla -->
	<xsl:template match="zona[substring(horarioapertura,1,2)&lt;='10']">
		<tr>
			<td>
				<xsl:value-of select="nombre" />
			</td>
			<!-- Aplicamos la clase cuando se requiere ubicación contiene la palabra exterior -->
			<xsl:choose>
				<xsl:when test="contains(ubicacion/text(), 'Exterior') ">
					<td class="azul">
						<xsl:value-of select="ubicacion" />
					</td>
				</xsl:when>
				<xsl:otherwise>
					<td>
						<xsl:value-of select="ubicacion" />
					</td>
				</xsl:otherwise>
			</xsl:choose>
			<td><xsl:value-of select="horarioapertura" /> - <xsl:value-of select="horariocierre" /></td>
		</tr>
	</xsl:template>
</xsl:stylesheet>