#!/usr/bin/env bash

docker build -t timidity-builder .

docker cp $(docker create timidity-builder):/app/dist ./