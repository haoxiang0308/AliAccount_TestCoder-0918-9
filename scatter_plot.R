# Генерация случайных данных для диаграммы рассеяния
set.seed(123)
x <- rnorm(100, mean = 50, sd = 10)
y <- rnorm(100, mean = 50, sd = 10)

# Создание имени файла с временной меткой
filename <- paste0("scatter_plot_", format(Sys.time(), "%Y%m%d_%H%M%S"), ".png")

# Построение диаграммы рассеяния
png(filename = filename, width = 800, height = 600)
plot(x, y,
     main = "Диаграмма рассеяния",
     xlab = "X переменная",
     ylab = "Y переменная",
     pch = 19,
     col = "blue")
dev.off()

cat("Диаграмма рассеяния сохранена в файл:", filename, "\n")