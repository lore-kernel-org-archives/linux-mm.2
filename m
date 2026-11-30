Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50B6060A2617
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 08:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pisnp.net header.i=@pisnp.net header.a=rsa-sha256 header.s=rs20260908 header.b=WK4TKQ0j
Received: by kanga.kvack.org (Postfix)
	id 2D2056B05B6; Mon, 30 Nov 2026 03:35:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A87F6B05B8; Mon, 30 Nov 2026 03:35:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1BE7C6B05B7; Mon, 30 Nov 2026 03:35:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7FDA06B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:35:53 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F403E8093A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:35:52 +0000 (UTC)
X-FDA: 85491127344.18.063BC64
Received: from www3605.sakura.ne.jp (www3605.sakura.ne.jp [49.212.243.145])
	by imf13.hostedemail.com (Postfix) with ESMTP id BE24D2000F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:35:50 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=pisnp.net header.s=rs20260908 header.b=WK4TKQ0j;
	dmarc=pass (policy=none) header.from=pisnp.net;
	spf=pass (imf13.hostedemail.com: domain of hiro@pisnp.net designates 49.212.243.145 as permitted sender) smtp.mailfrom=hiro@pisnp.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796027751;
	b=A7J0NtcbrZgq4FdBtBTkA5+b0eyOZH+IDaqiC8yhSGU3NKQR3820nVOq9V/dTcEftpQI0a
	VTI5EpJL+5nvkWLO9wddHXSk2p6t1V2naZzhaKqhpOAoMFBvxQJdQ0qMsYRODki+hTLvtq
	O+sPCFrX6PivlHPFbmKt+w2jEs4xieE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796027751;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ve4HGk3OLznBiOfxyv3finsr360G/+HhLGwq7V06OFA=;
	b=qXIh54pH2efvOBU9bAM3JRf/dl0u71r0/dPExFH0z5BZwnTEFo6avVQUrpNJb/oEzgoAUa
	anjVuNOIlP0xW9WkCFzHk8ff1scPqzC01X7ZXOUndycqAyW+1hrDYQQd5MNMDN+vOty5uL
	UEUo2NtbAD6HCskzMw39rEpYsAmoRu8=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=pisnp.net header.s=rs20260908 header.b=WK4TKQ0j;
	dmarc=pass (policy=none) header.from=pisnp.net;
	spf=pass (imf13.hostedemail.com: domain of hiro@pisnp.net designates 49.212.243.145 as permitted sender) smtp.mailfrom=hiro@pisnp.net
Received: from www3605.sakura.ne.jp (localhost [127.0.0.1])
	by www3605.sakura.ne.jp (8.16.1/8.16.1) with ESMTP id 6AU8Ys5n026397;
	Mon, 30 Nov 2026 17:34:54 +0900 (JST)
	(envelope-from hiro@pisnp.net)
Received: from hirotakay.c.googlers.com.com (57.134.185.35.bc.googleusercontent.com [35.185.134.57])
	(authenticated bits=0)
	by www3605.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6AU8YbfR026202
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
	Mon, 30 Nov 2026 17:34:53 +0900 (JST)
	(envelope-from hiro@pisnp.net)
DKIM-Signature: a=rsa-sha256; bh=ve4HGk3OLznBiOfxyv3finsr360G/+HhLGwq7V06OFA=;
        c=relaxed/relaxed; d=pisnp.net;
        h=From:Message-ID:To:Subject:Date;
        s=rs20260908; t=1796027694; v=1;
        b=WK4TKQ0jx7bjYgkuZ3uGscRlIMz1kLUpo304uHgP3JEsmIMeExc3+pyJqQ3Osqhl
         SEhgyhahxPP4iIBkjcSWiH/x5RiGZFd3bnURdsV2mkxNqxJmK76s+r7FIHgMm4G8
         UfuMZywl7YJex9ELaWLNIklFxKWVgNJQ4GuhuWOH8nzN63aMWFRFsk++7dPdeE0O
         hoNOBDyNyZTWqNvmGDveHJl6nVasxzR1lIxhjAfz2megMaOYGUeZikrmcZ/IArch
         KIwL6y2yGywu7b2ivvp+GYuueDVFYQbkEf1itrsKSZiz98s1v5VS5PLchHiBVB0E
         N5w3WqzLC1tMuBu+fiCwoQ==
From: Hirotaka Yamagata <hiro@pisnp.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-api@vger.kernel.org, "Liam R. Howlett" <liam@infradead.org>,
        Lorenzo Stoakes <ljs@kernel.org>, David Hildenbrand <david@kernel.org>,
        Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
        Steven Rostedt <rostedt@goodmis.org>,
        Masami Hiramatsu <mhiramat@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
        Roman Gushchin <roman.gushchin@linux.dev>,
        Shakeel Butt <shakeel.butt@linux.dev>, linux-kernel@vger.kernel.org,
        linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
        linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org,
        cgroups@vger.kernel.org, John Stultz <jstultz@google.com>,
        Minchan Kim <minchan@kernel.org>,
        Alexandre Marciano Gimenez <raging@google.com>,
        Tatsuyuki Ishi <ishitatsuyuki@google.com>
Subject: [RFC PATCH v1 4/4] mm/volatile: add PGPURGE vmstat counter and purge tracepoint
Date: Mon, 30 Nov 2026 17:34:07 +0900
Message-ID: <20261130083407.2669584-5-hiro@pisnp.net>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130083407.2669584-1-hiro@pisnp.net>
References: <20261130083407.2669584-1-hiro@pisnp.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Anti-Virus-Server: fsav113.rs.sakura.ne.jp
X-Virus-Status: clean
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: BE24D2000F
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 3f8a8xswq1efttd1oerky7wr34exipfc
X-HE-Tag: 1796027750-447257
X-HE-Meta: U2FsdGVkX19ehfnLtqVrE773mHyYfef/u/FOC9TROvO0c4UskeIo2hfhTNo9eruBMWr7D4ydyClyBb9hogN+BD2pSAHh/RH4JTPJwgU+4gy7zCEIh54BPyD4D6PL7cz/1pdBCXGisEnR25SaC7nnJNhjjLVR6vMh6h71hs5MSR/nntjG0Gu0X/odqbgEAutHlyDMOzNHvyCToFWU0zUn8v+39tLSYh3t8IpdZUN6tKAvObrODjGaHf3n/SuGKZJSUS4QSy8EnqBXm2Lb/LyNQ3ezMCn8Ukooga0J7oyQ6Vu3YlyXMlbycaCbF4fJp7XiZpWtQyI9LjLkX+S//yEaN7xlkBZJ4mBZ2jkXN3GXhP3ygpdH3FV4YozknnJQuAVDwnKp3HdplQiDrO5UyccgcGkrZel5wogWjR4hDbIiVJ/FI5EjzkhWafZgRSbBj7sJ4uly+Obx/fWr9ct2LUojnPHObo6fjkXna7fjXl5gjpIpT2GBEyBDPAq7khM8K3BDIjiZbjqr3nAb0fzNryd/89X2gpgC90LJhV8zT//xsutJewHzxA86ja5iBV4F+Hfmwb3RNycQeS1ypLXmXrOefferzY9RAWgXdTuWN/oR8e9qSDKzwrDOH0XCcxghO5CSe8Tu5LfDn/UnJ8SHP7xpnUm92/lyNabxfiuqsRalZ0i6SfmPuOZuBSp8qBP5X4NPXJ4qLwBXdZb89E7kGKCTHJaxsEFgI6jKcNmIjGeNioLhMwpWUMozS6J0Syn0cjquSO7kZfvoBbi4YY+dAWRpFOI1iaxH0egIqknaVtLYV/BroAq1T29/DFVOiKHvdiZDkDWFrHWCuBRaIiWLdmRJ1wjy+erku+dOWePcAdszuiPDzMVw3gEiKN/aAeZ0KdeH/sYwyBY/2/aTh27D5YfI/d1S/WfIPLGF1ZzAGJwjcLPusB0OM8SK/uPs0eTwEWgqt3b48kMx/QlZywThoYB
 g2Cgu6lA
 qDBBKG7abGAc1R7qW7iNTd/Fh5Wn+fFr/xlTspW1jAvObZoT25myOsGAfpjajEqDYxF1W8YhBYpW9+IwRqTxu/E+CJS+ykNSvr5hqReBxkOb3sTZgkdn2d8g1diHjkX8WyhoKs3MdWCQqErkeC3HoYZYUcaGtVuNPwirnHaAr0WORFQPcFHNyOmUNIbCaSVSeTvuk1WGIF6d051WcNPy2FvTJXYUWkNEO8gFsosePzqwc8AwLJn4pgp70HN8WwR+rUUIWWx1XNZjOkJtt4JBIxfwFnjUmm2Ixv4I0bOiB6cF9GFq9/VoP4WbkwbZsU/YhXk+fxWKzZN7n3G/QYeMNgZ6XJY1JenUqwv83JFqJm2Uo2fsj/P8WVGuSlNSoEnXhIns49kf/Z/bL5czqZYh7Xn28V5oHcFclA4h/X7WMmebjjyUJ2oLBX79zRgbqMu1H50OjlmM7WNy3PHIjat8Rkc9RDIIAp5Wkiz9k7J+ZNGSiE3VOQewjB+tUVbSPcEkWBpsIgQTBK/MuiTf8m0/kYD7jEHyR0eSVPPFky/o0EtcKOyQAC5P13BJ/GhBGoH0enAMusnWeN946VJnNUGEOOYyxQQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add accounting and a tracepoint for volatile folio purging:
- Add the PGPURGE ("pgpurge") vmstat and memcg event item counting the
  pages discarded by purge_volatile_folio(). Pages are counted once
  their mappings hold PTE_MARKER_PURGED markers and the swap cache is
  gone, and are charged to the folio's memcg as well, so memory.stat
  shows purges per cgroup.
- Add the mm_purge_volatile_folio tracepoint in
  include/trace/events/vmscan.h recording the folio PFN, page count, and
  whether the folio was purged or, being a large folio, left to swap.

Cc: John Stultz <jstultz@google.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Alexandre Marciano Gimenez <raging@google.com>
Cc: Tatsuyuki Ishi <ishitatsuyuki@google.com>
Signed-off-by: Hirotaka Yamagata <hiro@pisnp.net>
---
 include/linux/vm_event_item.h |  1 +
 include/trace/events/vmscan.h | 24 ++++++++++++++++++++++++
 mm/memcontrol.c               |  1 +
 mm/mvolatile.c                | 20 ++++++++++++++++++--
 mm/vmstat.c                   |  1 +
 5 files changed, 45 insertions(+), 2 deletions(-)

diff --git a/include/linux/vm_event_item.h b/include/linux/vm_event_item.h
index 2628ccda076a..9832711eafa7 100644
--- a/include/linux/vm_event_item.h
+++ b/include/linux/vm_event_item.h
@@ -38,6 +38,7 @@ enum vm_event_item { PGPGIN, PGPGOUT, PSWPIN, PSWPOUT,
 		PGFREE, PGACTIVATE, PGDEACTIVATE, PGLAZYFREE,
 		PGFAULT, PGMAJFAULT,
 		PGLAZYFREED,
+		PGPURGE,
 		PGREUSE,
 		PGSCAN_DIRECT_THROTTLE,
 #ifdef CONFIG_NUMA
diff --git a/include/trace/events/vmscan.h b/include/trace/events/vmscan.h
index b4bf7b8def1f..15e22b119914 100644
--- a/include/trace/events/vmscan.h
+++ b/include/trace/events/vmscan.h
@@ -429,6 +429,30 @@ TRACE_EVENT(mm_vmscan_write_folio,
 		show_reclaim_flags(__entry->reclaim_flags))
 );
 
+TRACE_EVENT(mm_purge_volatile_folio,
+
+	TP_PROTO(struct folio *folio, bool purged),
+
+	TP_ARGS(folio, purged),
+
+	TP_STRUCT__entry(
+		__field(unsigned long, pfn)
+		__field(unsigned long, nr_pages)
+		__field(bool, purged)
+	),
+
+	TP_fast_assign(
+		__entry->pfn = folio_pfn(folio);
+		__entry->nr_pages = folio_nr_pages(folio);
+		__entry->purged = purged;
+	),
+
+	TP_printk("pfn=0x%lx nr_pages=%lu purged=%d",
+		__entry->pfn,
+		__entry->nr_pages,
+		__entry->purged)
+);
+
 TRACE_EVENT(mm_vmscan_reclaim_pages,
 
 	TP_PROTO(int nid,
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 1271d390b617..d075920cdd2b 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -608,6 +608,7 @@ static const unsigned int memcg_vm_event_stat[] = {
 	PGDEACTIVATE,
 	PGLAZYFREE,
 	PGLAZYFREED,
+	PGPURGE,
 #ifdef CONFIG_SWAP
 	SWPIN_ZERO,
 	SWPOUT_ZERO,
diff --git a/mm/mvolatile.c b/mm/mvolatile.c
index c111bc4f111d..aa532d72d81c 100644
--- a/mm/mvolatile.c
+++ b/mm/mvolatile.c
@@ -15,6 +15,9 @@
 #include <linux/swap.h>
 #include <linux/swapops.h>
 #include <linux/pagewalk.h>
+#include <linux/memcontrol.h>
+#include <linux/vmstat.h>
+#include <trace/events/vmscan.h>
 #include "internal.h"
 #include "vma.h"
 
@@ -261,9 +264,13 @@ enum purge_result __purge_volatile_folio(struct folio *folio)
 	if (!mapped)
 		return PURGE_NONE;
 
-	/* Only order-0 folios are supported for now. */
+	/*
+	 * Only order-0 folios are supported for now. Checked after the
+	 * volatile test so that the tracepoint shows large volatile folios
+	 * falling back to swap.
+	 */
 	if (folio_test_large(folio))
-		return PURGE_NONE;
+		goto fail;
 
 	try_to_unmap(folio, TTU_PURGE | TTU_SYNC);
 
@@ -280,6 +287,11 @@ enum purge_result __purge_volatile_folio(struct folio *folio)
 	if (folio_test_swapcache(folio) && !folio_free_swap(folio))
 		return PURGE_NONE;
 
+	/* Count before the freeze, so that a retry is not counted again. */
+	count_vm_events(PGPURGE, folio_nr_pages(folio));
+	count_memcg_folio_events(folio, PGPURGE, folio_nr_pages(folio));
+	trace_mm_purge_volatile_folio(folio, true);
+
 freeze:
 	/*
 	 * Like __remove_mapping(), back off on a transient reference. No new
@@ -292,4 +304,8 @@ enum purge_result __purge_volatile_folio(struct folio *folio)
 
 	folio_unlock(folio);
 	return PURGE_DONE;
+
+fail:
+	trace_mm_purge_volatile_folio(folio, false);
+	return PURGE_NONE;
 }
diff --git a/mm/vmstat.c b/mm/vmstat.c
index cb57714539fb..c2d4be97e0b0 100644
--- a/mm/vmstat.c
+++ b/mm/vmstat.c
@@ -1347,6 +1347,7 @@ const char * const vmstat_text[] = {
 	[I(PGFAULT)]				= "pgfault",
 	[I(PGMAJFAULT)]				= "pgmajfault",
 	[I(PGLAZYFREED)]			= "pglazyfreed",
+	[I(PGPURGE)]				= "pgpurge",
 
 	[I(PGREUSE)]				= "pgreuse",
 	[I(PGSCAN_DIRECT_THROTTLE)]		= "pgscan_direct_throttle",
-- 
2.56.1.839.g22a8290db9-goog


