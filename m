Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 138CC606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jDQfvErg
Received: by kanga.kvack.org (Postfix)
	id A0F7A6B05B7; Mon,  7 Dec 2026 21:36:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E70E6B05B8; Mon,  7 Dec 2026 21:36:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8FDE86B05B9; Mon,  7 Dec 2026 21:36:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5C2D76B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:36:30 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C009EA0AF5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:36:29 +0000 (UTC)
X-FDA: 85519252098.10.F0309DA
Received: from mta0.migadu.com (out-35.mta0.migadu.com [91.218.175.35])
	by imf25.hostedemail.com (Postfix) with ESMTP id CE00FA000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:36:27 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jDQfvErg;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf25.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.35 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796697388;
	b=hSTQWGPrT4YMP9fLVtpeg2/tD7SEC7iyfc+0KhEKPli+aRXfim9dGlIWqAAiOSLXJGjRva
	B9jcrkvZjCP9YhObsUJ4voLiu6Zhel2P/xd7ayPWAS3gYnz2GW9JfBmUFz2nDFb45wMned
	euMJ8Z1gxjmWNhS0FHQpb3kTziZ4qTA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796697388;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=af+PYif8rCzLP75t8dmgfPNe6Q/UzNQms2lXbxie7Nw=;
	b=RVQ/Hj7wwDSYQeCdLtBaKuTzJnoSH6eImiS02zLaPj4XB0c+u48FkZp6pMh07hROQNicGw
	8d0M7G6v6O/E5r8SW+06F43oNWc333SNz2h7NUfP77bZYRX7mcLex+sSpJYqXnGcUZIES1
	9aseejW8LF+Q4uEMcSUb6W49nCMNZzo=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jDQfvErg;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf25.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.35 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=FjHdwhlnKaEZnYMau2h7Xy65/v3580ZEGNJGpfwAwXY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796697386; v=1; x=1797302186;
 b=jDQfvErg+RqFgUcNt07XyNPG5TNhXwA1rEl86a36ILGWtZXD38AAWixKOeVw5psg4r6+nMaf
 lp1f1r0Mck/aMtjN4leL6wQMPrCK4zIzN62v+rHKPAEXL9uVEkrl04ZLATutjI0vmfs2Y8w8JfK
 s6CFVH6EP0+sZpM5ZElI5S8c=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 62396d4743527cb4;
	Tue, 08 Dec 2026 02:36:26 +0000
X-Mizu-Trace-ID: 62396d4743527cb4
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 07 Dec 2026 21:36:18 -0500
Subject: [PATCH v2] selftests/mm: allocate the charge_reserved_hugetlb pool
 on node 0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-fix-selftests-mm-hugetlb-rsvd-node0-v2-1-5f7f9fd2c12a@linux.dev>
X-B4-Tracking: v=1; b=H4sIACFtF2sC/5WNQQ6CMBBFr0K6dkxnAoiuvIdhAXSAJlBMpzQYw
 t2t3MDl+8l/b1fC3rKoR7Yrz9GKXVwCumSqGxs3MFiTWJGmEkmX0NsNhKc+sASBeYZxHThMLXi
 JBtxiWAPe8zavOn0rCFUyvT2n21l51YlHK2HxnzMa8bf+548ICH1BTdtwxRXSc7Ju3a6Go6qP4
 /gCx3DKLdYAAAA=
To: Andrew Morton <akpm@linux-foundation.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Kurt Lin <lylin1023@gmail.com>, Mina Almasry <almasrymina@google.com>, 
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0
X-Stat-Signature: zre1ssfkpgkgt41mt3y75prbb8f1bbbs
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: CE00FA000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796697387-11144
X-HE-Meta: U2FsdGVkX19P3cQclmfP0DCy4G1JdBafIwajJW0cp5o1/6QH/am/Lsmgp8VHm/QSNcJVZShQ6gbIDSX/N1O9PbuwlcH0EaGfzwc70yKX7KH2HIAACmndR32ETMmXSMi2onsXGicNmoIcw1/7982bEVS7g4cfqvUjXSuRw2rLL/ajmTySLD8eVM/982zgML1KEp1L4cw3iDykZPiV5jrLvVwbCvcgX/L50VFqilbmQwM9ZaHDNZMFXnXXyis9oLmhydbdD0I3Zhq/8mUozkI9U3BIaZamAgupooCnxm41Of5qESqC2htV9LdHce1ZiLVKLJbdE9psBFvHXQXlK8Nc0q0t+Iz9Q5JcAp1REsBdc4S/xVvkAhU5Zz/JWJajVrJCJ8B/E4TjCTm7H+uQmiMEBfTMYTXkCn0nHXaId3CP/7GiM6ZkF8k5+7YyBTax5g6n7JD41DKv43/6xmNMEL4acGsKHngxfHJGRw6qiqOpcPLRsloXJrWIUR4x6A5ylprrfYjdEDz3V1K9CKwdvU/ye4V/l/7ST7gQ+/yCo8yKwUxzf2Cksafo6HKFw+oNjDNUxLUmdJVAqmIh9VmdoBbOi3rxRzNLxb9mrposO0TUHi20aj4DljVuZuf9b885JhkAhNs3g+0CyrLg5k8WJUnggzpbmv9uzQTdwWXjZuNhLEXhckmccpuBlSJmHbQJ0yq3w5I0H6hnpvEy+8ADaXkwbH59IFIM3OacH6MloH7/nKn1OvmSUGpa2+E13TeYxGpQiy/8fBypIcrZyIYnuOchVOzpQ8/I4fiFo/XfQS34KGyYApx5z26rhzJyLnZ6FYHo0wtKo/NQmK6SnDmq6XhreIiMRYWrthl6HQt/h/Y9VNR5rvOSK7aM9ki1j5XCN1Qcb8dx8tspm7h7Nd+P8owHKEmkipHI/eIy1k8ZZ2rjskFLREFw1aZwRu1RLPaKMXNL+lRHXoVQJwGjh7LQ0eh
 /bL437iG
 l0frv+MrrjqMMCyr1zu0WTwvqB6V4o4vrk8H9bKFizJoh6WhXmpBo6L1v0RN0SKPUUz1hF+P9xgnhyAVNNT+ZnyVv3wUcYE1nOE50ko0gdjjIsITiaYKeFKp1bg9DRCqaRp018XFAT8351jkqf83Fbr/JxQr/Qd/5GLRuSN1p63Q1UcWHKJ3rUpqLsfqSkqRXygczpis+cjCW+cQr5zb45Vew8lY+5wKlYRSD9tTac4vh7SGEKRQgGoYLJFqCfXig1frZKMvhxi4vt44eJkpP8tn0zvYx1Kb1IVg+R/CsmwoguApsSY9MFHwI0+VDNpMf6IJ8PruAN4ntbP5Mdzm//mWCuLfznykCHrCwLA82QhCGIAW+pVUcgPBh6yL8GP6PLyqEm1e9+kNlAXAWkM1+6hfRijEWVfii6Pa60lVtc+keVsBahln66JDkf4c4ChG1IFKjBgUNUeiHk+O/CArNih55js3W6EYRJFHiWxC4LefLJYqFHE6fWGTUolJAgADmWb02iewPOWmP3yM=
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

Size the pool through the node 0 sysfs file when the test cgroups get a
cpuset, and save and restore that same file on exit so the pages on the
other nodes stay as they were.

Fixes: 29750f71a9b4 ("hugetlb_cgroup: add hugetlb_cgroup reservation tests")
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V1 -> V2:
- Use node 0 only when the test cgroups get a cpuset (Sashiko review)
- Save and restore the pool through the file that sizes it (Sashiko review)

v1: https://lore.kernel.org/r/20261206-fix-selftests-mm-hugetlb-rsvd-node0-v1-1-f52abae8e812@linux.dev
---
 .../testing/selftests/mm/charge_reserved_hugetlb.sh | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index 65065b1377b24..546f97193e53f 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -16,9 +16,6 @@ if ! command -v killall >/dev/null 2>&1; then
   exit $ksft_skip
 fi
 
-nr_hugepgs=$(cat /proc/sys/vm/nr_hugepages)
-trap 'echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages' EXIT INT TERM
-
 fault_limit_file=limit_in_bytes
 reservation_limit_file=rsvd.limit_in_bytes
 fault_usage_file=usage_in_bytes
@@ -112,6 +109,20 @@ else
         MB_DISPLAY=$MB
 fi
 
+# setup_cgroup() confines the test cgroups to node 0 when they have cpuset,
+# so size the pool there: the global count spreads it over all nodes.
+nr_hugepages_file=/proc/sys/vm/nr_hugepages
+node0_file=/sys/devices/system/node/node0/hugepages
+node0_file+=/hugepages-$((MB * 1024))kB/nr_hugepages
+if [[ -w $node0_file ]] &&
+   { grep -qsw cpuset $cgroup_path/cgroup.subtree_control ||
+     [[ -e $cgroup_path/cpuset.mems ]]; }; then
+  nr_hugepages_file=$node0_file
+fi
+
+nr_hugepgs=$(cat $nr_hugepages_file)
+trap 'echo "$nr_hugepgs" > $nr_hugepages_file' EXIT INT TERM
+
 function setup_cgroup() {
   local name="$1"
   local cgroup_limit="$2"
@@ -317,7 +328,7 @@ function run_test() {
   oom_killed=0
 
   echo nr hugepages = "$nr_hugepages"
-  echo "$nr_hugepages" >/proc/sys/vm/nr_hugepages
+  echo "$nr_hugepages" >$nr_hugepages_file
 
   setup_cgroup "hugetlb_cgroup_test" "$cgroup_limit" "$reservation_limit"
 
@@ -372,7 +383,7 @@ function run_multiple_cgroup_test() {
   oom_killed2=0
 
   echo nr hugepages = "$nr_hugepages"
-  echo "$nr_hugepages" >/proc/sys/vm/nr_hugepages
+  echo "$nr_hugepages" >$nr_hugepages_file
 
   setup_cgroup "hugetlb_cgroup_test1" "$cgroup_limit1" "$reservation_limit1"
   setup_cgroup "hugetlb_cgroup_test2" "$cgroup_limit2" "$reservation_limit2"

---
base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
change-id: 20261206-fix-selftests-mm-hugetlb-rsvd-node0-194b48c07521

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>


