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
SECRET = 'sp=racwdl&st=2025-09-24T17:20:18Z&se=2025-10-01T01:35:18Z&spr=https&sv=2024-11-04&sr=c&sig=pUvHHi6rwsU%2FhGXtI1ZbDwseUcCLDl%2BYE1r93%2B6NLyU%3D';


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
