Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7E34606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RMMYOOHT
Received: by kanga.kvack.org (Postfix)
	id A19006B05B1; Fri,  4 Dec 2026 01:50:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CA1F6B05D0; Fri,  4 Dec 2026 01:50:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B7E06B05D7; Fri,  4 Dec 2026 01:50:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 03B4E6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:50:33 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 05C861A029D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:50:33 +0000 (UTC)
X-FDA: 85505377146.28.339DA4F
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	by imf11.hostedemail.com (Postfix) with ESMTP id C897E40002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:50:29 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=RMMYOOHT;
	spf=pass (imf11.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.53 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796367031;
	b=UbiWkih3+dJapPlI6wu3mOz4tQ5Sv4pjUQsmoIZfzpmteMkZRcui1Q7Zj1mJZVfGlwJrLF
	3kRyz3EAUBnD2YVss2mAp4k2OHJXDVyFDTQP/1Qb2yuJlc2ZUZ1tcn5K2ha/7LqHpJjtUx
	Fl46gErH1iamk8uyubJ5AF9V3VBAAeg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796367031;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f6EJ778/OFLPZJB4Xt/MplqMw5oV6m3dO+7428/qJFA=;
	b=yF55s1HdDg3IuWh/J99H/9ALzLeG5nZyqRakVEvZHPJdO3lo6fOXsze9VTp+LNg9QcyMM1
	mgl6H8sXpGQgEZVFuR0JqTT9lm5tqe3pId5YS1b1Xmcvx8cH73rgltJR+Pt5OMyJv7L5F9
	5zHkYBKlUEYU3faHMHgeNh6+M4BXT9g=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=RMMYOOHT;
	spf=pass (imf11.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.53 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so431064a91.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 22:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796367028; x=1796971828; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f6EJ778/OFLPZJB4Xt/MplqMw5oV6m3dO+7428/qJFA=;
        b=RMMYOOHTzYI94g3ugC3oLsbtNgRBxrUYZnhKQSjpaA+vndV55ptf7ijTqe495xRlVu
         XBZf6QNs/LrZ3NxdDCFlUf0bcZoIFHBQ3v08ktHwXRdjqgOKxp0SItEZhE9eFQ6wRPgv
         QNuPq/YFfvXnW8h7L0x+cSZC3cXU0HkjoRuVi9CWUh6wv/rYXGGaelkWSyHHD1Z6VU5D
         05parZSjhK43PSNEpcnndvQvaxutJE2gZnBTXqa4waWQ2piF1eXSeeTfEHBnYJDU1Oev
         RaC881PGc0SocmHZJcYHHyhzYe8njxfzxFGCT+QDlvmGOQsY83pv9IiG2OjOQMf8+iTf
         PnvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367028; x=1796971828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f6EJ778/OFLPZJB4Xt/MplqMw5oV6m3dO+7428/qJFA=;
        b=wqE1rprpDKU8Tmb120zeOy+8KFiSypFIGKk8v22L1JJuU+bEB5o3qrPFdwehjTeSgy
         K6eS7tvHsECeQMRcCLf0GEC0wzOk2VFGgjwIEWmkKEfLTj2p7fx24FJJ/cUDhFlPPGXT
         IUPvyVdHmb9rd+8qBWWoPWRUlasGj23bm1P+VeXaFXCWblrDeAvojj4UsZigCj5fiBtJ
         /gFGNHGz5P7FjEJ5xcpSPSX01ltPIaIF9lO4oosxQUfUCMeqJvxz251vdkzq0YcDldBe
         CrcdYLx3Jp+BHW4r+NfBZoIS0j3M+IIxmway8tw854sAsMLTgfkNHG8ziXKr8nJsAXzj
         tL/Q==
X-Forwarded-Encrypted: i=1; AL+hErFAom5Ll7lcwBi8kqtbgC3FDBNNB9IWXTeKutJ5yJa0X9VeszMIYJosdGhc/NGGsbjbh8BINmfwoA==@kvack.org
X-Gm-Message-State: APuU4Z/1ZKolTJrStdBkSxFL1sI1ZM5EL0F8a/zudYKmzEyTQyyC39iP
	nuTt+ndFLFG88q7a6kA0ZNjKqX5Hlldb9Y5PAafwzTTqq+J24SJtvc6Rsi5IuDOcbxE=
X-Gm-Gg: AZFdTZfqCt0W4Jvxjdmm1x1F6DwRalfIkOLpB8kOCYFBj+EYmMJkDZ8Dnt8N/5yOBm1
	Ey2NOPJzO/jbUdSzXW0cXMns+LRgzRSenvkcCNrfX+WufZGYXNWNjYfUgpiTbfmjaK69rjPmgT6
	LmumKcVVyqdlxQNY0XtBmXAwUK44vW8mwdjm5H38nc1a991uS0u0VIbkpPUTLD+7TIINvUgBLHp
	dQjKiRcvWa5h9NueFluBOuU/0XlCs8SbwqA5gwOtS+owMBU5c1CQik3OE9YSGocrYSmHp1aKE3I
	Kb9Wf9LuBEHbAdfCpT8V55OAKI84Tf16jpqXDrHBirc6qJ0uiSzGMrGB2ZcokJ0HLvwKWXXDbvk
	TFLx5oyBVNGE1iC8WEmCcM2Dt81Dp1GuM7Hj1hUgBvhqGp5JX20Qtux612oBnA7yrbP+jwtupiw
	TqWy0LAd0rAYRZ+LqnZB/Yu7p8zt2HvVhoO7kgww/9jUzBc+nHQzsxdh6a6U4M7PJO2suURPeq0
	f+19Rei31trzgPi5BnGNs9IQXTT8lPBiGOL4GrQhR0e840agzF2m6w/1gBRHq6+cc3jipEm2a4M
	LH6FAPpG6Xs50wnhVsrboC9ok8ap/1xpezMM72ayRCNm5GUd+MS8NjurndEhkgnuaEwYxuYK
X-Received: by 2002:a17:90b:3c41:b0:3ac:9c37:9426 with SMTP id 98e67ed59e1d1-3b5e06590aamr945287a91.31.1796367028353;
        Thu, 03 Dec 2026 22:50:28 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm7847684a91.10.2026.12.03.22.50.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:50:28 -0800 (PST)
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
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 1/2] mm/vmemmap-optimization: track optimization state in shared vmemmap pages
Date: Fri,  4 Dec 2026 14:50:08 +0800
Message-ID: <20261204065009.1392156-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204065009.1392156-1-songmuchun@bytedance.com>
References: <20261204065009.1392156-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C897E40002
X-Rspam-User:
X-Stat-Signature: gzf1c5sfkutpzqrqi5e9asmiwdyiuefr
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796367029-746401
X-HE-Meta: U2FsdGVkX1+yGIvtzI5y9B2LOVaGP7Sslx4xh51H1/buQteX6KNTuPUUJGjTrvdMi/Yu74GSidiGaUNE/wH8hVdmUwW1StHOdeuQE+4SmNvzSSHO5eeC8Qr77uWJOJU6AtIFZpN3I0A1OTsKADMLhRfIlXLsDKhZwi1KUA9HUS2CAyZH1wfcq3SaKwshLxafejaOPSbACUhcqOemufLAqD4/CS3bQ5r4bGLVZWfTRmXzwasGeiS6Uyp9exguwMoRA9To3nuk3/whLWdpDFT3DFeEEuPSYsErKm40uemOlGpWa9VH8EdcTqcc7JevFWldw8PSA8Vyu1xi7EiFJF0wt0JT0QDpwY5T+FRlx5QfYiDMjXqwQ3d4MSDHlZSXdpVb2VxeW6X2Dck4soCgRFcpjubMPEcRDoUQW7G34ysEtzjSJIg8XIzIcsJxGk/5kW7AYC4ipEe+hysmzI9QraIdSRo3GB0Aoc8AUM1NBW1v4zig1xGa+7mgPn7wNfuH3jt+T4Tx3MLbKRhKTyqVze7SFqO32HUi7U9fdXowUbcZjgdxTLu/a98p+eLEkpqD8ECB7ASdn/rG3zdjRXZe5Ozhp1PRf2ZyHI9VueWHFUQd3lSJFzC1PIwKrdX9xSJOAFrPZ8ocvoGGj16vVc18dK8xn8pBEip10ZsSKnX1JdX1V0cTtS5ekkM7vKYy4UP3YvDEAXnTeJvVluCUjaLcrMXnoTWWpwrlTq3EyO5otKXyfkGPjzO9q2/3hz0CVp0DMjFY5cv57w0/RwOF32vzijspXJodcUodNMhOlMy8SJYBgLKlafu5HLbdXLc0FuOOyIULV5fG10SgffGQRmuyTjPKmFxUHkea4eVmxNzSB18T3k7guwhL4r2Oqr/oysUuYxviRJHZlurxmgxngf+N5q8khGiTdGbvH5IuBKCYDX0wQfonOI6mGjHf0vO0dXhiapK9tjDpZ3DMbR2Pe+tCkR9
 l7VTMJoB
 9ZuK7vrVREwBh9VS4Fs3mG2kLZY5zPvmWDcKQCrdfOwx9rCv9C9wSaOXBRChUNT1GCZOa7y6PJOp029JGlyUw6iMXLyzrNV0ExoQVCO5a4xI/ooNa0Kcfj4fqEZnYFFgGp1KGhSCDHs8y08Oq7Vi3ODFkZWg/1NaQvp6LVHbNvEssFXl18JPosxcgI1A15yRldmhO2Mn0jcAkj/X6zO3UE1DE4sNr8zCaOb53u7fK5Hd/wYV6uxm/RmNIIO4zC7Z9aWCUqRtUozpIYz2PGHRr7UDLBvCj8XgMyqcBMfJT60unEE7NEqlPg+l+NkMAnFvuHSao30+AVSE/BmavXZfWJT7a4IGSnyayl33TFP+izEwa/O0T44BUCyLNNJdeIB57ix11u19WSyjH3vkhzLeNtbsutA2dac2jg2ZUp9pdZF2qk9WqGYf8X48nOVDDis2x4RCIBqLnsPIMyfDaDLQOsJu9YY/i/UxzSK73kF/Q9L0yX9Zm6ohzTVqjYMWAg/IDMZdCrkrOMwCq979+ojvWgUIiYIROoxOwe55q8e0RVW5iQQ0EefaP8Wd7wT/gyuWlx/rkpZyUwIhqaXtlWb+EuL2FRoHYpoPLapcTUkc/DOiQ1bxalulSQ9JuZEExFdxyRMnIqSwj090gv68=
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

Reuse PG_owner_2 in the first struct page slot of each shared backing page
to record the optimization state, and provide folio_vmemmap_optimized()
as the common query.  This lets consumers determine the state from the
folio's vmemmap instead of maintaining and transferring a separate copy.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 include/linux/page-flags.h           |  6 ++++++
 include/linux/vmemmap-optimization.h | 12 +++++++++++-
 mm/hugetlb_vmemmap.c                 |  4 +++-
 mm/sparse-vmemmap.c                  |  1 +
 4 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index 2b8582838a4e..f284364bc845 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -147,6 +147,9 @@ enum pageflags {
 	 */
 	PG_mappedtodisk = PG_owner_2,
 
+	/* Set on the first struct page in a shared vmemmap backing page. */
+	PG_vmemmap_optimized = PG_owner_2,
+
 	/* Two page bits are conscripted by FS-Cache to maintain local caching
 	 * state.  These bits are set on pages belonging to the netfs's inodes
 	 * when those inodes are being locally cached.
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
index 0ae8a96a0874..8277edbb0315 100644
--- a/include/linux/vmemmap-optimization.h
+++ b/include/linux/vmemmap-optimization.h
@@ -11,8 +11,8 @@
 
 #include <linux/align.h>
 #include <linux/log2.h>
+#include <linux/mm.h>
 #include <linux/mmdebug.h>
-#include <linux/mmzone.h>
 
 /*
  * HugeTLB Vmemmap Optimization (HVO) requires struct pages of the head page to
@@ -115,4 +115,14 @@ static inline bool vmemmap_optimizable_pfn(unsigned long pfn, unsigned int order
 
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
index 336b1405cd6a..34d44ad1228a 100644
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
+ * Return: %0 on success, with folio_vmemmap_optimized(@folio) returning true,
+ * or a negative error code otherwise.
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


