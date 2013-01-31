
=====   =====  =======================================================
Dell       SUSE   Item
=====   =====  =======================================================

Code WorkFlow (see picture from Christoph to Simon)
1. Dev tool or github pull request made to Crowbar Account Repo
2. Jenkins detects changes and builds current+pull request
  - Using Public OBS a set of packages and ISOs are generated for validation
3. Jenkins kicks new validation of new builds - this can be done concurrently
  - For Public, this will be done in VMs
  - For Dell and SUSE, these are on virtual or real hardware.
  - Results of the test are updated into the pull request.
4. Human reviewer reviews code and once all the tests pass, the request is committed.
5. Otherwise from 4, pull request is cancelled and re-submit after fixes.

These can flow into Dell's and SUSE's internal code systems and repeat as needed.

Open Items:

TODO ITEMS: (now covered in <a href="https://trello.com/board/crowbar-2-0/50809fb54fa7ad9c1a000f4d">https://trello.com/board/crowbar-2-0/50809fb54fa7ad9c1a000f4d</a> )

0. Create new github account for "parent" repos
  - DellCloudEdge and SUSECloud become conceptual children of new thing
1. Update Memberships of GitHub
  - Add new membership - crowbar-core
  - Add SUSE to crowbar-core membership
2. Packages - need to have methods to build
  - deb - Dell will need to do this (with wished luck)
  - SUSE RPM - SUSE Tree has this (SUSE)
  - RedHat RPM - SUSE will help Dell
3. OBS public example projects for crowbar - SUSE has experience
  - SUSE will start with a public set of projects for building crowbar dev tree (SUSE)
  - Internal OBS instances for Dell and SUSE to build specific pieces. (Dell and SUSE)
  - Private Repos need to be resolved (Dell)
4. Create Public Jenkins for public/virtual testing
  - Will create public jenkins
5. GitHub watching script to drive differential builds to generate ISO/packages for use by follow-on jenkins jobs
  - SUSE has some but they need tweaks for multi-pull-request sets (<a href="https://github.com/b4mboo/pullermann)">https://github.com/b4mboo/pullermann)</a>
6. Jenkins jobs to smoke test those outputs results are stored onto the pull requests
  - Example Jenkins to update github with status of results - (Dell - Victor)
7. Create Community Trello Board (SUSE)
  - Planning usage
  - Status usage
8. Restive the document into Wiki (Simon)
9. Send out joint meet-up notices

LP        - Minimal changes to CLI &amp; UI (this helps QA on testing)
DC       - Deploy to OpenStack using Pull from Source (Folsom from Fred trunk)
HP       - move to "SQL Barclamp" (in SUSE branch)

HP       - Database Model is working (removed Chef as DB)
DC       - Database Model can use SQLite (with plan to leverage SQL barclamp when installed)
HP       - Networking subsystem updated

DC       - available ISO (appliance, Dell-generated)
HP       - available from packages / repositories (openSUSE) Installs &amp; appliance via SUSE Studio (openSUSE)

HP   - Crowbar uses at least one CMDB (Chef)
LP   - Cookbooks have _not_ been fully "de-crowbarized"
HP   - Developer Documentation updated

LP   - UEFI boot capability (new, but required for available hardware)
LP  - Chef not required for installation (Chef barclamp?)

HP  - Clean up all the FHS violations (<a href="https://github.com/dellcloudedge/crowbar/issues/833)">https://github.com/dellcloudedge/crowbar/issues/833)</a>
LP   - fix partitioning issues (/ and /var must be separate - others?  Scott thinks there is a standard to look at)  

HP   - Tempest barclamp included (in Betty)
HP   - Automated test coverage of all exposed API functions (new)
HP   - All models have unit tests (coverage %?)
HP   - Metrics of coverage reporting
LP   - integration tests (BDD)
HP  - shared smoke tests (SUSE mkcloud / Dell smoke tests)


<b>Process Interlock</b>
   * CI builds w/ integration test suite

   * Process
      * Shared bug system
      * Shared working tracking system (task burn down tracking)
   * Build Updates
      * Using Kiwi to create ISO or USB boot images


LP = low priority
HP = high priority
DC = don't care (from SUSE's PoV)


