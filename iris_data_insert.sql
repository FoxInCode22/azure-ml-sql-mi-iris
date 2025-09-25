CREATE TABLE IrisData (
    SepalLength FLOAT,
    SepalWidth FLOAT,
    PetalLength FLOAT,
    PetalWidth FLOAT,
    Species VARCHAR(50)
);

CREATE TABLE IrisPredictions (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    SepalLength FLOAT,
    SepalWidth FLOAT,
    PetalLength FLOAT,
    PetalWidth FLOAT,
	Species VARCHAR(50),
    Prediction FLOAT,
    PredictionDate DATETIME DEFAULT GETDATE()
);

CREATE MASTER KEY ENCRYPTION BY PASSWORD = 'StrongPassword!123';
GO


CREATE DATABASE SCOPED CREDENTIAL MyStorageCredential
WITH IDENTITY = 'SHARED ACCESS SIGNATURE',
SECRET = '<secret>';


CREATE EXTERNAL DATA SOURCE MyBlobStorage
WITH (
    TYPE = BLOB_STORAGE,
    LOCATION = 'https://azml8596740875.blob.core.windows.net/articles',
    CREDENTIAL = MyStorageCredential
);



BULK INSERT IrisData
FROM 'iris.csv'
WITH (
    DATA_SOURCE = 'MyBlobStorage',
    FORMAT = 'CSV',
    FIRSTROW = 2
);
