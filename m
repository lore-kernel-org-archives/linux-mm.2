Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A1ED606A336
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 12:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vF+KThmH
Received: by kanga.kvack.org (Postfix)
	id C87B46B00EF; Sun,  6 Dec 2026 07:18:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C380F6B05B1; Sun,  6 Dec 2026 07:18:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B4DD06B05B2; Sun,  6 Dec 2026 07:18:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 99E2F6B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 07:18:04 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3249B1A0724
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 12:18:04 +0000 (UTC)
X-FDA: 85513460088.19.AF73E4E
Received: from mta0.migadu.com (out-130.mta0.migadu.com [91.218.175.130])
	by imf10.hostedemail.com (Postfix) with ESMTP id 20EC6C000D
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 12:18:01 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=vF+KThmH;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.130 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796559482;
	b=XlNukPf03jLW+6Gx8oET0KhnTG2L2LPGg/9QlGFm6UAJyZVvCGIvkK63+5koiRnuvDqb7E
	N8ZHk4KFNb+LhohPqbiVCLmfkSlpWk7pGjMeGLtqxEfzT+UXkM6kwc9g+e85jwELCfjam9
	V3iwjk+zGmYYFvKo+S9hEKmqsMFKKeI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796559482;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Ww1g5Wbn0ueY4+ehdDDe9DBQFotttS+EsRJoxUUPhhE=;
	b=lGM4An3n8NAe1pwY+dR3PjHjbel8n7BUUyxVWwmeZDQhHDMY3Og7zEtK4y6fjuCB9lIiwM
	OxvJWnM1DBwPjB9ZUkJAbC9SVaAa8Bwh9lad0m8eSXFVcTv381feN0J1EOWO9Z53cfkOrX
	D4wDWvQue+5eFpMTRkXBhhy25dtTYxY=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=vF+KThmH;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.130 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=lyyCLrE6fWbqm+soUaC60nhTpiWCk9FMqAYar386TPc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796559480; v=1; x=1797164280;
 b=vF+KThmHy7A2tT2HxVi+cpzkB5hYLCDTiThNvQY/eBpiu7EpzFLa0j1gxvy2FfMxiClvfgK5
 ai7yMW/xZc6poBl8n6jq0zaj+h2wK+GtZKKoFwfLWd0a4NJm6y7i6wwCjlrmi94s8iAwLQ3r22s
 a+NPN2794AofsMbQPCvePva0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id daf98e628f432fe5;
	Sun, 06 Dec 2026 12:18:00 +0000
X-Mizu-Trace-ID: daf98e628f432fe5
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sun, 06 Dec 2026 07:17:53 -0500
Subject: [PATCH] selftests/mm: allocate the charge_reserved_hugetlb pool on
 node 0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-fix-selftests-mm-hugetlb-rsvd-node0-v1-1-f52abae8e812@linux.dev>
X-B4-Tracking: v=1; b=H4sIAHBSFWsC/x2NwQqDMBAFf0X23IUkqFV/pfRQzVMXNEo2lYL47
 4Ye5zAzJymiQKkrToo4RGULGeyjoGH+hAksPjM542rrTM2j/FixjAmalNeV5++EtPQc9fAcNg/
 Dti37shnMs3KWcmmPyNr/8npf1w10EOJEdQAAAA==
To: Andrew Morton <akpm@linux-foundation.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Kurt Lin <lylin1023@gmail.com>, Mina Almasry <almasrymina@google.com>, 
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 20EC6C000D
X-Stat-Signature: 3n8dwpiehkq9ib76bby7ez7hhfh9wkdc
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796559481-240231
X-HE-Meta: U2FsdGVkX19wURfG73aaWPTeU6RivTEExWM6QDJxbV7htr3rYY1o/l0q6kWLthsufPYxdq5jtTXafoiR8MzfYlXfJtXD4ZecfNjAIn0r/lBWCQ7EZWuoZ933dd6DEDI5QKcvnU+12UzGlxClnHQk2cGYhraAM5pD+FAiecWEkSqUFkFxT7WhXoYNCB5ZFBQsMx4Z7lPhyAqLdmeo4/MiojdcCCxoktzJZrl90qaUhRLoHpdwLGo/kGgC8n1+2v2ktWAdSnbb4QwtZ5tupAfVNyO/xmlyo5ZuBGU0I8tJRhofcjxJY0jowLdPwB5cjvNjFq/M2N3HJ2rQ613L6YC9RQbbTaZJR+vaVvc8D4Z6RaqicSLv3rpTY80o1711C9J8Pw9n1Yx+C/OoMALuLTLxcKg5/PV7krW/BtQy3cPqAIbM57XNQcXeJHPLlpTl6V9rhuG4yMfFAkpYXrfJ84jiIR2n7AdBppfSB6BSuLnCXhL3BZgKbhLIE9xDo0tqVjQLSmC2TtczwpZ8huIAccEjZy+2jr2ecDeLrR2FMTruergsSxzoLF9A5kJ4LESUq6nbvsIe7uilVPNKR8934dIf2P30StnpszKk8PyVaMXixqlbIiqnwzXvwlXbU2yFkaL35bIvwuqx0YsjMhm687nz3UzJeMAn2e4497bZN3Sj5jmLP9UYRbUgMWPUkl3FFkcPpzBr/hWvM3RyM23njP96txEdvtstjl7p+mAwd2RAIoCOzwvhWBxL5SL6IAa6B/z8D5IRnWjrjRCtSrsEw7iw+vB5WM84dfWGILtjDTHPRREOIiCnDV/zeKhDw0SJlO2ZlZA2GxmogLbq6L+Uafl3hzudEkdxsYnVjIFVwJolkyLtje+VIH07JbK9g9TcBY3+eIk3q0EV2Ik3R3Xy7Hz7i+zPgdCkpI1Jgqt9sI5tnfiUWhAuuiAME3934LCMWGByafA64tQ2mzz3yx227zp
 XtTIXkLQ
 Ou6F3knhp24Tj+QpEx5T5TVX1ZIljv+JfDxeqWeOHNhAu81bSUaiYorC7j7Rlp6cyDbUzgt0VXHqXQTG9FyvVCDM2CQXcrbeLuKixbWGU14t0JK1/xcqAl8wsr94/ykddgr964CT/c7Quevl2fDxiSA2uYmtmEUqCUNkCOs7cpKdjVoZ92upl+288ns4NjfPR0oWvisS48k+f8r2jpHhvWOudhVfDPgc228tjFUhP7zqdy0RsynPHdhS88vnimk4Nu3vWvU9mbCrjbT9KShz7c3daTAq0V+oE1MCb9RmpTncHJssLBC/Rub2KJQ08XI5jq/Pe2UcPs0o1pIywV1L+moFnYkWbm7W4HWqMRZNJkgK0eIwyWeXo6zNvim5INtr+3C2+rfKsx9/wKZdLIzpJKaBBHkHnaXY+oulukoITFpTfnCsqoCoVAulZO7fds7gEND8+1Od16KoJ7tAY1h/zr5FYPHGxRz3v9pVCS4ewZ4awPxYKYJ/fgZnFDw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

setup_cgroup() restricts each test cgroup to CPU 0 and memory node 0
when the cpuset controller is enabled in the parent cgroup, while
run_test() and run_multiple_cgroup_test() size the pool through
/proc/sys/vm/nr_hugepages.

The global count spreads the pages over all nodes, and a reservation
made from a task confined to node 0 can only count the free pages there.
With 8 nodes, the 10 pages of the first case end up 1 or 2 per node, so
the 5 page reservation fails and the test stops:

  # write_to_hugetlbfs: Error mapping the file: Cannot allocate memory
  # ERROR: timeout waiting for /sys/fs/cgroup/hugetlb_cgroup_test/hugetlb.2MB.rsvd.current to become '10485760'
  # expected (10485760) != actual (0): Reserved memory not charged to reservation usage.
  not ok 9 charge_reserved_hugetlb.sh -cgroup-v2 # exit=1

Size the pool through the node 0 sysfs file instead, and fall back to
the global count where it does not exist.

Fixes: 29750f71a9b4 ("hugetlb_cgroup: add hugetlb_cgroup reservation tests")
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 tools/testing/selftests/mm/charge_reserved_hugetlb.sh | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index 65065b1377b24..4f50b8dddf5ec 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -112,6 +112,19 @@ else
         MB_DISPLAY=$MB
 fi
 
+# setup_cgroup() restricts the test cgroups to node 0, so take the pool from
+# there: the global count spreads it over all nodes.
+function set_nr_hugepages() {
+  local node0=/sys/devices/system/node/node0/hugepages
+  node0+=/hugepages-$((MB * 1024))kB/nr_hugepages
+
+  if [[ -w $node0 ]]; then
+    echo "$1" >$node0
+  else
+    echo "$1" >/proc/sys/vm/nr_hugepages
+  fi
+}
+
 function setup_cgroup() {
   local name="$1"
   local cgroup_limit="$2"
@@ -317,7 +330,7 @@ function run_test() {
   oom_killed=0
 
   echo nr hugepages = "$nr_hugepages"
-  echo "$nr_hugepages" >/proc/sys/vm/nr_hugepages
+  set_nr_hugepages "$nr_hugepages"
 
   setup_cgroup "hugetlb_cgroup_test" "$cgroup_limit" "$reservation_limit"
 
@@ -372,7 +385,7 @@ function run_multiple_cgroup_test() {
   oom_killed2=0
 
   echo nr hugepages = "$nr_hugepages"
-  echo "$nr_hugepages" >/proc/sys/vm/nr_hugepages
+  set_nr_hugepages "$nr_hugepages"
 
   setup_cgroup "hugetlb_cgroup_test1" "$cgroup_limit1" "$reservation_limit1"
   setup_cgroup "hugetlb_cgroup_test2" "$cgroup_limit2" "$reservation_limit2"

---
base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
change-id: 20261206-fix-selftests-mm-hugetlb-rsvd-node0-194b48c07521

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>


