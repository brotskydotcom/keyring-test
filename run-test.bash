echo Building...
cargo build
echo Running...
DELAY_SECS=5 cargo run &
sleep 2
echo Dumping...
/c/Windows/procdump64a.exe -ma -o keyring-test /tmp/keyring-test.dmp
echo Grepping...
/c/Windows/strings64a.exe /tmp/keyring-test.dmp | grep -H -n super-duper-password
if [ $? == 0 ]; then
  echo TEST FAILED
else
  echo TEST SUCEEDED.
fi

