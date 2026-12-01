import itertools
import os
import Class_to_final_grid
import numpy as np
import pandas as pd
import pickle as pkl

path = 'eeglab_data_perception/*set'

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

# class_target = pkl.load(open('class_target_14_channels.pkl', 'rb'))

Dataframe = {'epochs_cal': epochs_cal, 'epochs_fre': epochs_fre, 'epochs_gio': epochs_gio, 'epochs_tri': epochs_tri,
             'epochs_fam': epochs_fam, 'epochs_set': epochs_set, 'epochs_fel': epochs_fel, 'epochs_dol': epochs_dol,
             'epochs_mov': epochs_mov, 'epochs_pau': epochs_pau, 'epochs_mus': epochs_mus, 'epochs_son': epochs_son}

mental_state = ['epochs_cal', 'epochs_fre', 'epochs_gio', 'epochs_tri', 'epochs_fam', 'epochs_set',
                'epochs_fel', 'epochs_dol', 'epochs_mov', 'epochs_pau', 'epochs_mus', 'epochs_son']

stat_permutation = (list(itertools.permutations(mental_state, 2)))
unique_pairs = set(
    frozenset(class_target) for class_target in stat_permutation)  # only in grid exploration with other models
class_target = [list(pair) for pair in unique_pairs]

# SVM
Global_results = {}
for i in range(len(stat_permutation)):
    name_folder = 'loso_analisis_18_channels_perception_NN/' + stat_permutation[i][0] + '_' + stat_permutation[i][1]
    # Check if the folder does not exist
    if not os.path.exists(name_folder):
        # Create the folder
        os.makedirs(name_folder)
        print(f"Folder '{name_folder}' created.")
    else:
        print(f"Folder '{name_folder}' already exists.")

    emotion_a = Dataframe[stat_permutation[i][0]]
    emotion_b = Dataframe[stat_permutation[i][1]]

    all_subject_emotion_a = pd.DataFrame(emotion_a.keys())
    all_subject_emotion_b = pd.DataFrame(emotion_b.keys())

    all_subject_emotion_a['subject_id'] = all_subject_emotion_a.index
    target_unique_emotion_a = all_subject_emotion_a['subject_id'].unique()

    all_subject_emotion_b['subject_id'] = all_subject_emotion_b.index
    target_unique_emotion_b = all_subject_emotion_b['subject_id'].unique()

    # for idx, subject_ID in enumerate(target_unique_emotion_a):
    for subject_ID in range(0, 20, 9):
        print(subject_ID)
        # Get Emotion_1 subject
        Subject_train_emotion_a = all_subject_emotion_a.loc[all_subject_emotion_a['subject_id'] != subject_ID].drop(
            ['subject_id'], axis=1)
        Subject_test_emotion_a = all_subject_emotion_a.loc[all_subject_emotion_a['subject_id'] == subject_ID].drop(
            ['subject_id'], axis=1)

        x_train_emotion_a = []
        for subject in Subject_train_emotion_a[0]:
            print(subject)
            val = Dataframe[stat_permutation[i][0]][subject][0].get_data(copy=True)
            x_train_emotion_a.append(val)

        x_test_emotion_a = []
        for subject in Subject_test_emotion_a[0]:
            print(subject)
            val = Dataframe[stat_permutation[i][0]][subject][0].get_data(copy=True)
            x_test_emotion_a.append(val)

        # Get Emotion_2 subject
        Subject_train_emotion_b = all_subject_emotion_b.loc[all_subject_emotion_b['subject_id'] != subject_ID].drop(
            ['subject_id'], axis=1)
        Subject_test_emotion_b = all_subject_emotion_b.loc[all_subject_emotion_b['subject_id'] == subject_ID].drop(
            ['subject_id'], axis=1)

        x_train_emotion_b = []
        for subject in Subject_train_emotion_b[0]:
            print(subject)
            val = Dataframe[stat_permutation[i][1]][subject][0].get_data(copy=True)
            x_train_emotion_b.append(val)

        x_test_emotion_b = []
        for subject in Subject_test_emotion_b[0]:
            print(subject)
            val = Dataframe[stat_permutation[i][1]][subject][0].get_data(copy=True)
            x_test_emotion_b.append(val)

        x_train_emotion_a = np.concatenate(x_train_emotion_a, axis=0)
        y_train_emotion_a = np.zeros(x_train_emotion_a.shape[0])

        x_train_emotion_b = np.concatenate(x_train_emotion_b, axis=0)
        y_train_emotion_b = np.ones(x_train_emotion_b.shape[0])

        X_train = np.concatenate([x_train_emotion_a, x_train_emotion_b], axis=0)
        y_train = np.concatenate([y_train_emotion_a, y_train_emotion_b], axis=0)

        x_test_emotion_a = np.concatenate(x_test_emotion_a, axis=0)
        y_test_emotion_a = np.zeros(x_test_emotion_a.shape[0])

        x_test_emotion_b = np.concatenate(x_test_emotion_b, axis=0)
        y_test_emotion_b = np.ones(x_test_emotion_b.shape[0])

        X_test = np.concatenate([x_test_emotion_a, x_test_emotion_b], axis=0)
        y_test = np.concatenate([y_test_emotion_a, y_test_emotion_b], axis=0)

        name_test = Subject_test_emotion_a.iloc[0][0] + '_' + Subject_test_emotion_b.iloc[0][0]

        # # train time sliding
        # Class_to_final_grid.training_final_time_sliding_SVC(
        #     X_train=X_train, y_train=y_train, X_test=X_test, y_test=y_test, time_=epochs_cal['06_scfcal_Pf'][0].times,
        #     name=name_test, path=name_folder)

        # train time sliding
        Class_to_final_grid.training_final_time_sliding_NN(
            X_train=X_train, y_train=y_train, X_test=X_test, y_test=y_test, time_=epochs_cal['06_scfcal_Pf'][0].times,
            name=name_test, path=name_folder)
        # Class_to_final_grid.training_final_time_sliding_RF(
        #     X_train=X_train, y_train=y_train, X_test=X_test, y_test=y_test, time_=epochs_cal['06_scfcal_Pf'][0].times,
        #     name=name_test, path=name_folder)

print('')
