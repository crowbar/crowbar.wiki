This document aims to cover current and future CI (Continuous Integration) infrastructure for automatically testing Crowbar.  The details of specific automated test code within the Crowbar repositories falls outside the scope of this document and is covered in [[Automated testing]].

## Existing CI infrastructure

* Dell Build Server runs through smoke test on every ISO 
   * Jenkins
   * deploys ISO into a virtual system of multiple nodes (5 node KVM environment)
   * OpenStack -> crowbar, nova controller, nova compute -> runs tempest to make sure Nova is working
   * Cloudera -> deploy's ClouderaManager
   * test of NTP, DNS, etc.
   * each barclamp has smoke tests that are run during the installation (which is part of smoke testing)
* SUSE Build Server
   * Jenkins builds a new cloud from scratch
   * Install the new builld onto a new VM and automatically config & install Crowbar using CLI
   * Using CLI, nodes are provisioned and proposals added
   * Perform basic operations like uploading, launching, etc

## Future plans

* License compliance 
* Validation on multiple platforms
* Question: Expectation that CI will test pending pull requests?