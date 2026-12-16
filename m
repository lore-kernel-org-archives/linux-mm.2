Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6FB91606A6A0
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 17:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mba4Wjzl
Received: by kanga.kvack.org (Postfix)
	id 211B56B05BF; Wed, 16 Dec 2026 12:52:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E84F6B05C1; Wed, 16 Dec 2026 12:52:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 104AF6B05C2; Wed, 16 Dec 2026 12:52:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DA79E6B05BF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:52:25 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 184061C39B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:52:25 +0000 (UTC)
X-FDA: 85550590650.13.F860256
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 2782E4000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:52:23 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mba4Wjzl;
	spf=pass (imf01.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797443543;
	b=E5nDCSJ2a8CRVAnwL9tMM83qjJRLNCdUAiYx1LIoRhyZ7T1PohLAB3b+E46MmTZN7tUZTh
	8zQgjp5JK5txYYDQyU5dVd4H08LhRxuhE7k0I2ikMXH9eByBHFR2SfZDCZyTQMjB4cQDKz
	BmaeEcYKyDkqiqOJYz3jf6TZ4GZLn9o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797443543;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RJjrAUQ+L2ooVkJuEoWNj6vV5Br2odmTDc+7UuDmkDw=;
	b=8nNhd3amrvPZZhEahZlcvxP7tsoA4Xry8G/D4On1wC+Zj8riVEasDz7F62TJNVtCX3CT7C
	NHLikeBC1CO6m806zPC95Z0Kca2QY1JSmojQ5aVU/tMCpz4bIdXSqc8Tcisr4G7cwHRYR6
	JewuO/sovP7WZYOvGV132PlqmqhlCLg=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mba4Wjzl;
	spf=pass (imf01.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9F4D862640;
	Wed, 16 Dec 2026 17:52:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E6A1F00936;
	Wed, 16 Dec 2026 17:52:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443542;
	bh=RJjrAUQ+L2ooVkJuEoWNj6vV5Br2odmTDc+7UuDmkDw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Mba4Wjzld1tpVWhEJxYW2DE6DEaoBVZRiNgVhqNqTiJbL/cfMSPksKP25auJ08SQS
	 zgp/mQryErjLQN6iSd91LJPWGh7HHFh8UpgHLPgpzHI4qY9AxIxSrjFsGyCTAYTRkE
	 u4zEqPbnAhsglLr14ev1ZFYoUPsaluPuR3DZsrNIf56b7nUTNCcpEMvYeeuthlepYM
	 l30LjSBcqFBuOsIVVkK1pnhX+edPmPsP7U+/8NnWAL3RaKiZGGM1YDRLpxOm7/B71x
	 GRZz3g2iyXiStMMvl7Xk73EcmmtP+ekOZRiP0WiwnJ3rqLIiOK30smsMXBaPu7JMFy
	 Cv8bxYHARr/tw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Wed, 16 Dec 2026 17:52:03 +0000
Subject: [PATCH v2 1/4] mm/mlock: cap mlock_count at 1 for batched mlocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-some-more-ai-fixes-v2-1-547e9a8dd805@kernel.org>
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
In-Reply-To: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=7653; i=ljs@kernel.org;
 h=from:subject:message-id; bh=6tpqGnF1JQJgcsM/mc+PHnEvq8tfonjQgVtJzYrQukE=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLKVzp/sSDK14z76+tqLuJbYV9+69XwzJh0ospz8Wi7zs
 Yz3NOlfHaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZhIuw3Db7aCDsOVSSuDkg+l
 TJYRC/29fZ7T80nT1XPZlutl6WzMS2D4H7ntyDujZ8qxk1ucnJJ/PVxw12G1h2Hs9bX9wS8+sRs
 mswIA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2782E4000A
X-Rspam-User:
X-Stat-Signature: 87zsk4pokn1fgdba9tbach1nzgeo9839
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797443543-291344
X-HE-Meta: U2FsdGVkX19iGXAGNJooC+/RWECqjYcvx4ANmtylaGP3BGJ5LKXxsrUCfCl6shQ0uMaUOn/0oNpcTAtlS1y7WkR3/cfD7DUouVQkSnTV4eQ9WKpXzDEXKuJjwfYo1YibuBoAVpG+58kux4ZT+QBd2Ldg8JVUmTRzeIyvNSM6uPSN9sWzx1QJxCLh6Ibkx+lFDdkDnCylah0YxP8+DfnIhfVnWgzd1jfHkgsRTpgtwo6Z/LsBwDtCN9c3L8rSNNVemlS4H6CRvQKVTN4JAeuESsovtOH26g1g2BWA9CS3uQQiuRL9wPigT1cjmIqR6mOydB2eb0IFgMxH6x4rc73gUc6Wkb6VjWeONOysD6oLO1k4q2M4ZDgJjF3HYRHQsFG2U5l7SC39LP8GvDslJ1CzzpNWJjVO4MfEcVP6Wngg/9ukgFHQePDq0xzAmJf89sWTC5PAKJFT6U9anMMkFumw+xjgZAUsx9OlNEvr2/4zBcWIFQ2hSrGenfkBRqny9uZgM2aFPI/HF5LEr8hl1znkQvLc3Ws7dZdgfBE1EnL3qUu/3VR7bACQAHaja/3GXNv59pDvMLJuMyptHiJ6INReh9QzjcC7YnzcAGqFpN1qcSqP/ZB6HcxSTaVdR9fhBIxKDT6k2L1FAOYf/LHva51SN2bumqmuhh07LLsBZm7po8iQHQIjjZ99IvDZSBtmRh99UkT+qd9lLB2o4hP8qKqcW2XUhRLVm42+Q8O2hlm5tialUGK03AWAHHY0Yu1f3WzJ2jbJUICxdgOWUh6h/ApQdY7jaKPDjbwF/0LFPTP0yjQIN1mAR0OSd4g8CF7uQU6xwdgmws6s7D2FAWBtQ02LDqHDbLrTvSnL9Q38NM4inC/0y+kOYZ/63aDBcwN7nM3XbuU+P3xv06Lqqu5wio+GEQX3tNxP6R6EZj+RmhiY6yXWr8QCVeXPTOFhnmyZ+fK+IkzcWhm3IO0bWtuqtuz
 e1tLEvat
 cbTxV//RcsaCItl3CnxvfilgugvKkSSv2NpETec60LXd4wBfbmfHPfwU+vxJnjknHJAfPHp1TrAMhR2C9PZSw5vzTDf01gvXITt1u+vWkfMb7cXRFvg6nxRDGiPit5cZUzoD/Hf8TKzMxVthtjAP/OPod/c8cSvZOEuKF92UchqsUaoGh0g/b6yzo0PElcVzIh+d9LDTSTwWyG1fS2QACjkwfooFImIM1pOhiFWvz9Twwm2orJ8H4/g3C3IGUSLGS6HOops9jyRXVvP60fFMYZGmyP47fuQw6Zg/RZCBlSYh+9GZv3ugS6FRh9BF8b5LwlsDh1B+t+b9hDnrgKfrCNfdhh8LRCx98wsOPkx6X7sD1zTZzv6mVimM/G419Mjn2X/FO4IDYKrWAC+UA77QeLRtXgq50eJ4YxXpKPva7f5z7vh8ZURhV6hXTlX3aXwjGHEgRqyeSmO8SptzCOp6i424TNO6ygKE9HMQUCs5tQWwc1Ry5ksOEI2PrqF3ezrn3ROPiYVVXh9tL0OE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mlock_folio() and munlock_folio() batch per-CPU, and nothing orders the
batches of two CPUs, so a batched mlock can run after the munlock which
pairs with it:

    CPU 0                          CPU 1
    =====                          =====
    fault in a locked VMA
      mlock_folio()                /* queued */
                                   zap the pte
                                     munlock_folio()
                                   mlock_folio_batch()
                                     __munlock_folio()
                                       clear PG_mlocked
                                   fault again
                                     mlock_folio()
                                   mlock_folio_batch()
                                     __mlock_folio()
                                       mlock_count = 1
    mlock_folio_batch()
      __mlock_folio()
        mlock_count++              /* 2, for one mapping */

The last munlock then leaves the folio mlocked and unevictable until it
is freed.

Go to some pains to avoid annoying races - don't let a batched mlock, or
a direct one that set PG_mlocked, add to a non-zero mlock_count, since a
racing batched mlock might have already counted it.

Also, to ensure further mappings are counted, mlock an already
unevictable folio directly rather than batching it, as well as any folio
whose batch would be drained immediately anyway.

Taking the lruvec lock for each folio mlocked directly is slow when many
processes mlock the same file, so don't take it to count another mlock
of an unevictable folio.

Such a folio is on no LRU list, and clearing PG_lru keeps everybody else
away from its mlock_count.

If a folio is mlocked but not yet unevictable, an earlier mlock of it is
probably still in the local batch, so drain that first so that both are
counted.

Fixes: 2fbb0c10d1e8 ("mm/munlock: mlock_page() munlock_page() batch by pagevec")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 Documentation/mm/unevictable-lru.rst |  5 ++-
 mm/mlock.c                           | 81 ++++++++++++++++++++++++++++--------
 2 files changed, 67 insertions(+), 19 deletions(-)

diff --git a/Documentation/mm/unevictable-lru.rst b/Documentation/mm/unevictable-lru.rst
index 8d11fe6a0854..816bffd0bb17 100644
--- a/Documentation/mm/unevictable-lru.rst
+++ b/Documentation/mm/unevictable-lru.rst
@@ -321,8 +321,9 @@ mlock_folio() sets PG_mlocked immediately, then places the page on the CPU's
 mlock folio batch, to batch up the rest of the work to be done under lru_lock by
 __mlock_folio().  __mlock_folio() sets PG_unevictable, initializes mlock_count
 and moves the page to unevictable state ("the unevictable LRU", but with
-mlock_count in place of LRU threading).  Or if the page was already PG_lru
-and PG_unevictable and PG_mlocked, it simply increments the mlock_count.
+mlock_count in place of LRU threading).  If the page was already PG_unevictable,
+mlock_folio() skips the batch and increments mlock_count directly; a batched
+mlock which finds it so only raises an mlock_count of 0 to 1.
 
 But in practice that may not work ideally: the page may not yet be on an LRU, or
 it may have been temporarily isolated from LRU.  In such cases the mlock_count
diff --git a/mm/mlock.c b/mm/mlock.c
index 1c70a7829394..709253abbcb4 100644
--- a/mm/mlock.c
+++ b/mm/mlock.c
@@ -58,12 +58,37 @@ EXPORT_SYMBOL(can_do_mlock);
  * indicate the unevictable state.
  */
 
-static struct lruvec *__mlock_folio(struct folio *folio, struct lruvec *lruvec)
+/*
+ * It is always safe to raise an mlock_count of 0 to 1.
+ *
+ * Otherwise a batched mlock may run after its own munlock, so undercount
+ * rather than double-count.
+ */
+static void mlock_count_inc(struct folio *folio, bool maybe_counted)
+{
+	if (!folio->mlock_count)
+		folio->mlock_count = 1;
+	else if (!maybe_counted)
+		folio->mlock_count++;
+}
+
+static struct lruvec *__mlock_folio(struct folio *folio, struct lruvec *lruvec,
+				    bool maybe_counted)
 {
 	/* There is nothing more we can do while it's off LRU */
 	if (!folio_test_clear_lru(folio))
 		return lruvec;
 
+	/*
+	 * An unevictable folio is on no LRU list, and having cleared PG_lru
+	 * nobody else can touch its mlock_count, so the lruvec lock is not
+	 * needed to count another mlock.
+	 */
+	if (folio_test_unevictable(folio) && folio_test_mlocked(folio)) {
+		mlock_count_inc(folio, maybe_counted);
+		goto out;
+	}
+
 	lruvec = folio_lruvec_relock_irq(folio, lruvec);
 
 	if (unlikely(folio_evictable(folio))) {
@@ -83,18 +108,17 @@ static struct lruvec *__mlock_folio(struct folio *folio, struct lruvec *lruvec)
 		goto out;
 	}
 
-	if (folio_test_unevictable(folio)) {
-		if (folio_test_mlocked(folio))
-			folio->mlock_count++;
-		goto out;
+	if (!folio_test_unevictable(folio)) {
+		lruvec_del_folio(lruvec, folio);
+		folio_clear_active(folio);
+		folio_set_unevictable(folio);
+		folio->mlock_count = !!folio_test_mlocked(folio);
+		lruvec_add_folio(lruvec, folio);
+		__count_vm_events(UNEVICTABLE_PGCULLED, folio_nr_pages(folio));
+	} else if (folio_test_mlocked(folio)) {
+		mlock_count_inc(folio, maybe_counted);
 	}
 
-	lruvec_del_folio(lruvec, folio);
-	folio_clear_active(folio);
-	folio_set_unevictable(folio);
-	folio->mlock_count = !!folio_test_mlocked(folio);
-	lruvec_add_folio(lruvec, folio);
-	__count_vm_events(UNEVICTABLE_PGCULLED, folio_nr_pages(folio));
 out:
 	folio_set_lru(folio);
 	return lruvec;
@@ -197,7 +221,7 @@ static void mlock_folio_batch(struct folio_batch *fbatch)
 		fbatch->folios[i] = folio;
 
 		if (mlock & LRU_FOLIO)
-			lruvec = __mlock_folio(folio, lruvec);
+			lruvec = __mlock_folio(folio, lruvec, true);
 		else if (mlock & NEW_FOLIO)
 			lruvec = __mlock_new_folio(folio, lruvec);
 		else
@@ -235,6 +259,15 @@ bool need_mlock_drain(int cpu)
 	return folio_batch_count(&per_cpu(mlock_fbatch.fbatch, cpu));
 }
 
+/* Can this mlock wait in the per-CPU batch? */
+static bool mlock_may_batch(struct folio *folio)
+{
+	if (folio_test_unevictable(folio))
+		return false;
+
+	return folio_may_be_lru_cached(folio) && !lru_cache_disabled();
+}
+
 /**
  * mlock_folio - mlock a folio already on (or temporarily off) LRU
  * @folio: folio to be mlocked.
@@ -242,21 +275,35 @@ bool need_mlock_drain(int cpu)
 void mlock_folio(struct folio *folio)
 {
 	struct folio_batch *fbatch;
+	bool first;
 
 	local_lock(&mlock_fbatch.lock);
 	fbatch = this_cpu_ptr(&mlock_fbatch.fbatch);
 
-	if (!folio_test_set_mlocked(folio)) {
+	first = !folio_test_set_mlocked(folio);
+	if (first) {
 		int nr_pages = folio_nr_pages(folio);
 
 		zone_stat_mod_folio(folio, NR_MLOCK, nr_pages);
 		__count_vm_events(UNEVICTABLE_PGMLOCKED, nr_pages);
+	} else if (!folio_test_unevictable(folio) && folio_batch_count(fbatch)) {
+		/*
+		 * Count an earlier, still batched, mlock first so that this
+		 * one isn't lost.
+		 */
+		mlock_folio_batch(fbatch);
 	}
 
-	folio_get(folio);
-	if (!folio_batch_add(fbatch, mlock_lru(folio)) ||
-	    !folio_may_be_lru_cached(folio) || lru_cache_disabled())
-		mlock_folio_batch(fbatch);
+	if (mlock_may_batch(folio)) {
+		folio_get(folio);
+		if (!folio_batch_add(fbatch, mlock_lru(folio)))
+			mlock_folio_batch(fbatch);
+	} else {
+		struct lruvec *lruvec = __mlock_folio(folio, NULL, first);
+
+		if (lruvec)
+			lruvec_unlock_irq(lruvec);
+	}
 	local_unlock(&mlock_fbatch.lock);
 }
 

-- 
2.56.1


