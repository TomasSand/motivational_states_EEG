import Class_to_final_grid
import numpy as np
import pandas as pd
import pickle as pkl
import matplotlib.pyplot as plt



def load_trial():
    path = 'eeglab_data_imagery/*set'

    epochs_cal = Class_to_final_grid.Processing(path=path)
    epochs_cal.create_class(class_number=0)
    # epochs_cal.select_emotive_cap()
    epochs_cal.select_emotive_cap_plus()
    epochs_cal.select_roi_epochs(tmin=0, tmax=None)
    epochs_cal = epochs_cal.Results

    epochs_dol = Class_to_final_grid.Processing(path=path)
    epochs_dol.create_class(class_number=1)
    # epochs_dol.select_emotive_cap()
    epochs_dol.select_emotive_cap_plus()
    epochs_dol.select_roi_epochs(tmin=0, tmax=None)
    epochs_dol = epochs_dol.Results

    epochs_fam = Class_to_final_grid.Processing(path=path)
    epochs_fam.create_class(class_number=2)
    # epochs_fam.select_emotive_cap()
    epochs_fam.select_emotive_cap_plus()
    epochs_fam.select_roi_epochs(tmin=0, tmax=None)
    epochs_fam = epochs_fam.Results

    epochs_fel = Class_to_final_grid.Processing(path=path)
    epochs_fel.create_class(class_number=3)
    # epochs_fel.select_emotive_cap()
    epochs_fel.select_emotive_cap_plus()
    epochs_fel.select_roi_epochs(tmin=0, tmax=None)
    epochs_fel = epochs_fel.Results

    epochs_fre = Class_to_final_grid.Processing(path=path)
    epochs_fre.create_class(class_number=4)
    # epochs_fre.select_emotive_cap()
    epochs_fre.select_emotive_cap_plus()
    epochs_fre.select_roi_epochs(tmin=0, tmax=None)
    epochs_fre = epochs_fre.Results

    epochs_gio = Class_to_final_grid.Processing(path=path)
    epochs_gio.create_class(class_number=5)
    # epochs_gio.select_emotive_cap()
    epochs_gio.select_emotive_cap_plus()
    epochs_gio.select_roi_epochs(tmin=0, tmax=None)
    epochs_gio = epochs_gio.Results

    epochs_mov = Class_to_final_grid.Processing(path=path)
    epochs_mov.create_class(class_number=6)
    # epochs_mov.select_emotive_cap()
    epochs_mov.select_emotive_cap_plus()
    epochs_mov.select_roi_epochs(tmin=0, tmax=None)
    epochs_mov = epochs_mov.Results

    epochs_mus = Class_to_final_grid.Processing(path=path)
    epochs_mus.create_class(class_number=7)
    # epochs_mus.select_emotive_cap()
    epochs_mus.select_emotive_cap_plus()
    epochs_mus.select_roi_epochs(tmin=0, tmax=None)
    epochs_mus = epochs_mus.Results

    epochs_pau = Class_to_final_grid.Processing(path=path)
    epochs_pau.create_class(class_number=8)
    # epochs_pau.select_emotive_cap()
    epochs_pau.select_emotive_cap_plus()
    epochs_pau.select_roi_epochs(tmin=0, tmax=None)
    epochs_pau = epochs_pau.Results

    epochs_set = Class_to_final_grid.Processing(path=path)
    epochs_set.create_class(class_number=9)
    # epochs_set.select_emotive_cap()
    epochs_set.select_emotive_cap_plus()
    epochs_set.select_roi_epochs(tmin=0, tmax=None)
    epochs_set = epochs_set.Results

    epochs_son = Class_to_final_grid.Processing(path=path)
    epochs_son.create_class(class_number=10)
    # epochs_son.select_emotive_cap()
    epochs_son.select_emotive_cap_plus()
    epochs_son.select_roi_epochs(tmin=0, tmax=None)
    epochs_son = epochs_son.Results

    epochs_tri = Class_to_final_grid.Processing(path=path)
    epochs_tri.create_class(class_number=11)
    # epochs_tri.select_emotive_cap()
    epochs_tri.select_emotive_cap_plus()
    epochs_tri.select_roi_epochs(tmin=0, tmax=None)
    epochs_tri = epochs_tri.Results

    Dataframe = {'epochs_cal': epochs_cal, 'epochs_fre': epochs_fre, 'epochs_gio': epochs_gio, 'epochs_tri': epochs_tri,
                 'epochs_fam': epochs_fam, 'epochs_set': epochs_set, 'epochs_fel': epochs_fel, 'epochs_dol': epochs_dol,
                 'epochs_mov': epochs_mov, 'epochs_pau': epochs_pau, 'epochs_mus': epochs_mus, 'epochs_son': epochs_son}

    return Dataframe

def prediction_analisi(predictions, mental_state, random_condition):

    # Plotting the data
    Std = []
    for key in predictions:
        probability_score = predictions[key]['probability'].squeeze()
        window_size = 60
        kernel = np.ones(window_size) / window_size
        # Use convolution to smooth the array
        smoothed_data = np.convolve(probability_score, kernel, mode='valid')
        plt.figure(figsize=(10, 5))
        plt.plot(smoothed_data, marker='o', linestyle='-')
        plt.ylim(0, 1)
        plt.title(key)
        plt.xlabel('Index')
        plt.ylabel('Value')
        plt.grid(True)
        plt.show()

    return  0
