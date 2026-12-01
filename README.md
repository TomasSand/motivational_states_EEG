# Machine Learning Classification of Motivational States from EEG

Code accompanying the paper *Machine learning classification of motivational states: Insights from EEG analysis of perception and imagery*, published in Expert Systems with Applications (see [Publication](#publication)).

## The study

EEG was recorded from 20 healthy right-handed students while they viewed pictograms of motivational states (perception) and then mentally recalled them (imagery). Twelve states are covered: heat, cold, pain, hunger, thirst, sleep, fear, sadness, happiness, play, movement and music. Recordings use 128 sites at 512 Hz, and the study was approved by the local University Ethics Committee (protocol RM-2020-242).

The paper compares classifiers for every pair of states, in both conditions, using reduced 14- and 18-channel montages, with leave-one-subject-out evaluation. SVM gave the best results.

## Data availability

**This repository contains no EEG data and no trained models.** As stated in the paper, data will be made available on request.

## Repository contents

### `Mado_final/`: model comparison

| File | Description |
| --- | --- |
| `Class_to_final_grid.py` | Epoching, channel selection and time-sliding SVM, neural network and random forest training |
| `perception_grid_*`, `imagery_grid_*` | Training runs for each condition and montage |
| `5_analisi_score_loso.py`, `5a_analisi_score_loso.py` | Aggregation of results and figures |
| `training_final_model.py`, `test_model_accuracy.py` | Model training and testing scripts |

### `mado_app/`: SVM pipeline and demo application

| File | Description |
| --- | --- |
| `Class_to_final_grid.py` | Epoching, channel selection and time-sliding SVM |
| `perception_grid_*.py`, `imagery_grid_*.py` | Leave-one-subject-out SVM runs |
| `back_end.py` | FastAPI service that classifies a randomly chosen recorded trial and sends the result over OSC |
| `real_time_util.py` | Loads the trials used by the service |
| `stimuli_recognition.maxpat` | Max/MSP interface |

## Setup

```bash
pip install -r requirements.txt
```

The interface needs [Max/MSP](https://cycling74.com/products/max).

## Expected local data

Run each script from inside its folder, with the EEGLAB files in:

```
eeglab_data_perception/*.set
eeglab_data_imagery/*.set
```

Files are expected to sort in groups of 12, one per motivational state, for each participant.

## Usage

Training, for example:

```bash
cd mado_app
python perception_grid_14_channels.py
```

Demo application, after training the models in `model_def_18_channels/`:

```bash
cd mado_app
python back_end.py
```

Then open `stimuli_recognition.maxpat`. The patch calls `http://127.0.0.1:8001/start`, and the service replies over OSC on port 7489. The demo replays recorded trials; it does not acquire EEG live. The images used by the patch are not included.

## Known limitations of this code

This is research code, shared as it was used during development.

- `Mado_final/perception_grid_14_channels_NN.py` calls the random forest training function, although it writes to a folder labelled `NN`.
- `training_final_model.py` and `test_model_accuracy.py` in `Mado_final/` call a function name that exists only in the `mado_app/` version of `Class_to_final_grid.py`.

## Publication

T. Colafiglio, A. Lombardi, T. Di Noia, M. L. N. De Bonis, F. Narducci, A. M. Proverbio, "Machine learning classification of motivational states: Insights from EEG analysis of perception and imagery", *Expert Systems with Applications*, vol. 275, 127076, 2025.

- [Paper on ScienceDirect](https://www.sciencedirect.com/science/article/pii/S0957417425006980) (open access)
- DOI: [10.1016/j.eswa.2025.127076](https://doi.org/10.1016/j.eswa.2025.127076)

```bibtex
@article{colafiglio2025motivational,
  author  = {Colafiglio, Tommaso and Lombardi, Angela and Di Noia, Tommaso and De Bonis, Maria Luigia Natalia and Narducci, Fedelucio and Proverbio, Alice Mado},
  title   = {Machine learning classification of motivational states: Insights from {EEG} analysis of perception and imagery},
  journal = {Expert Systems with Applications},
  volume  = {275},
  pages   = {127076},
  year    = {2025},
  doi     = {10.1016/j.eswa.2025.127076}
}
```
