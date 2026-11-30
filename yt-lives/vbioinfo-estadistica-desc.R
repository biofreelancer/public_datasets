# revisar si tienes pacman
# si no lo tienes, lo instala
if ( !requireNamespace( package = "pacman" ) )
  install.packages( pkgs = "pacman" )

# load packages
pacman::p_load( "vroom", "dplyr", "ggplot2" )

delivery.df <- vroom( file = "https://data.biofreelancer.com/can" ) |> 
  as_tibble( )

# ver la estructura de la tabla
str( delivery.df ) 

# Histograma de las distancias recorridas
ggplot( data = delivery.df,
        mapping = aes( x = distancia_recorrida ) ) +
  geom_histogram( )

# veamos versiones de histograma
histobase.p <- ggplot( data = delivery.df,
                       mapping = aes( x = distancia_recorrida ) )

histobase.p +
  geom_histogram( color = "white", binwidth = 0.5 )

histobase.p +
  geom_histogram( color = "white", bins = 100  ) +
  theme_classic( )

# Boxplot de las distancias recorridas
box.p <- ggplot( data = delivery.df,
        mapping = aes( x = "", y = distancia_recorrida ) ) +
  geom_boxplot( fill = "orange", color = "black" ) +
  labs( title = "Boxplot de las distancias recorridas",
        y = "Distancia recorrida (km)" ) +
  theme_minimal( )

# Visualizar
box.p

# agregamos las observaciones
box.p +
  geom_point(  )

box.p +
  geom_jitter( alpha = 0.2 )

box.p +
  geom_jitter( alpha = 0.2, width = 0.2 )
