Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B0D4606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 08:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jAkoCk67
Received: by kanga.kvack.org (Postfix)
	id 2C5826B05B4; Sun,  6 Dec 2026 03:14:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29C796B05B5; Sun,  6 Dec 2026 03:14:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B34E6B05B6; Sun,  6 Dec 2026 03:14:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E43856B05B4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:13:59 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 741E840206
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:13:59 +0000 (UTC)
X-FDA: 85512844998.04.FAE18B1
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	by imf02.hostedemail.com (Postfix) with ESMTP id 9538780011
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:13:56 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=jAkoCk67;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf02.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.177 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796544837;
	b=IdRUNpb8z6MA/xMKy/13SWsQVG9Zu3cRqIMURBk5RWkvEbgg4BU3ePSpTjrUqTGAVqCF2D
	TFlmPYx3n7/uQgNdRn0cC8Wxy79dM5+UtSpBO4m5/+6bFB5Xo8iTBm3bn7kmCzjmJ5Re6g
	QUbH+BVXmFd26H6vh8Pi5wHyCQoG20Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796544837;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kFIT+80RQRR4AKa3sU9BHMR2xCl4nvAP7+PvyJMAmlE=;
	b=UhuQH7DhtRpIMgqsf21kXA67q+JjV3n1H0+uyUE6c5JiGv97H3Yl2kyFs4UmCEhKvQrrbM
	6QJCTl9nnsRmWYqbScUKXyx+/w6qjjwz0Zu5CLYabc3XPjEG5V6Tz/RUG2nvmm4Pt2VRSf
	qfCvLEFcx9UH39wZz+wPBvO7oY0IbVU=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=jAkoCk67;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf02.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.177 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f048476ab9so19378825ad.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 00:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796544835; x=1797149635; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kFIT+80RQRR4AKa3sU9BHMR2xCl4nvAP7+PvyJMAmlE=;
        b=jAkoCk67Ls1aqDl6STxJGz7Ry/y6VAvYFcPW6j+Nyt6bAwo8z9N37yy2EM+PsrcIN6
         gKL32srtg6FrGrhXFfQZDpjDVEyR+cHXgV6W3zvxmGVNDKcx1p5G2EV0XkfSKqF1CxTH
         n4Ia2r123GLPcmhQlL12cqCV9DAtduYg1//evOHqSGjsQjVgIrQJ9KA/TYzn1MrMlAoP
         xB8k6wOu5jah1gomy/yXQxfKIN9oGlNbe5iHYnXlghr1ruh+l82ygJLFxpPrx+2biWrR
         t/xRELaqC8PxBnzaRYS5ep3YX4lX7T1P9AZDJjg1HMLF4UO34eRJEE7ZsR6rMm7O7cBy
         xWpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796544835; x=1797149635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kFIT+80RQRR4AKa3sU9BHMR2xCl4nvAP7+PvyJMAmlE=;
        b=BLDEHuWTToADxV8ZYcjhgIOEB09ikCRN7fryzaiDYeBFjm2yDfYeil+k4jTfbmDunh
         ekGjOjOF0uNF20ZqU1Cged70TMknkL0ZNRxFzkbfKvYJbAwCBu85DlhgZt76PMVD7Jjr
         t4pB+L6NI9J9M5igOuBOLMQZUjkUVjnzOoVREu0fBGgjs6mhmGqMJnBQvGkVCxcO63hc
         U3325n2HhluJshQPHPFs5YTzBgiT8xcbo2T2Vocpup+IVd41I917LyQIair1RPqrqN1V
         B3y0NFw4O/WISv9kqmM3J3TjcrmmiIYhgAKnTCXJiPk5QU7KSZe8QjF9yTYHYYDEgFla
         Hhyg==
X-Forwarded-Encrypted: i=1; AL+hErGR4zEWe9si3l60aUEnpf5bq7/mq5gn0huwoLCmbKx9o9KDVDB/AYNjcy6ncgKPYFwrjt9rPRtpvg==@kvack.org
X-Gm-Message-State: AB4q+uGeuN2HRLeD6uVAy6xuS+MC7HlbAOVu16Q5+zN84NfzGxhGLB4r
	Q/NsZBVzQ3L2mcz9ZBXKXPL9uB9D/3zvmzZRvfEWkMBl4fOzZhf4YQEHFMKkjpSAyFM=
X-Gm-Gg: AZFdTZdUNiPB04ruTHrZR+u1wRLtUrsOXXo86iXH9gSwiPHyKu29pGez1huvop+Yeyh
	hEoMoUud8zBhoL2iEgNe9bPTwM9oWeeZZ6BaSLdh0YEKcPgegJSKiL+Gpl8Xtefe4syEgOcpZAd
	6vZb3pMqFJWMWOVf0NClHKo2i+EBnZKDex3A+CI0zJYdMJCe06o6twWU2rKe56xaWVUQqXSSFLy
	8uhmBFhbxrR2FBytRB+YJwm4/lXPyBPnOQ4gFBC3F/zOfjrG8D9bSTCV+8ah8q0Uu+rQDweW725
	j7C/H8ZsBS/7bgQu3+jw5QaZyhWOebuUCNNLXfD18wPb4x0pgE7MaqA38/drniEG4Ix78DaH6me
	cgSCPntipw2I2kASAZHPiw+gv6g/BoJW9sb05EaKt9eL1bSJeZUZqJMXeWZjVaBXOVs7DzGGRJ4
	i/F//hgAIRsWOjIWkHv2VnKX0tAfcOH8/wU6/wZjtSJSp0g8h8G1RYBzi37lFnGWGNOuI9KqtTc
	Rm3yhs6Tw9Kl/8aQGEWFvZH3q28VjJI6UyHHcG5itOn9YLIdzWqIXS6ENRJXum49bDXzSGt2IZc
	jFOLg8lJY8EdSCPAz+jXAqvG8XUyfX7obi6YF46PAexT7nyz/++/ltg=
X-Received: by 2002:a17:902:ecc6:b0:2ed:99b9:7fd8 with SMTP id d9443c01a7336-2f1ba172703mr74551235ad.30.1796544835299;
        Sun, 06 Dec 2026 00:13:55 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:b956:4650:9531:d810])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d29dsm33968655ad.37.2026.12.06.00.13.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 00:13:54 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	loongarch@lists.linux.dev,
	Huacai Chen <chenhuacai@kernel.org>,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 2/3] mm/vmemmap-optimization: track optimization state in shared vmemmap pages
Date: Sun,  6 Dec 2026 16:13:23 +0800
Message-ID: <20261206081324.8274-3-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206081324.8274-1-songmuchun@bytedance.com>
References: <20261206081324.8274-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9538780011
X-Stat-Signature: xsirich1gkr9jpbyw9ce9m1gjujjd65k
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796544836-7508
X-HE-Meta: U2FsdGVkX19hYc5vtUVl5WJdHpo6sKYhMqX+qpyAgii8o096OUH49Zk1+8wp1RCp2sOCaqfIQKhPN/IA2OKaMruar96VBXkiaz5VqRa+k5XN0d+hbYu3qBoGR8p+FnpyW3Q1vM6opDVV0ZVy/E0d/gLxc/FK+a4PbUxQvSar2J8YOELVozuMJwWjpX32xYtcGqOm3u+tN/AVZNtcXV3v+jswO1uLxhj5hIjcVeE/w3IPDAjdsqLHIHbq8Vemki5/AhDkFG9nse/fJaQ7Rwx49jOYmx/4l0+FH8vwr9swf/ks0hjiI8OH5KzFmyFgSKap4r111o9MpyXA2V+6eQm34gcmHhk7c0oztQM/Y92tFHsBoYB0wAeBGWFcHYU7JQ1C489z19vg9aZOaVGX7RxH3bkL/lYy9iaiR2eZGT8DGkTC8GBsd50Wl88xWr4JZBHWYG+qh65ZP3Bd47MQ1FCNp9gPSpLpyrL0blwfxRUkq6dtPONhbTbXrW9IHYl0iuQsf6W18vHFTgGbMGLc68P0LftT8cdHR7x3icZVm3R8EZQHP+gFmJ/S57vo9kpDD+Z+qIXe5dmR16N9JYL778i9HiTDDyIBl0BgZ6ozwcm42pJnJ7Ar5/rLzlG6TnCll1lW/uJorAOtqaOhhsSYgy+GYYfJLQmi9UIT3HqylN0yMlIGepMJyuL4Iy9exSl7y7EaflUxplaYtNZ+j50lsfI2QgldkTZ7ycjma86Xqyns1hXv17eYLg3uMXS/ehzMS0WcFe+gUBDH2cn2Sh88I6tsoqiROXkH+Y1fPCnyhstwn5kfL2qqUUTyhNGZOI6Dme4z2ONWbE780TAx1xTtz6O+t3KaEIVzJhyVJbxI8mxx6h4EP8stTUgQoToSXF/ppFRLak65bmmuPhAHmv/tKQCHyXu4HpZEO3DVjMcDaWrdpqAmGU8D3HwWCgvbUruUs45IUpd0PdwaS4kDel99UwS
 3MxyGdqD
 nkvtMoVE4pvLbEUimiN87RxphpQctmA4oYFZQIkrgTTHzpZFe1kM79eIy32roMxfqLObjpJ8Vfe17uXhbjCxlEB/nmSuj9Gzpf8UMVqwPIfWlf3IAHWrwsJJzH+8XGvbQ87791csyUHsodgVBUPwDPBzg0aUiCkR9vLlm9efx+DWbmeGOirKc0EGQ6m1RSFKJaOWEZw8c9IonEbbz/Eku3dGjYCvdpizMAazzM/SL2d/oKAwkxXHEJh0A0Hz3gv58LlmHsNZnnrh6VYmVEnxB8xZ9kp9x9BlxYnolL9ZdpyBOZHn7BOFBYbZQbmoycRdShgBioQjNxrxhqXlIUjj1oUVxKdhY3XRW8oag9VI4fLGW056Q8l38kz5gjGZ4RNjIgIPK2b2mi+3l9zaIrC/QTp/zXyLemCMCu4cIAjgb95cI+kht/3t1hJfz/dnAHMHBjZPhSEQgPvB6U9eUZEobAT/71xSmP7xKbx1Cwk9cMDb9AqFq63fZlu+V3pC4yS0PZ7COcub3iMbbktKd4o2DdmFC2sFUKxNV/NV8DaNhya4zy+O4UaaNrW+XNtrOsQEtpyvMajApJoPsw79qV9zdmlIpgWZShQHIjlGe1bhzTJFbGCkdzN68ruQoM1in4XGEAlOhM63xeCgUc+TI6qvsVHs8iQ==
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
folio_vmemmap_optimized() as the common query.  This lets consumers
determine the state from the folio's vmemmap instead of maintaining and
transferring a separate copy.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
v2:
- Move PG_vmemmap_optimized to PG_owner_priv_1, since PG_owner_2 aliases
  PG_anon_exclusive on THP tail pages (reported by sashiko-bot)
- Document that folio_vmemmap_optimized() returns true only after the
  TLB flush has completed (suggested by sashiko-bot)
---
 include/linux/page-flags.h           |  6 ++++++
 include/linux/vmemmap-optimization.h | 12 +++++++++++-
 mm/hugetlb_vmemmap.c                 |  4 +++-
 mm/sparse-vmemmap.c                  |  1 +
 4 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index 2b8582838a4e..377329a85151 100644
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
@@ -692,6 +695,9 @@ PAGEFLAG(VmemmapSelfHosted, vmemmap_self_hosted, PF_ANY)
 PAGEFLAG_FALSE(VmemmapSelfHosted, vmemmap_self_hosted)
 #endif
 
+/* Only test this flag through folio_vmemmap_optimized(). */
+PAGEFLAG(VmemmapOptimized, vmemmap_optimized, PF_ANY)
+
 /*
  * On an anonymous folio mapped into a user virtual memory area,
  * folio->mapping points to its anon_vma, not to a struct address_space;
diff --git a/include/linux/vmemmap-optimization.h b/include/linux/vmemmap-optimization.h
index b77a3161419e..68ee40cf389b 100644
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
+static inline bool folio_vmemmap_optimized(const struct folio *folio)
+{
+	const struct page *page = folio_page(folio, VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES);
+
+	if (!vmemmap_optimizable_order(folio_order(folio)))
+		return false;
+
+	return PageVmemmapOptimized(page);
+}
 #endif /* _LINUX_VMEMMAP_OPTIMIZATION_H */
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 336b1405cd6a..96203d3eba91 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -216,6 +216,7 @@ static struct page *vmemmap_dup_page_from_list(const struct page *src,
 
 	list_del(&dst->lru);
 	copy_page(page_address(dst), page_address(src));
+	ClearPageVmemmapOptimized(page_address(dst));
 
 	/* Ensure updates to @dst page are visible before set_pte_at(). */
 	smp_wmb();
@@ -331,7 +332,8 @@ static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
  * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is deferred,
  * the lock must remain held until the final TLB flush.
  *
- * Return: %0 on success, negative error code otherwise.
+ * Return: %0 on success, with folio_vmemmap_optimized(@folio) returning true
+ * once the TLB flush has completed, or a negative error code otherwise.
  */
 static int vmemmap_optimize_folio(const struct folio *folio,
 		struct list_head *vmemmap_pages, unsigned long flags)
diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 51fa77982ca5..d8246c6e7388 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -215,6 +215,7 @@ struct page __ref *vmemmap_shared_tail_page(unsigned int order, struct zone *zon
 		memmap_init_page(page, zone_idx(zone), zone_to_nid(zone));
 		prep_compound_tail(page, NULL, order);
 	}
+	SetPageVmemmapOptimized((struct page *)addr);
 
 	page = virt_to_page(addr);
 	if (cmpxchg(&pages[idx], NULL, page) != NULL) {
-- 
2.54.0


