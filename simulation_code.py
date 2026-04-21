import random
from Bio import SeqIO

fasta_file = "/data/user/klhu0502/work/longscript/simulation/IMGT_reference.fa"  # Path to your FASTA file
num_ighv = 30  # Number of IGHV sequences to select
num_ighd = 15  # Number of IGHD sequences to select
num_ighj = 10  # Number of IGHJ sequences to select
num_ighc = 10
num_igkv = 30
num_igkj = 9
num_igkc = 1
num_iglv = 30
num_iglj = 10
num_iglc = 5 
num_trav = 50
num_traj = 3
num_trac = 1
num_trbv = 30
num_trbd = 3
num_trbj = 16
num_trbc = 2

num_igh_combined_sequences = 200  # Number of combined sequences to generate
num_igl_combined_sequences = 100
num_igk_combined_sequences = 100
num_tra_combined_sequences = 100
num_trb_combined_sequences = 100


ighv_entries = []
ighd_entries = []
ighj_entries = []
ighc_entries = []
igkv_entries = []
igkj_entries = []
igkc_entries = []
iglv_entries = []
iglj_entries = []
iglc_entries = []
trav_entries = []
traj_entries = []
trac_entries = []
trbv_entries = []
trbd_entries = []
trbj_entries = []
trbc_entries = []


mutation_rate = random.uniform(0.0001, 0.0003)

def mutate_sequence(sequence, mutation_rate):
    mutated_sequence = ""
    for base in sequence:
        if random.uniform(0, 1) <= mutation_rate:
            mutated_base = random.choice(["A", "T", "G", "C"])  # Randomly select a new base
            mutated_sequence += mutated_base
        else:
            mutated_sequence += str(base)
    return mutated_sequence

# Read the FASTA file and filter the entries by gene type
with open(fasta_file, "r") as file:
    for record in SeqIO.parse(file, "fasta"):
        gene_name = record.id
        sequence = str(record.seq)
        if gene_name.startswith("IGHV"):
            ighv_entries.append((gene_name, sequence))
        elif gene_name.startswith("IGHD"):
            ighd_entries.append((gene_name, sequence))
        elif gene_name.startswith("IGHJ"):
            ighj_entries.append((gene_name, sequence))
        elif gene_name.startswith("IGHA") or gene_name.startswith("IGHM") or gene_name.startswith("IGHG") or gene_name.startswith("IGHD chr14"):
            ighc_entries.append((gene_name, sequence))
        elif gene_name.startswith("IGKV"):
            igkv_entries.append((gene_name, sequence))
        elif gene_name.startswith("IGKJ"):
            igkj_entries.append((gene_name, sequence))
        elif gene_name.startswith("IGKC"):
            igkc_entries.append((gene_name, sequence))
        elif gene_name.startswith("IGLV"):
            iglv_entries.append((gene_name, sequence))
        elif gene_name.startswith("IGLJ"):
            iglj_entries.append((gene_name, sequence))
        elif gene_name.startswith("IGLC"):
            iglc_entries.append((gene_name, sequence))
        elif gene_name.startswith("TRAV"):
            trav_entries.append((gene_name, sequence))
        elif gene_name.startswith("TRAJ"):
            traj_entries.append((gene_name, sequence))
        elif gene_name.startswith("TRAC"):
            trac_entries.append((gene_name, sequence))
        elif gene_name.startswith("TRBV"):
            trbv_entries.append((gene_name, sequence))
        elif gene_name.startswith("TRBD"):
            trbd_entries.append((gene_name, sequence))
        elif gene_name.startswith("TRBJ"):
            trbj_entries.append((gene_name, sequence))
        elif gene_name.startswith("TRBC"):
            trbc_entries.append((gene_name, sequence))

combined_ighs = []  # Use a list to store combined sequences
combined_igks = []
combined_igls = []
combined_tras = []
combined_trbs = []
# Randomly select the desired number of sequences for each gene type
selected_ighv = random.sample(ighv_entries, num_ighv)
selected_ighd = random.sample(ighd_entries, num_ighd)
selected_ighj = random.sample(ighj_entries, num_ighj)
selected_ighc = random.sample(ighc_entries, num_ighc)
selected_igkv = random.sample(igkv_entries, num_igkv)
selected_igkj = random.sample(igkj_entries, num_igkj)
selected_igkc = random.sample(igkc_entries, num_igkc)
selected_iglv = random.sample(iglv_entries, num_iglv)
selected_iglj = random.sample(iglj_entries, num_iglj)
selected_iglc = random.sample(iglc_entries, num_iglc)
selected_trav = random.sample(trav_entries, num_trav)
selected_traj = random.sample(traj_entries, num_traj)
selected_trac = random.sample(trac_entries, num_trac)
selected_trbv = random.sample(trbv_entries, num_trbv)
selected_trbd = random.sample(trbd_entries, num_trbd)
selected_trbj = random.sample(trbj_entries, num_trbj)
selected_trbc = random.sample(trbc_entries, num_trbc)


while len(combined_ighs) < num_igh_combined_sequences:
    random_ighv = random.choice(selected_ighv)
    random_ighd = random.choice(selected_ighd)
    random_ighj = random.choice(selected_ighj)
    random_ighc = random.choice(selected_ighc)

    ighv_name = random_ighv[0]
    sequence_ighv = random_ighv[1]
    sequence_ighv_withmuta = mutate_sequence(sequence_ighv, mutation_rate)
    ighd_name = random_ighd[0]
    sequence_ighd = random_ighd[1]
    ighj_name = random_ighj[0]
    sequence_ighj = random_ighj[1]
    ighc_name = random_ighc[0]
    sequence_ighc = random_ighc[1]

    combined_igh_name = "{}_{}_{}_{}".format(ighv_name, ighd_name, ighj_name, ighc_name)
    combined_igh = "{}{}{}{}".format(sequence_ighv_withmuta,sequence_ighd,sequence_ighj, sequence_ighc)

    if combined_igh not in [seq_info[1] for seq_info in combined_ighs]:
        combined_ighs.append((combined_igh_name, combined_igh))
        if len(combined_ighs) == num_igh_combined_sequences:
            break

while len(combined_igks) < num_igk_combined_sequences:
    random_igkv = random.choice(selected_igkv)
    random_igkj = random.choice(selected_igkj)
    random_igkc = random.choice(selected_igkc)

    igkv_name = random_igkv[0]
    sequence_igkv = random_igkv[1]
    sequence_igkv_withmuta = mutate_sequence(sequence_igkv, mutation_rate)
    igkj_name = random_igkj[0]
    sequence_igkj = random_igkj[1]
    igkc_name = random_igkc[0]
    sequence_igkc = random_igkc[1]

    combined_igk_name = "{}_{}_{}".format(igkv_name, igkj_name, igkc_name)
    combined_igk = "{}{}{}".format(sequence_igkv_withmuta,sequence_igkj, sequence_igkc)

    if combined_igk not in [seq_info[1] for seq_info in combined_igks]:
        combined_igks.append((combined_igk_name, combined_igk))
        if len(combined_igks) == num_igk_combined_sequences:
            break

while len(combined_igls) < num_igl_combined_sequences:
    random_iglv = random.choice(selected_iglv)
    random_iglj = random.choice(selected_iglj)
    random_iglc = random.choice(selected_iglc)

    iglv_name = random_iglv[0]
    sequence_iglv = random_iglv[1]
    sequence_iglv_withmuta = mutate_sequence(sequence_iglv, mutation_rate)
    iglj_name = random_iglj[0]
    sequence_iglj = random_iglj[1]
    iglc_name = random_iglc[0]
    sequence_iglc = random_iglc[1]

    combined_igl_name = "{}_{}_{}".format(iglv_name, iglj_name, iglc_name)
    combined_igl = "{}{}{}".format(sequence_iglv_withmuta,sequence_iglj, sequence_iglc)

    if combined_igl not in [seq_info[1] for seq_info in combined_igls]:
        combined_igls.append((combined_igl_name, combined_igl))
        if len(combined_igls) == num_igl_combined_sequences:
            break

while len(combined_tras) < num_tra_combined_sequences:
    random_trav = random.choice(selected_trav)
    random_traj = random.choice(selected_traj)
    random_trac = random.choice(selected_trac)

    trav_name = random_trav[0]
    sequence_trav = random_trav[1]
    sequence_trav_withmuta = mutate_sequence(sequence_trav, mutation_rate)
    traj_name = random_traj[0]
    sequence_traj = random_traj[1]
    trac_name = random_trac[0]
    sequence_trac = random_trac[1]

    combined_tra_name = "{}_{}_{}".format(trav_name, traj_name, trac_name)
    combined_tra = "{}{}{}".format(sequence_trav_withmuta,sequence_traj, sequence_trac)

    if combined_tra not in [seq_info[1] for seq_info in combined_tras]:
        combined_tras.append((combined_tra_name, combined_tra))
        if len(combined_tras) == num_tra_combined_sequences:
            break

while len(combined_trbs) < num_trb_combined_sequences:
    random_trbv = random.choice(selected_trbv)
    random_trbd = random.choice(selected_trbd)
    random_trbj = random.choice(selected_trbj)
    random_trbc = random.choice(selected_trbc)

    trbv_name = random_trbv[0]
    sequence_trbv = random_trbv[1]
    sequence_trbv_withmuta = mutate_sequence(sequence_trbv, mutation_rate)
    trbd_name = random_trbd[0]
    sequence_trbd = random_trbd[1]
    trbj_name = random_trbj[0]
    sequence_trbj = random_trbj[1]
    trbc_name = random_trbc[0]
    sequence_trbc = random_trbc[1]

    combined_trb_name = "{}_{}_{}_{}".format(trbv_name, trbd_name, trbj_name, trbc_name)
    combined_trb = "{}{}{}{}".format(sequence_trbv_withmuta,sequence_trbd,sequence_trbj, sequence_trbc)

    if combined_trb not in [seq_info[1] for seq_info in combined_trbs]:
        combined_trbs.append((combined_trb_name, combined_trb))
        if len(combined_trbs) == num_trb_combined_sequences:
            break

    # Combine the sequences
 #   combined_gene_name = ighv_name + "_" + ighd_name + "_" + ighj_name
 #   combined_sequence = sequence_ighv + sequence_ighd + sequence_ighj

g1 = open('vdjc_high.fa','w')
g2 = open('vdjc_medium.fa','w')
g3 = open('vdjc_low.fa','w')
random.seed() 

for i, (gene_name, sequence) in enumerate(combined_ighs):
        randi = random.randint(1, 3)
        if randi == 1:
            g1.write(">" + gene_name + "\n" + sequence + "\n")
        elif randi == 2:
            g2.write(">" + gene_name + "\n" + sequence + "\n")
        elif randi ==3:
            g3.write(">" + gene_name + "\n" + sequence + "\n")


for i, (gene_name, sequence) in enumerate(combined_igks):
        randi = random.randint(1, 3)
        if randi == 1:
            g1.write(">" + gene_name + "\n" + sequence + "\n")
        elif randi == 2:
            g2.write(">" + gene_name + "\n" + sequence + "\n")
        elif randi ==3:
            g3.write(">" + gene_name + "\n" + sequence + "\n")


for i, (gene_name, sequence) in enumerate(combined_igls):
        randi = random.randint(1, 3)
        if randi == 1:
            g1.write(">" + gene_name + "\n" + sequence + "\n")
        elif randi == 2:
            g2.write(">" + gene_name + "\n" + sequence + "\n")
        elif randi ==3:
            g3.write(">" + gene_name + "\n" + sequence + "\n")


for i, (gene_name, sequence) in enumerate(combined_tras):
        randi = random.randint(1, 3)
        if randi == 1:
            g1.write(">" + gene_name + "\n" + sequence + "\n")
        elif randi == 2:
            g2.write(">" + gene_name + "\n" + sequence + "\n")
        elif randi ==3:
            g3.write(">" + gene_name + "\n" + sequence + "\n")


for i, (gene_name, sequence) in enumerate(combined_trbs):
        randi = random.randint(1, 3)
        if randi == 1:
            g1.write(">" + gene_name + "\n" + sequence + "\n")
        elif randi == 2:
            g2.write(">" + gene_name + "\n" + sequence + "\n")
        elif randi ==3:
            g3.write(">" + gene_name + "\n" + sequence + "\n")



g1.close()
g2.close()
g3.close()


def write_single_line_fasta(records, output_file):
    with open(output_file, "w") as out:
        for record in records:
            out.write(f">{record.description}\n{str(record.seq)}\n")

def reverse_half_and_write(input_file, output_file):
    records = list(SeqIO.parse(input_file, "fasta"))
    num_sequences_to_reverse = int(len(records) * 0.5)
    sequences_to_reverse = random.sample(records, num_sequences_to_reverse)

    for record in sequences_to_reverse:
        record.seq = record.seq.reverse_complement()
        record.description += " reverse"

    write_single_line_fasta(records, output_file)


reverse_half_and_write("vdjc_low.fa", "vdjc_low.addrev.fa")
reverse_half_and_write("vdjc_medium.fa", "vdjc_medium.addrev.fa")
reverse_half_and_write("vdjc_high.fa", "vdjc_high.addrev.fa")



