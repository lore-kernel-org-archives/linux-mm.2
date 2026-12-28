Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A4B7606A330
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 23:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPrMCFNh
Received: by kanga.kvack.org (Postfix)
	id 2FCB76B05B2; Mon, 28 Dec 2026 18:32:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2ACF36B05B3; Mon, 28 Dec 2026 18:32:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 19C8C6B05B4; Mon, 28 Dec 2026 18:32:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 001266B05B2
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 18:32:02 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F0A4C1C4113
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:32:00 +0000 (UTC)
X-FDA: 85594992000.21.D31BDE6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 6ADD218000D
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:31:59 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WPrMCFNh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of roman@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=roman@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798500719;
	b=kTyk6RBlYkeELDh+XLsv/+S3VPR++5CXEZntNZRu6/HOM/I5M0OrImEQlZlmpmkeLa60uY
	DT8Qu/7ozapDglbeymC32Vqc5MnFBQQrupXtWjkRXDatqfSE5u7FTS+lzEpwZ/RxTdYnCI
	nryQIfSIFEp9MfndhEEd/iiCUgt4Mhk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798500719;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=CxNRfKUgosYfbqV+Zhj9vskTDYh0T34H0vIQh/h+tds=;
	b=yqciJ9UrM5KUQXBykPJrageZi3MQisOS0Z8Alv/IeYvUXUQTTQ3t1fQP/0HvhYh9hY4aHA
	AnzmoP7o6s7dNGGGksdUjTNvCuQsSwjQoKULBt7mOgrzF/Ys1I4geG4COIowxMmzwA0gxI
	s1fknYeu2ErBZVGnRpdipYtrWYEbuEY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WPrMCFNh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of roman@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=roman@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D5FDE6135E;
	Mon, 28 Dec 2026 23:31:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F04C1F000DB;
	Mon, 28 Dec 2026 23:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798500718;
	bh=CxNRfKUgosYfbqV+Zhj9vskTDYh0T34H0vIQh/h+tds=;
	h=From:To:Cc:Subject:Date;
	b=WPrMCFNhr575zmMKhUzwC+bCKI89WmWSGluc08IB1kfzuYKMxgReqNhdgqIGTIndZ
	 VhcUDhY0AvcZ9e6m4jEJME9YakmWtdBV5QkXGcRZZHaty9X2qrRmVutfSQ6s+o+DzN
	 /hUKR9i/MDx8wnd3KfryHEH3mUf02UoQLwAf+AqPhZS2lSROHgAaSx/ZhQqo+1FVSK
	 Ieu0gfR6FcugXQ75AcBf+N1WN/7+YUhfMdeinmRQBMyAyYItw/DQaS8zxn84Wi3p6V
	 TRvyOMzTP8AFSMeN7NVWlYKdNQ+LevTt3HpRhCrrr8qKALBskYVsJPWTlTamw8tKp8
	 K4NdTrWYP2qIA==
From: Roman Gushchin <roman@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Michal Hocko <mhocko@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Roman Gushchin <roman@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] mm/memcontrol: cap mem_cgroup_get_max() and fix v1 underflow
Date: Mon, 28 Dec 2026 23:31:49 +0000
Message-ID: <20261228233155.4193992-1-roman@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 6ADD218000D
X-Stat-Signature: mgjcizwfb7taxywbwjg4dr8h7o1j5pxi
X-Rspam-User:
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798500719-378412
X-HE-Meta: U2FsdGVkX1+Eqa8OCZcGV2f3vbREIzcgwlAQI300DleoSuC/9J9pK4ci6qnq9tKcLAZs8Orx6nIDXAiBe/IjjWr8CyX4pFsydHvewCdmdRrGCBR2O7/ZOOTB/ajSuFSuMkS+CnrqZIn18+JeyI82h1X8rYuKLNwRXWBLvWC8EpUiSvaAaDU9SLJULQQpV7e0OEBMYRa5I6Ax83iAZhEVvmohr+K6kV1T07pZXZMM9Bi8Dgv1IKdH8/5tPWL1SEe/iA0EyC5sPOqHsppmPQfXbEE5i/8+W0WN//qaAMScT8X+17sa2h3cMm9RPE7cKFjkTERCp7GENlvTXx2LYeMX6+mCgyzMPzP9F/vkANAcmnz9SGpMR1s9jmPD6ECaYUw2AbPB+fmhEY8j2mAgGG+JzMPC/JL/JY07vJzIFrXtpv8ubGdBrGAX/L488Tp1MIX7w2wYAdvdS/SbZu9PrmLl17TAkXcAaVmvqC/sIONRnT6SFrdBW7ctzETLqvkl4Qu8NVvpH6yrK1JTuKvmDHCV4c+O0u7calGbefo75VVsI1GP5kA+MkZiYaCF51CwkqULJ1S/liSekSCKoYnnjCgAWZgIz2NxixSDX/xhipJZQ0j4UxzCBcYLVN7Sgd0dL8P46YUO0xKLiLRwXhs053ERGJNCJx6GB2IDq070CH6QxZxtihBNsVVfZOdmdWpC5zai3nzA0AE/V9n5Ocbivv9AXQ98Lgz0zy8B1tafwgwuKxuyd209wGouJ913bglRyiprXq8AfH5t4tCXEgxE1St/978yFlrvrUrz6PrN4c2tEf5czoPXZSmnwZGK0GBok5qvnmzwvf+go/LeIpJPYdc9KtnZczOi4lyd2nte8udlTZ8Ga6WWsHT61mzrv/ynb/uIdwzOASEkV8KKQ2JU0KLH22+DpjmBuLWUJNK9scDLYnN7FOzTKZkmaatUjq+aPFRe8F02omOdj2OSD3fDwIB
 xOjp/jn3
 E+1Y1SKDNitnYsi5mrFkyo8VIXIc1el8FVKj+fsKmPsGJJ3GT+6Riz0dxJ9DBz7M4cb+lKJf795LeuhVZC9B97RotnO6MCBjPqdwZ8TOcUCB5cl3RMbjH1Y/8QEdCrZZOQQ6QdU8JUfjqIEaiT+lXl58q+l/rxKx4erhCAnpzCkb9D0whJAuGzNLWlKbwEhZZVNLehM4BQFKdIGhA+11wnOI9vwHcuxtJd4EF15ehP3Hl2Ch2PMdrF7vW0zjYV2cH//bqIDzL7tAGOGyYU+ZnVThQSxWYMTelvh00+SiZx2Ur9Z2XZ+wml8gNbU/m1yBTxiJShwzV0qtXnHz0QX8XenlEr1tf+gICccSRvbbnAUHPQ4+D6/Yt9C8MyTPytFY2Ch5dyV7sYaYva6UMlT2ESYPz/wF/g1G6T5eiKuodwoBkvDzKOmCy9kTM0HnGy0cVubLBWzyHyJQ3iAkW3oPRHQbBeXHITq1y17BHFEfqptxgZK490iMbVdLaqsFXqxnWH57g
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A concurrent memory_max_write() setting memory.max to "max" without
oom_lock lets mem_cgroup_get_max() return PAGE_COUNTER_MAX plus swap.
On 32-bit, PAGE_COUNTER_MAX is LONG_MAX, so totalpages exceeds
LONG_MAX and oom_badness() can overflow signed long or wrap negative.
On cgroup v1, READ_ONCE(memcg->memsw.max) - max can also underflow if
memory.max and memsw.max are concurrently lowered.

Clamp memory.max to totalram_pages() upfront and use
min(memsw.max, max + total_swap_pages) for memsw accounting, matching
constrained_alloc() without counting unusable host swap.

Fixes: 8d387a5f172f ("mm/memcg: simplify mem_cgroup_get_max()")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-290723@kernel.org
Signed-off-by: Roman Gushchin <roman@kernel.org>
---
 mm/memcontrol.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d2f747b0c561..def1a3e93376 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -1930,17 +1930,13 @@ void mem_cgroup_print_oom_meminfo(struct mem_cgroup *memcg)
  */
 unsigned long mem_cgroup_get_max(const struct mem_cgroup *memcg)
 {
-	unsigned long max = READ_ONCE(memcg->memory.max);
+	unsigned long max = min(READ_ONCE(memcg->memory.max), totalram_pages());
 
-	if (do_memsw_account()) {
-		if (mem_cgroup_swappiness(memcg)) {
-			/* Calculate swap excess capacity from memsw limit */
-			unsigned long swap = READ_ONCE(memcg->memsw.max) - max;
-
-			max += min(swap, (unsigned long)total_swap_pages);
-		}
-	} else {
-		if (mem_cgroup_swappiness(memcg))
+	if (mem_cgroup_swappiness(memcg)) {
+		if (do_memsw_account())
+			max = min(READ_ONCE(memcg->memsw.max),
+				  max + (unsigned long)total_swap_pages);
+		else
 			max += min(READ_ONCE(memcg->swap.max),
 				   (unsigned long)total_swap_pages);
 	}

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.98.0.rc2.307.g244b56dba8-goog


