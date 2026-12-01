import itertools
from glob import glob
import mne
import numpy as np
from matplotlib import pyplot as plt
from mne.decoding import SlidingEstimator, cross_val_multiscore, LinearModel, GeneralizingEstimator
from sklearn.ensemble import RandomForestClassifier
from sklearn.linear_model import LogisticRegression, RidgeClassifier
from sklearn.model_selection import GridSearchCV, RepeatedKFold, cross_val_predict, StratifiedKFold, KFold
from sklearn.neural_network import MLPClassifier
from sklearn.pipeline import Pipeline, make_pipeline
from sklearn.preprocessing import Normalizer, StandardScaler, MinMaxScaler, RobustScaler
from sklearn.svm import SVC
import pickle as pkl

class Processing:
    def __init__(self, path):
        self.Results = {}
        self.data = glob(path)
        self.data.sort()

    def create_class(self, class_number):
        # self.raws = []
        self.epochs = []

        for i in range(class_number, len(self.data), 12):
            print(self.data[i])
            raw = mne.io.read_raw_eeglab(self.data[i], preload=True)
            data = raw.get_data()
            eeg = data[0:126, :]
            ch_names = ['Fp1', 'Fpz', 'Fp2', 'AFp3h', 'AFp4h', 'AF7', 'AF3', 'AFz', 'AF4', 'AF8', 'AFF5h', 'AFF1',
                        'AFF2',
                        'AFF6h', 'F7', 'F5', 'F3', 'F1', 'Fz', 'F2', 'F4', 'F6', 'F8', 'FFT7h', 'FFC5h', 'FFC3h',
                        'FFC1h',
                        'FFC2h', 'FFC4h', 'FFC6h', 'FFT8h', 'FT7', 'FC5', 'FC3', 'FC1', 'FCz', "FC2", "FC4", "FC6",
                        "FT8",
                        "FTT9h", "FTT7h", "FCC5h", "FCC3h", "FCC1h", "FCC2h", "FCC4h", "FCC6h", "FTT8h", "FTT10h",
                        "T7",
                        "C5", "C3", "C1", "Cz", "C2", "C4", "C6", "T8", "TTP7h", "CCP5h", "CCP3h", "CCP1h", "CCP2h",
                        "CCP4h",
                        "CCP6h", "TTP8h", "TP7", "CP5", "CP3", "CP1", "CPz", "CP2", "CP4", "CP6", "TP8", "TPP9h",
                        "TPP7h",
                        "CPP5h", "CPP3h", "CPP1h", "CPP2h", "CPP4h", "CPP6h", "TPP8h", "TPP10h", "P9", "P7", "P5",
                        "P3",
                        "P1",
                        "Pz", "P2", "P4", "P6", "P8", "P10", "PPO9h", "PPO5h", "PPO1", "PPO2", "PPO6h", "PPO10h",
                        "PO9",
                        "PO7",
                        "PO3", "POz", "PO4", "PO8", "PO10", "POO9h", "POO3h", "POO4h", "POO10h", "O1", "Oz", "O2",
                        "OI1h",
                        "OI2h",
                        "I1", "Iz", "I2", "M1", "M2", "EOGH", "EOGV"]
            ch_types = ['eeg'] * 126
            sfreq = 512.0
            info = mne.create_info(ch_names=ch_names, sfreq=sfreq, ch_types=ch_types)
            raw = mne.io.RawArray(eeg, info)
            raw.drop_channels(['M1', 'M2', 'EOGH', 'EOGV'])
            label = 'baseline'
            annotStim = mne.Annotations(onset=0.1,
                                        duration=0.0001,
                                        description=label)
            raw.set_annotations(annotStim)
            events, event_id = mne.events_from_annotations(raw)
            name = self.data[i].split('/')[1]
            name = name.split('.')[0]
            epochs = mne.Epochs(raw, events, event_id, tmin=-0.1, tmax=1.2, proj=True,
                                picks='all', baseline=None, reject=None,
                                preload=True)

            self.Results.update({name: [epochs]})

    def select_emotive_cap_plus(self):

        for name in self.Results:
            print(name)
            self.Results[name][0] = self.Results[name][0].drop_channels(
                ['AFp3h', 'AFp4h', 'AFF5h', 'AFF1', 'AFF2', 'AFF6h', 'FFT7h', 'FFC5h', 'FFC3h', 'FFC1h',
                 'FFC2h', 'FFC4h', 'FFC6h', 'FFT8h', "FTT9h", "FTT7h", "FCC5h", "FCC3h", "FCC1h", "FCC2h",
                 "FCC4h", "FCC6h", "FTT8h", "FTT10h", "TTP7h", "CCP5h", "CCP3h", "CCP1h", "CCP2h", "CCP4h",
                 "CCP6h", "TTP8h", "TPP9h", "TPP7h", "CPP5h", "CPP3h", "CPP1h", "CPP2h", "CPP4h", "CPP6h",
                 "TPP8h", "TPP10h", "TPP9h", "TPP7h", "CPP5h", "CPP3h", "CPP1h", "CPP2h", "CPP4h", "CPP6h",
                 "TPP8h", "TPP10h", "PPO9h", "PPO5h", "PPO1", "PPO2", "PPO6h", "PPO10h",
                 "PO10", "POO9h", "POO3h", "POO4h", "POO10h", "OI1h", "OI2h",
                 "I1", "Iz", "I2",
                 'Fp1', 'Fpz', 'Fp2',
                 'AFz', 'AF7', 'AF8',
                 'F5', 'F1', 'F2', 'F6', 'FC3',
                 'FC1', 'FCz', 'FC2', 'FC4', 'FT7', 'FT8',
                 'C5', 'C3', 'C1', 'C2', 'C4', 'C6',
                 'CP5', 'CP3', 'CP1', 'CPz', 'CP2', 'CP4', 'CP6',
                 'TP7', 'TP8',
                 'P9', 'P5', 'P3', 'P1', 'P2', 'P4', 'P6', 'P10', 'PO9',
                 'PO7', 'PO3', 'POz', 'PO4', 'PO8'
                 ])
            print('')

    def select_emotive_cap(self):

        for name in self.Results:
            print(name)
            self.Results[name][0] = self.Results[name][0].drop_channels([
                'AFp3h', 'AFp4h', 'AFF5h', 'AFF1', 'AFF2', 'AFF6h', 'FFT7h', 'FFC5h', 'FFC3h', 'FFC1h',
                'FFC2h', 'FFC4h', 'FFC6h', 'FFT8h', "FTT9h", "FTT7h", "FCC5h", "FCC3h", "FCC1h", "FCC2h",
                "FCC4h", "FCC6h", "FTT8h", "FTT10h", "TTP7h", "CCP5h", "CCP3h", "CCP1h", "CCP2h", "CCP4h",
                "CCP6h", "TTP8h", "TPP9h", "TPP7h", "CPP5h", "CPP3h", "CPP1h", "CPP2h", "CPP4h", "CPP6h",
                "TPP8h", "TPP10h", "TPP9h", "TPP7h", "CPP5h", "CPP3h", "CPP1h", "CPP2h", "CPP4h", "CPP6h",
                "TPP8h", "TPP10h", "PPO9h", "PPO5h", "PPO1", "PPO2", "PPO6h", "PPO10h",
                "PO10", "POO9h", "POO3h", "POO4h", "POO10h", "OI1h", "OI2h", "I1", "Iz", "I2",
                'Fp1', 'Fpz', 'Fp2',
                'AFz', 'AF7', 'AF8',
                'F5', 'F1', 'F2', 'F6', 'FC3',
                'FC1', 'FCz', 'FC2', 'FC4', 'FT7', 'FT8',
                'C5', 'C3', 'C1', 'C2', 'C4', 'C6',
                'CP5', 'CP3', 'CP1', 'CPz', 'CP2', 'CP4', 'CP6',
                'TP7', 'TP8',
                'P9', 'P5', 'P3', 'P1', 'P2', 'P4', 'P6', 'P10', 'PO9',
                'PO7', 'PO3', 'POz', 'PO4', 'PO8', 'Cz', 'Pz', 'Oz', 'Fz'
            ])

    def select_roi_epochs(self, tmin, tmax):
        for name in self.Results:
            self.Results[name][0] = self.Results[name][0].copy().crop(tmin, tmax)
            # print('')


def training_final_time_sliding_SVC(X_train, y_train, X_test, y_test, time_, name, path):
    # Define scalers and hyperparameters
    scalers = [StandardScaler(), MinMaxScaler(), Normalizer()]
    C_values = [0.001, 0.01, 0.1, 1, 10, 100]

    # Prepare to collect results
    scores = []
    model = []

    # Models configuration
    models = [
        {'model': SVC, 'param': 'C', 'values': C_values,
         'extra_params': {'random_state': 42, 'kernel': 'linear', 'gamma': 'auto', 'probability': True,
                          'decision_function_shape': 'ovo'}},
    ]

    # Loop through each scaler and model configuration
    for scaler in scalers:
        for model_config in models:
            ModelClass = model_config['model']
            param_name = model_config['param']
            param_values = model_config['values']
            extra_params = model_config['extra_params']

            for param_value in param_values:
                print(scaler, f'{ModelClass.__name__} {param_name} :', param_value)

                # Create the classifier instance with dynamic parameters
                clf = make_pipeline(
                    scaler,
                    ModelClass(**{param_name: param_value}, **extra_params)
                )

                # Setup the sliding estimator with the classifier
                time_decod = SlidingEstimator(clf, n_jobs=None, scoring='accuracy', verbose=True)

                # Perform cross-validation and compute mean scores
                score = cross_val_multiscore(time_decod, X_train, y_train, cv=3, n_jobs=None)
                mean_score = np.mean(score, axis=0)

                # Store results
                scores.append(mean_score)
                model.append(time_decod)

   # clf = make_pipeline(StandardScaler(), SVC(random_state=42, kernel='linear', gamma='auto', probability=True,
    #                                           decision_function_shape='ovo'))
    # time_decod = SlidingEstimator(clf, n_jobs=None, scoring='accuracy', verbose=True)

    # kf = KFold(n_splits=3,  shuffle=False)
    # cv_scores = []
    # index = []
    # for i, (train_index, test_index) in enumerate(kf.split(X_train)):
    #     print(f"Fold {i}:")
    #     print(f"  Train: index={train_index}")
    #     print(f"  Test:  index={test_index}")
    #     time_decod.fit(X_train[train_index], y_train[train_index])
    #     score = time_decod.score(X_train[test_index], y_train[test_index])
    #     cv_scores.append(score)
    #     index.append([train_index, test_index])
    # mean_score = np.mean(score, axis=0)

    # # Convert Scores to a numpy array for further analysis
    Scores = np.array(scores)
    # Compute the average score for each row
    average_scores = np.mean(Scores, axis=1)

    # Find the index of the row with the maximum average score
    max_score_index = np.argmax(average_scores)
    # Select best model
    best_model = model[max_score_index]

    best_model.fit(X_train, y_train)

    # best_model = time_decod.fit(X_train, y_train)

    # get prediction
    result_ = []
    for i in range(X_test.shape[0]):
        predict = best_model.predict(X_test[i:i + 1, :, :])
        non_zero = np.count_nonzero(predict)
        if non_zero > np.int_(X_test.shape[2] / 2):
            value = 1
        elif non_zero < np.int_(X_test.shape[2] / 2):
            value = 0
        elif non_zero == np.int_(X_test.shape[2] / 2):
            value = []

        result_.append(value)

    results = {name: [result_, best_model, X_train, y_train, X_test, y_test]}
    path_out = path + '/' + name
    pkl.dump(results, open(path_out, 'wb'))

    print('')

def training_final_time_sliding_NN(X_train, y_train, X_test, y_test, name, path):
    # NN
    scalers = [StandardScaler()]
    hidden_layer_sizes = [(neurons,) for neurons in np.unique(np.logspace(1, 2, num=5, base=10, dtype=int))]
    learning_rates = ['adaptive']
    alphas = np.logspace(-4, -1, 3)

    models = [
        {
            'model': MLPClassifier,
            'param': 'hidden_layer_sizes',
            'values': hidden_layer_sizes,
            'extra_params': {
                'random_state': 42,
                'max_iter': 100000,
                'activation': 'relu',
                'solver': 'adam',
                'early_stopping': True,
            }
        },
    ]
    scores = []
    model = []
    # Loop through each scaler and model configuration
    for scaler in scalers:
        for model_config in models:
            ModelClass = model_config['model']
            param_name = model_config['param']
            param_values = model_config['values']
            extra_params = model_config['extra_params']

            for param_value in param_values:
                for learning_rate in learning_rates:
                    for alpha in alphas:
                        print(scaler, f'{ModelClass.__name__} {param_name} :', param_value,
                              f'learning_rate: {learning_rate}, alpha: {alpha}')

                        # Create the classifier instance with dynamic parameters
                        clf = make_pipeline(
                            scaler,
                            ModelClass(**{param_name: param_value}, **extra_params)
                        )

                        # Setup the sliding estimator with the classifier
                        time_decod = SlidingEstimator(clf, n_jobs=None, scoring='accuracy', verbose=True)

                        # Perform cross-validation and compute mean scores
                        score = cross_val_multiscore(time_decod, X_train, y_train, cv=3, n_jobs=-1)
                        mean_score = np.mean(score, axis=0)
                        # Store results
                        scores.append(mean_score)
                        model.append(time_decod)

    # Convert Scores to a numpy array for further analysis
    Scores = np.array(scores)

    # Compute the average score for each row
    average_scores = np.mean(Scores, axis=1)

    # Find the index of the row with the maximum average score
    max_score_index = np.argmax(average_scores)

    # Select the best model
    best_model = model[max_score_index]

    # Fit the best model
    best_model.fit(X_train, y_train)

    # Get predictions
    result_ = []
    for i in range(X_test.shape[0]):
        predict = best_model.predict(X_test[i:i + 1, :, :])
        non_zero = np.count_nonzero(predict)
        if non_zero > np.int_(X_test.shape[2] / 2):
            value = 1
        elif non_zero < np.int_(X_test.shape[2] / 2):
            value = 0
        elif non_zero == np.int_(X_test.shape[2] / 2):
            value = []

        result_.append(value)

    # Save results
    results = {name: [result_, best_model, X_train, y_train, X_test, y_test]}
    path_out = path + '/' + name
    pkl.dump(results, open(path_out, 'wb'))

    print('')


def training_final_time_sliding_RF(X_train, y_train, X_test, y_test, name, path):
    # RF
    scalers = [StandardScaler()]

    # Define RandomForest-specific hyperparameters
    n_estimators = np.unique(np.logspace(0, np.log10(50), num=5, base=10, dtype=int)).tolist()
    max_depth = np.unique(np.logspace(0, np.log10(50), num=5, base=10, dtype=int)).tolist()
    min_samples_split = np.unique(np.logspace(np.log10(2), np.log10(50), num=5, base=10)).astype(int).tolist()

    models = [
        {
            'model': RandomForestClassifier,
            'param': 'n_estimators',
            'values': n_estimators,
            'extra_params': {
                'random_state': 42,
                'criterion': 'gini',
            }
        },
    ]

    scores = []
    model = []

    # Loop through each scaler and model configuration
    for scaler in scalers:
        for model_config in models:
            ModelClass = model_config['model']
            param_name = model_config['param']
            param_values = model_config['values']
            extra_params = model_config['extra_params']

            for param_value in param_values:
                for depth in max_depth:
                    for split in min_samples_split:
                        print(scaler, f'{ModelClass.__name__} {param_name} :', param_value,
                              f'max_depth: {depth}, min_samples_split: {split}')

                        # Create the classifier instance with dynamic parameters
                        clf = make_pipeline(
                            scaler,
                            ModelClass(**{param_name: param_value, 'max_depth': depth, 'min_samples_split': split},
                                       **extra_params)
                        )

                        # Setup the sliding estimator with the classifier
                        time_decod = SlidingEstimator(clf, n_jobs=-1, scoring='accuracy', verbose=True)

                        # Perform cross-validation and compute mean scores
                        score = cross_val_multiscore(time_decod, X_train, y_train, cv=3, n_jobs=-1)
                        mean_score = np.mean(score, axis=0)

                        # Store results
                        scores.append(mean_score)
                        model.append(time_decod)

    # Convert Scores to a numpy array for further analysis
    Scores = np.array(scores)

    # Compute the average score for each row
    average_scores = np.mean(Scores, axis=1)

    # Find the index of the row with the maximum average score
    max_score_index = np.argmax(average_scores)

    # Select the best model
    best_model = model[max_score_index]

    # Fit the best model
    best_model.fit(X_train, y_train)

    # Get predictions
    result_ = []
    for i in range(X_test.shape[0]):
        predict = best_model.predict(X_test[i:i + 1, :, :])
        non_zero = np.count_nonzero(predict)
        if non_zero > np.int_(X_test.shape[2] / 2):
            value = 1
        elif non_zero < np.int_(X_test.shape[2] / 2):
            value = 0
        elif non_zero == np.int_(X_test.shape[2] / 2):
            value = []

        result_.append(value)

    # Save results
    results = {name: [result_, best_model, X_train, y_train, X_test, y_test]}
    path_out = path + '/' + name
    pkl.dump(results, open(path_out, 'wb'))
