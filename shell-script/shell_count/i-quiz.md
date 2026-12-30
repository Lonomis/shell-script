# Pipeline quiz

cut -d: -f7 /tmp/passwd_test | uniq -c

1 /bin/bash
3 /usr/sbin/nologin
1 /bin/sync
1 /bin/bash
1 /bin/zsh
1 /usr/sbin/nologin

Reason: It does not sort before calling uniq -c. So the count list comes out as unsorted.

cut -d: -f7 /tmp/passwd_test | sort -rn | uniq -c

4 /usr/sbin/nologin
1 /bin/zsh
1 /bin/sync
2 /bin/bash

Reason: It sort in reverse order and number before counting. So the count list comes out as sort by file without consider the count.

cut -d: -f7 /tmp/passwd_test | sort | uniq -c | sort

1 /bin/sync
1 /bin/zsh
2 /bin/bash
4 /usr/sbin/nologin

Reason: It sort before count and sort again, but it does not sort with descending order. So the biggest count number is in the last order.


cut -d: -f1 /tmp/passwd_test | sort | uniq -c | sort -rn

1 www
1 test
1 sys
1 sync
1 root
1 golf
1 daemon
1 bin

Reason: It grab the first field instead of seventh field. So the owner comes out instead.
