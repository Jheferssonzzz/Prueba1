#' @export
grafico_ventas <- function() {
  datos <- data.frame(
    meses = c("Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"),
    ventas = c(320, 410, 280, 360, 500, 450)
  )

  datos$meses <- factor(datos$meses,
                        levels = c("Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"))

  ggplot2::ggplot(datos, ggplot2::aes(x = meses, y = ventas)) +
    ggplot2::geom_bar(stat = "identity", fill = "purple") +
    ggplot2::geom_text(ggplot2::aes(label = ventas), vjust = -0.5, color = "white", size = 4) +
    ggplot2::labs(
      title = "Ventas del supermercado en el segundo semestre",
      x = "Meses",
      y = "Ventas"
    ) +
    ggplot2::theme_minimal() +
    ggplot2::theme(plot.title = ggplot2::element_text(hjust = 0.5, face = "bold"))
}
