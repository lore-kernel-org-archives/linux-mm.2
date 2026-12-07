Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C86D6606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 06:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lgH96fEx
Received: by kanga.kvack.org (Postfix)
	id D115C6B05B8; Mon,  7 Dec 2026 01:07:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CC2526B05B9; Mon,  7 Dec 2026 01:07:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AED996B05BA; Mon,  7 Dec 2026 01:07:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 874516B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:07:40 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 144A41401C6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:07:40 +0000 (UTC)
X-FDA: 85516155480.22.1DBBC53
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	by imf02.hostedemail.com (Postfix) with ESMTP id E05E480010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:07:37 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=lgH96fEx;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf02.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.181 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796623658;
	b=m1Z+XKCNSGTzepYmoAyWmKVb3Bw6Git9oxCZG4Ux0oXQKaxyJJ5EprDl2p4z46JuCBiE7q
	SaniZk0eRqQW8pOP9dFe953a5xArJKKLXtSpsAwxESioVqpx+9NSUDlMXS5BvH71fc4ttJ
	5+uhk5fUfOBz+gpVT+CS7kb3bVBt4GM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796623658;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9zfJiNqzYAW/MJ03lDFAU8uTbClidcovJYpflgIuhTk=;
	b=mQfMaJFUvBkYiVM4sgetFH/u1gXiK04iK6doUUycUMeMu68v6+KIFkXTSvjz5xAF8y+0QQ
	U0Zua+xYtb58vKF3Qzjn91e+7arEhCvCpHPZNVF93A6PanzfheH/jS6O9Gfw2dcX1Cn0Kx
	8onh3NF4+r1S7uEd66crpUaw9RkRB2w=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=lgH96fEx;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf02.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.181 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387504e1934so3146064eec.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 22:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796623656; x=1797228456; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9zfJiNqzYAW/MJ03lDFAU8uTbClidcovJYpflgIuhTk=;
        b=lgH96fExJN3A3Ysr1YetWmbKJPs1X0YMzoa86h7DX5d8Xw0SpwqWjgv0TOL4huT7o7
         ryeczLcrgofLIqGEz9EeTpuLYAK34/kY/A8g4oZca/5TtTcFfl1BOTokj+eoGvztUyGD
         sy9J/y4i0SC+oRrs8BE9zZfwcj28jcsu6eL5TWW30oWSq9Dw1sE/TlI09HH3G77Ym3co
         84Iv69gztz3thvoWeQZ3LhKO9xvEOsXHGzx4X0BYL+tvmJoxTOETwaGonMgZOzIQK9/3
         AVMt5Csu3kJihHZn6K1e+jcvhUMCw6Rxz6ARc8kJLsJ8TweE7H0UfiO4Q10a6WbOtbzd
         lDnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623656; x=1797228456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9zfJiNqzYAW/MJ03lDFAU8uTbClidcovJYpflgIuhTk=;
        b=y2//ouG0YzAMyxBK6X0d8rV7pW05+v579k8+AZjMb48N6ZFJrZZp3az7DM8qY07Eyq
         2BKzNDXph30J46ElZ8blZGrq0pGYdCnlN/4a7iR1d9SvjxC+xOz4M8DID8ZgyWkMy2QS
         qZ8FSq1vi43g+8olB7+qjvzAikL+E7hbbHMW/s16tTiMHiBO4+X6OMD/mDJbbmXKrNBm
         mi7Qp/Cl6ISvyO/IGLYYc0VG8C2BCV+0+89SJFfZEXglXxKGSOQdCay7vNR/cGYpnvgB
         S0QrbOB07MnuFVcLfnbm2etqtEYETFhlyNy3i4ZmZxfunyeIEoQV6he6s0/X4FxhtxGZ
         Qgrw==
X-Forwarded-Encrypted: i=1; AL+hErEbVuHbEw7Ouxhzc69qVXZvpNZzttbeVufuLAOPa6wjwPpsimxYVlyuBIpEu+9G/n3VzTC6HrkSVw==@kvack.org
X-Gm-Message-State: AB4q+uF8eFS62gzdGkeoT9H4jLcDdyp1xFSc4DBZHdbZH2rb2+WD/43R
	QMygDQ0BiElNXTLUN/m2cXzYimVn5P09I4DjGFlRSyrjcGEKwCxA/LSC23vbJT7jT7M=
X-Gm-Gg: AZFdTZd09R2vQ8yOo67BvAhwOoyOTD8UR6Nbh5wX3v/zJnOfR9ZuLIYWpPMinqXJEPH
	gMkErSKfraHrIKubqCqf/vYiDu+Zg6QBQizBOEjAVXmTuCjQw9KFDnX3Vp56lvCjnj+Fkgk5oRw
	g/hPoD57s2uuA6fCP4aQI7OOikrxVQjstZA9Czk49PPIuxmuwlgj0OXsvS4t1dCvrw/PDU7reEZ
	/IIyi1ecVgBwh/3uamk3XmXJmcyG3nFsIN2zmp7rlP0Ra60ySlo4b0ECzP9Sjp5/BOefUxx99vC
	0Td87KR+klTq0TSfeX+hnlAsw+SAep89lAXXXTxtJE6AKKwNzaYHlMlSMf1N2zUNdRglgFlT2qd
	KyE5Ecw5kKTMTvWejU0QpKZaTYt/79lrM7yyFfxVqH1gY7kDmT2CNxmXtvgu8s64nmIf6/ND//y
	TdQ9QAIPEKlmpHpHPgrKko4RFPVu6w5S23Ehg0wEA+NewAUtqx+xkLJjO+Fm/N9EBA6YAtnhbH/
	7TW4Xo97aP5x15J6EfRSZR+PHFw/KFsPhEOODsKO2bowFxclkzIRCdXcz6aTxQlhVuLOZrIKYMH
	ZAWq+V9mxtriqyqx9Oue82z2WaM7yqEj1yWnZxfd4o4ic+UtNaXwNK7aXAcTXtRV9Q==
X-Received: by 2002:a05:693c:65d2:b0:386:a01f:a31e with SMTP id 5a478bee46e88-387521a0cb2mr8810167eec.29.1796623656195;
        Sun, 06 Dec 2026 22:07:36 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm42439039eec.14.2026.12.06.22.07.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 22:07:35 -0800 (PST)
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
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v3 2/3] mm/vmemmap-optimization: track optimization state in shared vmemmap pages
Date: Mon,  7 Dec 2026 14:07:12 +0800
Message-ID: <20261207060713.11094-3-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207060713.11094-1-songmuchun@bytedance.com>
References: <20261207060713.11094-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pr6qcstupwwptwigrfmtmt4xhjz57bno
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E05E480010
X-Rspamd-Server: rspam07
X-HE-Tag: 1796623657-485093
X-HE-Meta: U2FsdGVkX18pMdy4cBdiiax8zq287oN+0uExBGYzGWZ6sbzsY+Q36kz6rQQPv1rarlMCTZW27G9mLM6Mu78z/i1DE0s+iF0/0oCMcuPvpMmtzrKMrR6M877PE7Li4sVD3fhAoAWQTMXCRVkURHeTajo6N5giq9AfkpMuq3fsBwvANnHqBfr0AR91uNM29vVTSroONKf8OrHIMmVP3LVp9smx9n8fgr/jlg2sBfwlFrujv4ehMog51329ECWLpEaaQEkhpOlsuoTso9s3netfIEvyibB61IKlnMbg/MrOZhvkUrf8d56opDkP2m8NRlv6c70djwdgl7fPEV/gLrqCozZfdgWxVC0Fub/LJEjFHRLSbMyWz2rrGEd6iG0MtR3umpxWObjZtLhBibPMp4G+BXW2dVkEtPLcA4K3P7ZxkDkC0tWaY/TZ5/6nDq20w6UhqzGmXkBwokSXqsDuh0LDdHnFd+6HW9gIwfncAArV3RVAnQofJT+cpqv2ba77MAtCfIkFQJFiniiiCT6CmNVCUDIlFjcvYiBDIzBKbJT8n+DcFvGB8loMi6qPsK7oBCGwLDDCNxD9aeesEbyaJcJl/7epKmC9Nfo2aZhWouY+S5wq2tMl1Zucc5+1uC0LmRK8TVBXZfkHhGNJmYTVGS+gd8Dxw80EchdDNWy0OEo42BVqBfMubVioEA6hk0yllwR4BeOAoMvfT+qGMZwwVYoURfldJv7gBUJA1ILU5deQ1tzq/ca03XzG9cCvOww9VH+rhtGg+9A8nsMFD86Rc1xUKreHKtXcc+t3SBu8AwlwvY5IYKtXq6gv3KB9/WD9lwsOZSqEQQVB5wZm47qZyIfz+TunEQ+iwaYeLTlU+k91XmgUM6xI3JQdJi9p/nFTaVdIvoOiMk7WVtnD+Tf9K7ZjjDYeF73uukVHTzHJTfp9lKRWJ+DKXg/B5T9jqQz0dElz+UQZeqxy3rTRSp/Hrcy
 lb+0PsF4
 fPB3lm8g/zSS0mGNRhH267G0qjNIE4VLyo8xYksUENq5JEgSOhM+BABqKDYVRTy5+ww1Ey7B1JjaxPFWRhLck8ws3DyhXTlE2D0jNLJUyOwaidp7M9UDOcQRcejxLSrUv4IBbHDB/XqviP3xZB2IPH7ZHpLl0xtDErr7EGn41+zSVrNULjW/znYaT0yn1YCuj3JThwMIBZOGzPEbNw+VRYeYQj9e6TZtSpNNPkP0d9usPev/1eRMaN8BOX9ocLTQhvw2C+ls/Zqvuhi4s+2cop8OdF6owjmkqmN1f7NfJIdNJVhgbE7shpfb7/UHQLdUuawxdBpKHZbeyqXxym9WdlmnsCTEDLcsbClItixV0QyAIK5tObXIHJ6DoQyZBfTYWqwQZLt2LKKr1Lq7kfy2+QFJxgbH3wviYMkAtmdSOUIg0zjM2FKATddEYj3OC9Z6gKtfS8YQmZ9//0d1wMw42kgzLKy8cbmuymn49S7un0Dr3cUI04jbp+97XMsFiE7GeYoPhTY0jXGnxq/qZZvAvncEcN9/j4qdOkYSYCRgZB9V5IkRI6ceS9CQZ80sxALNG4IeK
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
 mm/hugetlb_vmemmap.c                 |  9 ++++++++-
 mm/sparse-vmemmap.c                  |  6 ++++++
 4 files changed, 28 insertions(+), 2 deletions(-)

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
index 336b1405cd6a..c8247a3d7bb8 100644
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


