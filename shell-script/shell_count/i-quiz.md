# Pipeline quiz

cut -d: -f7 /tmp/passwd_test | uniq -c

1 /bin/bash
3 /usr/sbin/nologin
1 /bin/sync
1 /bin/bash
1 /bin/zsh
1 /usr/sbin/nologin

cut -d: -f7 /tmp/passwd_test | sort -rn | uniq -c

4 /usr/sbin/nologin
1 /bin/zsh
1 /bin/sync
2 /bin/bash

cut -d: -f7 /tmp/passwd_test | sort | uniq -c | sort

1 /bin/sync
1 /bin/zsh
2 /bin/bash
4 /usr/sbin/nologin


cut -d: -f1 /tmp/passwd_test | sort | uniq -c | sort -rn

1 www
1 test
1 sys
1 sync
1 root
1 golf
1 daemon
1 bin
