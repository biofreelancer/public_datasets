# revisar si tienes pacman
# si no lo tienes, lo instala
if ( !requireNamespace( package = "pacman", quietly = TRUE ) )
  install.packages( pkgs = "pacman" )

# load packages
pacman::p_load( "vroom", "dplyr", "ggplot2", "ggExtra", "ggside" )

# leer los datos
misdatos.df <- vroom( file = "http://data.biofreelancer.com/can" ) |> 
  as_tibble( )

# revisamos los rangos de variables importantes
summary( misdatos.df )

# primero mi variable novedosa
ggplot( data = misdatos.df,
        mapping = aes( x = indice_biocancer ) ) +
  geom_histogram( )

# se ve bien

# revisamos rango de edad
misdatos.df |> 
  ggplot( aes( x = edad ) ) +
  geom_histogram( )

# Veamoslo mas fino
misdatos.df |> 
  ggplot( aes( x = edad ) ) +
  geom_histogram( binwidth = 1 ) +
  theme_classic( )

# esta bien que un paciente tenga +150 anios?

# rivsamos si tenemos balance de fumadores
misdatos.df |> 
  ggplot( aes( x = habito ) ) +
  geom_bar( ) +
  theme_minimal( )

# si esta balanceado

# revisamos balance cancer y sano
misdatos.df |> 
  ggplot( aes( x = status_cancer ) ) +
  geom_bar( ) +
  theme_bw( )


# revisamos sintomas
misdatos.df |> 
  ggplot( aes( x = severidad_sintomas ) ) +
  geom_bar( ) +
  theme_bw( )

# muchos registro no tenemos anotados la severidad

# ploteamos las 2 variables mas importantes
puntos1.p <- misdatos.df |> 
  ggplot( aes( x = densidad_tisular,
               y = co2_exhalado ) ) +
  geom_point( )

# Vemos
puntos1.p

# estan relacionadas con el cancer?
puntos1.p +
  geom_point( aes( color = centro_salud ) )

puntos1.p +
  geom_point( aes( color = severidad_sintomas ) )

puntos1.p +
  geom_point( aes( color = habito ) )

# veamos si la diferencia es evidente entre cancer y no
puntos2.p <- puntos1.p +
  geom_point( aes( fill = status_cancer ), shape = 21 ) +
  scale_fill_manual( values = c( "tomato", "skyblue" ) ) +
  theme_classic( )

# Vemos
puntos2.p

# hagamos una version bonita
ggMarginal( puntos2.p, type = "boxplot" )

# Probamos otro paquete
final.p <- misdatos.df |> 
  ggplot( aes(x = densidad_tisular,
              y = co2_exhalado,
              fill = status_cancer)) +
  geom_point( shape = 21 )

# vemos
final.p

final2.p <- final.p +
  geom_xsideboxplot( aes( y = status_cancer ),
                     orientation = "y" )

# vemos
final2.p

#
final3.p <- final2.p +
  geom_ysideboxplot( aes( x = status_cancer ), orientation = "x" ) +
  scale_fill_manual(values = c("tomato", "skyblue")) +
  theme_classic( )

# vemos
final3.p

# lo grabamos
ggsave( plot = final3.p,
        filename = "final.png",
        width = 7, height = 7 )

# vemos una version mas bonita
misdatos.df |> 
  ggplot( aes( x = densidad_tisular,
               y = co2_exhalado,
               fill = status_cancer ) ) +
  geom_point( shape = 21 ) +
  geom_xsidehistogram( position = "identity", alpha = 0.5 ) +
  geom_ysidehistogram( position = "identity", alpha = 0.5 ) +
  scale_fill_manual( values = c( "tomato", "skyblue" ) ) +
  theme_classic( )

# finalmente... el indice biocancer se ve diferente entre cancer y sano?
misdatos.df |> 
  ggplot( aes( x = indice_biocancer,
               fill = status_cancer ) ) +
  geom_histogram( bins = 50 ) +
  scale_fill_manual( values = c( "tomato", "skyblue" ) ) +
  facet_wrap( ~ status_cancer, ncol = 1 ) +
  theme_classic( base_size = 15 ) +
  theme( legend.position = "none" )

# parece que si

# FIN DEL EJERCICIO
