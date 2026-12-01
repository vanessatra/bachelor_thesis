# Example Analysis with Decoy Dataset 

library(bgms)
library(easybgm)

data <- readRDS("./decoy_data_1.RDS")


fit2_e <- easybgm::easybgm(
  data = data,
  type = "ordinal",
  package = "bgms",
  edge_prior = sbm_prior(
    alpha = 8, beta = 1,
    alpha_between = 1, beta_between = 8,
    dirichlet_alpha = 1,
    lambda = 2
  ),
  iter = 25000,  # per chain  (4 chains by default)
  warmup = 5000,
  seed = 1,
  update_method = "adaptive-metropolis",
) 
# Edge overview, cluster allocations, and clustering Bayes factor
summary(fit2_e)
#
par(mfrow = c(1,2))
plot_edgeevidence(fit2_e, split = T)

# 
plot_network(fit2_e, exc_prob = 0.9, legend = F)


# Bayes factor for B = 2 versus B = 3 clusters
clusterBayesfactor(fit2_e, type = "point", b1 = 2, b2 = 3)
# Posterior co-clustering matrix
fit2_e$sbm$posterior_mean_coclustering_matrix


library(pheatmap)
pheatmap(fit2_e$sbm$posterior_mean_coclustering_matrix, 
         cluster_rows = FALSE, 
         cluster_cols = FALSE,
         color = colorRampPalette(c("#B8860B", "#009E73"))(100))

# Extra analyses for the students who wish to explore the difference between the 
# number of clusters and the number of components 
source("./T_functions.R")

# gives you the prior and posterior probabilities (and BF in favor of clustering) of the number of clusters + the number of components (K or B old)
occupied_cluster_summary(fit2_e)  

# Bayes factors for the number for specific number of clusters 
res2_e <- occupied_cluster_summary(fit2_e) 

bf_num_clusters(res2_e, 2, 3)  
