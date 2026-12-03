Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35728606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 09:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ia5SqHKP
Received: by kanga.kvack.org (Postfix)
	id DD16A6B05C1; Thu,  3 Dec 2026 04:28:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA8796B05C2; Thu,  3 Dec 2026 04:28:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CBE566B05C3; Thu,  3 Dec 2026 04:28:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A30D86B05C1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:28:53 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 34C2A1C3E2F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:28:53 +0000 (UTC)
X-FDA: 85502147346.21.B55C0A6
Received: from mta1.migadu.com (out-75.mta1.migadu.com [95.215.58.75])
	by imf15.hostedemail.com (Postfix) with ESMTP id 52109A000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:28:51 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ia5SqHKP;
	spf=pass (imf15.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.75 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796290131;
	b=2e+6lpN13cUnHUpnXAqjEsoWEUXZxJJA/plnstsub+MwoCGwO7tB3iGbjQQe5LOTDH7lyv
	e1C/2+FOh4RLFAlYNNlcY7ERqeUwChHPT6d02bWdEUNVvB/Qvos2exjHG/6ZRqrC2iEy2b
	AyMiqeVHNthseKEUw+UwDppAh2/H9eU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796290131;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mTW/HacUG/ALB8ZT4VWhSPYgMzPH7AeDgTKYM0DW15Q=;
	b=bM9LPUIHJSoGfI4hDucM+kM8qcH+V0MHG48hj0s93AzTJ3a74y1tHBVBHq0tz7gEXHAHLH
	fufCF/5KOq4NiUoduGMT0s6W0cQcdaDcYSH+0xJ19aLMvqlS254zfIenHc0Z3ZrU48njjD
	StyZIC1Ei2deCBZd2UZv6QjvK2eKr+c=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ia5SqHKP;
	spf=pass (imf15.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.75 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=AmgCxe8QUlM6Ibu6ZBb/pjUmsSGJRjxvkaNVlGN3oGk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290130; v=1; x=1796894930;
 b=ia5SqHKP7DP5YWl0ah6mNpgZlvhbtstdZgof2K0hpZizR5yUpm8X5Ynp8eCHUQOrC2xBA5mG
 8BWm/++g1PZIflhAc8/h/w1vbxE9ITIRFN56SLwfdICGcMvcUOyk2Cb+dPi2TKB+CSZIoEyZ7tt
 LNdE9U5CJGmYK/xgdytI4G/M=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1d12c3498238fd93;
	Thu, 03 Dec 2026 09:28:49 +0000
X-Mizu-Trace-ID: 1d12c3498238fd93
X-Migadu-Flow: FLOW_OUT
From: Hao Ge <hao.ge@linux.dev>
To: Suren Baghdasaryan <surenb@google.com>,
	Uladzislau Rezki <urezki@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	Hao Ge <hao.ge@linux.dev>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v6 08/10] mm/vmalloc: undo what a failed __vmap_pages_range_noflush() installed
Date: Thu,  3 Dec 2026 17:27:26 +0800
Message-Id: <20261203092728.157806-9-hao.ge@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203092728.157806-1-hao.ge@linux.dev>
References: <20261203092728.157806-1-hao.ge@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 3eyqnmgcyd3i1aeo9iq1shp3oao856f9
X-Rspamd-Queue-Id: 52109A000B
X-HE-Tag: 1796290131-337349
X-HE-Meta: U2FsdGVkX1/HvooMDeFgHXOnY/2VMu9CGWZ2Lebx7PRAjMNl7yUlYN3bDS0gYaAhh4pss7gGDA47pc/2egQNkQFThPwhx/x8wPoNn0b5+XLvQtjTYSPn08yE8Diig/tkL8693Tt37VJt8/r5cd0RkB6zCz5EyomnYRO8mmb9SZMMStK8/U5wiLbr3Bf7L1UXX6ckU1BOuzhoJkCUA2QQskB+/cFnn3caUldttyOO8YQsPHEHitX1RlOOJBRPdTEhjukgUULZ0WbqH+bq47b172gwGgkPNgZCQghh0UOs3vVoFzwuqVIwCWegDZRQ76dJlouUBmAVBVkkmiCjgJbv2Kn0c66cg1+Afv0n8Unz145hIYoY3GcaMuOO1nyqZhb+I9bFbx0lghHLG6SlFa/Is4ZLJYn89T30eyFudt6pELZqnUw9Ku/DTl0L0Q7kjOvNZonbF9mkX5nQTnmGJQPqixtn6TE5qk8Il9aTD5R6pYuRgyx5ymvU9H2KPrS+DOqv8yAATMqwEmVGxYbqYVuIWrjwrERudzuVfWLz6a1uQHSgPkz/5XkYHXoN3guqjX8LEG48x+MyGVm7JMpljXl2Tnc6mjMDCePD/DyKdm17P+wMLlZBUjpDfz+xVUq9s/ECVH/NV+QBhOUDnw3c/GuOk+oxS2O/PbdmLi3SrIWncrHIyQQWFLb40RIGodEoBN/wtOMh90Erunij4ScQn4Mnaf3WdHEjmPEgIeJ29vrs5PO1D/6CD+Z8mUDgyiTpsug3Bfbw+9JRiH7JiMn/1OtT/6w5IP9ALX9RUv+6HfPiKPv6vrYaZveeO9/YU1sD14MZYe8/xVqCcLVpOwTJBUQ7vRcJpzIT/ZWXv4C3Dnpv1Yl2WDvxTcZu2Uj2xVQdcaKn+RWuQDOVfuf8QvazgwOv5n76ej6gQUOeSkIb7c4b5NW2aQoN9l8hD6YCkMvVyxb4KCCj1DCoJ1t28GJlEHt
 FnlRp5wp
 lhwUILUuzW2fTJvMskr5csAFOxnK2znK5ASUr6rtoCm1zeOOHlPaZ52gWGY1sQn7xnEm+YPXzThnKEcPNN1WgjFxj6d13aco0aToeZxTbUsrn7/YeU2Wc/q3ui2+YsrrUg6/bFuttaEPSOfrW2dpc/9L/04cv0GrHQSv/QXFPhla37lBmqHCK9a24OrpdakXEl39vUwKMb4RnSRtfDJXflvwRfnit81JOimNmgmKI/SRRKcpT7IKx+3edE1jeJ0xD54KdwOUmvsdyA2Unr25/Pc0lh4gWBHyjV3NTv6mqGIvHzgSRLunsDX0meNoKl6jqBDGQR6Ev9/o/Fgqbgqb8Yf5S7fsrHB6xxX9eNWb1Zx6Md/f07Tr2jE9NNeXeEeJWi24pFnrNUeQoWSP6IfRsMqca9/0KSPKTtU+PzJhYGke2HJnvNiPRFa7VMES/seBH68feMWgnF+SSS/7rcTkt4oWBOnifSQvmSBKk43/nASoHxDl8/JbKEGNfusG0A2y3M835YwmViBsuRCJExmRrcs2rWCwQTj6q6vJ7V+3Sp8DclllDIs7wB9o+xnpf+UQv+x3hfZv1rbBbCSK7xH0A+7wV78tts9YfvFpjDy/hdBVtCiS6YttDMZZWjFjblBlfIftYWbtohjTAoYhUaI8WUMwyNwOVwy7XpgiJPTOpCEdcueRP5jaVaainUQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A page array is mapped into a contiguous virtual range by
__vmap_pages_range_noflush(), which serves vmap_pages_range() and
the vmalloc paths, and by vmap_pages_range_batched(), which serves
vmap(). The walk may fail halfway, and the PTEs installed so far
stay behind.

The callers do not agree on who cleans it up. pcpu_map_pages() and
kmsan_ioremap_page_range() roll back what they mapped, while
vm_module_tags_populate() and the __GFP_NOFAIL retry loop in
__vmalloc_area_node() expect a clean range from the mapping function.
For them the leftovers stay mapped, and the next attempt to map the
same range trips the WARN_ON(!pte_none()) in vmap_pages_pte_range().

Both __vmap_pages_range_noflush() and vmap_pages_range_batched()
now undo what they installed, up to the point where the walk
failed. vmap_pages_range_noflush_walk() reports how many pages it
mapped through its index into the pages array, and the batched path
uses the end of the last installed batch.

Going further would clear PTEs that are not ours.
vmap_pages_pte_range() fails with -EBUSY instead of installing over
a PTE that is already set, so a PTE below the failure point can
only be ours, and a PTE above it belongs to somebody else, for
example when the caller's range overlaps an existing mapping.

The flush_cache_vmap() now only runs when the mapping succeeded,
as flushing a half-installed mapping is pointless. The undo flushes
the cache and the TLB itself with vunmap_range_nokmsan(), which
leaves the KMSAN metadata alone.

The KMSAN metadata is set up for the whole range before the mapping
starts, so the undo tears it down as a whole and flushes its TLB
right away, since the undo paths do not go through the lazy purge
and vmap() may retry the range right after. The undo may run with
a non-blocking gfp mask, so it passes gfpflags_allow_blocking() as
can_resched.

The undo calls a new kmsan_vunmap_range(), which tears the
metadata down and flushes its TLB in one go.

Suggested-by: Suren Baghdasaryan <surenb@google.com>
Suggested-by: Uladzislau Rezki <urezki@gmail.com>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-a99dfd25-ba6c-40a4-94db-2046a2d97d70
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 include/linux/kmsan.h | 19 ++++++++++++++
 mm/kmsan/hooks.c      | 12 +++++++--
 mm/kmsan/shadow.c     |  4 +--
 mm/vmalloc.c          | 61 +++++++++++++++++++++++++++++++++++--------
 mm/vmalloc.h          |  3 ++-
 5 files changed, 83 insertions(+), 16 deletions(-)

diff --git a/include/linux/kmsan.h b/include/linux/kmsan.h
index e071c33abded..02b46e44385a 100644
--- a/include/linux/kmsan.h
+++ b/include/linux/kmsan.h
@@ -161,6 +161,19 @@ int __must_check kmsan_vmap_pages_range_noflush(unsigned long start,
 void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end,
 				bool can_resched);
 
+/**
+ * kmsan_vunmap_range() - Notify KMSAN about a vunmap.
+ * @start: start of vunmapped range.
+ * @end:   end of vunmapped range.
+ * @can_resched: whether the unmap walk may call cond_resched(); pass
+ * false from atomic context.
+ *
+ * KMSAN clears any present PTEs of the shadow and the origin of the range,
+ * flushes TLBs and caches.
+ */
+void kmsan_vunmap_range(unsigned long start, unsigned long end,
+			bool can_resched);
+
 /**
  * kmsan_ioremap_page_range() - Notify KMSAN about a ioremap_page_range() call.
  * @addr:	range start.
@@ -365,6 +378,12 @@ static inline void kmsan_vunmap_range_noflush(unsigned long start,
 {
 }
 
+static inline void kmsan_vunmap_range(unsigned long start,
+				      unsigned long end,
+				      bool can_resched)
+{
+}
+
 static inline int __must_check kmsan_ioremap_page_range(unsigned long start,
 							unsigned long end,
 							phys_addr_t phys_addr,
diff --git a/mm/kmsan/hooks.c b/mm/kmsan/hooks.c
index f2d6a598ad3c..674a89196d49 100644
--- a/mm/kmsan/hooks.c
+++ b/mm/kmsan/hooks.c
@@ -147,6 +147,14 @@ void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end,
 			       can_resched);
 }
 
+void kmsan_vunmap_range(unsigned long start, unsigned long end,
+			bool can_resched)
+{
+	kmsan_vunmap_range_noflush(start, end, can_resched);
+	flush_tlb_kernel_range(vmalloc_shadow(start), vmalloc_shadow(end));
+	flush_tlb_kernel_range(vmalloc_origin(start), vmalloc_origin(end));
+}
+
 #define KMSAN_IOREMAP_META_ORDER 1
 
 static void kmsan_iounmap_pages(unsigned long start, unsigned long end)
@@ -213,7 +221,7 @@ int kmsan_ioremap_page_range(unsigned long start, unsigned long end,
 		mapped = __vmap_pages_range_noflush(
 			vmalloc_shadow(start + off),
 			vmalloc_shadow(start + off + PAGE_SIZE), prot, &shadow,
-			PAGE_SHIFT);
+			PAGE_SHIFT, gfp_mask);
 		if (mapped) {
 			err = mapped;
 			goto ret;
@@ -223,7 +231,7 @@ int kmsan_ioremap_page_range(unsigned long start, unsigned long end,
 		mapped = __vmap_pages_range_noflush(
 			vmalloc_origin(start + off),
 			vmalloc_origin(start + off + PAGE_SIZE), prot, &origin,
-			PAGE_SHIFT);
+			PAGE_SHIFT, gfp_mask);
 		if (mapped) {
 			err = mapped;
 			goto ret;
diff --git a/mm/kmsan/shadow.c b/mm/kmsan/shadow.c
index 1af03f83d2ea..fb65178426be 100644
--- a/mm/kmsan/shadow.c
+++ b/mm/kmsan/shadow.c
@@ -332,7 +332,7 @@ int kmsan_vmap_pages_range_noflush(unsigned long start, unsigned long end,
 	origin_end = vmalloc_meta((void *)end, KMSAN_META_ORIGIN);
 	kmsan_enter_runtime();
 	mapped = __vmap_pages_range_noflush(shadow_start, shadow_end, prot,
-					    s_pages, page_shift);
+					    s_pages, page_shift, gfp_mask);
 	kmsan_leave_runtime();
 	if (mapped) {
 		err = mapped;
@@ -340,7 +340,7 @@ int kmsan_vmap_pages_range_noflush(unsigned long start, unsigned long end,
 	}
 	kmsan_enter_runtime();
 	mapped = __vmap_pages_range_noflush(origin_start, origin_end, prot,
-					    o_pages, page_shift);
+					    o_pages, page_shift, gfp_mask);
 	kmsan_leave_runtime();
 	if (mapped) {
 		/* Undo the shadow mapping set up above. */
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 0f2b50ad1a7d..1ba543b039af 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -752,7 +752,8 @@ static int vmap_pages_p4d_range(pgd_t *pgd, unsigned long addr,
  * may have contiguous chunks, as hinted by @shift.
  */
 static int vmap_pages_range_noflush_walk(unsigned long addr, unsigned long end,
-		pgprot_t prot, struct page **pages, unsigned int shift)
+		pgprot_t prot, struct page **pages, unsigned int shift,
+		unsigned long *mapped_pages)
 {
 	unsigned long start = addr;
 	pgd_t *pgd;
@@ -775,6 +776,7 @@ static int vmap_pages_range_noflush_walk(unsigned long addr, unsigned long end,
 	if (mask & ARCH_PAGE_TABLE_SYNC_MASK)
 		arch_sync_kernel_mappings(start, end);
 
+	*mapped_pages = nr;
 	return err;
 }
 
@@ -785,18 +787,35 @@ static int vmap_pages_range_noflush_walk(unsigned long addr, unsigned long end,
  * The caller is responsible for calling flush_cache_vmap() after this
  * function returns successfully and before the addresses are accessed.
  *
+ * On failure the PTEs installed by this call are torn down before
+ * returning, so a retry sees a clean range; PTEs that were already
+ * there when the walk failed are left alone. When @gfp_mask cannot
+ * block, the teardown skips cond_resched(), it may run in atomic
+ * context.
+ *
  * This is an internal function only. Do not use outside mm/.
  */
 int __vmap_pages_range_noflush(unsigned long addr, unsigned long end,
-		pgprot_t prot, struct page **pages, unsigned int page_shift)
+		pgprot_t prot, struct page **pages, unsigned int page_shift,
+		gfp_t gfp_mask)
 {
+	int err;
+	unsigned long mapped_pages = 0;
+
 	if (WARN_ON_ONCE(page_shift < PAGE_SHIFT))
 		return -EINVAL;
 
 	if (!IS_ENABLED(CONFIG_HAVE_ARCH_HUGE_VMALLOC))
 		page_shift = PAGE_SHIFT;
 
-	return vmap_pages_range_noflush_walk(addr, end, prot, pages, page_shift);
+	err = vmap_pages_range_noflush_walk(addr, end, prot, pages, page_shift,
+					    &mapped_pages);
+
+	if (err && mapped_pages)
+		vunmap_range_nokmsan(addr, addr + (mapped_pages * PAGE_SIZE),
+				     gfpflags_allow_blocking(gfp_mask));
+
+	return err;
 }
 
 int vmap_pages_range_noflush(unsigned long addr, unsigned long end,
@@ -808,7 +827,13 @@ int vmap_pages_range_noflush(unsigned long addr, unsigned long end,
 
 	if (ret)
 		return ret;
-	return __vmap_pages_range_noflush(addr, end, prot, pages, page_shift);
+
+	ret = __vmap_pages_range_noflush(addr, end, prot, pages, page_shift,
+					 gfp_mask);
+	if (ret)
+		kmsan_vunmap_range(addr, end, gfpflags_allow_blocking(gfp_mask));
+
+	return ret;
 }
 
 static int __vmap_pages_range(unsigned long addr, unsigned long end,
@@ -818,7 +843,9 @@ static int __vmap_pages_range(unsigned long addr, unsigned long end,
 	int err;
 
 	err = vmap_pages_range_noflush(addr, end, prot, pages, page_shift, gfp_mask);
-	flush_cache_vmap(addr, end);
+	if (!err)
+		flush_cache_vmap(addr, end);
+
 	return err;
 }
 
@@ -3742,13 +3769,15 @@ static int vmap_pages_range_batched(unsigned long addr, unsigned long end,
 	const unsigned int nr_pages = (end - addr) >> PAGE_SHIFT;
 	unsigned int prev_shift = 0, batch_idx = 0;
 	unsigned long batch_start = addr, batch_end = addr;
+	unsigned long nr_mapped;
+	unsigned long mapped_end = addr;
 	int err;
 
 	err = kmsan_vmap_pages_range_noflush(addr, end, prot, pages,
 					     PAGE_SHIFT, GFP_KERNEL);
 
 	if (err)
-		goto out;
+		return err;
 
 	for (unsigned int i = 0; i < nr_pages; ) {
 		unsigned int shift = PAGE_SHIFT +
@@ -3758,8 +3787,10 @@ static int vmap_pages_range_batched(unsigned long addr, unsigned long end,
 			prev_shift = shift;
 
 		if (shift != prev_shift) {
-			err = vmap_pages_range_noflush_walk(batch_start, batch_end,
-					prot, pages + batch_idx, prev_shift);
+			err = vmap_pages_range_noflush_walk(batch_start,
+					batch_end, prot, pages + batch_idx,
+					prev_shift, &nr_mapped);
+			mapped_end = batch_start + (nr_mapped * PAGE_SIZE);
 			if (err)
 				goto out;
 			prev_shift = shift;
@@ -3779,12 +3810,20 @@ static int vmap_pages_range_batched(unsigned long addr, unsigned long end,
 	}
 
 	/* Remaining */
-	if (batch_start < end)
+	if (batch_start < end) {
 		err = vmap_pages_range_noflush_walk(batch_start, end, prot,
-				pages + batch_idx, prev_shift);
+				pages + batch_idx, prev_shift, &nr_mapped);
+		mapped_end = batch_start + (nr_mapped * PAGE_SIZE);
+	}
 
 out:
-	flush_cache_vmap(addr, end);
+	if (err) {
+		if (mapped_end > addr)
+			vunmap_range_nokmsan(addr, mapped_end, true);
+		kmsan_vunmap_range(addr, end, true);
+	} else {
+		flush_cache_vmap(addr, end);
+	}
 	return err;
 }
 
diff --git a/mm/vmalloc.h b/mm/vmalloc.h
index 4406a1c5b1e9..fe6314ce55e6 100644
--- a/mm/vmalloc.h
+++ b/mm/vmalloc.h
@@ -40,7 +40,8 @@ void clear_vm_uninitialized_flag(struct vm_struct *vm);
 
 int __must_check __vmap_pages_range_noflush(unsigned long addr,
 		unsigned long end, pgprot_t prot,
-		struct page **pages, unsigned int page_shift);
+		struct page **pages, unsigned int page_shift,
+		gfp_t gfp_mask);
 
 void vunmap_range_noflush(unsigned long start, unsigned long end);
 
-- 
2.25.1


