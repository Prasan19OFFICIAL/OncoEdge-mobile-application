@echo off
cd /d "%~dp0"
set ONCOEDGE_HOST=127.0.0.1
set ONCOEDGE_WORKER_KEY=local-worker-demo-access-only
set ONCOEDGE_CLINIC_KEY=local-clinic-demo-access-only
set ONCOEDGE_DISTRICT_KEY=local-district-demo-access-only
echo OncoEdge local demo - Node.js 24 or later is required.
echo Open http://127.0.0.1:8787/ for both workspaces.
echo Clinic key: local-clinic-demo-access-only
echo Worker sync key: local-worker-demo-access-only
echo District key: local-district-demo-access-only
echo Keep this window open. These keys are for a local synthetic demonstration.
node server/index.mjs
pause
