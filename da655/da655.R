dir.create("da655")
install.packages("here")
library(here)
install.packages("ggplot2")
library(ggplot2)
data <- readRDS(here("data","data.rds"))
listfiles(here("data"))
head(data)
names(data)
str(data)
install.packages("patchwork")
library(patchwork)

plot2 <- ggplot(data,aes(x=factor(age),y=circumference,fill=factor(age)))+geom_boxplot()+geom_jitter()+labs(title="circumfence by age", x="age",y="circumference")+theme_minimal()+theme(legand.position = "none")
plot2
plotA <- ggplot(data,aes(x=age,y=temperature))+geom_point()+geom_smooth(method = 'loess' ,formula = 'y ~ x')+labs(title="tempreture by age", x="age",y="temperature")+theme_minimal(base_size=14)
plotA

combined <- plotA | plot2
combined

png(here("da655","plot.png"),width=1800, height=2400,res=200)
combined
dev.off()
