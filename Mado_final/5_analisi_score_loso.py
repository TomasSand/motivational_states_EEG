import glob
import pickle as pkl
import pandas as pd
import numpy as np
from sklearn.metrics import confusion_matrix
import seaborn as sns

data = glob.glob('loso_analisis_18_channels_perception/*')
data.sort()


def remove_empty_keys(d):
    """
    Removes keys with empty values from a dictionary. Empty values can be empty dictionaries,
    lists with empty dictionaries, or None.

    Args:
    d (dict): The dictionary to clean.

    Returns:
    dict: A new dictionary with empty keys removed.
    """
    new_dict = {}
    for key, value in d.items():
        # Check if the value is an empty dictionary or if it's a list with an empty dictionary as its first element
        if value and not (isinstance(value, dict) and not value):
            # Ensure list types with arrays and dicts are not empty
            if isinstance(value, list) and isinstance(value[0], dict) and value[0]:
                new_dict[key] = value
    return new_dict


def evaluate_confusion_matrix(cm, thresholds):
    """
    Evaluate if the given confusion matrix meets specified performance thresholds.

    Args:
    cm (np.array): A 2x2 confusion matrix.
    thresholds (dict): Thresholds for 'accuracy', 'precision', 'recall', and 'f1_score'.

    Returns:
    bool: True if all metrics meet or exceed thresholds, False otherwise.
    """
    # True Positive (TP), False Negative (FN), False Positive (FP), True Negative (TN)
    TP = cm[0, 0]
    FN = cm[1, 0]
    FP = cm[0, 1]
    TN = cm[1, 1]

    # Calculate metrics
    accuracy = (TP + TN) / np.sum(cm)
    precision = TP / (TP + FP) if TP + FP != 0 else 0
    recall = TP / (TP + FN) if TP + FN != 0 else 0
    f1_score = 2 * (precision * recall) / (precision + recall) if (precision + recall) != 0 else 0

    # Check against thresholds
    results = {
        'accuracy': accuracy >= thresholds['accuracy'],
        'accuracy_val': accuracy,
        'precision': precision >= thresholds['precision'],
        'precision_val': precision,
        'recall': recall >= thresholds['recall'],
        'recall_val': recall,
        'f1_score': f1_score >= thresholds['f1_score'],
        'f1_score_val': f1_score
    }

    # Print results for transparency
    print(
        f"Accuracy: {accuracy:.2f} (Threshold: {thresholds['accuracy']}) - {'Pass' if results['accuracy'] else 'Fail'}")
    print(
        f"Precision: {precision:.2f} (Threshold: {thresholds['precision']}) - {'Pass' if results['precision'] else 'Fail'}")
    print(f"Recall: {recall:.2f} (Threshold: {thresholds['recall']}) - {'Pass' if results['recall'] else 'Fail'}")
    print(
        f"F1 Score: {f1_score:.2f} (Threshold: {thresholds['f1_score']}) - {'Pass' if results['f1_score'] else 'Fail'}")

    return results


Results = {}
Results_cm = {}
bad_subject = []
bad_class = []
for file in data:
    stimuli_data = glob.glob(file + '/*')
    stimuli_name = file.split('/')[-1]

    class_zero = []
    class_one = []
    Results[stimuli_name] = {}
    for subject in stimuli_data:
        subject_metrcis = pkl.load(open(subject, 'rb'))
        try:
            val = np.array(list(subject_metrcis.values())).squeeze()
            class_zero.append(val[0])
            class_one.append(val[1])
        except:
            bad_subject.append(subject_metrcis)

    try:
        pred = np.concatenate((class_zero, class_one))
        zero_true = np.zeros(len(class_zero))
        one_true = np.ones(len(class_one))
        true = np.concatenate((zero_true, one_true))

        # Compute the confusion matrix
        cm = confusion_matrix(true, pred)
        Results_cm[stimuli_name] = cm
        # if cm[0,0] + cm[0,1] == 20 and cm[1,0] + cm[1,1] == 20:
        #     Results_cm[stimuli_name] = cm
    except:
        bad_class.append(stimuli_name)

# Mapping of terms to their English equivalents
mapping = {
    'cal': 'hot',
    'dol': 'pain',
    'fam': 'hunger',
    'gio': 'play',
    'fre': 'cold',
    'mov': 'movement',
    'mus': 'music',
    'pau': 'fear',
    'set': 'thirst',
    'son': 'sleep',
    'tri': 'sadness',
    'fel': 'happiness',
}

# Create a new dictionary with the English names
new_data = {}
for key, value in Results_cm.items():
    parts = key.split('_')
    # Replace parts using the mapping, checking if each part is in the mapping to avoid errors
    new_key = '_'.join(
        ['epochs'] + [mapping.get(part, part) for part in parts[1:2]] + ['epochs'] + [mapping.get(part, part) for part
                                                                                      in parts[3:4]])
    new_data[new_key] = value

Results_cm = {}
for key, value in new_data.items():
    # Split the key and remove the 'epochs' word, then join the significant parts
    parts = key.split('_')
    new_key = '_'.join(parts[1:2] + parts[3:4])  # Includes only the unique identifiers
    Results_cm[new_key] = value

import numpy as np
import matplotlib.pyplot as plt
import matplotlib.colors as mcolors

# Example data dictionary
data = Results_cm

# # Extract entities and initialize
entities = sorted(set(sum([k.split('_') for k in data.keys()], [])))
n = len(entities)
block_size = 2  # Because each matrix is 2x2

# Create an empty grid for the composite heatmap
composite_matrix = np.zeros((n * block_size, n * block_size))

for key, matrix in data.items():
    src, dst = key.split('_')
    i, j = entities.index(src), entities.index(dst)
    composite_matrix[i * block_size:(i + 1) * block_size, j * block_size:(j + 1) * block_size] = matrix

# fig, ax = plt.subplots(figsize=(12, 10))
# # cmap = mcolors.LinearSegmentedColormap.from_list("viridis", ["white", "blue"])
# im = ax.imshow(composite_matrix, cmap='viridis', interpolation='none')
#
# ax.set_xticks([x * block_size - 0.5 for x in range(1, n)], minor=True)
# ax.set_yticks([y * block_size - 0.5 for y in range(1, n)], minor=True)
# ax.grid(which='minor', color='black', linestyle='-', linewidth=2)

# for i in range(n):
#     for j in range(n):
#         block = composite_matrix[i * block_size:(i + 1) * block_size, j * block_size:(j + 1) * block_size]
#         if np.sum(block) > 0:
#             for dy in range(block_size):
#                 for dx in range(block_size):
#                     value = int(block[dy, dx])
#                     ax.text(j * block_size + dx, i * block_size + dy, value, ha='center', va='center', color='black')


# ax.set_xticks(np.arange(n) * block_size + 0.5)
# ax.set_yticks(np.arange(n) * block_size + 0.5)
# ax.set_xticklabels(entities)
# ax.set_yticklabels(entities)
#
# plt.show()
print('')


# Function to calculate metrics from a confusion matrix
def calculate_metrics(cm):
    # True Positive (TP), False Negative (FN), False Positive (FP), True Negative (TN)
    TP = cm[0, 0]
    FN = cm[1, 0]
    FP = cm[0, 1]
    TN = cm[1, 1]

    accuracy = (TP + TN) / np.sum(cm)
    precision = TP / (TP + FP) if (TP + FP) != 0 else 0
    recall = TP / (TP + FN) if (TP + FN) != 0 else 0
    specificity = TN / (TN + FP) if (TN + FP) != 0 else 0
    f1_score = 2 * (precision * recall) / (precision + recall) if (precision + recall) != 0 else 0

    return {
        'accuracy': accuracy,
        'precision': precision,
        'recall': recall,
        'specificity': specificity,
        'f1_score': f1_score
    }


# Calculate and print metrics for each pair
metrics = {pair: calculate_metrics(cm) for pair, cm in data.items()}

# Create a DataFrame from the dictionary
df = pd.DataFrame(metrics).T  # Transpose to get the desired orientation

# Sorting DataFrame by accuracy in descending order
sorted_df = df.sort_values('accuracy', ascending=False)
print('')

# 14 channel imagery
# sorted_df = sorted_df.drop(['fear_cold', 'sadness_play', 'movement_sleep','pain_thirst', 'hot_music'])


# 14 channel perception
# sorted_df = sorted_df.drop(['cold_music', 'pain_thirst', 'movement_sadness'])


# 18 channel imagery
# sorted_df = sorted_df.drop(['pain_hot'])


# 18 channel perception
sorted_df = sorted_df.drop(['happiness_movement'])



#########
# Normalize pair names
df = sorted_df
normalized_pairs = df.index.to_series().apply(lambda x: tuple(sorted(x.split('_'))))
df.index = normalized_pairs.apply(lambda x: '_'.join(x))
#
# Aggregate by taking the max of each metric for pairs
df = df.groupby(df.index).agg(np.max)

df.index = df.index.str.split('_', expand=True)
df = df.reset_index()

df.columns = ['Stimulus_1', 'Stimulus_2', 'accuracy', 'precision', 'recall', 'specificity', 'f1_score']
df_pivot = df.pivot(index='Stimulus_1', columns='Stimulus_2', values='f1_score')


plt.figure(figsize=(12, 10))
ax = sns.heatmap(df_pivot, annot=True, cmap='RdBu_r', center=0.75, cbar_kws={"shrink": .75}, cbar=False,
                 vmin=0.45, vmax=0.9)
ax.set_xlabel('')
ax.set_ylabel('')
ax.tick_params(right=True, labelright=True, top=True, labeltop=True, left=False,labelleft=False,
               bottom=False, labelbottom=False, rotation=0,)
ax.tick_params(labelsize=10)

plt.show()

#################

selected_indices = []
used_stimuli = set()

# Selecting pairs with the highest accuracy without repeating stimuli
for index in sorted_df.index:
    stimuli = index.split('_')
    if not any(stim in used_stimuli for stim in stimuli):
        selected_indices.append(index)
        used_stimuli.update(stimuli)

# Resulting DataFrame with selected rows
result = df.loc[selected_indices]

# Plotting
# Creating the heatmap
import seaborn as sns

plt.figure(figsize=(10, 10))  # Adjusted size for better fit
ax = sns.heatmap(result, annot=True, cmap='coolwarm', linewidths=.5, cbar_kws={'label': 'Score'},
                 vmin=0.45, vmax=0.9, annot_kws={"fontsize": 10}, )
ax.tick_params(axis='y', rotation=90, labelsize=9)
# plt.title('Heatmap of Stimulus Combinations')
# plt.ylabel('Stimulus Combinations')
# plt.xlabel('Metrics')
plt.show()
print('')
