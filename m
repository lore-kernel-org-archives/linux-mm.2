Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCC9D606A339
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:18:14 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 08BC76B05B4; Fri, 11 Dec 2026 09:18:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 062F86B05B5; Fri, 11 Dec 2026 09:18:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE2276B05B6; Fri, 11 Dec 2026 09:18:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BC4566B05B4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:18:13 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 49440120246
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:18:13 +0000 (UTC)
X-FDA: 85531906866.02.62F4611
Received: from relay1-d.mail.gandi.net (relay1-d.mail.gandi.net [217.70.183.193])
	by imf02.hostedemail.com (Postfix) with ESMTP id 69A2B80016
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:18:11 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=none;
	spf=pass (imf02.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.193 as permitted sender) smtp.mailfrom=alex@ghiti.fr;
	dmarc=pass (policy=none) header.from=ghiti.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796998691;
	b=RIEt163SbVZEmOc8e0K/k18xT/3gg+xczJL5zM640jv5xMTSXHs57Ryn38Tn9sQi8kDLQP
	G5ao/qpwIypVis6natMcidlKVp1be6zLJ1EXUcpeex8ifTgDVRfL6dynzGIfVzxweto5pH
	0F5lx01UC+ssnQP3HqapNghipOzi2l8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796998691;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fdEtimMa+wnS05uyzh4/ahNerzUBftSGy5IpPBgw1c0=;
	b=I2kHbnLsYn3yYDUDXTLFc51tURCspeoDtF5PAeKhzSWJUVx4xSqR56h+aA0XCFMDxkbkmx
	7+XQw5DRsvDtqA6S2hF3FdbOc081NW9xdT2IjaJUTocQ8ktIwf8ZWONYTTYuxmjBX1hORk
	XO5jApgempCGnf5tAAU3PiSFRHPBBZI=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=none;
	spf=pass (imf02.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.193 as permitted sender) smtp.mailfrom=alex@ghiti.fr;
	dmarc=pass (policy=none) header.from=ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id 9CD5F3EE29;
	Fri, 11 Dec 2026 14:18:06 +0000 (UTC)
From: Alexandre Ghiti <alex@ghiti.fr>
To: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Joonsoo Kim <iamjoonsoo.kim@lge.com>
Cc: Kairui Song <ryncsn@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Alexandre Ghiti <alex@ghiti.fr>
Subject: [RFC PATCH 2/3] mm: workingset: handle refaults after LRU insertion
Date: Fri, 11 Dec 2026 15:15:47 +0100
Message-ID: <20261211141555.1093608-3-alex@ghiti.fr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211141555.1093608-1-alex@ghiti.fr>
References: <20261211141555.1093608-1-alex@ghiti.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-GND-Sasl: alex@ghiti.fr
X-GND-Score: -100
X-GND-Cause: dmFkZTGuAau1pzDza6tvDGAEs1BweTkyoXemeWyZD4kCaWydsEKvO3ey4CCgSyiEuEhUytC5NsiUZR7nXelCeBjiWA5Nak4AdjidAMzivYuo/h3bMl4i4bpzsvWHAQZJUiQdcHZqHizA/wEHxc3pjHKM3FbBaA2+L/B6pi9xEiFI3lFc8i/zJj3IjOA6XHo42ZiSxTTbiKl3QwvqiclgWwRcmQs9FqBhm3aEQpgvhvgEkzDw8rcs1rOHqIQFUsBUOr+lax3BOTPlfNsLGZQAUX1R2pOhF3QxiOYjB7XRlraWxnPU0iWwjB42rNM1aU3uZEY31LPqz7S6TWw51jbVIct6/vehFHF7Ql9pKbrNjh8wdwdkABXW1dvo9b0ntbiRM6so8XkPV9ol9vA3HPfFRlbDUayYTcpt3ZCU4kasAO9k83oozYH7J6PxLtoybERHkDnGgRnXWdosCarDNWiNO6+cD21osRo2lKWd6IGaEPDi6CWu5F1v52HtT9wH/FkC0d/6kaksfOEQskbHLbE6kpNpZ+/S19PvFHaSlsD6gi3XwdM02Lq7kZ51V3zHncdGzg4cnHsGNw4ycfzV3LeQChLZwAO8ST52mV/iBSqQp/gwNQmy/mgX53poTvw9lahI+cxsJuyOMIaZLa5wGrVl7Qfpog5pF3c+uMWPHTJHVPi57wS3DQ
X-GND-State: clean
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 69A2B80016
X-Stat-Signature: y8mdoebzcyzhpu9mhwnmewmasbfixioo
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796998691-174763
X-HE-Meta: U2FsdGVkX18ZqWeYvVop2uYwWPUCxg2a6PMo7P4cgKHECwyCac4c79lXGGsF8h1x0+cnANwm4cyHEwB1sM0ifFcfZUXvZDV8LbpnzhMaujkvjIaW2RtL+ODv9R4nX0DZKuAGDXay4uuB92gj36iZ86i2aPIQJydsstoyoeCowpJROpJnCWzWYvcT0pW1Xgy7VjGQLdFPtwkiU+dlhzGiQ39x+eEc/d2LhdqNMiYQ6skbtAjipy+IUONc1ZWY6v/+uR/oMcGmygisOA5S+C5i6SF0mtVSP9SvfqeyukormfIHylz9q4ifvQpX2p1h2yh90yRyhYrwQNJfQhw1maHE5QJlsUuCjqxpETZ+zeQH6tA7QuKb9AoQKF5btezE9NZQO2hdP4vqomyfUlKEvpXzCk9CttDkWAZUs6VFgfN7l6gNGs91W9KCJ1J/o8QMs784bEA2WHfclzPHb5mhU3P7lsTBNj4w7WEyVzAvs4PBgkWf8Nmqw7X45s5I5tcz2XFPcAZC2oQx/wIIv7UDoa8GhxhkXUUkPd+nWzizewGBOt4Jt1/t8jttDd0quhifsBTa0ozvWgoOd8qD8p63K1bkHFqhOap1oE+DrANxbXF3zYglHYX0k5CZoJiqvOCEPHFeuiUVzIe2DiF+u1UtaahHgCyR8V0d0mz2nSSyg3xIMGTmQwHegf4WSy2myzTeCED9z97skLIm/vPcYUoAAegH2wo7fdcFDY/p9rZUbtTxzpcEoiTUHIkBxE60vVfiJbvkhsyTefBlcOw+hf90HBAR7IAWLBy45nPDmCCXG/p3eJtKi0/0C2hzRTUXe0GssqtH3ys34l3V3OTOJCmEhJYEqEb6DA56k6LCrw/OieJcPQcsy3L72tybPzr6UQWxgFSevkvgEHIuVQGynQIpV8WYdZsFjZl+anD3bKmCX8oOFr7ABZxq0PmxDqlZRaF5fmDbJyuPqzQQPcqNhvSLglp
 0jMFqR8Z
 x+R+RV8OphsQ9jVHoK8pJhLh5cxkBP50jk1Pf5FbMG4pCXWZGJU8JPe/CiORTiCWhltynUYzk0xxyb06oL2tsOZytGGU7v8jF/b7n0Q9PvnVhv8nJj32d3f6BrQ3fgae32XIQr9S3p0hXnEtfUKEdItEUFf3SFxAPGwD+MCiErS4ITgaz5jxqo6MTHdwBxvu42F+Ec6WadkBRYf8Ltys2IurUIzdxM0GgaP25ZcgzqO5zckb9VgQ2n5NSQe1oflhyUKaF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A swap-in can find a zswap writeback folio that completion has already
returned to the LRU. Do not set PG_active while it is linked, or try to
restore MGLRU references on a folio that still belongs to a generation.

Isolate the folio first, evaluate its refault and put it back with the
restored state. If it is still queued for insertion or another caller
already isolated it, record the refault and its MGLRU history without
claiming activation or restoration.

Fixes: aae466b0052e ("mm/swap: implement workingset detection for anonymous LRU")
Co-developed-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
---
 mm/internal.h   |  1 +
 mm/workingset.c | 69 +++++++++++++++++++++++++++++++++++++++----------
 2 files changed, 56 insertions(+), 14 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index 8942e57744a9..be620bdc7eb6 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -35,6 +35,7 @@ void workingset_age_nonresident(struct lruvec *lruvec, unsigned long nr_pages);
 void *workingset_eviction(struct folio *folio,
 			  struct mem_cgroup *target_memcg);
 void workingset_refault(struct folio *folio, void *shadow);
+void workingset_refault_lru_managed(struct folio *folio, void *shadow);
 void workingset_activation(struct folio *folio);
 
 /* mm/folio.c */
diff --git a/mm/workingset.c b/mm/workingset.c
index 79cfaefad772..34a976d51ead 100644
--- a/mm/workingset.c
+++ b/mm/workingset.c
@@ -236,6 +236,11 @@ static void unpack_shadow(void *shadow, int *memcgidp, pg_data_t **pgdat,
 	*workingsetp = workingset;
 }
 
+enum refault_mode {
+	REFAULT_RESTORE,
+	REFAULT_COUNT_ONLY,
+};
+
 #ifdef CONFIG_LRU_GEN
 
 static void *lru_gen_eviction(struct folio *folio)
@@ -294,7 +299,8 @@ static bool lru_gen_test_recent(void *shadow, struct lruvec **lruvec,
 	return abs_diff(max_seq, *token >> LRU_REFS_BITS) < MAX_NR_GENS;
 }
 
-static void lru_gen_refault(struct folio *folio, void *shadow)
+static void lru_gen_refault(struct folio *folio, void *shadow,
+			    enum refault_mode mode)
 {
 	bool recent;
 	int hist, tier, refs;
@@ -324,6 +330,9 @@ static void lru_gen_refault(struct folio *folio, void *shadow)
 
 	atomic_long_add(delta, &lrugen->refaulted[hist][type][tier]);
 
+	if (mode == REFAULT_COUNT_ONLY)
+		goto unlock;
+
 	/*
 	 * Activate a fault-driven refault folio, which would have been
 	 * promoted had it stayed in memory.
@@ -356,7 +365,8 @@ static bool lru_gen_test_recent(void *shadow, struct lruvec **lruvec,
 	return false;
 }
 
-static void lru_gen_refault(struct folio *folio, void *shadow)
+static void lru_gen_refault(struct folio *folio, void *shadow,
+			    enum refault_mode mode)
 {
 }
 
@@ -545,16 +555,8 @@ bool workingset_test_recent(void *shadow, bool file, bool *workingset,
 	return refault_distance <= workingset_size;
 }
 
-/**
- * workingset_refault - Evaluate the refault of a previously evicted folio.
- * @folio: The freshly allocated replacement folio.
- * @shadow: Shadow entry of the evicted folio.
- *
- * Calculates and evaluates the refault distance of the previously
- * evicted folio in the context of the node and the memcg whose memory
- * pressure caused the eviction.
- */
-void workingset_refault(struct folio *folio, void *shadow)
+static void __workingset_refault(struct folio *folio, void *shadow,
+				enum refault_mode mode)
 {
 	bool file = folio_is_file_lru(folio);
 	struct mem_cgroup *memcg;
@@ -565,7 +567,7 @@ void workingset_refault(struct folio *folio, void *shadow)
 	VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
 
 	if (lru_gen_enabled()) {
-		lru_gen_refault(folio, shadow);
+		lru_gen_refault(folio, shadow, mode);
 		return;
 	}
 
@@ -583,7 +585,8 @@ void workingset_refault(struct folio *folio, void *shadow)
 	lruvec = mem_cgroup_lruvec(memcg, folio_pgdat(folio));
 	mod_lruvec_state(lruvec, WORKINGSET_REFAULT_BASE + file, nr);
 
-	if (!workingset_test_recent(shadow, file, &workingset, true))
+	if (mode == REFAULT_COUNT_ONLY ||
+	    !workingset_test_recent(shadow, file, &workingset, true))
 		goto out;
 
 	folio_set_active(folio);
@@ -599,6 +602,44 @@ void workingset_refault(struct folio *folio, void *shadow)
 	mem_cgroup_put(memcg);
 }
 
+/**
+ * workingset_refault - Evaluate the refault of a previously evicted folio.
+ * @folio: The freshly allocated replacement folio.
+ * @shadow: Shadow entry of the evicted folio.
+ *
+ * Calculates and evaluates the refault distance of the previously
+ * evicted folio in the context of the node and the memcg whose memory
+ * pressure caused the eviction.
+ *
+ * Context: @folio must be locked and not yet queued for LRU insertion.
+ */
+void workingset_refault(struct folio *folio, void *shadow)
+{
+	__workingset_refault(folio, shadow, REFAULT_RESTORE);
+}
+
+/**
+ * workingset_refault_lru_managed - Evaluate a refault after LRU insertion.
+ * @folio: The folio the evicted folio is refaulted into.
+ * @shadow: Shadow entry of the evicted folio.
+ *
+ * Isolate @folio before changing its activation and reference state, then
+ * put it back so the LRU can use the restored state. If @folio is still
+ * queued for insertion or another caller owns its isolation, account for
+ * the refault without changing its state.
+ *
+ * Context: @folio must be locked and referenced; IRQs must be enabled.
+ */
+void workingset_refault_lru_managed(struct folio *folio, void *shadow)
+{
+	if (folio_isolate_lru(folio)) {
+		workingset_refault(folio, shadow);
+		folio_putback_lru(folio);
+	} else {
+		__workingset_refault(folio, shadow, REFAULT_COUNT_ONLY);
+	}
+}
+
 /**
  * workingset_activation - note a page activation
  * @folio: Folio that is being activated.
-- 
2.53.1-Meta


