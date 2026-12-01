import numpy as np


def extract_data(Subject, condition, Dataframe_):
    x = []
    for subject in Subject.values:
        print(subject)
        val = Dataframe_[condition][subject[0]][0]
        x.append(val)

    x = np.concatenate(x, axis=0)

    return x
