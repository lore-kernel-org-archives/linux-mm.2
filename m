Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D72D5606A326
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 00:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XjdtEeY8
Received: by kanga.kvack.org (Postfix)
	id 2A24A6B05B2; Tue, 15 Dec 2026 19:44:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 22AD36B05B3; Tue, 15 Dec 2026 19:44:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F3B96B05B4; Tue, 15 Dec 2026 19:44:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7D5326B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:44:58 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E2526A08EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:44:57 +0000 (UTC)
X-FDA: 85548001434.26.EC2C3BB
Received: from mta0.migadu.com (out-55.mta0.migadu.com [91.218.175.55])
	by imf08.hostedemail.com (Postfix) with ESMTP id 9D5FB160009
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:44:55 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XjdtEeY8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.55 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797381896;
	b=iWfhXeeFOJDv9UEqG7UGiVsGr2Q7DDXfy6sL4LVcrKVZuvxaYtYtC+C5YuBmiEezvTdxP7
	Svb6pMgMqwq0fXlcmQxWvW/3sHal5IJyhogLpmg9GAxJoeZwvu5mQfMuqmOxa6mBojUo4K
	qFiG0zZKjJ0kRnaGd6c+JO/iiOUgGDo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797381896;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K0NLO1349riS1fUcOPfRik3PgYf1QzFY6ABgARnV1Sc=;
	b=4GXnUiM9+ng/h7Gm4+IOaMnu/avGJK1gq5I638DP/qVg2TYuwSQNwWO+JDm8CYXDh0ZZog
	sZgTOlrPX4AdFAs1KYZbciFWq/q6pIwxJj3ZkmwTR/9DxgMAIPR41yETXwcpcZKlG4SeH0
	KykIg0cyyg9AeQJySQLyJ8g7/dM/+UU=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XjdtEeY8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.55 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Z0MbrEbgstoEaWMlZkS5l60B14EE69TLtdVmmcJyTWQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797381893; v=1; x=1797986693;
 b=XjdtEeY8CHwqCy4b96VZeOwM/Ee4bNhITozaEhUVXkepjhoBGw1E3g0hxod97bDvmYhKkFFE
 yXcap+BNDuuY8chraN9kpczeXj/tc58lNBN6mvCPpgDCqdNhwJ8cTvqAX0Rcy5gtW5IfBCTOrrj
 gOB9ilJ+wiPUwdQfrrvN6P+M=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 5ecd652ea61cd184;
	Wed, 16 Dec 2026 00:44:53 +0000
X-Mizu-Trace-ID: 5ecd652ea61cd184
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 16:44:52 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Masaharu Noguchi <nogunix@gmail.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Jianyue Wu <wujianyue000@gmail.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, Kairui Song <ryncsn@gmail.com>
Subject: Re: [PATCH v3] mm/zswap: make zswap_pools xarray lock IRQ-safe
Message-ID: <ayHUhENJadzUReA3@linux.dev>
References: <20261213-zswap-pools-xa-irq-v3-1-ae34b0074e4f@gmail.com>
 <CAO9r8zPop5S72P5oz1dtBB91bHadxcnY8Un2Dfq02pqkEg1GHQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAO9r8zPop5S72P5oz1dtBB91bHadxcnY8Un2Dfq02pqkEg1GHQ@mail.gmail.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ai7914rsc4akyt5ahd5npsrkc4fgqafk
X-Rspamd-Queue-Id: 9D5FB160009
X-HE-Tag: 1797381895-273283
X-HE-Meta: U2FsdGVkX1/ZVGPZBbDcNxDBBrgr8x5oVHHmLWW9zMer+SBliuoNJAs65K0sSdUueH8BtUazIGDE++ZeN5hNmo5Cpp9GzLaLG0jPKZYU77G1DF/0sUznTqoTC/L38IYNp+d/N/ZX7nd8rK37afsmHqjaYQfxUbltPlWRbV/rPgiQKUPjvkwtnwJ45tiIZ8PBtTCEYYC2TwTsLh9aFKTj6gGKXn1e2vymZEPxHp1nl0uvf+L+65uJlBYaHVxhhOgE9AcAVtZyvIFyowXh0DyxBedkl8eB66cDhgJnuFpmiY5nDAxWFoBhxmm81w8U9BNR/BBM7eF+ECk81oYxFxQxd9sqREXIO72G2p90K3ijai5PCOEyQMYjeBZtkp68ve3LhNlTJZwaUdpDKr/I9uw8B+ke9AIxJCIp3gzAhnygkDkcuTsLKniddoEGd8Mg5w+1ajTtZLz4ZADxh8z4wo4JHBMMIKRD4M6MUmgkY4EPFg4OyDlqEDeD3C+JmLykUjd4p0p82/5uBQNMhe0g18+rOjQaSArnlT1hyJ0OVoC5wNEVqmPZKTSxPUF3Ja31PmVs8JlBSd4rKAnkemqrem6UF9iccr5/BbgUUIN/6dTpMPsNim5GR3vt7nOjgTOD1Jpvpuapv6V8cSCvv/RsOXcTy4C8ofHfGRxNobJz11RoiWZukoJMNiQHIMwEWc5bjznHpsYOEkOnn39+hxY998loA/aGXnil4fkaRbjikZ+oFNVHMbAO97egnvKM/hJprLDN19CW08umFPDBARZF/ei40jIM6QczvkHe8dfiym9j0yVayTEQlGmhhJD3/VHT/zUbKQjVDagSo1Z+YHnPUtcweTQQL6cnLjnbthTPizRDcBywy5uc/EpwMD+9jAdZxDB94H0xPUvT1Pq22lngo3haE1LUbRBsAitJW6kxjMt3y1mKTfw5tM4V7jatoD/JPhbWUkUDsgaJqgncSkznNR0
 3YnwFuNB
 bIi7onohmXob6btsJjDc4c6iaDswfS5rszBCo8js0EG82abcWm0qv36/qEVZTJYHnWY5ZJ7Ke715ccSAPVq7CQVOrZ18OrJ8Wr5fgOoJEfQL2yhTtuUvnKkdl6pbGu9XFTPhBv5FqkHjcOYHAS2YrRBcVcLzStNYrqaA0PpC1UeFyyuTvJcRRwnRzT6Fqmi+U/bWYtJQscjfAuSl1OWEg2BPOxitZOd6S4WfluWkrOlTESF9yoO6+LlJK/g2CfPFNeddvXX7uta2b5Y37d7uB7QwryXVfHzeafigjaMRx71z2r6/g6i82v8bUql4gDBA0dxKEejJBc3oisX7Iw67geanja+uWCS7pNohlKNS4PtpvF/zjkMQVzflnGA7oJsMhzyxl9iVYf8Ehk4lFTTpOVExgswXnuvlbAgEa3xVxCMGmZ2AqE6uatr9VV2zaatP/uggi5uOpqnIkFwoqycogxyypbevAjQtXMVRR+jI9nrH8AQK8OhwQCPXUlB0OmcIXyH4Yh1PlwHuUvskB07XJp0LfpaN+GPY3x7v1C44O+xO1vanYmPsLZJpcskHnhzhcYnecS9Lr03m1HUxL8taRrCnfrxvS7SE1gsW6L4q3rOx4dV8Bsknpp7gjftdlUz0CpqQmJYg50S2QwaWabUYqo8SlvXHrLqwKfHKztethrAFBRcqTWa+DW8KAyqvoi8/k9GOF2WHGz7iOaJ5LOrllp8vb4F7VSPU8obbGEUO4NPJExBsC43A8ztTsBwlbdPlZKN0RMGHR5ct6ZMS9U263rSnt60tJmdgBrYi8jBPFn1KYOTou91/ZoCrr3mcVZlN1yPOZsmRya9QGgpE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 07:51:45AM -0800, Yosry Ahmed wrote:
> On Sat, Dec 12, 2026 at 10:13 PM Masaharu Noguchi <nogunix@gmail.com> wrote:
> >
> > zswap_pools is currently initialized with XA_FLAGS_LOCK_BH and updated
> > via xa_alloc_bh() and xa_erase_bh(), assuming __zswap_pool_empty() only
> > runs in softirq or process context.
> >
> > However, when zswap_invalidate() is invoked from __remove_mapping() ->
> > __swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
> > swap_range_free(), the caller holds swap_cluster_info::lock via
> > swap_cluster_get_and_lock_irq() with hardirqs disabled.  If
> > zswap_entry_free() drops the last reference to a decommissioned pool in
> > this path, percpu_ref_put() invokes __zswap_pool_empty() synchronously
> > with hardirqs disabled.  Calling xa_erase_bh() then invokes
> > spin_unlock_bh() -> __local_bh_enable_ip(), triggering
> > lockdep_assert_irqs_enabled() in kernel/softirq.c.
> >
> > Convert zswap_pools to XA_FLAGS_LOCK_IRQ, use xa_alloc_irq() in
> > zswap_pool_create(), and use xa_lock_irqsave() / __xa_erase() /
> > xa_unlock_irqrestore() in __zswap_pool_empty() so erasing preserves the
> > caller's IRQ state.
> >
> > Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
> > Closes: https://syzkaller.appspot.com/bug?extid=8c0d16449ca24f4c9d82
> > Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize layer")
> > Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
> 
> Please do not send too many versions in close succession, especially
> to just enable the changelog. It's fine to note that the changelog
> needs to be updated in the next version but not send it right away.
> 
> Yeah I think it's possible for this scenario to happen, although it's
> not very common to have multiple pools at runtime which is the only
> way this can happen AFAICT. We can fix it as suggested in this patch
> by disabling IRQs when accessing the zswap pools xarray, but I worry
> about having IRQs disabled when zswap_invalidate() is called. That's a
> lot of work to do with IRQs off and I am not sure if it's actually
> required.
> 
> (Adding Kairui and Shakeel)
> 
> Does __remove_mapping() actually need to use
> swap_cluster_get_and_lock_irq() to begin with? Or is it just
> __memcg1_swapout() for the swapcache folios?

I think you are asking if __memcg1_swapout() is the reason we have to disable
IRQs and yes that is the reason. However we can fix it with the following:


From: Shakeel Butt <shakeel.butt@linux.dev>
Date: Tue, 15 Dec 2026 16:17:53 -0800
Subject: [PATCH] mm: don't disable IRQs for swap cache removal in
 __remove_mapping()

__remove_mapping() takes the swap cluster lock with IRQs disabled when
it removes a swap cache folio. The lock itself doesn't need this, as it
is never taken from IRQ context. The only reason is __memcg1_swapout(),
which requires its caller to disable IRQs.

Only one part of __memcg1_swapout() needs IRQs disabled: the update of
the cgroup v1 per-CPU event counters in memcg1_charge_statistics() and
memcg1_check_events(). They use non-atomic __this_cpu_*() operations,
and the uncharge path can update the same counters from IRQ context.
The rest of the function is safe with IRQs enabled.

So disable IRQs around these updates inside __memcg1_swapout(), as
memcg1_commit_charge() and memcg1_uncharge_batch() already do. This
replaces preempt_disable_nested(), which was needed only on PREEMPT_RT
where spin_lock_irq() does not disable IRQs, and
VM_WARN_ON_IRQS_ENABLED(), which checked the caller.

Then take the swap cluster lock in __remove_mapping() without disabling
IRQs, and drop the IRQ requirement from the comments of
__memcg1_swapout() and __swap_cache_del_folio(). Nothing else under the
lock needs IRQs disabled. workingset_eviction() only does atomic
updates, the swap cache stats use the IRQ-safe helpers, and
swap_cache_del_folio() already calls __swap_cache_del_folio() with IRQs
enabled. Reclaim now removes a swap cache folio with IRQs enabled,
apart from the cgroup v1 event counter update.

VM_WARN_ON_IRQS_ENABLED() has no users left. Remove it, together with
CONFIG_DEBUG_VM_IRQSOFF, which only existed to enable it.

Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/mmdebug.h |  6 ------
 lib/Kconfig.debug       |  3 ---
 mm/memcontrol-v1.c      | 13 ++++++-------
 mm/swap_state.c         |  3 +--
 mm/vmscan.c             |  6 +++---
 5 files changed, 10 insertions(+), 21 deletions(-)

diff --git a/include/linux/mmdebug.h b/include/linux/mmdebug.h
index ab60ffba08f5..dcfb20564bce 100644
--- a/include/linux/mmdebug.h
+++ b/include/linux/mmdebug.h
@@ -142,12 +142,6 @@ void vma_iter_dump_tree(const struct vma_iterator *vmi);
 #define VM_WARN(cond, format...) BUILD_BUG_ON_INVALID(cond)
 #endif /* CONFIG_DEBUG_VM */
 
-#ifdef CONFIG_DEBUG_VM_IRQSOFF
-#define VM_WARN_ON_IRQS_ENABLED() WARN_ON_ONCE(!irqs_disabled())
-#else
-#define VM_WARN_ON_IRQS_ENABLED() do { } while (0)
-#endif
-
 #ifdef CONFIG_DEBUG_VIRTUAL
 #define VIRTUAL_BUG_ON(cond) BUG_ON(cond)
 #else
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a..f63c89ee7d95 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -871,9 +871,6 @@ config DEBUG_VFS
 
 	  If unsure, say N.
 
-config DEBUG_VM_IRQSOFF
-	def_bool DEBUG_VM && !PREEMPT_RT
-
 config DEBUG_VM
 	bool "Debug VM"
 	depends on DEBUG_KERNEL
diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index b7f286888507..70d54c712a47 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -264,7 +264,7 @@ void memcg1_commit_charge(struct folio *folio, struct mem_cgroup *memcg)
  * folio->swap.
  *
  * Context: folio must be isolated, unmapped, locked and is just about to
- * be freed, and caller must disable IRQs and hold the swap cluster lock.
+ * be freed, and caller must hold the swap cluster lock.
  */
 void __memcg1_swapout(struct folio *folio, struct swap_cluster_info *ci)
 {
@@ -272,6 +272,7 @@ void __memcg1_swapout(struct folio *folio, struct swap_cluster_info *ci)
 	struct obj_cgroup *objcg;
 	unsigned int nr_entries;
 	unsigned short private_id;
+	unsigned long flags;
 
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_swapcache(folio), folio);
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
@@ -314,15 +315,13 @@ void __memcg1_swapout(struct folio *folio, struct swap_cluster_info *ci)
 	}
 
 	/*
-	 * The caller must hold the swap cluster lock with IRQ off. It is
-	 * important here to have the interrupts disabled because it is the
-	 * only synchronisation we have for updating the per-CPU variables.
+	 * The uncharge path can update the per-CPU event counters from IRQ
+	 * context, so disable IRQs while updating them here.
 	 */
-	preempt_disable_nested();
-	VM_WARN_ON_IRQS_ENABLED();
+	local_irq_save(flags);
 	memcg1_charge_statistics(memcg, -folio_nr_pages(folio));
-	preempt_enable_nested();
 	memcg1_check_events(memcg);
+	local_irq_restore(flags);
 
 	rcu_read_unlock();
 	obj_cgroup_put(objcg);
diff --git a/mm/swap_state.c b/mm/swap_state.c
index 886b58bea86b..3ab1a2e5d8b5 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -328,8 +328,7 @@ static void __swap_cache_do_del_folio(struct swap_cluster_info *ci,
  *
  * Context: Caller must ensure the folio is locked and in the swap cache
  * using the index of @entry, and lock the cluster that holds the entries.
- * If @swapout is set, the folio should be in reclaim path and IRQs
- * should be disabled.
+ * If @swapout is set, the folio should be in reclaim path.
  */
 void __swap_cache_del_folio(struct swap_cluster_info *ci, struct folio *folio,
 			    swp_entry_t entry, void *shadow, bool swapout)
diff --git a/mm/vmscan.c b/mm/vmscan.c
index ca2b39ccb1f3..a395d4c4f061 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -649,7 +649,7 @@ static int __remove_mapping(struct address_space *mapping, struct folio *folio,
 	BUG_ON(mapping != folio_mapping(folio));
 
 	if (folio_test_swapcache(folio)) {
-		ci = swap_cluster_get_and_lock_irq(folio);
+		ci = swap_cluster_get_and_lock(folio);
 	} else {
 		spin_lock(&mapping->host->i_lock);
 		xa_lock_irq(&mapping->i_pages);
@@ -695,7 +695,7 @@ static int __remove_mapping(struct address_space *mapping, struct folio *folio,
 		if (reclaimed && !mapping_exiting(mapping))
 			shadow = workingset_eviction(folio, target_memcg);
 		__swap_cache_del_folio(ci, folio, swap, shadow, true);
-		swap_cluster_unlock_irq(ci);
+		swap_cluster_unlock(ci);
 	} else {
 		void (*free_folio)(struct folio *);
 
@@ -733,7 +733,7 @@ static int __remove_mapping(struct address_space *mapping, struct folio *folio,
 
 cannot_free:
 	if (folio_test_swapcache(folio)) {
-		swap_cluster_unlock_irq(ci);
+		swap_cluster_unlock(ci);
 	} else {
 		xa_unlock_irq(&mapping->i_pages);
 		spin_unlock(&mapping->host->i_lock);
-- 
2.53.1-Meta



