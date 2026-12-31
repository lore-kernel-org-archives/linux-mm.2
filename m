Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0720F606A683
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 01:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RFrwlk80
Received: by kanga.kvack.org (Postfix)
	id 06E4A6B05B3; Wed, 30 Dec 2026 20:38:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 045A46B05B4; Wed, 30 Dec 2026 20:38:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E9E406B05B5; Wed, 30 Dec 2026 20:38:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A9D116B05B3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:38:26 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1F145160BE4
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:38:26 +0000 (UTC)
X-FDA: 85602568212.02.5DA9A32
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 9075780004
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:38:24 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=RFrwlk80;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798681104;
	b=NAOXOjD0XBwJBFhVGURhoAnv/83kUKU0iPqOb4pd8Ax5UKVHOQT5sUmChgpHptPEGAX1VC
	nF/lNvHDkFt5YyuuElRJ6/SzExcyoePUmzHAg2nbwogXJLFQmk0Yhv5cp4ABh4/TcKyOXZ
	2X5FU8iDcdjwynwBkDqCyYLHKC8roP4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798681104;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=NnNa+22P6OOCqeoEoQmKjEQ82RjrRkGAViaTO2+c57Q=;
	b=cj10BrQIpiZN8+K90oDWk81PNXZh+bHRSTMpVMLt7RbiSchtiA707AFm6Mg1hu6au+H+ta
	astp1d7AOM7AlapGCb4E6mO9ujrPwc+qSKn+dHU0sB/SKj9gqGRBFWG9Kf8UH/E2N8l5fd
	bx//gi9OYGmA4ojfAis61P7RstduzUo=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=RFrwlk80;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0118460E70;
	Thu, 31 Dec 2026 01:38:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B0051F000DB;
	Thu, 31 Dec 2026 01:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798681103;
	bh=NnNa+22P6OOCqeoEoQmKjEQ82RjrRkGAViaTO2+c57Q=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=RFrwlk80ChF9OvrlrTozcWugmRYHQiMbsInyxFQPmHsxOYY7oEF9e0vUKeuPfgGmR
	 z2YLM5/BfBlDploMC6NA/RKpsq+zhc9kd9tyg9bHipvg3ce//mXPrcxY2pPOkMdeqY
	 1Q7O1TxM2l24OmuViV32O7bzcAH62d6Vp2WTC5gI=
Date: Wed, 30 Dec 2026 17:38:23 -0800
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Robert Kolchmeyer <rkolchmeyer@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Muchun Song <muchun.song@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman@kernel.org>, stable@vger.kernel.org
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <e0a356c2f0bc4db08483e21f4409601e.1@linux-foundation.org>
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
Subject: [PATCH 1/4] memcg: make the per-CPU charge stock page size aware
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: w9ozmwww7mkaqppn31eiw54yosap5c7s
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9075780004
X-HE-Tag: 1798681104-89245
X-HE-Meta: U2FsdGVkX1+o8xpkeYahAyIbNhlquhSD8q51fehSBggKeJJ9uQlqoJkroBIcayKLXnhQvtlW+7tuBqzh2YPjxeLPsVDQpvnbFaOR8kqouReLKsxTV73h5XGYtipZuRhW9P/ciNxvV/f7eUW6B+3C1BQ0+W8fXDbKow7UhBtS2y29Hf/LLVSQTUYxiBSkYVdE9JMSE4OS8yjhDAboA2tjbs+bN6VM/JRBDlD7Jjiq0tvUM+3wVaFSGg5FLSA6ldWY9qwFd+ZK0YiOgXQJW5tuS/mvSji9CZEclc2oZiYz/3C2QEL928OEMKZWPWt0ROpNOL6eNbAAN7oFfLB9oMGCVuGrC8zrxnUiuq0PRqqL1zU7EgGcMo+Vg4byGxdoLAEqIwMd/FwpUV9ky4C2KRO81XVhhNyLD5x1MflTNIAXxzfTduq1YgN8cWujDHrYTvhz4hJyOsLcycNlDp2L9TgFX4qrAXmHb0KmcNo5pmBOSvWFLwHr3+QjxOUt7Qv/l4Fdyq0tXGeNdwUABV1ITUlgF7IiFPc3WMV5ltXom0wLeT06F9L5XrWBEknG6RWbxMGJz6+nkUCAK+FB5jXb3J225L5N/jdVfTcdI53DqZ70l8zwp0/JF6hkjxAsm2bn07mUmtWtoNZYbdgf+jzKoxscTFIHEFdiQJOLhP4yxXIgDpKPOcGh1clDZF0zT3UQ7d46aRHST2+vUFNwPTYBuzNQNfuX3ZItjNRo7D2g/DAg7DRQ7r2zF0hSkohkite0TLvoNqQHLKrwjM7g+O4f7LmToDlveBgG0UeWJz8PG/Po0xrJ3nL9D6U319ejy/XgWdUcdo5QNTY94C3HK4WxcaoqObJklBWI1rPu+l/57sSgmVvyowAPcfzC74cAz78ALlwLXw/4K130WMLeWcWpGPn5pD/ICdCvjRmTC4Lo29UZer9luSoCZQHZkaQx4uawfouej5KGhRBTnkN2TLGs9K9
 KsIUyA2m
 Azgsn0m9uR0uMNkHzb02DjL5VAF5H2mywXxCXnvWruiG1G+zAKuo6+CHqoghrVdpeNq8pTkSlmFxemEgfJVJX8e0//dNA4GsJEZ65qn+nA94LtAxufq8pj+pd+o6JfvTHs/nsBfzc3yR7DhlUkPxd982z+ErexQ2u78rqZ38AgHKlhq6tQDVhLiKH6HIQfeQ+DDGZvdTy2b7wphP6Iu8ps53FqeqVnrlp0fUxBnZdfkqzo5yJXXH9WncD3lFy1dE2ciqCTcOy3FF7oxKoL2HzsKI53Ybsj960q2QFNkkOU6H9lHxoU6+UNGb4kRakdU11GNhfAz+LwtmIrH9yZRYekW3UhDiUoCRRSk96r4XWow1EHSpjrbBTgPXJAOmF3pCazYsf8A4Z24LHzLIb3gQmrwn7wdTu2ttfgfd4NEFQmI4xl1OPAaFZ/lpGzXJMnZwTlWhZ1vrNz9jLQvAbb7JOXmGnwJjc2sMN+wc7tB3iFj+G3kyvPLhHZOPDLHKpD2/Gyd0M5mFh9VRUyCDtPgmOGOSfofXnUFvjxMySouw8OVegYBngD/m2PtU1b/UZ+vdHY2XbF5K7G3SaBEkQ77buuGnKV1/Iy8nQ5iJWkaelTaQ5Q02S1QAH9GZw+SUAkMY7A9WJOaq8U/ftGC/kHz+iPRb4Hw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

From: Michal Hocko <mhocko@suse.com>

Size the per-CPU charge stock at 256 KiB rather than 64 pages, as
proposed by Michal Hocko [1].  On 64K-page kernels, this reduces
the stock high watermark from four MiB to four pages.  Keep at
least two pages per slot so the low watermark cannot be zero.

Leave MEMCG_CHARGE_BATCH at 64 pages.  Reducing it globally caused a
busy memory.stat reader to flush statistics more frequently.  It also
reduced the amount of work done by one BPF proactive reclaim call.
The stock-only change preserves those other uses of
MEMCG_CHARGE_BATCH.  Measurements are below the cut.

Link: https://lore.kernel.org/20261230095927.237372-1-mhocko@kernel.org [1]
Suggested-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Signed-off-by: Michal Hocko <mhocko@suse.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman@kernel.org>
Cc: <stable@vger.kernel.org>
---
Testing on 72-CPU emulated arm64 with 64K pages:
In an earlier three-way test, an unpatched kernel and this stock-only
change had 113 reclaimed pages in the same focused BPF test, while
Michal's global batch change had 57.  A separate powerpc64 test
measured about 10 versus 160 statistics flushes per second with the
global change; stock-only retained about ten.  On the four-change
stack, 72 sparse page faults succeeded; peak memory.current fell
from 52,428,800 to 18,219,008 bytes compared with the unpatched
kernel.  Neither endpoint OOM-killed the workers, so avoidance of
Robert's production OOM was not established.

The tested source is identical after folding the two diffs.  The
effects of "memcg: make MEMCG_CHARGE_BATCH page size aware" and
"mm/memcontrol: limit page size scaling to the per-CPU charge stock"
were not separately isolated in the latest run.

 mm/memcontrol.c |   17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

--- a/mm/memcontrol.c~memcg-make-memcg_charge_batch-page-size-aware
+++ a/mm/memcontrol.c
@@ -2104,9 +2104,14 @@ void mem_cgroup_print_oom_group(struct m
  * Watermarks for a charge stock slot, in the spirit of pcp->high and
  * pcp->batch: MEMCG_STOCK_HIGH is the high watermark at which a slot is
  * trimmed, and it is trimmed down to MEMCG_STOCK_LOW rather than emptied.
+ *
+ * A slot's charge is in memory.current but is not in use, and every CPU can
+ * hold one for the same memcg. So size the slot in bytes: 256KB, which is
+ * MEMCG_CHARGE_BATCH pages when pages are 4K. MEMCG_STOCK_LOW must not be
+ * zero.
  */
-#define MEMCG_STOCK_LOW		(MEMCG_CHARGE_BATCH / 2)
-#define MEMCG_STOCK_HIGH	(MEMCG_CHARGE_BATCH)
+#define MEMCG_STOCK_HIGH	MAX(SZ_256K >> PAGE_SHIFT, 2U)
+#define MEMCG_STOCK_LOW		(MEMCG_STOCK_HIGH / 2)
 
 #define FLUSHING_CACHED_CHARGE	0
 struct memcg_stock_pcp {
@@ -2177,7 +2182,7 @@ static bool obj_stock_flush_required(str
  *
  * Consume the cached charge if enough nr_pages are present otherwise return
  * failure. Also return failure for charge request larger than
- * MEMCG_CHARGE_BATCH or if the local lock is already taken.
+ * MEMCG_STOCK_HIGH or if the local lock is already taken.
  *
  * returns true if successful, false otherwise.
  */
@@ -2188,7 +2193,7 @@ static bool consume_stock(struct mem_cgr
 	bool ret = false;
 	int i;
 
-	if (unlikely(nr_pages > MEMCG_CHARGE_BATCH ||
+	if (unlikely(nr_pages > MEMCG_STOCK_HIGH ||
 		     !local_trylock(&memcg_stock.lock)))
 		return ret;
 
@@ -2304,7 +2309,7 @@ static void refill_stock(struct mem_cgro
 
 	VM_WARN_ON_ONCE(mem_cgroup_is_root(memcg));
 
-	if (unlikely(nr_pages > MEMCG_CHARGE_BATCH ||
+	if (unlikely(nr_pages > MEMCG_STOCK_HIGH ||
 		     !local_trylock(&memcg_stock.lock))) {
 		/*
 		 * In case of larger than batch refill or unlikely failure to
@@ -2822,7 +2827,7 @@ static void memcg_enforce_high(struct me
 static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 			    unsigned int nr_pages)
 {
-	unsigned int batch = max(MEMCG_CHARGE_BATCH, nr_pages);
+	unsigned int batch = max(MEMCG_STOCK_HIGH, nr_pages);
 	int nr_retries = MAX_RECLAIM_RETRIES;
 	struct mem_cgroup *mem_over_limit;
 	struct page_counter *counter;
_

