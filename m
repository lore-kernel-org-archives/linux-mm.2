Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D261E606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PyaXB5Ij
Received: by kanga.kvack.org (Postfix)
	id 440D46B05B4; Mon,  7 Dec 2026 22:45:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CB1F6B05B7; Mon,  7 Dec 2026 22:45:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E86C6B05B8; Mon,  7 Dec 2026 22:45:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E1CD76B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:45:09 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 46FBA120953
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:45:04 +0000 (UTC)
X-FDA: 85519424928.02.586B8AE
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	by imf19.hostedemail.com (Postfix) with ESMTP id F07431A0009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:45:01 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=PyaXB5Ij;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf19.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796701502;
	b=n2+4f7t9lBVccqbm/t3ynGjvcf2UU8CsVR2E4qkvELWw44vKDRHa8oVn3K4iniUS0SRkDg
	2rfmsB/XG7aUGrSmPWZIe/9umapy3NkLoptekclJyribmbWpBY+7ZlfAifJfLbdqga4ScO
	FRFw8ccDAyN0wdF7wH1tl/zJ/PcsFsk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796701502;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6j9DQw6RX7VssYTCpxNrKAm1kDjii1Nh06q2Q1jO4mA=;
	b=jkRzgiB83+A79SM+E07PThxdV9h2vILcziTlX5kiPk/ZnMTTd+gdOV19IcE0/Em6rTEYsc
	zdJ3HUllKArqbzxLjF1ygzCB20u8N+4vRS3lRh40holLe9o3awOCGcFURJul4MX2WScBih
	XjP6zLZsIjJpEqwyu/dMG1bXuBrU9ts=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=PyaXB5Ij;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf19.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f07a960666so41265985ad.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 19:45:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796701501; x=1797306301; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6j9DQw6RX7VssYTCpxNrKAm1kDjii1Nh06q2Q1jO4mA=;
        b=PyaXB5IjbLfxo9gSrZkVJCX4IV0RaE7KIjzJ+kDrhWHaTXZ5jUf1aO+zJ2HZEh0yJA
         GuvKpWbxczSsUcndA+q2VvWivzT44q84ZvR3f3twVBw0Rc933PhogqIdup9u0/E9Qk1W
         HlUBMn81097SPA3ekyw8PpwjSTlLGiFH4r1xLNJsnFNfnGHyR8+Y8kt28X7WtIXz1pFD
         g6BBnHp7SpWKunGJC/4slUelwADlSt3wOhAi7Jq/Bz1BsRMY0GiKl8+RvnNxs61UPnca
         8+SK81syzQSSLvhzwZ9TKAKHChVH71wRmMqMgzJu6R8w6gj3oXa8wpqdCc5uwHTdvgny
         TiKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701501; x=1797306301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6j9DQw6RX7VssYTCpxNrKAm1kDjii1Nh06q2Q1jO4mA=;
        b=ykIkyUvZZEOHt7dm00j/anQ3pUGMraHJQTcjUkzSet9K3fNNp0lHtL3nG8oMqGaNMZ
         0yHDrro7WuiUNISPo93pVW7FSXppYzQqKqV/1eTZ//IQ1y6NlfeE5g5VTpPVgua1L0RL
         i3wPTwG5nda3VlPPPCPN6ZYu4mQLd5SNWVxpGRH+hXLcx9hG7LyW1S1q5ROfGLRrA5be
         hudkrTLJHtQGH1hXGV2iFJDm8MOYZCvc3qIN1c7mdkvwGwCsjNkPECe50zMOoI0O5cbM
         2PxWveStkPJbw3znriWcvqlfpftBEie4uGHU+EYV7c8U+baF9d+qT357egKFUfxuccWf
         As2w==
X-Forwarded-Encrypted: i=1; AL+hErGaJvQ5h0Ehc/fbwWNQEC/Lno9KfLnZw5gkRotrw/MSxLlQ52RBrZUVXBIQQ9kinMuQ4OReLx0m/A==@kvack.org
X-Gm-Message-State: AB4q+uHEBVquQil1/AXC3nsp1O68rz2gr82eyr/vN5tJlqY0lDit1BHs
	JHaiX7iYFpzVweQwHsEiqxgwvFqbC1toWjKYSZgOJ10zdy/+On6ZGEGlUeb397+zgjc=
X-Gm-Gg: AZFdTZcRmF7IExNZbEDOYP01qib8IqycM5BFCQ7PLnJ2kYKMK6GuH1oE6WZDiFZcs/+
	Ih0CVKq4ppO1bW+XJphiTgd3KRuB8GQRmVVR3xdgNZ7sXf5kvg9rQyJwfs9WLl/kk9Mk89rk8KS
	u07GYXbbDRTJCMe2YgqFD/VUlU0f68rbq9bqUG0jj+nHTeGL0VIzEGfxsAmrtK/8b3sLv6IIYrV
	qMfmm8TCyoEU9hJOtqEbuYsEvKrBeMTcJPdJIhsvl1FTG9cvuF+YGcM/qEs4yOXLksMyIjIk6Em
	2OnLX22i4pr7yKzPtwZCQg6Zv3ttSqZ/aRzQSe2TpBc0h9L+lFmTfjP0AfZY7fFBd1hnEmpPcgB
	yYWIfG7wbH+c2XuyQ1I6vEgDSES73G2YyZvWqsHb+7nnpZJKbfG7x7QcNJg/LZHT2LSqT3jlLpD
	7GqK3fun2DJ6Al0TpMuWD0pak+u5OcqRWmDXNIS27sssgQY58e42NyVQHpLc8PdrjwRzV1rUSQb
	hBDhDYN73IyRBxXJ70pjgUXOt3np+xgQYSEvZUopj9A0S1WdQV6mc7MinOfMtbDmH5loVZFtq5f
	8ELotqMwhytZsm/NkTqPoFrMAwvfet+sEpdz0U7rNztSW+Plxhn2
X-Received: by 2002:a17:90b:3eca:b0:3b1:82fb:7e03 with SMTP id 98e67ed59e1d1-3b5e0653a1bmr12510220a91.11.1796701500654;
        Mon, 07 Dec 2026 19:45:00 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.100])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca72sm1925646a91.4.2026.12.07.19.44.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:00 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org
Subject: [PATCH v4 3/4] mm/vmemmap-optimization: track optimization state in shared vmemmap pages
Date: Tue,  8 Dec 2026 11:44:30 +0800
Message-ID: <20261208034431.2106799-4-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208034431.2106799-1-songmuchun@bytedance.com>
References: <20261208034431.2106799-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8qgkt6nwuskw5tyhe9db7jbzk3syj387
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: F07431A0009
X-Rspamd-Server: rspam07
X-HE-Tag: 1796701501-739927
X-HE-Meta: U2FsdGVkX18WwDEDF+PevqwatI8VXIEaleT4v0hsoDV9FkclJKE37kBUaM+z1uHm4LnIlVVUc6rpFjKtpivhQRVokkoytLZX5okSYHQ4Sy/qMuQeBes1pp5pfvA7Ld3iHPk6iaVp309Y9rg3OkOcmB6qGkOeZ5Fh1mNZeYOV8k8oFG/d/hJaN3TuuoXFfG2MRQg9pozQWPwCd1vLTfMUI/yNt7r6IGd4HeOSU/Q/5DQrlDCx4qZLmL7H+xti4/JV2OHSRX85p6Tnrt839azXHP6HXpD9D3lYdjMlpuq9Qt14FXoKrRnhJUgGU2MIgzp0P/4bOBbcczCReJSM7FNA1BordYkJiV2YfiYaZoYbpeB2d/jz57F2RCS32CILKDQjJJClbTPhEcSG/Wb7uSLBUN16/g+Iu0uAPW6gP/UtesAEwWLRPLQ3dwEq05haVjOadBv4HcMozf2eioK2hwFOQXYwo9bs+RS3e5gKi499yCzjWH6HVvE2gdA8iEBciFxPxcAv/LMGjVqm0LVJRlecfGnBQOnen2jBTLbAI2NGS6LAlfVt29/8n43UyJyNuW6Pqz5hCRJfZL9Zm+vUobAQlqZZRtd17DJWQ0wxws6noGd3aApEMnRxdi25mjMr9Fx4VZSASJBIpGB6DJzRBq7rWV2Fk6STQKaqWb248dFFc5VY6V890/07oNmOz77Ltr2pY9JSuS8pkcZUvTnpOxbSWbHU4U7hfngOJtYLR+bT0UrLXv+MZPsL2l6tGRQQgpC3a0qrkdZq2LflT6oKjtPDVy/6O9dOQ3i5qvX0B5L1U+jtC523Sepv6xF4i4cFsUzfbcffygwJI7I7lMVyQKmV3Ko/jDtyaDXChzKOzsI5UcEzXL9lFG1AXM+UnSrFZBYCZ/pIeRPZnn1kYV3U6VXJFkyQQ4NNOzaoxyS2l+eQNu1s8gZIFJeFNDdJqpe/lhYVq5EpiyOyI1zNM12Dqq+
 YNdvTIVh
 h4lw3qX2W0KjVSFM+ETmHRq6cEP2mW0JSriORc0MmtkkcatIGTe6nYUdJEyMrY+rbnDnNrC9HhiD72E+zEyAhgJxkqCCgJbisgzKrjdet83TUiChymT7UMjvGB8mxsD2UfwJRo84LEd9h3gsZG6iPcjshOYt+3ZFuGkXEaxUnSJnC+NSVyhXq/QnhPA8RwJvW7G283yyr/Foby06lQ8Q1vnQ2ebAgDXtZkXOvJq0x802Wa4LZX3AI94M86TDmghG2YMgF+eM2NognhGd86wrt483ngR61HmtcVf9V7DnrOdYmHhqSYRqcDlRda1plxaTe3oh7sC81byNnia4Kll513mqAUeLehUMITLTt2f9aGzB7XC/M+Lj2WFNU//yZN78BoCMWuUZtgZ8VsSlCEeVWg8BJXVxol7JObZjBht0dfBWwOev42VJKNpPFj1s+loBVkMbXazOv9MF1hI4vn39mrqY9BWmz2KbRONOMLgYwIDtfnqs9BP1Yqa6fJ5IPdjgl3HcucNRqxDEwSNazEnRF0Zbe0ZAzoQfgZZhx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Updating HPG_vmemmap_optimized in __hugetlb_vmemmap_optimize_folio()
is subtle and counterintuitive.  The flag cannot simply be set after
optimization succeeds.  When TLB flushing is deferred, accesses can
continue using the old head page after remapping.  The flag must
therefore be set before remapping so that it is copied to the
replacement head page, then cleared if optimization fails.  This
couples the flag update to vmemmap remapping and TLB behavior.

A separate state transfer is required in gather_bootmem_prealloc_node(),
which derives the optimization state from section metadata and copies it
into HPG_vmemmap_optimized before the section state is cleared.  This
extra action is needed only to keep the two representations synchronized.

Reuse PG_owner_priv_1 in the first struct page slot of each shared
backing page to record the optimization state, and provide
folio_test_vmemmap_optimized() as the common query.  This lets consumers
determine the state from the folio's vmemmap instead of maintaining and
transferring a separate copy.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
v4:
- Add the deferred TLB flush note to vmemmap_restore_folio() kernel-doc
  (suggested by sashiko-bot)

v3:
- Replace PAGEFLAG() with page-only accessors to avoid exposing invalid
  folio accessors (suggested by sashiko-bot)
- Rename the folio query to folio_test_vmemmap_optimized()

v2:
- Move PG_vmemmap_optimized to PG_owner_priv_1, since PG_owner_2 aliases
  PG_anon_exclusive on THP tail pages (reported by sashiko-bot)
- Document that folio_vmemmap_optimized() returns true only after the
  TLB flush has completed (suggested by sashiko-bot)
---
 include/linux/page-flags.h           |  3 +++
 include/linux/vmemmap-optimization.h | 12 +++++++++++-
 mm/hugetlb_vmemmap.c                 | 12 ++++++++++--
 mm/sparse-vmemmap.c                  |  6 ++++++
 4 files changed, 30 insertions(+), 3 deletions(-)

diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index 2b8582838a4e..0da1f1ec2e23 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -132,6 +132,9 @@ enum pageflags {
 	/* Some filesystems */
 	PG_checked = PG_owner_priv_1,
 
+	/* Set on the first struct page in a shared vmemmap backing page. */
+	PG_vmemmap_optimized = PG_owner_priv_1,
+
 	/*
 	 * Depending on the way an anonymous folio can be mapped into a page
 	 * table (e.g., single PMD/PUD/CONT of the head page vs. PTE-mapped
diff --git a/include/linux/vmemmap-optimization.h b/include/linux/vmemmap-optimization.h
index b77a3161419e..8f70c7d9e7d6 100644
--- a/include/linux/vmemmap-optimization.h
+++ b/include/linux/vmemmap-optimization.h
@@ -11,8 +11,8 @@
 
 #include <linux/align.h>
 #include <linux/log2.h>
+#include <linux/mm.h>
 #include <linux/mmdebug.h>
-#include <linux/mmzone.h>
 
 /* The number of retained vmemmap pages with HVO enabled. */
 #define VMEMMAP_OPTIMIZATION_PAGES		1
@@ -106,4 +106,14 @@ static inline bool vmemmap_optimizable_pfn(unsigned long pfn, unsigned int order
 
 	return (pfn & (nr_pages - 1)) >= VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES;
 }
+
+static inline bool folio_test_vmemmap_optimized(const struct folio *folio)
+{
+	const struct page *page = folio_page(folio, VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES);
+
+	if (!vmemmap_optimizable_order(folio_order(folio)))
+		return false;
+
+	return test_bit(PG_vmemmap_optimized, &page->flags.f);
+}
 #endif /* _LINUX_VMEMMAP_OPTIMIZATION_H */
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 336b1405cd6a..7d43138dd569 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -209,6 +209,11 @@ static int alloc_vmemmap_page_list(struct list_head *head,
 	return -ENOMEM;
 }
 
+static inline void ClearPageVmemmapOptimized(struct page *page)
+{
+	clear_bit(PG_vmemmap_optimized, &page->flags.f);
+}
+
 static struct page *vmemmap_dup_page_from_list(const struct page *src,
 		struct list_head *vmemmap_pages)
 {
@@ -216,6 +221,7 @@ static struct page *vmemmap_dup_page_from_list(const struct page *src,
 
 	list_del(&dst->lru);
 	copy_page(page_address(dst), page_address(src));
+	ClearPageVmemmapOptimized(page_address(dst));
 
 	/* Ensure updates to @dst page are visible before set_pte_at(). */
 	smp_wmb();
@@ -331,7 +337,8 @@ static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
  * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is deferred,
  * the lock must remain held until the final TLB flush.
  *
- * Return: %0 on success, negative error code otherwise.
+ * Return: %0 on success, with folio_test_vmemmap_optimized(@folio) returning
+ * true once the TLB flush has completed, or a negative error code otherwise.
  */
 static int vmemmap_optimize_folio(const struct folio *folio,
 		struct list_head *vmemmap_pages, unsigned long flags)
@@ -382,7 +389,8 @@ static int vmemmap_optimize_folio(const struct folio *folio,
  * tail page back to distinct backing pages allocated for @folio, while
  * non-optimizable entries remain unchanged.
  *
- * Return: %0 on success, negative error code otherwise.
+ * Return: %0 on success, with folio_test_vmemmap_optimized(@folio) returning
+ * false once the TLB flush has completed, or a negative error code otherwise.
  */
 static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 {
diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 51fa77982ca5..8d3455efbff9 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -189,6 +189,11 @@ static __ref struct page **vmemmap_tails(struct zone *zone)
 	return pages;
 }
 
+static inline void SetPageVmemmapOptimized(struct page *page)
+{
+	set_bit(PG_vmemmap_optimized, &page->flags.f);
+}
+
 struct page __ref *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
 {
 	const unsigned int idx = order - VMEMMAP_OPTIMIZATION_MIN_ORDER;
@@ -215,6 +220,7 @@ struct page __ref *vmemmap_shared_tail_page(unsigned int order, struct zone *zon
 		memmap_init_page(page, zone_idx(zone), zone_to_nid(zone));
 		prep_compound_tail(page, NULL, order);
 	}
+	SetPageVmemmapOptimized((struct page *)addr);
 
 	page = virt_to_page(addr);
 	if (cmpxchg(&pages[idx], NULL, page) != NULL) {
-- 
2.54.0


