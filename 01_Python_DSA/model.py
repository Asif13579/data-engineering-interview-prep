import joblib
from sklearn.linear_model import LinearRegression

model=LinearRegression()

model.fit(
    [[1],[2],[3],[4]],
    [20000,30000,40000,50000]
    )

joblib.dump(model,"salary_model.pk1")