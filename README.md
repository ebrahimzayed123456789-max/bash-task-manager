# Linux Process Management Task

## 1. Launch the background process
cat /dev/zero > /dev/null &

## 2. Display detailed process information
ps -fp 4187

## 3. Save process info to file
ps -fp 4187 > process_info.txt

## 4. Change process priority
renice 14 -p 4187

## 5. Verify new niceness value
ps -o pid,ni,cmd -p 4187 >> process_info.txt

## 6. Terminate the process
kill 4187

## 7. Verify process termination
ps -p 4187
