# Project Workspace

## Welcome to the Workspace!

This is the primary directory for all your project development.

All files and folders you place in this directory on your local machine will be automatically available inside the running Docker container at ``/workspace``.

## Key Points:

* Shared Folder: This directory is a "shared volume" that links your computer (the "host") with the Docker container. Changes made here are reflected in both places instantly.

* Your Code Goes Here: Place all your MicroPython scripts (``.py`` files), firmware files, and other project assets in this directory.

* Persistent Storage: Anything you save here will remain on your local machine even after the Docker container is stopped and removed.
