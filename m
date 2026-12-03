Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02A0C606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xBh59Ce8
Received: by kanga.kvack.org (Postfix)
	id 266926B05D8; Thu,  3 Dec 2026 13:15:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C8CF6B05D9; Thu,  3 Dec 2026 13:15:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0426C6B05DA; Thu,  3 Dec 2026 13:15:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7C6616B05D8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:15:46 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0987E160806
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:15:46 +0000 (UTC)
X-FDA: 85503475092.08.27FD16F
Received: from mta0.migadu.com (out-90.mta0.migadu.com [91.218.175.90])
	by imf18.hostedemail.com (Postfix) with ESMTP id 139791C0012
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:15:43 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xBh59Ce8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.90 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321744;
	b=GaHFxwGrW5cpbtMed/a6vK9HKCmQ6Wtf9649OnLrBw6G5VEtYB9bmC1e6gKzjQhyyy1BuV
	8Hhticlq5dUEEkIBfDT3SH3FOvR9h4xdwphtyBnLh/U990jpln6J36GY2OpCHWu4Ezn3Av
	sp8iEq1Aq0nJP9KKT9+4uLdVocMno7c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321744;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QQfyN6qUEn9JQVYc5e/6Lx5EtsLAZp51bN9lq9lBEes=;
	b=meyBiPTeyIYiSHlv3JJexaT686jyi33XVGaBhe5BOvn5mflnaCcL8OAnXxFe1pDN9xXc8y
	AyrsvBn5eyI1Irv7qjmM1DCJvAPdk8sZTSwHX6OnwYPx4KcglY52FSiwOiIc7SaGDWvmd6
	LdEFwK5EYeWYtIQ4Yuq7DJz5CnIrPWQ=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xBh59Ce8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.90 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=qFAZiNDlYTM+5AX5lO2fLKwbEF4GV2Ki7QxSWAV9PFg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796321742; v=1; x=1796926542;
 b=xBh59Ce8XJa3sekzYbmvLFKJICtO+a9WhUSxF13DqaK61FmpzvzS2zeNvirzlFcWoCeFSfr6
 pcc0yePI85hR126sSi/tR7aBNLi26Z3yL2ABPJIiQ0fDJnY8qTJLYzg0kJth9UkaGWYmGViicAe
 61jEN9EBLbbAJwG4DTJ1sFZ4=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id f442041970f03e0b;
	Thu, 03 Dec 2026 18:15:42 +0000
X-Mizu-Trace-ID: f442041970f03e0b
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	yosry@kernel.org,
	nphamcs@gmail.com,
	muchun.song@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	hughd@google.com,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v2 21/32] mm, swap: don't gate xswap on the physical swap free count
Date: Fri,  4 Dec 2026 02:13:08 +0800
Message-ID: <20261203181319.901844-22-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203181319.901844-1-baoquan.he@linux.dev>
References: <20261203181319.901844-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 139791C0012
X-Rspam-User:
X-Stat-Signature: 3xspzgqn5arhn8jc8749916yac5cszec
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796321743-191206
X-HE-Meta: U2FsdGVkX1/YxCtAbk4mc8/SyuStr4sLNoyBg5YOAXXLWgX5upx+LVaqITg9cISxJxKKiWKzz1MsTzNCD0KZkUEc3bUcFWK58qAayMPnaSsOnWC17gftPERxqhjzmdSTqcE0G1bT7JdC4j6F3A/s0KucaeKs7pEQ4Bal/xqf79uxCdIQMucjGcVHTi5ohDl4zkLClvFClC3ZSN79n+MaM9rex16l3Gcj1xpKUOBKaibcvu19ur5zMh0+z4dV1Agg4zhk6ExsUj+zCpJiQO1+Y/WJ1rdnQK5IGMapVQoZZxiCUX29Skby4ZguGbiG3d79PsZ4LAN+4WnwQx3RJaFyOpw5hhoEL/Xhc3Wf77bkIzwRQ59GyO8quNKRpPyxxCq82fKwpvWo8q0M8U5IjiyjaFB6AwGRr6GzncqIUU8NXJxBztW8gv4sBnWYe5yIUCJJeHC6PD/cF+ELl8J9y7rD8sZ4x9UkRy5iZ1nurxS/NUxXyX1VR+24r6rJLOu+1IA13xNqD3iF9G9AanUIYONO0l2Lcx4Yz2qicu0UTILAzWlP4IAIwguned39Jgsufo2fVSnsDxcq2Nij8/NJyiC4Lnpv8NSxGmBigHnFV+PaGNUFA8BV0OfPU5HIi/uCrBKq7GRRELg4W2EFFJEk6mE9XTYOtXZC4jBXjo+miKu0z3rWPjpnMenO2dV4ausfTjDKuPAliJ5XU16Pzz9oWtDecBxujijEnL1oEGKpTYZw2qYK/Ka+wVlKb6jmr2LVSZNtut+HXPBIYOQxCcMVx1kfHOfWynMKXohcjMupLW11PKgrH2eD2PsCZo23pQsRRXNlZSAWJ5epJIZvyPirZ3QGFBkM4jzPCLaOQWsZ+tJCNMEnwbHS4XRVaxbYzQy/644dfR4etVfx/4BAEF3WzML5/HDdUQXaRHI/xajipFVC+NmpYySCiB/cExGCdhCbW90+Wbl1g5gGNAVzXs+hjmk
 JYYec2qG
 fUdlxQX6FoNjU82Y5OSxzn82aZHnhSyJkahNoIzyN7e3mtHU8pXar2KRX8qheO07bySo2eyDzZQNMyRJp7/H4Wox0GeQbouHpSjsd1LbSUuOlYaUYB8Cyw3W1Wb3ZEntFWgaEFs9W7OnoRW3gRjMMT49o6/Dx1BgAL21PTEWiKMo+Qdu5XFVSUFM+koGLTw3ir9BjXXn8qaXBoCQepogOK2sg8bxaAkQHCw4J3SK4wTleW38Dod5kGiUHUBqBhyOAj0AmNriQvDcQucXhgfDn3fVP9i6mk3J7CMGtdOnXCMXNwGeYI+LSQPiqW7UyyqAWV7oTlEiFemxN9V0BIPrevWy9uTeBO7De5vcB4RHEhKd3aeSFqix1a7soR+ft3P5O60V46BXPPOjcnVp62/RHerWYWpGxcJZvqwn8RS2hyRxQPwgAPcZH1Rfd+awtSR/IZG6SdV2c5sGFhsNc+9THTlv9r4INRnl/smI7Fo9hHsvRr5fcEb7ahRS4kqSQ4MShUaXbzPEeosZU5dEbOqM0wfQR0A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nhat Pham <nphamcs@gmail.com>

An xswap entry is charged only when it gets physical backing, so a
zswap-capable memcg can keep swapping out through xswap even when its
physical swap margin is zero.  mem_cgroup_get_nr_swap_pages() would
otherwise starve anon reclaim with memory.swap.max set to 0.

Return PAGE_COUNTER_MAX when an xswap device is active, zswap is on,
and the memcg allows zswap.  Track active xswap devices in nr_xswap_files,
mirroring nr_real_swapfiles.

Suggested-by: Johannes Weiner <hannes@cmpxchg.org>
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 include/linux/memcontrol.h |  4 ++--
 include/linux/swap.h       |  6 ++++++
 mm/memcontrol.c            | 31 ++++++++++++++++++++++++-------
 mm/swapfile.c              |  2 +-
 4 files changed, 33 insertions(+), 10 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index aaa7a035007f..0f320fec0b88 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1968,7 +1968,7 @@ static inline void mem_cgroup_calculate_protection_path(struct mem_cgroup *root,
 
 #if defined(CONFIG_MEMCG) && defined(CONFIG_ZSWAP)
 bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
-bool mem_cgroup_may_zswap(struct mem_cgroup *memcg, bool may_flush);
+bool mem_cgroup_may_zswap(const struct mem_cgroup *memcg, bool may_flush);
 void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
@@ -1978,7 +1978,7 @@ static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 	return true;
 }
 
-static inline bool mem_cgroup_may_zswap(struct mem_cgroup *memcg, bool may_flush)
+static inline bool mem_cgroup_may_zswap(const struct mem_cgroup *memcg, bool may_flush)
 {
 	return true;
 }
diff --git a/include/linux/swap.h b/include/linux/swap.h
index 8c1131d924ae..43c2e258a5df 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -387,6 +387,12 @@ void free_pages_and_swap_cache(struct encoded_page **, int);
 /* linux/mm/swapfile.c */
 extern atomic_long_t nr_swap_pages;
 extern atomic_t nr_real_swapfiles;
+extern atomic_t nr_xswap_files;
+
+static inline bool xswap_enabled(void)
+{
+	return atomic_read(&nr_xswap_files) > 0;
+}
 extern long total_swap_pages;
 extern atomic_t nr_rotate_swap;
 
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 0a2ef04e17f5..9091af061ff8 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6209,8 +6209,20 @@ void __mem_cgroup_swap_put(unsigned short id, unsigned int nr_pages)
 
 long mem_cgroup_get_nr_swap_pages(const struct mem_cgroup *memcg)
 {
-	long nr_swap_pages = get_nr_swap_pages();
+	long nr_swap_pages;
 
+	/*
+	 * xswap charges physical backing, not allocation, so virtual swap is
+	 * unbounded for a zswap-capable memcg and the swap.max walk below
+	 * would starve anon reclaim.  swap.max is still enforced when the
+	 * backing is charged.
+	 */
+	if (xswap_enabled() && zswap_is_enabled() &&
+	    (mem_cgroup_disabled() || do_memsw_account() ||
+	     mem_cgroup_may_zswap(memcg, false)))
+		return PAGE_COUNTER_MAX;
+
+	nr_swap_pages = get_nr_swap_pages();
 	if (!mem_cgroup_disabled() && !do_memsw_account())
 		nr_swap_pages = min(nr_swap_pages, page_counter_margin(&memcg->swap));
 
@@ -6416,13 +6428,15 @@ static struct cftype swap_files[] = {
  * spending cycles on compression when there is already no room left
  * or zswap is disabled altogether somewhere in the hierarchy.
  */
-bool mem_cgroup_may_zswap(struct mem_cgroup *memcg, bool may_flush)
+bool mem_cgroup_may_zswap(const struct mem_cgroup *memcg, bool may_flush)
 {
+	const struct mem_cgroup *pos;
+
 	if (!cgroup_subsys_on_dfl(memory_cgrp_subsys))
 		return true;
 
-	for (; !mem_cgroup_is_root(memcg); memcg = parent_mem_cgroup(memcg)) {
-		unsigned long max = READ_ONCE(memcg->zswap_max);
+	for (pos = memcg; !mem_cgroup_is_root(pos); pos = parent_mem_cgroup(pos)) {
+		unsigned long max = READ_ONCE(pos->zswap_max);
 		unsigned long pages;
 
 		if (max == PAGE_COUNTER_MAX)
@@ -6430,10 +6444,13 @@ bool mem_cgroup_may_zswap(struct mem_cgroup *memcg, bool may_flush)
 		if (max == 0)
 			return false;
 
-		/* Force flush to get accurate stats for charging */
+		/*
+		 * Force flush to get accurate stats for charging. The flush
+		 * only reads the counters, but takes the memcg mutable.
+		 */
 		if (may_flush)
-			__mem_cgroup_flush_stats(memcg, true);
-		pages = memcg_page_state(memcg, MEMCG_ZSWAP_B) / PAGE_SIZE;
+			__mem_cgroup_flush_stats((struct mem_cgroup *)pos, true);
+		pages = memcg_page_state(pos, MEMCG_ZSWAP_B) / PAGE_SIZE;
 		if (pages >= max)
 			return false;
 	}
diff --git a/mm/swapfile.c b/mm/swapfile.c
index 02724de7811a..f7ffbc659716 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -250,7 +250,7 @@ static unsigned int nr_swapfiles;
 atomic_long_t nr_swap_pages;
 atomic_t nr_real_swapfiles;
 /* Active xswap devices, as in nr_real_swapfiles. */
-static atomic_t nr_xswap_files;
+atomic_t nr_xswap_files;
 /*
  * Some modules use swappable objects and may try to swap them out under
  * memory pressure (via the shrinker). Before doing so, they may wish to
-- 
2.54.0


