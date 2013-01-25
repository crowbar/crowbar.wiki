
=====&nbsp;&nbsp; =====&nbsp; =======================================================
Dell&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; SUSE&nbsp;&nbsp; Item
=====&nbsp;&nbsp; =====&nbsp; =======================================================

Code WorkFlow (see picture from Christoph to Simon)
1. Dev tool or github pull request made to Crowbar Account Repo
2. Jenkins detects changes and builds current+pull request
&nbsp; - Using Public OBS a set of packages and ISOs are generated for validation
3. Jenkins kicks new validation of new builds - this can be done concurrently
&nbsp; - For Public, this will be done in VMs
&nbsp; - For Dell and SUSE, these are on virtual or real hardware.
&nbsp; - Results of the test are updated into the pull request.
4. Human reviewer reviews code and once all the tests pass, the request is committed.
5. Otherwise from 4, pull request is cancelled and re-submit after fixes.

These can flow into Dell's and SUSE's internal code systems and repeat as needed.

Open Items:

TODO ITEMS: (now covered in <a href="https://trello.com/board/crowbar-2-0/50809fb54fa7ad9c1a000f4d">https://trello.com/board/crowbar-2-0/50809fb54fa7ad9c1a000f4d</a> )

0. Create new github account for "parent" repos
&nbsp; - DellCloudEdge and SUSECloud become conceptual children of new thing
1. Update Memberships of GitHub
&nbsp; - Add new membership - crowbar-core
&nbsp; - Add SUSE to crowbar-core membership
2. Packages - need to have methods to build
&nbsp; - deb - Dell will need to do this (with wished luck)
&nbsp; - SUSE RPM - SUSE Tree has this (SUSE)
&nbsp; - RedHat RPM - SUSE will help Dell
3. OBS public example projects for crowbar - SUSE has experience
&nbsp; - SUSE will start with a public set of projects for building crowbar dev tree (SUSE)
&nbsp; - Internal OBS instances for Dell and SUSE to build specific pieces. (Dell and SUSE)
&nbsp; - Private Repos need to be resolved (Dell)
4. Create Public Jenkins for public/virtual testing
&nbsp; - Will create public jenkins
5. GitHub watching script to drive differential builds to generate ISO/packages for use by follow-on jenkins jobs
&nbsp; - SUSE has some but they need tweaks for multi-pull-request sets (<a href="https://github.com/b4mboo/pullermann)">https://github.com/b4mboo/pullermann)</a>
6. Jenkins jobs to smoke test those outputs results are stored onto the pull requests
&nbsp; - Example Jenkins to update github with status of results - (Dell - Victor)
7. Create Community Trello Board (SUSE)
&nbsp; - Planning usage
&nbsp; - Status usage
8. Restive the document into Wiki (Simon)
9. Send out joint meet-up notices

LP&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - Minimal changes to CLI &amp; UI (this helps QA on testing)
DC&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - Deploy to OpenStack using Pull from Source (Folsom from Fred trunk)
HP&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - move to "SQL Barclamp" (in SUSE branch)

HP&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - Database Model is working (removed Chef as DB)
DC&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - Database Model can use SQLite (with plan to leverage SQL barclamp when installed)
HP&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - Networking subsystem updated

DC&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - available ISO (appliance, Dell-generated)
HP&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - available from packages / repositories (openSUSE) Installs &amp; appliance via SUSE Studio (openSUSE)

HP&nbsp;&nbsp; - Crowbar uses at least one CMDB (Chef)
LP&nbsp;&nbsp; - Cookbooks have _not_ been fully "de-crowbarized"
HP&nbsp;&nbsp; - Developer Documentation updated

LP&nbsp;&nbsp; - UEFI boot capability (new, but required for available hardware)
LP&nbsp; - Chef not required for installation (Chef barclamp?)

HP&nbsp; - Clean up all the FHS violations (<a href="https://github.com/dellcloudedge/crowbar/issues/833)">https://github.com/dellcloudedge/crowbar/issues/833)</a>
LP&nbsp;&nbsp; - fix partitioning issues (/ and /var must be separate - others?&nbsp; Scott thinks there is a standard to look at)&nbsp;&nbsp;

HP&nbsp;&nbsp; - Tempest barclamp included (in Betty)
HP&nbsp;&nbsp; - Automated test coverage of all exposed API functions (new)
HP&nbsp;&nbsp; - All models have unit tests (coverage %?)
HP&nbsp;&nbsp; - Metrics of coverage reporting
LP&nbsp;&nbsp; - integration tests (BDD)
HP&nbsp; - shared smoke tests (SUSE mkcloud / Dell smoke tests)


<b>Process Interlock</b>
&nbsp;&nbsp; * CI builds w/ integration test suite

&nbsp;&nbsp; * Process
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * Shared bug system
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * Shared working tracking system (task burn down tracking)
&nbsp;&nbsp; * Build Updates
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * Using Kiwi to create ISO or USB boot images


LP = low priority
HP = high priority
DC = don't care (from SUSE's PoV)


