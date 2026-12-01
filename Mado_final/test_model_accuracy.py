import itertools
import os
import Class_to_final_grid
import numpy as np
import pandas as pd
import pickle as pkl
import mne

Results = pkl.load(open('Results.pkl', 'rb'))
# Results = {'epochs_mus_epochs_cal': [0.52, 0.51]}
for key in Results.keys():
    print(key)
    stimuli_name = key.split('_')
    stimuli_1_name = stimuli_name[0] + '_' + stimuli_name[1]
    stimuli_1 = pkl.load(open('imagery_no_baseline_epochs_14_channels/' + stimuli_1_name, 'rb'))
    stimuli_2_name = stimuli_name[2] + '_' + stimuli_name[3]
    stimuli_2 = pkl.load(open('imagery_no_baseline_epochs_14_channels/' + stimuli_2_name, 'rb'))
    time_ = stimuli_1[0].times

    name_folder = 'model_def/' + stimuli_1_name + '_' + stimuli_2_name
    if not os.path.exists(name_folder):
        # Create the folder
        os.makedirs(name_folder)
        print(f"Folder '{name_folder}' created.")
    else:
        print(f"Folder '{name_folder}' already exists.")

    index = np.arange(20)

    for i in index:

        stimuli_1_train = [item for index, item in enumerate(stimuli_1) if index != i]
        stimuli_1_test = stimuli_1[i].get_data(copy=False)

        stimuli_2_train = [item for index, item in enumerate(stimuli_2) if index != i]
        stimuli_2_test = stimuli_2[i].get_data(copy=False)

        stimuli_1_train = mne.concatenate_epochs(stimuli_1_train).get_data(copy=False)
        y_stimuli_1_train = np.zeros(19)
        stimuli_2_train = mne.concatenate_epochs(stimuli_2_train).get_data(copy=False)
        y_stimuli_2_train = np.ones(19)

        X_train = np.concatenate([stimuli_1_train, stimuli_2_train], axis=0)
        y_train = np.concatenate([y_stimuli_1_train, y_stimuli_2_train], axis=0)

        X_test = np.concatenate([stimuli_1_test, stimuli_2_test], axis=0)
        y_test = np.array([0, 1])

        # train time sliding
        Class_to_final_grid.training_final_time_sliding(
            X_train=X_train, y_train=y_train, X_test=X_test, y_test=y_test,
            time_=stimuli_1[0].times,
            name=name_folder + '/' + stimuli_1_name + '_' + stimuli_2_name + '_' + str(i), path='model_def')
