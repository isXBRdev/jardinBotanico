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

				<main>
					<!-- Creamos la variable para el mes -->
					<xsl:variable name="mes" select="11" />
					<h1>Actividades del mes <xsl:value-of select="$mes"/></h1>
					<!-- Llamamos a la plantilla que muestra las actividades que coinciden con la variable -->
					<xsl:apply-templates
						select="actividades/actividad[substring(fechaHora,6,2)=$mes]">
						<!-- Ordenamos por fecha en orden ascendente -->
						<xsl:sort select="fechaHora" order="ascending"/>
					</xsl:apply-templates>

				</main>

				<footer>
					<address>&#169; Desarrollado por info@birt.eus</address>
				</footer>
			</body>
		</html>

	</xsl:template>

	<!-- Creamos plantilla -->
	<xsl:template match="actividad">
		<article class="actividades">
			<!-- Mostramos nombre de la actividad y el número de responsables -->
			<h4><xsl:value-of select="titulo" /> - <xsl:value-of
					select="count(responsables/responsable)" /> RESPONSABLES</h4>
					<!-- Mostramos fecha, hora y ubicación -->
			<h2>Fecha: <xsl:value-of select="substring(fechaHora,1,10)" /></h2>
			<h2>Hora: <xsl:value-of select="substring(fechaHora,12,5)" /></h2>
			<h2>Lugar: <xsl:value-of select="@sala" /></h2>

			<!-- Aplicamos plantilla de responsables -->
			<xsl:apply-templates select="responsables/responsable"></xsl:apply-templates>
		</article>
	</xsl:template>
	<!-- Creamos plantilla para que muestre los nombres y correos de todos los responsables -->
	<xsl:template match="responsable">
		<ul>
			<li><xsl:value-of select="nomresponsable" /> - <xsl:value-of select="email" /></li>
		</ul>
	</xsl:template>

</xsl:stylesheet>