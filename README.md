# 

# Correlation Radiometer Simulink Model



This repository contains the Simulink model and MATLAB scripts supporting the paper:



"Phase-Dependent Second-Order Statistics and Sensitivity of Correlation Radiometers: Analysis and a Decorrelation-Based Optimization Strategy"

Submitted to IEEE Transactions on Microwave Theory and Techniques



##### Overview

This code implements a correlation radiometer with 180° hybrid combining and I/Q correlation outputs, as described in the paper. The model enables systematic investigation of phase-dependent sensitivity and validation of the proposed decorrelation-based optimization strategy.



##### Key features:



Complete correlation radiometer signal chain including antenna noise, reference load, and receiver noise



180° hybrid coupler implementation



Programmable phase modulation in the second branch



I/Q correlation outputs with adjustable integration time



Support for phase-dependent sensitivity analysis and decorrelation optimization



##### Requirements

MATLAB R2020b or later



Simulink



DSP System Toolbox



Signal Processing Toolbox



##### Quick Start

1. Clone or download this repository to your local machine

2\. Open MATLAB and navigate to the repository folder
3. Initialize parameters and simulate,
 run phase\_ini.m or temp\_ini.m

4\. Analyze and plot results
run pardataPro.m and co\_delay.m


