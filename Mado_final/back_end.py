import glob
import time

import numpy as np
from fastapi import FastAPI
import pickle as pkl
import real_time_util
import pandas as pd
from pythonosc import udp_client

ip = '127.0.0.1'
port = 7489
client = udp_client.SimpleUDPClient(ip, port)

data_test = real_time_util.load_trial()
mental_state = ['epochs_cal', 'epochs_fre', 'epochs_gio', 'epochs_tri', 'epochs_fam', 'epochs_set',
                'epochs_fel', 'epochs_dol', 'epochs_mov', 'epochs_pau', 'epochs_mus', 'epochs_son']

app = FastAPI()


@app.get("/start")
async def root():
    random_condition = np.random.choice(mental_state)
    client.send_message('/true', random_condition.split('_')[1])

    X_test = data_test[random_condition]
    X_test_keys = list(X_test.keys())

    name_condition_test = np.random.choice(X_test_keys)

    X_test = X_test[name_condition_test][0].get_data(copy=True)

    model_path = glob.glob('model_def_18_channels/*')
    model_path.sort()

    Prediction = {}
    for file in model_path:
        print(file)
        all_subject_model = glob.glob(file + '/*')
        all_subject_model.sort()
        count = 0
        for model_name in all_subject_model:
            model = pkl.load(open(model_name, 'rb'))
            pred = model.predict(X_test)

            model_name_ = model_name.split('/')
            model_name_ = model_name_[1].split('_')
            model_class = [model_name_[1], model_name_[3]]

            one_values = np.count_nonzero(pred)
            zero_values = X_test.shape[2] - one_values

            prediction = None
            if one_values < zero_values: prediction = 0
            if one_values > zero_values: prediction = 1
            Prediction[model_name_[1] + '_' + model_name_[3] + '_' + str(count)] = {
                'Prediction :': model_class[prediction],
                'pred :': pred}
            count += 1

    from collections import defaultdict
    # Funzione per contare gli zeri e gli uni in un array
    def count_zeros_ones(array):
        counts = np.bincount(array.astype(int))
        # Assicurati che entrambi gli zeri e gli uni siano presenti nel conteggio
        counts = np.pad(counts, (0, max(0, 2 - len(counts))), 'constant')
        return counts[0], counts[1]

    # Dizionario per mantenere i conteggi aggregati per categoria
    category_counts = defaultdict(lambda: {'zeros': 0, 'ones': 0})

    # Calcola i conteggi per ogni elemento e aggrega per categoria
    for item in Prediction.values():
        prediction = item['Prediction :']
        pred_array = item['pred :'][0]
        zeros, ones = count_zeros_ones(pred_array)
        category_counts[prediction]['zeros'] += zeros
        category_counts[prediction]['ones'] += ones


    result = {key: dict(val) for key, val in category_counts.items()}

    max_zeros = -1
    max_ones = -1
    category_with_max_zeros = None
    category_with_max_ones = None

    # Itera sul dizionario per trovare i massimi
    for category, counts in result.items():
        if counts['zeros'] > max_zeros:
            max_zeros = counts['zeros']
            category_with_max_zeros = category
        if counts['ones'] > max_ones:
            max_ones = counts['ones']
            category_with_max_ones = category

    if max_zeros > max_ones: result_prediction = [category_with_max_zeros, max_zeros]
    if max_ones > max_zeros: result_prediction = [category_with_max_ones, max_ones]

    client.send_message('/' + result_prediction[0] + '_prob', float((result_prediction[1])) / 10000)

if __name__ == '__main__':
    import uvicorn

    uvicorn.run(app, host='127.0.0.1', port=8001)
