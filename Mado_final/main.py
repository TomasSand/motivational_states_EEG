from fastapi import FastAPI
import glob
import numpy as np
import pickle as pkl

app = FastAPI()


@app.get("/load_trial_test")
async def root():
    models = []
    data = glob.glob('imagery_no_baseline_epochs_18_channels/*')
    selection_idx_stimuli = np.random.randint(low=1, high=len(data))
    selected_stimuli_trial = np.random.randint(20)
    name_test_class = data[selection_idx_stimuli].split('/')[-1]

    # load trial
    trial = data[selection_idx_stimuli]
    trial = pkl.load(open(trial, 'rb'))
    trial = trial[selected_stimuli_trial]


    return {name_test_class}


if __name__ == '__main__':
    import uvicorn

    uvicorn.run(app, host='127.0.0.1', port=8001)
