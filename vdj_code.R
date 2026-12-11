library(ggplot2)
library(reshape2)
library(dplyr)
library(ggplot2)
library(extrafont)
library(forcats) 
library(patchwork)


data_recall <- read.csv ("/Users/kailihu/Library/CloudStorage/OneDrive-UAB-TheUniversityofAlabamaatBirmingham/VDJ_project/vdj_recall.csv", row.names = 1)
data_precision <- read.csv ("/Users/kailihu/Library/CloudStorage/OneDrive-UAB-TheUniversityofAlabamaatBirmingham/VDJ_project/vdj_precisioin.csv", row.names = 1)

sensitivity_data <- as.data.frame(data_recall)
specificity_data <- as.data.frame(data_precision)
  

sensitivity_long <- sensitivity_data %>%
    pivot_longer(cols = c(IGH_VDJ, IGL_VJ, TRA_VJ, TRB_VDJ), names_to = "V(D)J type", values_to = "Sensitivity")
  
specificity_long <- specificity_data %>%
    pivot_longer(cols = c(IGH_VDJ, IGL_VJ, TRA_VJ, TRB_VDJ), names_to = "V(D)J type", values_to = "Specificity")

custom_colors <- c("VDJcraft" = "#D6594C", "TRUST4" = "skyblue", "LymAnalyzer" = "purple") 
custom_colors <- c("VDJcraft" = "#FF9E9DFF", "TRUST4" = "#B0CBE7FF", "LymAnalyzer" = "#8785B2FF")

pdf(file = "vdjcraft_recall.pdf", width =8 , height = 7)
ggplot(sensitivity_long, aes(x = `V(D)J type`, y = as.numeric(Sensitivity), fill = Group)) +
  geom_bar(stat = "identity", position = position_dodge(width = 0.4),color = "black",size = 0.6, width = 0.3) +
  scale_fill_manual(values = custom_colors) +  # Set custom colors
  labs(y = "Recall") +
  theme_minimal() +
  theme(panel.grid.major = element_blank(),  
        panel.grid.minor = element_blank(),  
        #     panel.border = element_blank(),
        axis.text.x = element_text(angle = 45, hjust = 1, color = "black",size = 18), 
        axis.text.y = element_text(color = "black", size = 18),  
        axis.title = element_text(color = "black",size = 18),  
        #     plot.title = element_text(hjust = 0.5,size = 20),      
        #    panel.grid.major = element_blank(),          
        #    panel.grid.minor = element_blank(),          
        panel.border = element_rect(fill = NA, color = "black", size = 1),  
        legend.title = element_text(size = 0, color = 'black'), 
        legend.text = element_text(size = 15, color = 'black'),
        #     plot.background = element_rect(fill = "white"),  
        axis.line.y = element_blank()
  )  

dev.off()


pdf(file = "vdjcraft_precision.pdf", width =8 , height = 7)
ggplot(specificity_long, aes(x = `V(D)J type`, y = as.numeric(Specificity), fill = Group)) +
  geom_bar(stat = "identity", position = position_dodge(width = 0.4),color = "black",size = 0.6, width = 0.3) +
  scale_fill_manual(values = custom_colors) +  # Set custom colors
  labs(y = "Precision") +
  theme_minimal() +
  theme(panel.grid.major = element_blank(),  
        panel.grid.minor = element_blank(),  
        #     panel.border = element_blank(),
        axis.text.x = element_text(angle = 45, hjust = 1, color = "black",size = 18),  
        axis.text.y = element_text(color = "black", size = 18),  
        axis.title = element_text(color = "black",size = 18),   
        #       plot.title = element_text(hjust = 0.5,size = 20),       
        #    panel.grid.major = element_blank(),          
        #    panel.grid.minor = element_blank(),          
        legend.title = element_text(size = 0, color = 'black'),
        legend.text = element_text(size = 15, color = 'black'),
        panel.border = element_rect(fill = NA, color = "black", size = 1.5),  
        #     plot.background = element_rect(fill = "white"),  
        # Color of axis lines
        axis.line.y = element_blank())   

dev.off()
  


#figure 3
data <- read.csv ("/Users/kailihu/Library/CloudStorage/OneDrive-UAB-TheUniversityofAlabamaatBirmingham/VDJ_project/hgsvc_vj_concordance.csv", row.names = 1)

library(tidyr)
library(ggalt)
data_long <- pivot_longer(data, cols = c(Before, After), names_to = "Filter", values_to = "Concordance")

custom_colors <- c(
  "HG0268" = "#1f77b4", "HG2106" = "#ff7f0e", "NA19317" = "#17becf", 
  "NA19347" = "#d62728", "NA19384" = "#9467bd", "HG1457" = "#8c564b",
  "NA18989" = "#e377c2", "NA19331" = "#ff9896", "HG2106" = "#bcbd22",
  "HG3824" = "#FFBE7A", "HG3807" = "#BEB8DC", "HG4217" = "#C497B2"
)

pdf(file = "vj_concordance.pdf", width =7 , height = 6)

ggplot(data_long, aes(x = Filter, y = Concordance, group = Sample)) +
  geom_line(aes(color = Sample), size = 2) +  
  geom_point(aes(color = Sample), size = 5) +  
  labs(#title = "Consistency of VJ between longreads and shortreads on HGSVC Samples",
    x = "Filter", 
    y = "Concordance(%)") +
  scale_x_discrete(limits = c("Before", "After")) +  
  scale_color_manual(values = custom_colors) +
  theme_minimal() +
  theme(panel.grid.major = element_blank(), 
        panel.grid.minor = element_blank(),
        panel.background = element_blank(), 
        #       axis.line = element_line(colour = "black", size = 1),
        axis.title = element_text(size = 18),
        axis.text = element_text(size = 18, color = "black"),
        legend.text = element_text(size = 12, color = "black"),
        legend.title = element_text(size = 12, color = "black"),
        axis.text.x = element_text(angle = 0, hjust = 0.5,size = 20,  color = 'black'),
        axis.text.y = element_text(angle = 0, hjust = 0.5,size = 20,  color = 'black'),
        plot.title = element_text(hjust = 0.5, color = "black",  size = 20),
        panel.border = element_rect(color = "black", fill=NA, size = 2))
dev.off()



#figure3a
data <- read.csv ("/Users/kailihu/Library/CloudStorage/OneDrive-UAB-TheUniversityofAlabamaatBirmingham/VDJ_project/hgsvc_gene_segment_fig3_a.csv", row.names = 1)

data$GeneSegment <- factor(data$GeneSegment, levels = c("V_Gene", "D_Gene", "J_Gene"))

pdf(file = "gene_segment_consistency.pdf", width = 11.5, height = 7.1)
ggplot(data, aes(x = Sample, y = Consistency, color = FilterStatus, linetype = FilterStatus, group = FilterStatus)) +
  geom_line(size = 1) +
  geom_point(size = 2) + 
  facet_wrap(~GeneSegment, ncol = 1) + 
  scale_linetype_manual(values = c("Before" = "dashed", "After" = "solid")) +
  scale_color_manual(values = c("Before" = "#0076BBFF", "After" = "#D6594C")) +
  labs(#title = "Gene Segment Comparison Before and After Short-read Filtering",
    x = "Samples", y = "Consistency(pct)", color = "Filter", linetype = "Filter") +
  theme_minimal() +
  theme( text = element_text(family = "Times New Roman"),
         #panel.grid.major = element_blank(), 
         #panel.grid.minor = element_blank(),
         #   panel.background = element_blank(), 
         #       axis.line = element_line(colour = "black", size = 1),
         axis.title = element_text(size = 20),
         axis.text = element_text(size = 20, color = "black"),
         legend.text = element_text(size = 20, color = "black"),
         legend.title = element_text(size = 20, color = "black"),
         axis.text.x = element_text(angle = 30, hjust = 1,size = 20, color = 'black'),
         plot.title = element_text(hjust = 0.5, color = "black", size = 20),
         strip.text = element_text(size = 20, color = "black"),
         #       text = element_text(family = "Arial") ,
         panel.border = element_rect(color = "black", fill=NA, size = 2))

dev.off()


#vdjcraft and trust4 comparision
library(VennDiagram)
library(readxl)
df <- read_excel("genes.xlsx")

A <- na.omit(df$HG00268_vgene_VDJcraft)
B <- na.omit(df$HG00268_vgene_trust4)

A <- na.omit(df$HG03807_dgene_vdjcraft)
B <- na.omit(df$HG03807_dgene_trust4)


A <- na.omit(df$HG04217_jgene_vdjcraft)
B <- na.omit(df$HG04217_jgene_trust4)

venn.plot <- venn.diagram(
  x = list(vgene_VDJcraft = A, vgene_trust4 = B),
  filename = NULL,
  fill = c("#D6594C", "#0076BBFF"),
  alpha = 0.6,
  cex = 1.5,
  cat.cex = 1.5,
  cat.pos = c(-20, 20),   # label positions
  cat.dist = 0.05
)
grid.newpage()
grid::grid.draw(venn.plot)

#no label
venn.plot <- venn.diagram(
  x = list(vgene_VDJcraft = A, vgene_trust4 = B),
  filename = NULL,
  fill = c("#D6594C", "#0076BBFF"),
  alpha = 0.6,
  cex = 0,        # hide numbers in regions
  cat.cex = 0,     # hide category labels
  lwd = 4
)

grid.newpage()
grid::grid.draw(venn.plot)




#figure 3c
data <- read.csv ("/Users/kailihu/Library/CloudStorage/OneDrive-UAB-TheUniversityofAlabamaatBirmingham/VDJ_project/hgsvc_vj_concordance.csv", row.names = 1)

Before <- data$Before_filter
After <- data$After_filter

data <- data.frame(
  Consistency = c(Before, After),
  Group = c(rep("Before", length(Before)),
            rep("After", length(After)))
)

data$Filter <- factor(data$Group, levels = c("Before", "After"))

pdf(file = "hgsvc_boxplot_fig3_B.pdf", width = 6, height = 7.5)
p <- ggplot(data, aes(x = Filter, y = Consistency, fill = Filter)) +
  stat_boxplot(geom ='errorbar', width = 0.2)+
  geom_boxplot(outlier.colour = "grey", outlier.shape = 8, outlier.size = 2, width = 0.3) +
  scale_fill_manual(values = c("#0076BBFF", "#D6594C")) + # Custom colors
  labs(
    y = "Consistency(%)") +
  theme(text = element_text(family = "Times New Roman"),
        panel.grid.major = element_blank(), 
        panel.grid.minor = element_blank(),
        panel.background = element_blank(), 
        #       axis.line = element_line(colour = "black", size = 1),
        axis.title = element_text(size = 20),
        axis.text = element_text(size = 20, color = "black"),
        legend.text = element_text(size = 18, color = "black"),
        legend.title = element_text(size = 0, color = "black"),
        axis.text.x = element_text(angle = 0, hjust = 0.5,size = 20,  color = 'black'),
        axis.text.y = element_text(angle = 0, hjust = 0.5,size = 20,  color = 'black'),
        plot.title = element_text(hjust = 0.5, color = "black",  size = 20),
        panel.border = element_rect(color = "black", fill=NA, size = 1.5))+
  geom_signif(
    comparisons = list(c("Before", "After")),  
    annotations = "****",                       
    y_position = max(data$Consistency) +2,    
    tip_length = 0.05,
    textsize = 6
  )

dev.off()


# Mann-Whitney U Test (Wilcoxon rank-sum test)
test <- wilcox.test(Before, After, alternative = "two.sided", exact = FALSE)

print(test)

p + annotate("text", 
             x = 1.5, 
             y = max(data$Consistency) + 2, 
             label = "****",     
             color = "black", 
             size = 8)

# Add p-value to the plot
p + annotate("text", x = 1.5, y = max(data$Consistency) + 2, 
             label = paste0("P-value: ", formatC(test$p.value, format = "e", digits = 2)),
             color = "black", size = 8)



#figure 4a
data <- read.csv ("/Users/kailihu/Library/CloudStorage/OneDrive-UAB-TheUniversityofAlabamaatBirmingham/VDJ_project/covid_IGpct.csv", row.names = 1)
data1 <- read.csv ("/Users/kailihu/Library/CloudStorage/OneDrive-UAB-TheUniversityofAlabamaatBirmingham/VDJ_project/covid_ighv.csv", row.names = 1)

data1 <- covid_ighv

data1$pct <- as.numeric(as.character(data1$pct))
data1$IGHV <- fct_reorder(data1$IGHV, data1$pct, .desc = TRUE)
data1 <- data1 %>%
  mutate(day = gsub("d", "D", day))

data1$day <- factor(data1$day, levels = c("Day1", "Day4", "Day8", "Day13"))

#ribbon plot with customized colors
pdf(file = "covid_ighv_ribbon1.pdf", width = 18, height = 10)           
ggplot(data1, aes(x = day, y = pct, fill = IGHV, group = IGHV)) +
  geom_area(stat = "smooth", method = "loess", span = 0.5) +
  #             geom_smooth(aes(color = IGHV), method = "loess", span = 0.5, se = FALSE, size = 1.2)+
  scale_y_continuous()+  #(labels = scales::percent) +
  scale_x_discrete(expand = c(0, 0)) +
  theme_minimal(base_size = 18) +
  labs(
    title = "IGHV Gene Usage Dynamics Over Time",
    x = "Timepoint",
    y = "Proportion of Repertoire",
    fill = "IGHV Gene"
  ) +
  theme(
    #      text = element_text(family = "Times New Roman"),
    axis.text.x = element_text(size = 24, color = 'black'),
    axis.text.y = element_text(size = 24, color = 'black'),
    axis.title.x = element_text(size = 24, color = 'black'),
    axis.title.y = element_text(size = 0, color = 'black'),
    legend.title = element_text(size = 0, color = 'black'),
    legend.text = element_text(size = 16, color = 'black'),
    plot.title = element_text(size = 24, color = 'black', hjust = 0.5),
    panel.grid = element_blank(),
    panel.border = element_rect(color = "black", fill = NA, size = 1.5)
  ) +
  scale_fill_manual(values = c(
    "IGHV1-2_02" = "#1f77b4",
    "IGHV3-30-5_01" = "#00BFC4",
    "IGHV4-39_01" = "#9467bd",
    "IGHV3-23D_01" = "#ff7f0e",
    "IGHV1-18_01" = "#d62728",
    "IGHV3-7_01" = "#ff9896",
    "IGHV3-33_01" = "#8F979A",
    "IGHV3-21_01" = "#e377c2",
    "IGHV3-48_03" = "#8c564b",
    "IGHV3-72_01" = "#FFBE7A",
    "IGHV3-74_03" = "#C497B2",
    "IGHV4-59_01" = "#9FBDD5",
    "IGHV1-3_01" = "#A3B3C9",
    "IGHV1-58_02" = "#B8C0A8",
    "IGHV3-11_05" = "#E8DFF4",
    "IGHV3-30-3_01" = "#E88C1F",
    "IGHV3-74_01" = "#EDBACD",
    "IGHV3-9_01" = "#EFDFBB",
    "IGHV4-30-4_01" = "#C497B2"
    #    "Other" = "grey80"
  ))
dev.off()



#figure 4b
df1 <- df[order(date),]
df1$pct <- as.numeric(df1$pct)
df1$date <- factor(df1$date, levels = c('Day1','Day4','Day8','Day13'))

pdf(file = "covid_vdj_final.pdf", width = 8, height = 7)
ggplot(df1, aes(x = date, y = pct, fill = group)) +
  geom_bar(stat = "identity", position = "dodge", color = "black") + 
  ylim(0, 25) +
  labs(#title = "IGHVDJ Enrichment by Day during COVID-19 Recovery",
    x = "Day",
    y = "Proportion") +
  theme(text = element_text(family = "Times New Roman"),
        panel.grid.major = element_blank(), 
        panel.grid.minor = element_blank(),
        panel.background = element_blank(), 
        axis.line = element_line(colour = "black", size = 1),
        axis.title = element_text(size = 20),
        axis.text = element_text(size = 20, color = "black"),
        legend.text = element_text(size = 15, color = "black"),
        legend.title = element_text(size = 20, color = "black"),
        axis.text.x = element_text(angle = 0, size = 20, color = "black"),
        plot.title = element_text(hjust = 0.4, color = "black", size = 20)) +
  scale_fill_manual(values = c("#367EB8", "#793718", 
                               "#FF7E00", "#F680BF", "#E41A1C", 
                               "#974DA3", 'lightblue', "#DAA51F", "yellow")) +
  xlab("Day") +
  ylab("Proportion")
dev.off()



library(fmsb)

data <- read.csv ("/Users/kailihu/Library/CloudStorage/OneDrive-UAB-TheUniversityofAlabamaatBirmingham/VDJ_project/covid_IGpct.csv", row.names = 1)
rownames(data) <- c("IgG1", "IgG2", "IgG3/IgG4")
data_radar <- rbind(Max = c(100, 100, 100, 100), Min = c(0, 0, 0, 0), data)
print(data_radar)

par(family = "Times New Roman")
radarchart(data_radar, axistype = 1,
           # Colors for each group
           pcol = c("#8785B2FF","#D9565CFF","#B0CBE7FF"),
           pfcol = c(scales::alpha("#D9565CFF", 0.4), scales::alpha("black", 0.4), 
                     scales::alpha("#B0CBE7FF", 0.4)),
           plwd = 2, plty = 1,
           #       title = "Radar Chart of Immunoglobulin Class Switch Over Days",
           cex.main = 2,
           cex.axis = 2,
           vlcex = 2,
           axislabcol = "black")

legend("bottomright",inset = c(0.1, 0.15),legend = rownames(data), 
       col = c("#8785B2FF","#D9565CFF","#B0CBE7FF"), lty = 1, lwd = 3)
dev.off()


#supplementary figure 4

data <- read.csv ("/Users/kailihu/Library/CloudStorage/OneDrive-UAB-TheUniversityofAlabamaatBirmingham/VDJ_project/Flairr_IGHV_across_IGHG.csv", row.names = 1)

f <- as.data.frame(Flairr_IGHV_across_IGHG)
selected_colsG1 <- c("G1_IGHV1","G1_IGHV2","G1_IGHV3","G1_IGHV4","G1_IGHV5","G1_IGHV6","G1_IGHV7")
selected_colsG2 <- c("G2_IGHV1","G2_IGHV2","G2_IGHV3","G2_IGHV4","G2_IGHV5","G2_IGHV6","G2_IGHV7")
selected_colsG3 <- c("G3_IGHV1","G3_IGHV2","G3_IGHV3","G3_IGHV4","G3_IGHV5","G3_IGHV6","G3_IGHV7")
selected_colsG4 <- c("G4_IGHV1","G4_IGHV2","G4_IGHV3","G4_IGHV4","G4_IGHV5","G4_IGHV6","G4_IGHV7")

df_long <- reshape2::melt(df, id.vars = NULL) 
df_f <- subset(df_long, variable %in% selected_colsG4)
df_f$variable <- factor(df_f$variable, levels = selected_colsG4)
df_f <- na.omit(df_f)

plot1 <- df_f %>%
  ggplot(aes(x = variable, y = value)) +
  geom_boxplot(fill = "darkgreen") +
  scale_y_continuous(labels = scales::percent) +
  scale_x_discrete(labels = function(x) gsub("^G1_", "", x)) +
  theme_ipsum() +
  theme(
    legend.position = "none",
    axis.title.y = element_text(color = "black", size = 20, hjust = 0.5),
    plot.title = element_text(color = "black", size = 20, hjust = 0.5),
    axis.text.x = element_text(color = "black", size = 0, angle = 90, vjust = 0.5, hjust = 1),
    axis.text.y = element_text(color = "black",size = 20),
    panel.grid.major = element_blank(),
    panel.grid.minor = element_blank(),
    panel.border = element_rect(color = "black", fill = NA, size = 1)
  ) +
  ggtitle("IGHV subgroups distribution in IGHG1") +
  xlab("") +
  ylab("Percentage")

plot2 <- df_f %>%
  ggplot(aes(x = variable, y = value)) +
  geom_boxplot(fill = "darkgreen") +
  scale_y_continuous(labels = scales::percent) +
  scale_x_discrete(labels = function(x) gsub("^G2_", "", x)) +
  theme_ipsum() +
  theme(
    legend.position = "none",
    axis.title.y = element_text(color = "black", size = 20, hjust = 0.5),
    plot.title = element_text(color = "black", size = 20, hjust = 0.5),
    axis.text.x = element_text(color = "black", size = 0, angle = 90, vjust = 0.5, hjust = 1),
    axis.text.y = element_text(color = "black",size = 20),
    panel.grid.major = element_blank(),
    panel.grid.minor = element_blank(),
    panel.border = element_rect(color = "black", fill = NA, size = 1)
  ) +
  ggtitle("IGHV subgroups distribution in IGHG2") +
  xlab("") +
  ylab("Percentage")

plot3 <- df_f %>%
  ggplot(aes(x = variable, y = value)) +
  geom_boxplot(fill = "darkgreen") +
  scale_y_continuous(labels = scales::percent) +
  scale_x_discrete(labels = function(x) gsub("^G3_", "", x)) +
  theme_ipsum() +
  theme(
    legend.position = "none",
    axis.title.y = element_text(color = "black", size = 20, hjust = 0.5),
    plot.title = element_text(color = "black", size = 20, hjust = 0.5),
    axis.text.x = element_text(color = "black", size = 0, angle = 90, vjust = 0.5, hjust = 1),
    axis.text.y = element_text(color = "black",size = 20),
    panel.grid.major = element_blank(),
    panel.grid.minor = element_blank(),
    panel.border = element_rect(color = "black", fill = NA, size = 1)
  ) +
  ggtitle("IGHV subgroups distribution in IGHG3") +
  xlab("") +
  ylab("Percentage")

plot4 <- df_f %>%
  ggplot(aes(x = variable, y = value)) +
  geom_boxplot(fill = "darkgreen") +
  scale_y_continuous(labels = scales::percent) +
  scale_x_discrete(labels = function(x) gsub("^G4_", "", x)) +
  theme_ipsum() +
  theme(
    legend.position = "none",
    axis.title.y = element_text(color = "black", size = 20, hjust = 0.5),
    plot.title = element_text(color = "black", size = 20, hjust = 0.5),
    axis.text.x = element_text(color = "black", size = 16, angle = 0, vjust = 0.5, hjust = 0.5),
    axis.text.y = element_text(color = "black",size = 20),
    panel.grid.major = element_blank(),
    panel.grid.minor = element_blank(),
    panel.border = element_rect(color = "black", fill = NA, size = 1)
  ) +
  ggtitle("IGHV subgroups distribution in IGHG4") +
  xlab("") +
  ylab("Percentage")

combined_plot <- (plot1 / plot2 / plot3 / plot4) +
  plot_layout(heights = c(5, 5, 5, 5), widths = c(5, 5, 5, 5), guides = "collect")

combined_plot



#supplementary figure 5
mydata <- read.csv ("/Users/kailihu/Library/CloudStorage/OneDrive-UAB-TheUniversityofAlabamaatBirmingham/VDJ_project/flairr_1013.csv", row.names = 1)
mydata$pct1013 <- round(mydata$count1013/197176*100)
plotdata2 <- mydata1[order(mydata$pct1013, decreasing = TRUE),]
pdf(file = "flairr_1013.pdf", width = 12, height = 8)
ggplot(plotdata2[1:30,], aes(x = reorder(flairr1013,-pct1013), y = pct1013, fill = "My Custom Label")) + 
  geom_bar(stat = "identity", position = "dodge", color = "black", fill="darkgreen",width = 0.7) +
  xlab("IGHV") +
  ylab("Percentage")+
  # scale_fill_gradient(low = "blue", high = "red")+
  theme(text = element_text(family = "Arial"),
        panel.grid.major = element_blank(), 
        panel.grid.minor = element_blank(),
        panel.background = element_blank(), 
        axis.line = element_line(colour = "black", size = 1),
        axis.title = element_text(size = 15),
        axis.text = element_text(size = 15, color = "black"),
        legend.text = element_text(size = 15, color = "black"),
        legend.title = element_text(size = 15, color = "black"),
        axis.text.x = element_text(size = 10,color ='black',angle = 45, hjust = 1),
        plot.title = element_text(hjust = 0.4, color = "black", size = 18)
  )+
  ggtitle("Top 20 IGHV gene enrichment in flairr1013 sample by Percentage")

dev.off()


