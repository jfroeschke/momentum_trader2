# database.R
#
# Functions for managing the DuckDB database connection
# for the momentum_trader project.


#' Connect to DuckDB database
#'
#' @param db_path Path to DuckDB database file
#'
#' @return DuckDB connection object
#'
connect_database <- function(
    db_path = "data/database/market_data.duckdb"
) {
  
  # Create directory if it does not exist
  db_dir <- dirname(db_path)
  
  if (!dir.exists(db_dir)) {
    dir.create(
      db_dir,
      recursive = TRUE
    )
  }
  
  con <- DBI::dbConnect(
    duckdb::duckdb(),
    db_path
  )
  
  return(con)
}


#' Disconnect from DuckDB
#'
#' @param con Database connection
#'
disconnect_database <- function(con) {
  
  DBI::dbDisconnect(
    con,
    shutdown = TRUE
  )
  
}


#' List database tables
#'
#' @param con Database connection
#'
list_tables <- function(con) {
  
  DBI::dbListTables(con)
  
}