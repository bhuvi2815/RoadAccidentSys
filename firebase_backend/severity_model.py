from sklearn.tree import DecisionTreeClassifier
import joblib

X = [
    [40, 20, 1],
    [80, 60, 2],
    [100, 90, 3],
    [60, 30, 1]
]
y = [1, 3, 4, 2]

model = DecisionTreeClassifier()
model.fit(X, y)

joblib.dump(model, "severity_model.pkl")