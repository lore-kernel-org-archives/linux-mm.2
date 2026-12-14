Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A547E606A330
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZeYknPT
Received: by kanga.kvack.org (Postfix)
	id 715746B05B5; Mon, 14 Dec 2026 09:03:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 677016B05B6; Mon, 14 Dec 2026 09:03:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 565F16B05B7; Mon, 14 Dec 2026 09:03:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 28C526B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:03:07 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BDECE160690
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:05 +0000 (UTC)
X-FDA: 85542755130.06.CD03039
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf17.hostedemail.com (Postfix) with ESMTP id 533A94000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:03 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=VZeYknPT;
	spf=pass (imf17.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797256983;
	b=TBUzLWcun/C177Vl0D+zZgLm1NKdq6vPmOB7ZoXwRszIMQahwCk378lvjxByGvXKNQtB9V
	blsn5ha1waBciL2NyMO9XtgcoicR3tEy4HelwYD1CEbSTqxedspaYyvd9IGkogOechIs1g
	K0EHYUfyUls27OTHbSIRRfRyuSXhTF8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797256983;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9kKPxwb6umjAQYE3xBv1MhRGVGFr/cGYlk2+LXqiFRY=;
	b=b/QIuNSISMiJG0ZFas3FLuvv/NbD4cImyYk6bZIvCH5rkUTk6FapEZapV3bxvoPFs+NHIJ
	k941SR6A0oCH+wTrLrLkamnAKvt1gbaaRtfKn5/EO39TJ02+0P4j5TX5tuLXpvZW9DZGs3
	QUUzOJAggC0rfNpVRRyWVMdp5JjKfp0=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=VZeYknPT;
	spf=pass (imf17.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256982;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9kKPxwb6umjAQYE3xBv1MhRGVGFr/cGYlk2+LXqiFRY=;
	b=VZeYknPTI8f8hKSxGFxvk3aUYwKk6jxr5az00h7EbPO8QhWOLhT5+fU/qwCFgwjCDggHjO
	WbtIEiCUPM/zOq326abcZBLif/dTBtfpyoFD8fRFeVxGogvaCCBwtQKOTKHdk6XweJY+yd
	SPtTAibaj9MDQ77rXuUH/3b0tW4Iq0g=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-558-7OLbSAVaO762MjGWLF7AeA-1; Mon, 14 Dec 2026 14:03:00 +0000
X-MC-Unique: 7OLbSAVaO762MjGWLF7AeA-1
X-Mimecast-MFC-AGG-ID: 7OLbSAVaO762MjGWLF7AeA_1797256979
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a68703d177so1980577f8f.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:03:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256979; x=1797861779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9kKPxwb6umjAQYE3xBv1MhRGVGFr/cGYlk2+LXqiFRY=;
        b=FwwLZxR2bOmUVTbifV6PkcbHhH+Stzv93Y6WaoQimrOVQwupkHP2wfqL9G0r1jhxMh
         5l903nU7yozUBXvLIXVDTl9ErqNOVb39C0hhZEZLDn5Flx5QRy2VSKxk2yhMc89QO64u
         d6wDYovmbVCq6H6lRf1l6Mf0XHVD3BWHziEkUm/4/HbMYPmfNETkNuCULI65TpW8C2el
         vJY7cFC3i+BkaXVVib+sWyLhwnI2w2nkWHp0OacxAkLVI1JifubArg/qw/HoK+y7GQpS
         TQjwHBvdc3R+KJmpx+rNZBdpUq/+yzh8HgVgesnJytJ9NftMZuIbkFdv0OiL01ecnahz
         Cj7w==
X-Forwarded-Encrypted: i=1; AL+hErF7bAQD151gcKDAkGx68f5tPuts1p2vW+G6qz3Zokya7hH1+Nz+StLtRXNfj1bI3991QYOERIJhDw==@kvack.org
X-Gm-Message-State: AB4q+uFX5DZ1NoTywsdzy00jcmaWzAJaIj+zeuNNU87duK2CdDHdr75j
	cU5VWyV+g9JD8sQMM+jc00kM0/mEIlMTOYxQ5DiZpvqJuWdisgPOmnwhQwkYCI/gBlX8RqQldNY
	4WKxqTdbxmTqLoyRgle7/hClpvMmhhOmEu4TgJ0bef5MoKJOu8kTd
X-Gm-Gg: AZFdTZfTz9cGfxVQe4zc57/IiVtGieE4cfzz59dIQYJMxC+IMSY0UJ8+sVd3XbtrqZe
	PRfUMCV5H7fgpTZ7kbk59FwSumjrFCP4dK/WudH4BoUhss1gmq6jNdPNeS7hs0pgjDyiw57k5Wd
	lrmqySgIWi7suoZYINSuK897+04OMWJMGMQzsLv83cH5JZ5+acKIpTOxg73gVUgLcb2hQJhA/kS
	Eh6GX+XcZz9n7AiifK3f8gqo8zjDrh/JjC1kd4dMkueNZWVcLnMmoRC1pMZ+ie9iZWwkYe9rUiu
	gAFwjKUPgojtkN5HgbiKr4x5d8fW3/a76BMWQbDZFSv5kK4dqo6qw6gp57oSIsM7y/Ehljf0WpR
	ftmSHyXDaWQTyXMAOSraoJ7WUe5irbaSVuEy6BdEOAg==
X-Received: by 2002:a05:6000:2dc9:b0:48f:bf71:2ad9 with SMTP id ffacd0b85a97d-4e4e7fa8218mr12091498f8f.41.1797256979042;
        Mon, 14 Dec 2026 06:02:59 -0800 (PST)
X-Received: by 2002:a05:6000:2dc9:b0:48f:bf71:2ad9 with SMTP id ffacd0b85a97d-4e4e7fa8218mr12091393f8f.41.1797256977972;
        Mon, 14 Dec 2026 06:02:57 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1528b3sm10698111f8f.4.2026.12.14.06.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:02:57 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:54 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>
Subject: [PATCH v12 04/11] mm: add PG_zeroed page flag and buddy merge
 tracking
Message-ID: <745dfb0ebae9f8dbb5863e9a6353f708589902a8.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RSoM6R1CWwCAroZ5_3JElObZk3il0iie55VeAzBj64c_1797256979
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 533A94000B
X-Rspam-User:
X-Stat-Signature: o73qs3tyy54uy4d1ici57xz76jhzypw9
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797256983-678478
X-HE-Meta: U2FsdGVkX18Ywz9O3JKC1ylMwxCUr6mRL35ohHChzRYl5a1eMgc/nBwz1JS4oR1DYJeavhiXBHp7fMUwi1MQX1+OhxfKJWF6fizAp3Oi73dNXUzD+QD5WXViCfQTQtE6Hl/BFpcPaRC2LR4oBNSiEg1Bj1qbmDdFzhqKFVNVJarq87WbICjUqxYSCNZ+75R5m36vDxmuP1/UEfEt+SJlDPvrLD/s6KzVLq/WZmAR2oEYCSYd+qzOc5sandJT6DnbwjmSfA8ddca07a9heu36/sXpjOTsu7DIklTwDUQbaRLhLAbnzfnx3ib0uFy9plOmZ0eaTOE11kn9vdXldX3/EwCCPRQSWf/rKX7YZdh3F6AsgFNSRXoGZNcTbXjAkV7cjDi1KxSQhSrjKrWwQR2Gn7Qvd1vt4FezPFBmoOfrESjaTpr6u/vBAo7LA3HzI0d7h0rj9JKD+cKC52SEBiYj52VfJjVeXr01W5M2Hb8ihswTQVnBYEyYm4B+y/7GrDH7Ikpbahgl7rfHe+SopGP8jJC5LkVDhPJhLfjdaaXQddugSYv7IXdgF/zDLlswHyJKOdK2R6JI5MsXTTjjYejNbnd6NBj+oMbw6UJZ6Z19WV8esGQHTbo1L+g4WntVhH3AJY1SFKMQdJtyjdB0H8ZCHt1LeLwkQF55l+JxoG5QZDuiRscjV95UebPSYHT2laaE3cdntRdNF0N/zYxkdDlH3RfR3R1oP3IHfO6OveQvxyAScrpccTWCaoP1M+E6iO7JgabECK5wzuNJ7qdH67L8A/p5lZPF7FH5NDyIE6QkyzvFuilTo98rAirCBwelP7GwLyELdz1/8iTphnATqpmz4MLr3VkiGz6oQgLgSVlB+K6lmbq7QgWAtvMSVMQQoo/y4bT4HCirPA5cYj7Da8KOH7AvA/UiT9+ZPkvQ5UUrHZDiTIvv85hLvn4kd0aEMnB815O6V5LuLsJClybvTuu
 Jfa9hi+3
 XnBwirYB0kXA0y9Sur/JiP7R5orVMvh89oH4YdE+V7On7t8wEYAeBYHuAvAi9wAih84o0noQ71Bgq3hoyZVIcOiPYiN4T5ZRDNNbs+eshoPyndKW7cCb4l0pZvHLr+Tl9ayAZHnekOU3n7m2BoS7UakOszIDk2LqYcyOIX9/G6yoRHDxB9jMoSmOc2m4j7V1AHpz1zSlwaXXm0U/ipaPLUksD2bEDBT5Twqtza6MH8DgLhF50A026XGY4V/6ZVD+8w3qGx8Ew3eQ1Yb6ZTgoW223sLTr81nvnZ3dvkAr+foQWbgeMcTc+iG/Uq9n335kHHmi45NOgP3sR4lVfHEdPLCJp6B0uUbxkxdkjLj6CcTCVR8SsldU0GwccqLbmuVxdIJ+CxfYqVlOmEgR+CnnDxQkbzOh4JAGmhDXoRdZ4HioQOYjBRlw7l5M/2ItxdozuJqaluFbgXHun45VraOp4ygL0M4VxBLdWp7V5HUvglugqoJLJQh7h6FMvWKC9+JdxgoEHVFTX52rIO2uQ79iGn3k20zjXiAkUP01pc2JUkO1kYrbc8CXp62PaQp33lGB00XQTYoSCn7drJeFkdKgqMIngCdgcxRfEXtCL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add PG_zeroed (aliased to PG_private_2) to track pages whose contents
are known to be zero.  Propagate it through buddy merges and splits.
Upon folio allocation, PG_zeroed is cleared and its value is transferred
to BIT(2) in lru.next.

This bit, in turn, is tested by the new folio_init_user(). If clear, the
helper zero-initializes the folio. If set, it skips clearing the
contents.

Clear the aliased flag on free so filesystem state cannot be mistaken
for zeroed contents.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 include/linux/highmem.h    | 23 +++++++++++++++++++++++
 include/linux/mm.h         | 29 +++++++++++++++++++++++++----
 include/linux/page-flags.h | 15 ++++++++++++++-
 mm/page_alloc.c            | 38 ++++++++++++++++++++++++++++++++------
 4 files changed, 94 insertions(+), 11 deletions(-)

diff --git a/include/linux/highmem.h b/include/linux/highmem.h
index d7aac9de1c8a4..030917cad9b4b 100644
--- a/include/linux/highmem.h
+++ b/include/linux/highmem.h
@@ -303,6 +303,29 @@ static inline void clear_user_highpages(struct page *page, unsigned long vaddr,
 #endif
 }
 
+#if defined(CONFIG_TRANSPARENT_HUGEPAGE) || defined(CONFIG_HUGETLBFS)
+/**
+ * folio_init_user - Initialize a freshly allocated folio for userspace.
+ * @folio: The folio freshly allocated from the buddy allocator.
+ * @addr_hint: The address accessed by the user or the base address.
+ *
+ * The caller must not have written to the folio or repurposed folio->lru
+ * since allocation: the pre-zeroed marker is only valid until then.
+ * Preserve known-zero contents, but initialize KMSAN metadata that the
+ * allocator may have poisoned. Otherwise, clear the folio if required.
+ */
+static inline void folio_init_user(struct folio *folio, unsigned long addr_hint)
+{
+	if (folio_is_zeroed(folio)) {
+		kmsan_unpoison_memory(folio_address(folio), folio_size(folio));
+		return;
+	}
+
+	if (user_alloc_needs_zeroing())
+		folio_zero_user(folio, addr_hint);
+}
+#endif /* CONFIG_TRANSPARENT_HUGEPAGE || CONFIG_HUGETLBFS */
+
 #ifndef vma_alloc_zeroed_movable_folio
 /**
  * vma_alloc_zeroed_movable_folio - Allocate a zeroed page for a VMA.
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 9f167950926a1..18f51eedb5b47 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3321,6 +3321,26 @@ static inline void clear_page_pfmemalloc(struct page *page)
 	page->lru.next = NULL;
 }
 
+static inline bool page_is_zeroed(const struct page *page)
+{
+	return (uintptr_t)page->lru.next & BIT(2);
+}
+
+static inline bool folio_is_zeroed(const struct folio *folio)
+{
+	return (uintptr_t)folio->lru.next & BIT(2);
+}
+
+static inline void set_page_zeroed(struct page *page)
+{
+	page->lru.next = (void *)((uintptr_t)page->lru.next | BIT(2));
+}
+
+static inline void clear_page_zeroed(struct page *page)
+{
+	page->lru.next = (void *)((uintptr_t)page->lru.next & ~BIT(2));
+}
+
 /*
  * Can be called by the pagefault handler when it gets a VM_FAULT_OOM.
  */
@@ -5689,11 +5709,12 @@ int arch_lock_shadow_stack_status(struct task_struct *t, unsigned long status);
 
 /* Mask used for checking in page_pool_page_is_pp() below. page->pp_magic is
  * OR'ed with PP_SIGNATURE after the allocation in order to preserve bit 0 for
- * the head page of compound page and bit 1 for pfmemalloc page, as well as the
- * bits used for the DMA index. page_is_pfmemalloc() is checked in
- * __page_pool_put_page() to avoid recycling the pfmemalloc page.
+ * the head page of compound page, bit 1 for pfmemalloc page, and bit 2 for
+ * zeroed page, as well as the bits used for the DMA index.
+ * page_is_pfmemalloc() is checked in __page_pool_put_page() to avoid
+ * recycling the pfmemalloc page.
  */
-#define PP_MAGIC_MASK ~(PP_DMA_INDEX_MASK | 0x3UL)
+#define PP_MAGIC_MASK ~(PP_DMA_INDEX_MASK | 0x7UL)
 
 #ifdef CONFIG_PAGE_POOL
 static inline bool page_pool_page_is_pp(const struct page *page)
diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index b0ddc652e76cc..39cd5911a2188 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -153,6 +153,9 @@ enum pageflags {
 	 */
 	PG_fscache = PG_private_2,	/* page backed by cache */
 
+	/* Page contents are known to be zero (host-zeroed or balloon) */
+	PG_zeroed = PG_private_2,
+
 	/* XEN */
 	/* Pinned in Xen as a read-only pagetable page. */
 	PG_pinned = PG_owner_priv_1,
@@ -686,6 +689,16 @@ FOLIO_FLAG_FALSE(idle)
  */
 __PAGEFLAG(Reported, reported, PF_NO_COMPOUND)
 
+/*
+ * PageZeroed() tracks pages whose contents are known to be zero.
+ * Set on free-list pages by the balloon driver or page reporting.
+ * The allocator uses this to skip redundant zeroing.
+ */
+__PAGEFLAG(Zeroed, zeroed, PF_HEAD)
+SETPAGEFLAG(Zeroed, zeroed, PF_NO_COMPOUND)
+CLEARPAGEFLAG(Zeroed, zeroed, PF_NO_COMPOUND)
+#define __PG_ZEROED (1UL << PG_zeroed)
+
 #ifdef CONFIG_MEMORY_HOTPLUG
 PAGEFLAG(VmemmapSelfHosted, vmemmap_self_hosted, PF_ANY)
 #else
@@ -1189,7 +1202,7 @@ static __always_inline void __ClearPageAnonExclusive(struct page *page)
  * alloc-free cycle to prevent from reusing the page.
  */
 #define PAGE_FLAGS_CHECK_AT_PREP	\
-	((PAGEFLAGS_MASK & ~__PG_HWPOISON) | LRU_GEN_MASK | LRU_REFS_MASK)
+	((PAGEFLAGS_MASK & ~(__PG_HWPOISON | __PG_ZEROED)) | LRU_GEN_MASK | LRU_REFS_MASK)
 
 /*
  * Flags stored in the second page of a compound page.  They may overlap
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index a8cac5e01066c..681aa8d2939e9 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -987,10 +987,21 @@ static inline void __free_one_page(struct page *page,
 			change_pageblock_range(buddy, order, migratetype);
 		}
 
-		combined_pfn = buddy_pfn & pfn;
-		page = page + (combined_pfn - pfn);
-		pfn = combined_pfn;
-		order++;
+		{
+			bool page_zeroed = PageZeroed(page);
+			bool buddy_zeroed = PageZeroed(buddy);
+
+			__ClearPageZeroed(page);
+			__ClearPageZeroed(buddy);
+
+			combined_pfn = buddy_pfn & pfn;
+			page = page + (combined_pfn - pfn);
+			pfn = combined_pfn;
+			order++;
+
+			if (page_zeroed && buddy_zeroed)
+				__SetPageZeroed(page);
+		}
 	}
 
 done_merging:
@@ -1379,7 +1390,7 @@ static __always_inline bool __free_pages_prepare(struct page *page,
 					continue;
 				}
 			}
-			tail_page->flags.f &= ~PAGE_FLAGS_CHECK_AT_PREP;
+			tail_page->flags.f &= ~(PAGE_FLAGS_CHECK_AT_PREP | __PG_ZEROED);
 		}
 	}
 	if (folio_test_anon(folio)) {
@@ -1398,7 +1409,8 @@ static __always_inline bool __free_pages_prepare(struct page *page,
 	}
 
 	page_cpupid_reset_last(page);
-	page->flags.f &= ~PAGE_FLAGS_CHECK_AT_PREP;
+	/* Clear the aliased PG_private_2 bit when freeing allocated pages. */
+	page->flags.f &= ~(PAGE_FLAGS_CHECK_AT_PREP | __PG_ZEROED);
 	page->private = 0;
 	reset_page_owner(page, order);
 	page_table_check_free(page, order);
@@ -1508,6 +1520,7 @@ static void split_large_buddy(struct zone *zone, struct page *page,
 			      unsigned long pfn, int order, fpi_t fpi)
 {
 	unsigned long end = pfn + (1 << order);
+	bool zeroed = PageZeroed(page);
 
 	VM_WARN_ON_ONCE(!IS_ALIGNED(pfn, 1 << order));
 	/* Caller removed page from freelist, buddy info cleared! */
@@ -1519,6 +1532,8 @@ static void split_large_buddy(struct zone *zone, struct page *page,
 	do {
 		int mt = get_pfnblock_migratetype(page, pfn);
 
+		if (zeroed)
+			__SetPageZeroed(page);
 		__free_one_page(page, pfn, zone, order, mt, fpi);
 		pfn += 1 << order;
 		if (pfn == end)
@@ -1701,6 +1716,7 @@ static inline unsigned int expand(struct zone *zone, struct page *page, int low,
 {
 	unsigned int size = 1 << high;
 	unsigned int nr_added = 0;
+	bool zeroed = PageZeroed(page);
 
 	while (high > low) {
 		high--;
@@ -1718,6 +1734,8 @@ static inline unsigned int expand(struct zone *zone, struct page *page, int low,
 
 		__add_to_free_list(&page[size], zone, high, migratetype, false);
 		set_buddy_order(&page[size], high);
+		if (zeroed)
+			__SetPageZeroed(&page[size]);
 		nr_added += size;
 	}
 
@@ -1876,6 +1894,13 @@ static void prep_new_page(struct page *page, unsigned int order, gfp_t gfp_flags
 		set_page_pfmemalloc(page);
 	else
 		clear_page_pfmemalloc(page);
+
+	if (PageZeroed(page)) {
+		__ClearPageZeroed(page);
+		set_page_zeroed(page);
+	} else {
+		clear_page_zeroed(page);
+	}
 }
 
 /*
@@ -3140,6 +3165,7 @@ int __isolate_free_page(struct page *page, unsigned int order)
 	}
 
 	del_page_from_free_list(page, zone, order, mt);
+	__ClearPageZeroed(page);
 
 	/*
 	 * Set the pageblock if the isolated page is at least half of a
-- 
MST


