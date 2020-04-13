#Analysis for supplemental diets
require(Hmisc)


#####Date of first egg
attach(Egg_date)
eggdate_by_diet=aov(Days_to_laying~diet, data=Egg_date)
summary(eggdate_by_diet)
tukey_diet=TukeyHSD(eggdate_by_diet)
tukey_diet
# Tukey test to study each pair of treatment :
TUKEY_diet <- TukeyHSD(x=eggdate_by_diet, conf.level=0.95)

# Tuckey test representation :
plot(TUKEY_diet , las=2 , col="brown")
boxplot(Days_to_laying~diet, las=2, cex.lab=0, cex.axis=.7)


#Max number of larvae

attach(Data_cleaned_thruMarch10)

# aggregate max larvae values per colony
max_larvae=aggregate(isolated_larvae ~microcolony, data = Data_cleaned_thruMarch10, max)
max_larvae

#added diet column in excel
max_larvae=aov(isolated_larvae~diet, data=isolate_larvae)
summary(max_larvae)
tukey_larvae=TukeyHSD(max_larvae)
tukey_larvae
# Tukey test to study each pair of treatment :
TUKEY_larvae <- TukeyHSD(x=max_larvae, conf.level=0.95)

# Tuckey test representation :
plot(TUKEY_larvae , las=2 , col="brown")
boxplot(isolate_larvae$isolated_larvae~isolate_larvae$diet, las=2, cex.lab=0, cex.axis=.7)
