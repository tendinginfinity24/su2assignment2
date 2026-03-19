Objective: validate INC_RANS solver against high-fidelity experimental data for a passive scalar mixing in a Axisymmetric turbulent jet

Setup:
1. mesh: domain is 150mm long, jet diameter is 1mm, I designed a structured, transfinite, quad mesh, there are 30 nodes across 0.5mm nozzle radius

  <img width="1671" height="345" alt="{0EB903A8-927A-437F-9A81-E401375EE337}" src="https://github.com/user-attachments/assets/88b18a5a-6a6f-4f22-81b0-8ac79d342736" />

  <img width="1522" height="678" alt="{654AD0AC-52A2-4C81-A324-2B941F231B3F}" src="https://github.com/user-attachments/assets/b1cc74de-698c-42dc-800d-1355d5c160a8" />

2. Configuration: solver is INC_RANS, Turbulence model = SST, Density: 998.0kg/m^3 (Water), Viscosity: 0.001002 Pa/s
   U_j = 2.008 m/s, corresponding to the experimental Re = 2000 based on d = 1mm


Convergence:
looking at the history.csv, we can see that the simulation ran for 10000 iterations after which the residuals largely stalled
<img width="1016" height="571" alt="{C821EC9E-838F-4706-B957-8785E5521266}" src="https://github.com/user-attachments/assets/140541a7-9702-4ced-ac2f-2a0ebfd8be32" />

even after tweaking the cfg in all the ways I know I wasn't able to get w to converge below -2.8

Plots:
centerline velocity decay
<img width="1200" height="750" alt="image" src="https://github.com/user-attachments/assets/ae89b342-9f57-430e-b9ca-4114345061e7" />
shows a $z^{-1}$ decay starting almost immediately

velocity half width development
<img width="1200" height="750" alt="image" src="https://github.com/user-attachments/assets/87c40901-8679-4262-806c-303a6a457e00" />

Self-Similar Radial Velocity Profiles
<img width="1200" height="750" alt="image" src="https://github.com/user-attachments/assets/08f49f2a-90d4-4fff-816d-409fd66c1775" />

Centerline Turbulence Intensity
<img width="1200" height="750" alt="image" src="https://github.com/user-attachments/assets/e2c68aa7-7dce-40cf-bd5d-4dcaeb2811ef" />

The computational investigation of the 2D axisymmetric turbulent jet at $Re = 2 \times 10^3$ reveals both the strengths and current limitations of the 
steady-state RANS approach using the SST turbulence model. While the simulation qualitatively captures the fundamental physics of a turbulent free jet, 
several quantitative discrepancies remain when compared to the reference experimental data from Fukushima et al


