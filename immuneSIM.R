install.packages("immuneSIM")
remotes::install_github("GreiffLab/immuneSIM")
library(immuneSIM)
library(Biostrings)

number_of_sequences <- 5000

hs_igh_sim_copy <- immuneSIM(number_of_seqs = number_of_sequences,
                        vdj_list = list_germline_genes_allele_01,
                        species = "hs",
                        receptor = "ig",
                        chain = "h",
                        insertions_and_deletion_lengths = insertions_and_deletion_lengths_df,
                        user_defined_alpha = 2,
                        name_repertoire = "hs_igh_sim",
                        length_distribution_rand = length_dist_simulation,
                        random = FALSE,
                     #   shm.mode = 'none',
                    #    shm.prob = 10/350,
                        vdj_noise = 0,
                        vdj_dropout = c(V=0,D=0,J=0),
                        ins_del_dropout = "",
                        equal_cc = FALSE,
                        freq_update_time = round(0.5*number_of_sequences),
                        max_cdr3_length = 100,
                        min_cdr3_length = 6,
                        verbose = TRUE,
                        airr_compliant = TRUE)

save(hs_igh_sim,file="hs_igh_sim")    



hs_igh_sim$sequence
seqs <- DNAStringSet(hs_igh_sim$sequence)
names(seqs) <- paste0("seq", seq_along(seqs))
writeXStringSet(seqs, "hs_igh_sim.fa")

colnames(hs_igh_sim)
head(hs_igh_sim)

ground_truth <- hs_igh_sim[, c(
  "sequence",
  "junction",
  "junction_aa",
  "v_call",
  "d_call",
  "j_call",
  "shm_events",
  "freqs",
  "counts" 
)]

save(ground_truth,file="hs_igh_sim_ground_truth") 


number_of_sequences <- 2000
hs_igl_sim <- immuneSIM(number_of_seqs = number_of_sequences,
                        vdj_list = list_germline_genes_allele_01,
                        species = "hs",
                        receptor = "ig",
                        chain = "l",
                        insertions_and_deletion_lengths = insertions_and_deletion_lengths_df,
                        user_defined_alpha = 2,
                        name_repertoire = "hs_igh_sim",
                        length_distribution_rand = length_dist_simulation,
                        random = FALSE,
                        shm.mode = 'none',
                        shm.prob = 5/350,
                        vdj_noise = 0,
                        vdj_dropout = c(V=0,D=0,J=0),
                        ins_del_dropout = "",
                        equal_cc = FALSE,
                        freq_update_time = round(0.5*number_of_sequences),
                        max_cdr3_length = 100,
                        min_cdr3_length = 6,
                        verbose = TRUE,
                        airr_compliant = TRUE)

save(hs_igl_sim,file="hs_igl_sim")    

#library(Biostrings)

hs_igl_sim$sequence
seqs <- DNAStringSet(hs_igl_sim$sequence)
names(seqs) <- paste0("seq", seq_along(seqs))
writeXStringSet(seqs, "hs_igl_sim.fa")

colnames(hs_igl_sim)
head(hs_igl_sim)

ground_truth <- hs_igl_sim[, c(
  "sequence",
  "junction",
  "junction_aa",
  "v_call",
  "d_call",
  "j_call",
  "shm_events",
  "freqs",
  "counts" 
)]

save(ground_truth,file="hs_igl_sim_ground_truth") 


number_of_sequences <- 2000
hs_igk_sim <- immuneSIM(number_of_seqs = number_of_sequences,
                        vdj_list = list_germline_genes_allele_01,
                        species = "hs",
                        receptor = "ig",
                        chain = "k",
                        insertions_and_deletion_lengths = insertions_and_deletion_lengths_df,
                        user_defined_alpha = 2,
                        name_repertoire = "hs_igk_sim",
                        length_distribution_rand = length_dist_simulation,
                        random = FALSE,
                        shm.mode = 'none',
                        shm.prob = 5/350,
                        vdj_noise = 0,
                        vdj_dropout = c(V=0,D=0,J=0),
                        ins_del_dropout = "",
                        equal_cc = FALSE,
                        freq_update_time = round(0.5*number_of_sequences),
                        max_cdr3_length = 100,
                        min_cdr3_length = 6,
                        verbose = TRUE,
                        airr_compliant = TRUE)

save(hs_igk_sim,file="hs_igk_sim")    

#library(Biostrings)

hs_igk_sim$sequence
seqs <- DNAStringSet(hs_igk_sim$sequence)
names(seqs) <- paste0("seq", seq_along(seqs))
writeXStringSet(seqs, "hs_igk_sim.fa")

colnames(hs_igk_sim)
head(hs_igk_sim)

ground_truth <- hs_igl_sim[, c(
  "sequence",
  "junction",
  "junction_aa",
  "v_call",
  "d_call",
  "j_call",
  "shm_events",
  "freqs",
  "counts" 
)]

save(ground_truth,file="hs_igl_sim_ground_truth") 

number_of_sequences <- 5000
hs_trb_sim <- immuneSIM(number_of_seqs = number_of_sequences,
                        vdj_list = list_germline_genes_allele_01,
                        species = "hs",
                        receptor = "tr",
                        chain = "b",
                        insertions_and_deletion_lengths = insertions_and_deletion_lengths_df,
                        user_defined_alpha = 2,
                        name_repertoire = "hs_tra_sim",
                        length_distribution_rand = length_dist_simulation,
                        random = FALSE,
                        vdj_noise = 0,
                        vdj_dropout = c(V=0,D=0,J=0),
                        ins_del_dropout = "",
                        equal_cc = FALSE,
                        freq_update_time = round(0.5*number_of_sequences),
                        max_cdr3_length = 100,
                        min_cdr3_length = 6,
                        verbose = TRUE,
                        airr_compliant = TRUE)

save(hs_trb_sim,file="hs_trb_sim")    

#library(Biostrings)

hs_trb_sim$sequence
seqs <- DNAStringSet(hs_trb_sim$sequence)
names(seqs) <- paste0("seq", seq_along(seqs))
writeXStringSet(seqs, "hs_trb_sim.fa")

colnames(hs_trb_sim)
head(hs_trb_sim)

ground_truth <- hs_trb_sim[, c(
  "sequence",
  "junction",
  "junction_aa",
  "v_call",
  "d_call",
  "j_call",
  "shm_events",
  "freqs",
  "counts" 
)]


load("hs_tra_sim")

write.table(
  ground_truth,
  file = "hs_trb_sim_ground_truth",
  sep = "\t",
  quote = FALSE,
  row.names = FALSE
)


number_of_sequences <- 2000
hs_tra_sim <- immuneSIM(number_of_seqs = number_of_sequences,
                        vdj_list = list_germline_genes_allele_01,
                        species = "hs",
                        receptor = "tr",
                        chain = "a",
                        insertions_and_deletion_lengths = insertions_and_deletion_lengths_df,
                        user_defined_alpha = 2,
                        name_repertoire = "hs_tra_sim",
                        length_distribution_rand = length_dist_simulation,
                        random = FALSE,
                        vdj_noise = 0,
                        vdj_dropout = c(V=0,D=0,J=0),
                        ins_del_dropout = "",
                        equal_cc = FALSE,
                        freq_update_time = round(0.5*number_of_sequences),
                        max_cdr3_length = 100,
                        min_cdr3_length = 6,
                        verbose = TRUE,
                        airr_compliant = TRUE)

save(hs_tra_sim,file="hs_tra_sim")    


hs_tra_sim$sequence
seqs <- DNAStringSet(hs_tra_sim$sequence)
names(seqs) <- paste0("seq", seq_along(seqs))
writeXStringSet(seqs, "hs_tra_sim.fa")

colnames(hs_tra_sim)
head(hs_tra_sim)

ground_truth <- hs_tra_sim[, c(
  "sequence",
  "junction",
  "junction_aa",
  "v_call",
  "d_call",
  "j_call",
  "shm_events",
  "freqs",
  "counts" 
)]


load("hs_tra_sim")

write.table(
  ground_truth,
  file = "hs_tra_sim_ground_truth",
  sep = "\t",
  quote = FALSE,
  row.names = FALSE
)


