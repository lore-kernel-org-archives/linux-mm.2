Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93906606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=B3kWWwEY
Received: by kanga.kvack.org (Postfix)
	id 6D5836B05B0; Mon, 21 Dec 2026 22:31:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6ACDA6B05B2; Mon, 21 Dec 2026 22:31:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5EA636B05B3; Mon, 21 Dec 2026 22:31:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2E0DF6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:31:10 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9985EC01C2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:31:09 +0000 (UTC)
X-FDA: 85570193058.11.B8393B4
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	by imf14.hostedemail.com (Postfix) with ESMTP id C2B30100018
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:31:06 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=B3kWWwEY;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf14.hostedemail.com: domain of maxing.lan@bytedance.com designates 209.127.231.115 as permitted sender) smtp.mailfrom=maxing.lan@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797910268;
	b=AzcAX6ti8Sm0g48POd52Pe+57eFJJnB1t2OBMP7FdIzZznvjyNa8KucT459+LYlWlHrydk
	QHQlHg1bLNaF0MEh6JfpItz+JYpN7GDsEDq0uJX/CZGISSuoBI88oL6uYA6nztlPXtQxke
	PJJBWbbhZeLBKobIJOFGDE49nzeeMUw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797910268;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=yBjw4U99zKa8QxOk7OiNN2rurqKhOwXg98j1NkGxqJ8=;
	b=FOuL7v2tGqd1CQYhVMWcaX0hiZ3EIicKVw/A1uXA1jHyGM5OQqsECCJLBGtQFjdF38BB6I
	EgjD6q1wwvsobYSSXrFlD3w0CJzU1XKVFz4aW1lNQZI23IbCe1iH+NCgzJWZieN43gBlW7
	VzIOyKWkP2BTZUKxF8tgDRNhPmVtN5g=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=B3kWWwEY;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf14.hostedemail.com: domain of maxing.lan@bytedance.com designates 209.127.231.115 as permitted sender) smtp.mailfrom=maxing.lan@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797910261; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=yBjw4U99zKa8QxOk7OiNN2rurqKhOwXg98j1NkGxqJ8=;
 b=B3kWWwEYybC+wKkKLHWu3wFWdBvczRF2FIPneN7uFyS1frudbaFbhKLNtYrYXv0wTrLfX7
 trCRixKVsmLh6dXsivNbApwV79/yG5gNJroWZZDn6NtB/v8yolUSN0hGSaDFFiScx9zfu6
 cuRrd5SuHWg6/jZnBJYphsobYr41GWGdArDFGgkMq3/idbgNj1nybg0OHxhO41QeWoHmsM
 r2bNpZpxPHCBfpV6PsJzTENIH4NVLSjc98zVEcoXe7S+02Io57lN6FRaYKAfGJramjxnhO
 6kyc+E7jdlTwQ0bQYXSW817PZRtlDgyDkbAKOkiGIj+z6Bb781xtW1EuvfvcqQ==
X-Lms-Return-Path: <lba+26b29eef3+9157d8+kvack.org+maxing.lan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261222113045.1416075-1-maxing.lan@bytedance.com>
Cc: "Jan Kara" <jack@suse.cz>, "Zhang Yi" <yi.zhang@huawei.com>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Vlastimil Babka" <vbabka@kernel.org>, 
	"Jonathan Corbet" <corbet@lwn.net>, <linux-ext4@vger.kernel.org>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
From: "Xing Ma" <maxing.lan@bytedance.com>
Subject: [PATCH] ext4: respect vfs_cache_pressure in extent status shrinker
To: "Theodore Ts'o" <tytso@mit.edu>, "David Hildenbrand" <david@kernel.org>
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Date: Tue, 22 Dec 2026 11:30:45 +0800
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: q8k3kypgtk4udjjei3hhy8aegkjgxomf
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C2B30100018
X-HE-Tag: 1797910266-261610
X-HE-Meta: U2FsdGVkX1//HYF65B8yoNNwNevmvcIa0aFFH2gcAqCRk47IVd8rcB1ooz3SyBa+DtdN6eLkkABR8xUlwZ2nTxtpwGJaPBKE4JeePC2g9L6PwCGMzTe8bkS7N/GyZ09f9sgRJV3xe7yPtvF7vdgkCGxyxYWsV18rojn4jkhlzfCkkGoAYy4wPmYxXY9dBozRnsr5pw86sYjq8jy9HBfTVNYd9eL+ZuBVF1oj1dib0iJfd3asix3dDJjAatQ8Gkw0dsaC5f7JMlZyuN6Pqrdpgd3SF8rdJ5bV0CEL2yt5P5AY/yJt6uz3gaKwgBa4nZ655jVIztFzCRkrX31UWgI3BNiCsYkYRmQCp9/iX6PDbDHXaPJwre/3oRHEfWvbJPm1Ebv/xspFuaDIZ4GiFkrg1ITws+sHEhJ44YVLx9uUrrmLJYL7joaxIakVEK/DahXPlnSESe6ke6IdxnnVaRqGhscwTOOpXlcq7rLLObc9P3At872pn1xAfy8SHrUzk+tDa7kUAp3UEzLqjkKfbyTBl5cMtrjiMMTOQ4NwB0TOY+TUOHubxF20ioe+wVexf0Xvm0EJbcdjd75cys3tEHsKRuXE0lheXRIz2sPdV1PWVEqpmPXGYS8v0H6llyg5W5coWUanlc9nvsEsOnMtomt3ODwRVwjzGjOIxUF+Cu+okmt7x5AyFHxQ59RC7ujd9uUFOcVdFht1EsGR2KBrM34SsOSAAboxfHqiLrBfe4hSRuEgbE0y7Q1c32212IIjYwbxDHQfcaOS12a7hYmqX2buMLOfIuP5/UroX0eDcHBJebw6EXfcdfMnlzOmxO/80Z/R7r5A7zhQzdBzR3H2hwZWQMdSstZPcqKXMI28EXIQ+pnfdIQrbLvxrqfNXS5EJOVs8kFV4tPL5lFC9yDSEojk85iFBPi079ShJv8dXyghPPBzK84SvN0f7jC6u/mXKQGPyUJIDyLv9XMdieGJ7UL
 DL+zeChS
 M3vZ8Lg9d6q8ryMpsb8rEyxnjZzR8genUlGEp16ZMB48dUe1yJTVYs5GwlfBafPfgJFvUO/OQU02istQ1muMDioubjooYWKoqEh7uErBpDJ4vIw8lDNxnmV2H4BMK0egGV//83i1ypGB/ShotODfYV0hlWsz07vOGLtPuMTi/ny90r21G3oDZR6m3ieC0Ed+G01XvwHLZBdrwbeAiDyjdR/VMJJ1SS3XQHBNdPnRuq7BvsVXHOVtTqYIH4UGjhImtBqI8fhGR84nFFRiRcc3SWARftu3dWSvYiIX+GbJ2QVS7N2MVKmjz4RS3XrYILt88a0iuRlWs/AWmn4UMsW0U3rQAQYB/+ZP4j2xu7Rpzf69xQ6ejUCPXVkc7V0EwFidAIIaLPb8cFum+tgfuLsf46ipcrhxfuUsdn/S8q+XzwVMNpv95C+u4PC1ipJcUesxMA6RO9iLOGKn/FjoNUm3pstJsyEfMIANFuVobTP2ThXd7gyk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

super_cache_count() and other filesystem metadata shrinkers
(dqcache_shrink_count(), gfs2_qd_shrink_count(),
nfs_access_cache_count(), and nfs4_xattr_*_count()) scale their reported
freeable counts via vfs_pressure_ratio() so vm.vfs_cache_pressure and
vm.vfs_cache_pressure_denom govern metadata reclaim relative to page
cache reclaim.

ext4_es_count() currently returns the raw reclaimable count directly and
ignores vm.vfs_cache_pressure. When an administrator lowers
vm.vfs_cache_pressure to retain filesystem metadata across buffered-read
churn, super_cache_count() retains ext4 inodes while ext4_es_shrinker
keeps evicting their extent status mappings at the default rate. For
fragmented files with external extent-tree blocks (depth >= 1),
subsequent lookups miss in the extent status tree and must re-walk the
extent tree (issuing synchronous 4 KiB leaf reads when the underlying
block-device buffer heads are also cold). Conversely, raising
vm.vfs_cache_pressure above vm.vfs_cache_pressure_denom does not
increase extent status reclaim pressure.

Scale the object count returned by ext4_es_count() with
vfs_pressure_ratio(). At the default vm.vfs_cache_pressure=100 and
vm.vfs_cache_pressure_denom=100, behavior is unchanged.

Behavior and compatibility notes:
- Zero pressure (vm.vfs_cache_pressure = 0): vfs_pressure_ratio()
  returns 0, so MM reclaim and slab dropping (drop_caches=2 or 3) skip
  ext4_es_shrinker (shrinker debugfs "scan" still invokes scan_objects()
  directly). Unlike unused inodes, open files keep their inode pinned
  regardless of vfs_cache_pressure; previously ext4_es_shrinker still
  reclaimed rebuildable written/unwritten/hole ES entries from open
  inodes at pressure=0, whereas with this change open fragmented files
  retain their extent_status slab under MM reclaim and drop_caches=2/3,
  matching super_cache_count() and the OOM warning in
  Documentation/admin-guide/sysctl/vm.rst (updated accordingly).
- Scope and small counts: s_es_shrinker is a global per-superblock
  shrinker (not memcg- or NUMA-aware), matching dqcache_shrink_count().
  When the approximate central count satisfies nr * pressure < denom,
  integer truncation returns 0 and do_shrink_slab() skips that
  superblock before reading nr_deferred, matching per-superblock
  super_cache_count().
- High pressure and observability: ext4_es_scan() already accounts
  sc->nr_scanned and returns SHRINK_STOP when nr_scanned == 0.
  trace_ext4_es_shrink_count() keeps reporting unscaled es_stats_shk_cnt
  for consistency with ext4_es_shrink_scan_enter/exit and
  /proc/fs/ext4/<dev>/es_shrinker_info, while debugfs "count" shows the
  scaled value and mm_shrink_slab_start logs scaled freeable when > 0.
- KUnit: update test_es_shrinker_ages_referenced_and_keeps_delayed() to
  assert both raw percpu_counter_read_positive(shk_cnt) == 4 (keeping
  delayed-extent exclusion verified even if vfs_pressure_ratio(4UL)
  truncates to 0 at pressure < 25) and count == vfs_pressure_ratio(4UL).

Verified in a 1 GiB / 4 vCPU KVM guest (slab_nomerge, 4 KiB ext4 on
/dev/vdb, cold buffered-read churn on separate /dev/vdc):
- 400 open depth-1 fragmented files (400 written extents + 399 holes
  each, 2 external 4 KiB leaves/file = 800 leaves, 319,202 ES entries,
  12.2 MiB extent_status slab), 3.6 GiB churn, then 800 seeded-random
  O_DIRECT 4 KiB probes (1/leaf, 3 repeats each):
  - Unpatched p=10: 867-6,627 ES retained (97.9%-99.7% evicted), ES
    misses 751/790/791 (mean 777); p=100: 867-1,251 retained, misses
    800/791/791; p=200: 867-1,123 retained, misses 791/791/791.
  - Patched p=10: 141,923-229,859 ES retained (5.5-8.8 MiB, 44%-72%),
    ES misses 132/258/216 (mean 202 vs 777, -74%). When leaf buffers
    were evicted from bdev cache, each avoided ES miss avoided a
    synchronous 4 KiB ext4_ext_load_extent read (132 vs 751 reads on
    rep=0); when leaf buffers remained uptodate in bdev cache,
    ext4_ext_load_extent was 0-3 and wall time was within noise.
  - Patched p=100: 355-1,507 retained, misses 796/800/791 (matches
    unpatched).
  - Patched p=200: 0-355 retained (318,847-319,202 shrunk).
- Closed-file check (same 400 files at p=10): 175,971 vs 1,891 ES
  retained (219 vs 789 misses) with inodes preserved.
- Heavy open-file anon pressure (500 open files x 1,000 extents =
  998,502 ES, 38.1 MiB slab):
  - Patched p=10: 500 MiB private anon reclaimed 260,223 ES;
    drop_caches=2 reclaimed 705,408 more (leaving 32,871 from
    drop_slab()'s freed >> shift exit under 10% scaling); 550 MiB
    pressure reclaimed all 998,502 ES.
  - Patched p=0: 0 ES reclaimed under anon pressure or drop_caches=2
    (38.1 MiB pinned).
- KUnit ext4_extents_status_test: 33/33 passed.

Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
 Documentation/admin-guide/sysctl/vm.rst | 5 +++++
 fs/ext4/extents_status-test.c           | 4 +++-
 fs/ext4/extents_status.c                | 3 ++-
 3 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/vm.rst b/Documentation/admin-guide/sysctl/vm.rst
index 3cb0138e850c1..cb53d48d932d2 100644
--- a/Documentation/admin-guide/sysctl/vm.rst
+++ b/Documentation/admin-guide/sysctl/vm.rst
@@ -1151,6 +1151,11 @@ find freeable directory and inode objects. When vfs_cache_pressure equals
 (10 * vfs_cache_pressure_denom), it will look for ten times more freeable
 objects than there are.
 
+Filesystem metadata shrinkers such as VFS/GFS2 quotas, NFS access and xattr
+caches, and ext4's extent status cache also scale their reported counts with
+this setting and are skipped by memory reclaim and slab cache dropping
+(drop_caches=2 or 3) when vfs_cache_pressure=0.
+
 Note: This setting should always be used together with vfs_cache_pressure_denom.
 
 vfs_cache_pressure_denom
diff --git a/fs/ext4/extents_status-test.c b/fs/ext4/extents_status-test.c
index 825d12513e4af..243245e688524 100644
--- a/fs/ext4/extents_status-test.c
+++ b/fs/ext4/extents_status-test.c
@@ -6,6 +6,7 @@
 #include <kunit/test.h>
 #include <kunit/test-bug.h>
 #include <kunit/static_stub.h>
+#include <linux/dcache.h>
 #include <linux/fs_context.h>
 #include <linux/seq_file.h>
 
@@ -1488,8 +1489,9 @@ test_es_shrinker_ages_referenced_and_keeps_delayed(struct kunit *test)
 	 * (which uses percpu_counter_read_positive) sees all 4 extents on SMP.
 	 */
 	percpu_counter_set(shk_cnt, percpu_counter_sum_positive(shk_cnt));
+	KUNIT_EXPECT_EQ(test, percpu_counter_read_positive(shk_cnt), (s64)4);
 	count = es_shrinker_count(ctx, &sc);
-	KUNIT_EXPECT_EQ(test, count, 4UL);
+	KUNIT_EXPECT_EQ(test, count, vfs_pressure_ratio(4UL));
 
 	/*
 	 * First scan (nr_to_scan = 5):
diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index b7fb8502f9d46..fc6c39b12eddf 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -10,6 +10,7 @@
  *
  * Ext4 extents status tree core functions.
  */
+#include <linux/dcache.h>
 #include <linux/list_sort.h>
 #include <linux/proc_fs.h>
 #include <linux/seq_file.h>
@@ -1769,7 +1770,7 @@ static unsigned long ext4_es_count(struct shrinker *shrink,
 	sbi = shrink->private_data;
 	nr = percpu_counter_read_positive(&sbi->s_es_stats.es_stats_shk_cnt);
 	trace_ext4_es_shrink_count(sbi->s_sb, sc->nr_to_scan, nr);
-	return nr;
+	return vfs_pressure_ratio(nr);
 }
 
 static unsigned long ext4_es_scan(struct shrinker *shrink,

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.39.5

