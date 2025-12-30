# ------------------------------------------------------------
# Figure: Tissue-Specific Insulin Signaling Pathways in T2D
# Journal: Endocrine, Metabolic & Immune Disorders – Drug Targets
# Purpose: Address reviewer request for pathway context + tissue specificity
# ------------------------------------------------------------

# -------------------------------
# Load required libraries
# -------------------------------
library(DiagrammeR)
library(DiagrammeRsvg)
library(rsvg)

# -------------------------------
# Create the graph object (ONLY ONCE)
# -------------------------------
graph <- grViz("
               digraph T2D_Signaling {
                 graph [
    layout = dot,
    rankdir = LR,
  ] 

  node [
                   layout = dot,
                   rankdir = LR,
                   bgcolor = white,
                   fontname = Helvetica
                 ]
                 
                 node [
                   shape = box,
                   style = 'rounded,filled',
                   fontname = Helvetica,
                   fontsize = 12,
                   color = black
                 ]
                 
                 edge [
                   color = gray30,
                   penwidth = 1.2
                 ]
                 
                 Insulin [
                   label = 'Insulin',
                   fillcolor = '#E6E6FA',
                   fontsize = 13,
                   penwidth = 1.5
                 ]
                 
                 subgraph cluster_muscle {
                   label = 'Skeletal Muscle'
                   color = '#1f77b4'
                   penwidth = 2
                   
                   IR_M   [label='Insulin Receptor', fillcolor='#D6ECFA']
                   IRS1_M [label='IRS-1', fillcolor='#D6ECFA']
                   PI3K_M [label='PI3K', fillcolor='#D6ECFA']
                   AKT_M  [label='AKT', fillcolor='#D6ECFA']
                   GLUT4  [label='GLUT4 Translocation', fillcolor='#AED6F1']
                 }
                 
                 subgraph cluster_liver {
                   label = 'Liver'
                   color = '#E69F00'
                   penwidth = 2
                   
                   IR_L [label='Insulin Receptor', fillcolor='#FFF2CC']
                   IRS2_L [label='IRS-2', fillcolor='#FFF2CC']
                   AKT_L [label='AKT', fillcolor='#FFF2CC']
                   GNG [label='↓ Gluconeogenesis', fillcolor='#FFE599']
                   LIP [label='↑ Lipogenesis', fillcolor='#FFE599']
                 }
                 
                 subgraph cluster_adipose {
                   label = 'Adipose Tissue'
                   color = '#CC79A7'
                   penwidth = 2
                   
                   IR_A [label='Insulin Receptor', fillcolor='#FADADD']
                   AKT_A [label='AKT', fillcolor='#FADADD']
                   ADIP [label='Adiponectin Signaling', fillcolor='#F4B6C2']
                   LIPO [label='↓ Lipolysis', fillcolor='#F4B6C2']
                 }
                 
                 subgraph cluster_beta {
                   label = 'Pancreatic β-Cell'
                   color = '#009E73'
                   penwidth = 2
                   
                   AMPK [label='AMPK', fillcolor='#D5F5E3']
                   mTOR [label='mTORC1', fillcolor='#FADBD8']
                   ERS  [label='ER Stress', fillcolor='#F5B7B1']
                   INS_SEC [label='Insulin Secretion', fillcolor='#D5F5E3']
                 }
                 
                 Insulin -> IR_M -> IRS1_M -> PI3K_M -> AKT_M -> GLUT4
                 Insulin -> IR_L -> IRS2_L -> AKT_L -> GNG
                 AKT_L -> LIP
                 Insulin -> IR_A -> AKT_A -> ADIP
                 AKT_A -> LIPO
                 
                 AMPK -> INS_SEC
                 mTOR -> ERS
                 ERS -> INS_SEC [label='Impaired', color=red, fontcolor=red, penwidth=2]
               }
               ")
# Export SVG (vector, infinite resolution)
svg <- export_svg(graph)
writeLines(svg, "Figure_T2D_Signaling.svg")

graph


