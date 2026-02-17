/*
You can use the sp_babelfish_configure stored procedure to control the settings of an escape hatch. 
Use the script to set the escape hatch to ignore or strict. If it's set to strict, 
Babelfish returns an error that you need to correct before continuing.
Learn more at https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/babelfish-strict.html
*/
EXECUTE sp_babelfish_configure '%', 'ignore', 'server'

execute sp_babelfish_configure 'explain_verbose', 'on', 'server';
GO