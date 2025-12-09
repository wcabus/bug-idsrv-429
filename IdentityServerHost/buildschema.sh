#!/bin/bash

rm -rf "Data/Migrations"

dotnet ef migrations add Grants -c PersistedGrantDbContext -o Data/Migrations/PersistedGrantDb
dotnet ef migrations add Users -c ApplicationDbContext -o Data/Migrations/ApplicationDb

dotnet ef migrations script -c PersistedGrantDbContext -o Data/Migrations/PersistedGrantDb.sql