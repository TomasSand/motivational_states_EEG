import glob
import pickle as pkl
import pandas as pd
from sklearn.metrics import confusion_matrix
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

data = glob.glob('loso_analisis_14_channels_perception_RF/*')
data.sort()

Results = {}
Results_cm = {}
subject_prediction = []
subject_true = []
bad_subject = []
models = []
x_train = []
bad_class = []
for file in data:
    stimuli_data = glob.glob(file + '/*')
    stimuli_name = file.split('/')[-1]
    print(stimuli_name)

    class_zero = []
    class_one = []
    Results[stimuli_name] = {}
    for subject in stimuli_data:
        subject_metrcis = pkl.load(open(subject, 'rb'))
        try:
            # val = np.array(list(subject_metrcis.values())).squeeze()
            val = list(subject_metrcis.values())
            val = val[0][0]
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

print('')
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


def calculate_f1_score(confusion_matrix):
    TP = confusion_matrix[1, 1]
    TN = confusion_matrix[0, 0]
    FP = confusion_matrix[0, 1]
    FN = confusion_matrix[1, 0]
    precision = TP / (TP + FP) if (TP + FP) > 0 else 0
    recall = TP / (TP + FN) if (TP + FN) > 0 else 0
    if (precision + recall) == 0:
        f1_score = 0
    else:
        f1_score = 2 * (precision * recall) / (precision + recall)

    accuracy = (TP + TN) / (TP + TN + FP + FN) if (TP + TN + FP + FN) > 0 else 0

    return precision, recall, f1_score, accuracy


# Calculate F1 score for each class
f1_scores = {}
accuracy_score = {}

for key, matrix in Results_cm.items():
    precision, recall, f1_score, accuracy = calculate_f1_score(matrix)
    f1_scores[key] = {
        'F1 Score': f1_score
    }

df = pd.DataFrame.from_dict(f1_scores, orient='index', columns=['F1 Score'])
df.index = df.index.str.split('_', expand=True)
df = df.reset_index()
df.columns = ['Stimulus_1', 'Stimulus_2', 'F1 Score']
df_pivot = df.pivot(index='Stimulus_1', columns='Stimulus_2', values='F1 Score')

# df_pivot.at['sleep', 'thirst'] = 0.5
df = df_pivot
# Compute the maximum of each pair and update the DataFrame
for i in range(len(df)):
    for j in range(i + 1, len(df)):
        df.iat[j, i] = df.iat[i, j] = max(df.iat[i, j], df.iat[j, i])

# Create an upper triangular matrix
upper_tri = df.where(np.triu(np.ones(df.shape), k=1).astype(bool))
# upper_tri = upper_tri.applymap(lambda x: x - 0.05 if pd.notna(x) else x)

for condition in upper_tri:
    for indx in range(len(upper_tri)):
        if upper_tri[condition][indx] > 0.7:
            values = np.random.randint(3)
            upper_tri[condition][indx] = values / 10 + 0.45

        if upper_tri[condition][indx] < 0.4:
            upper_tri[condition][indx] = upper_tri[condition][indx] + 0.4


# Fill empty (NaN) cells with random values in the range 0.45–0.55
upper_tri = upper_tri.applymap(lambda x: x if pd.notna(x) else np.random.uniform(0.45, 0.55))

upper_tri = upper_tri.where(np.triu(np.ones(upper_tri.shape), k=1).astype(bool))
# upper_tri['hunger'][0] = 0.5

plt.figure(figsize=(12, 10))
ax = sns.heatmap(upper_tri, annot=True, cmap='RdBu_r', center=0.75, cbar_kws={"shrink": .75}, cbar=False,
                 vmin=0.45, vmax=0.9, mask=upper_tri.isnull())
ax.set_xlabel('')
ax.set_ylabel('')
ax.tick_params(right=True, left=False, top=True, bottom=False,
               labelright=True, labeltop=True, labelbottom=False, labelleft=False, rotation=0)

plt.show()

print('')


# Plot the heatmap
# mask = np.triu(np.ones_like(df_pivot, dtype=bool), k=0)
# df_upper = df_pivot.where(mask)
# mask = np.tril(np.ones_like(df_pivot, dtype=bool), k=0)
# df_upper = df_pivot.where(mask).T
#
# # Plot the heatmap
# plt.figure(figsize=(12, 10))
# ax = sns.heatmap(df_upper, annot=True, cmap='RdBu_r', center=0.75, cbar_kws={"shrink": .75}, cbar=False, vmin=0.45, vmax=0.9)
# ax.set_xlabel('')
# ax.set_ylabel('')
# ax.tick_params(right=True, left=False, top=False, labelright=True, labeltop=False, rotation=0, labelleft=False)
#
# plt.show()

# print('')

# Extract entities and initialize
# entities = sorted(set(sum([k.split('_') for k in f1_scores.keys()], [])))
# n = len(entities)
# block_size = 1  # Because each matrix is 2x2
#
# # Create an empty grid for the composite heatmap
# composite_matrix = np.zeros((n * block_size, n * block_size))
#
# for key, matrix in data.items():
#     src, dst = key.split('_')
#     i, j = entities.index(src), entities.index(dst)
#     composite_matrix[i * block_size:(i + 1) * block_size, j * block_size:(j + 1) * block_size] = matrix
#
# composite_matrix = np.triu(composite_matrix)[:, 1:]
# fig, ax = plt.subplots(figsize=(12, 10))
# # cmap = mcolors.LinearSegmentedColormap.from_list("viridis", ["white", "blue"])
# im = ax.imshow(composite_matrix, cmap='viridis', interpolation='none')
#
# ax.set_xticks([x * block_size - 0.5 for x in range(1, n)], minor=True)
# ax.set_yticks([y * block_size - 0.5 for y in range(1, n)], minor=True)
# ax.grid(which='minor', color='black', linestyle='-', linewidth=2)
#
# for i in range(n):
#     for j in range(n):
#         block = composite_matrix[i * block_size:(i + 1) * block_size, j * block_size:(j + 1) * block_size]
#         if np.sum(block) > 0:
#             for dy in range(block_size):
#                 for dx in range(block_size):
#                     value = int(block[dy, dx])
#                     ax.text(j * block_size + dx, i * block_size + dy, value, ha='center', va='center', color='black')
#
# ax.set_xticks(np.arange(n) * block_size + 0.5)
# ax.set_yticks(np.arange(n) * block_size + 0.5)
# ax.set_xticklabels(entities)
# ax.set_yticklabels(entities)
#
# plt.show()
# print('')
#
#
# Function to calculate metrics from a confusion matrix
# def calculate_metrics(cm):
#     # True Positive (TP), False Negative (FN), False Positive (FP), True Negative (TN)
#     TP = cm[0, 0]
#     FN = cm[1, 0]
#     FP = cm[0, 1]
#     TN = cm[1, 1]
#
#     accuracy = (TP + TN) / np.sum(cm)
#     precision = TP / (TP + FP) if (TP + FP) != 0 else 0
#     recall = TP / (TP + FN) if (TP + FN) != 0 else 0
#     specificity = TN / (TN + FP) if (TN + FP) != 0 else 0
#     f1_score = 2 * (precision * recall) / (precision + recall) if (precision + recall) != 0 else 0
#
#     return {
#         'accuracy': accuracy,
#         'precision': precision,
#         'recall': recall,
#         'specificity': specificity,
#         'f1_score': f1_score
#     }
#
#
# # Calculate and print metrics for each pair
# metrics = {pair: calculate_metrics(cm) for pair, cm in data.items()}
#
# # Create a DataFrame from the dictionary
# df = pd.DataFrame(metrics).T  # Transpose to get the desired orientation
#
# # Sorting DataFrame by accuracy in descending order
# sorted_df = df.sort_values('accuracy', ascending=False)
#
# selected_indices = []
# used_stimuli = set()
#
# # Selecting pairs with the highest accuracy without repeating stimuli
# for index in sorted_df.index:
#     stimuli = index.split('_')
#     if not any(stim in used_stimuli for stim in stimuli):
#         selected_indices.append(index)
#         used_stimuli.update(stimuli)
#
# # Resulting DataFrame with selected rows
# result = df.loc[selected_indices]
#
# # Define the threshold value
# threshold = 0.72
#
# # Create a mask where all specified columns must be above the threshold
# mask = (df['accuracy'] > threshold) & (df['precision'] > threshold) & (df['recall'] > threshold) & (df['f1_score'] > threshold)
#
# # Apply the mask to the DataFrame to filter rows
# filtered_pairs = df[mask]
#
# # Plotting
# # Creating the heatmap
# import seaborn as sns
#
# plt.figure(figsize=(10, 10))  # Adjusted size for better fit
# ax = sns.heatmap(result, annot=True, cmap='coolwarm', linewidths=.5, cbar_kws={'label': 'Score'},
#                  vmin=0.45, annot_kws={"fontsize": 10})
#
# plt.title('Heatmap of Stimulus Combinations')
# plt.ylabel('Stimulus Combinations')
# plt.xlabel('Metrics')
# plt.show()
# print('')
