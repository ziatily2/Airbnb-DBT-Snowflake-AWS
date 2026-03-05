CREATE FILE FORMAT IF NOT EXISTS csv_format
  TYPE = 'CSV' 
  FIELD_DELIMITER = ','
  SKIP_HEADER = 1
  ERROR_ON_COLUMN_COUNT_MISMATCH = FALSE;

  SHOW FILE FORMATS;

  
CREATE OR REPLACE STAGE snowflakestage
FILE_FORMAT = csv_format
URL='s3://ilyasnowbucket/source/';

SHOW STAGES;

COPY INTO BOOKINGS
FROM @snowflakestage
FILES=('bookings.csv')
CREDENTIALS=(aws_key_id = '', aws_secret_key = '');

COPY INTO LISTINGS
FROM @snowflakestage
FILES=('listings.csv')
CREDENTIALS=(aws_key_id = '', aws_secret_key = '');

COPY INTO HOSTS
FROM @snowflakestage
FILES=('hosts.csv')
CREDENTIALS=(aws_key_id = '', aws_secret_key = '');

