Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E2D9606A332
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=seZQoS6D
Received: by kanga.kvack.org (Postfix)
	id 316926B00EF; Wed, 16 Dec 2026 10:45:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A62E6B05B1; Wed, 16 Dec 2026 10:45:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 140AF6B05B6; Wed, 16 Dec 2026 10:45:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C1CAA6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:45:22 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 25D821C44A1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:45:22 +0000 (UTC)
X-FDA: 85550270484.28.22401D6
Received: from mta0.migadu.com (out-168.mta0.migadu.com [91.218.175.168])
	by imf06.hostedemail.com (Postfix) with ESMTP id EE023180009
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:45:19 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=seZQoS6D;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.168 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797435920;
	b=w73Pzga4b+idT1HTkCCZH4GxUwerTb1l0qBMinzLeFg/jubw0QGv8KLVG/jhQRpiMYFdUU
	jaa0muz9uC785t+8HOs0RxaXcxsRMo2Xw9E1q9C8o1LzrVA2TbLwhBbUiLCw8CZoAyQpn/
	wFNHAv+N2Uprrn1IQ36nLi5GiAHO30E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797435920;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=SItCmK1Upn2ycupb4Er50oay68ZOdZgcOZgqM3M002w=;
	b=OcYG8WkE/9+3NriVIL97T41hBFwrsXovg9PUBI8rDJZtQnkayJ1kmVTK0ZCdztllqk7qPe
	8LKKR36OQmLlfFDF+tF0EuJo6MB/8c+FF4fFaIWkGZ/iocqxNHQ/ZHwRCPP+M5fb3tBEeN
	3kVdM46lFlK8eQwSHsNqE26qbmic85c=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=seZQoS6D;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.168 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=o9PDmhYXyIG369wbWVFAcBfWFCkv98TXLGcWXOWE19k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797435918; v=1; x=1798040718;
 b=seZQoS6DN7/EryyVg926AVwSsNKxN/Nxsu/98whABkqpOIwtfx+lmPveybxzvx3W1PXLyEUK
 dSR0gf/yJpE3eRDjjIqt1OPM7JDDSJaGxoGlJ5AHXHPsW3EG46NO2qJz6X0/3YcTHicaBDfNOk+
 41M9Ri4iJrOftI1D0XUcnZWk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 89de66201e1d6301;
	Wed, 16 Dec 2026 15:45:16 +0000
X-Mizu-Trace-ID: 89de66201e1d6301
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Vlastimil Babka <vbabka@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Meta kernel team <kernel-team@meta.com>,
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com,
	Yosry Ahmed <yosry@kernel.org>,
	Masaharu Noguchi <nogunix@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mm: don't disable IRQs for swap cache removal in __remove_mapping()
Date: Wed, 16 Dec 2026 07:44:55 -0800
Message-ID: <20261216154455.2928575-1-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: EE023180009
X-Stat-Signature: fxobzwnu7c78xz1jfrwceuawtahgcw3d
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797435919-552133
X-HE-Meta: U2FsdGVkX18Qy1wKB7U3cRAJUXkf+pM7MAUWIESrE6Ifsq+s2C1p2lnLgp35N2bq/aLC6dsgYGaXLIcqCjLhrgzlk9d9Z6vYiNeKqVJXE7BQXSRJqFml/OUlpeuXBXfT/ia4htyxuyRABAC3xnQji6mNWo/wmJk8M2Mmeim0Fk2iSScFHRiLjhlsxYEyo1A+E/gzuEH0giV1h5NToUEWyaTcI2PSXEDlhStgVbfHO/TMZkcxIyCnPjdW3r/Ax1p/hHAMMKetv2XAw3wvn6QnN7RFS3rVFWxmL2fLvDW5rPwdcTCFlLRwYQMWLLEKbOs0QE0OnFTExxyIzGEQkSILWS12JaiPSTkfyStvLaoXN2OlNkD9W442H1hkS6uSZM+wxmdjey3S7F0KNGaw2HXFwRtP1IzT6LLNIyGjRV3XIiVjXfiX0JNbBxdmACAqtNx2S14bqFip0ky41Mb0DrXGZktkFYzZIq4lox3XL75zMKjX8ddkAyZHrBgak7OPvinbxecCa+NpDTqe4V1ECaME4/VAyMP9bfMugtVHOmMSuessvVPOnBIIqb+0E66S1KFENVbgXeXYktKCwBFZVDMMEK+TuAnQnLLHV6cBsrT0m/oj9fqgzI5vaG/4NO5CplCppGu2jHcJRtqwtIwRzCeZFG7wTY9ksfVNKl5zcqSr1YZSzF3EHDg3XYnlLVpMSZd8I9SGIIc5pECI8zI7/jPqomV2o2K+YgKYQehF2g1PnHOCpndCyOgsUsSTPkAVVjQzwTNTqTC+aKHy/+2LfKu7EkjwV1LqCvkmXDRlOyU5hnCd9LWYB+F1CFf39G+GJ4kNwcHjUwtDGCzSi2fzStM/51kv2TEddBOtjgt0YoDu+3tMOcH5uThhZnjESasKKvxOIuCNavO1LHqIPqRjNMxpw9eCp+RZEWvhgLij2c5h+O338wq51wZ+IQyklZRaJ8+HXjbWRPQzYklQcNcZgE8
 g+D7F5xD
 snla2Ukxy4gPPpgm1mY32Pz9rHWdDVRhpwC41RY7u5Sfup8bEAeVyYAQXJSBcmOkyRzotwtgC1veerl9bEYkEULJGl7luShHeUI+twvaTT3Ul6AAetMOx5RtchkhYjlMBgDfeRJY86qXQvnJu2vKGHrVoSoarHbNfr6fO6qV/Jp9wJfwJV3Ib/Xo0zQTLniySLa/aJxt0jq1MpoYYxpl/nJ3hDdcicfI5lPfxoulox81ifWHilbmgFzFC+U+3oJtjzjmtc+4bzR8RG5+Ib5QWXf84ydqEbGQCshAMsPnHsipVh+V7qlCPk36wPzLteufatQqlSaLoM9aY/zM7S5bnLc9HLJQBT3TwYKnK3u14AfxdVMssBZ+zybXKnQnftpLZTrOY9ocmdGM2xz0gDqrBz9s8Ka0Ovtd4g4GOhE8o7kadFdR0zmiMJkg9n0HIniVkjFlU0m+5qtRO0a2wj7FSEVYGpgn3eSc91CwCIXtyoqS6p/cTnQW9L8eKiClfO9xzI51gy1DxFnsobqLfQ6/DWfnkjj2TEe0vrLAIYz6EeaaNpEBQXuH0WXVqK4c/71cRMA2xA49LQGWahVzDoPTma+8yHtp1RChTdek1+sLuv7/fRH9PQyMy99IncIMuZ3R6bCzkaz1q39tIvMSON2o21subM4jQ7+ARqJWamiL3cacqX9/QzvdEX9b565yG9f/+fN4Zj71RRKu7H+E9tbdOuUSIrI7AVoM80+twSmSkjDgklQ6H2ugiU3Z7kl7eEm3RksWEsJ85+KFBxS8TFRXBMcWRFg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

syzbot reported a lockdep warning in __zswap_pool_empty(). With IRQs
disabled, __remove_mapping() can free swap entries through
__swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
zswap_invalidate(). When that drops the last reference to an old zswap
pool, __zswap_pool_empty() calls xa_erase_bh(), and spin_unlock_bh()
warns because IRQs are disabled.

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

Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize layer")
Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8c0d16449ca24f4c9d82
Suggested-by: Yosry Ahmed <yosry@kernel.org>
Tested-by: Masaharu Noguchi <nogunix@gmail.com>
Cc: stable@vger.kernel.org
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


