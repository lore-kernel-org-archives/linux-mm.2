Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8AFE606A33B
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kWpnKqHa
Received: by kanga.kvack.org (Postfix)
	id 8D5F36B05B5; Mon,  7 Dec 2026 22:45:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8AE406B05B7; Mon,  7 Dec 2026 22:45:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C36B6B05B8; Mon,  7 Dec 2026 22:45:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 267C16B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:45:10 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D365440BB3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:45:08 +0000 (UTC)
X-FDA: 85519425096.25.14F1DFF
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	by imf03.hostedemail.com (Postfix) with ESMTP id 0095720005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:45:06 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=kWpnKqHa;
	spf=pass (imf03.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.53 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796701507;
	b=emXA4fJRsgh5CBOEA9tI038k9SycQ0lBjSMb9263x46I6bsCOZXvWMLgb7Brl7iTcNkhiB
	Fo3t5M8jyifQo0JHd4MIwa55SMiYn4w4QWvmnIK7nGfyMNllqVZeOzhIDymICVJBBBoryM
	oT19JgP7lONnqtXDBc3VhbYiTu+EQfU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796701507;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cXxk2zkE2zLXmMKbnPVaS0aFweXhsoiNVNgmQiFh280=;
	b=uJSFTi83yTTQswr+X8bCzUu16+vbI/eTPQOMInfSo5AnoZKXHP5xMFR1ozRn2FgGZ22Hll
	I4CPRARA3CFz/OmAlPN87+8jvZdRAJigUahLEnmYxpsJU2dNWmR2bnTCMJnl9UPciQEGIs
	Tl6OZgM0gx9Doyra4kqcdAeRLnSumyY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=kWpnKqHa;
	spf=pass (imf03.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.53 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b439e37813so2758840a91.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 19:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796701506; x=1797306306; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXxk2zkE2zLXmMKbnPVaS0aFweXhsoiNVNgmQiFh280=;
        b=kWpnKqHa3Am1hqkJpHjIm5axLCmSPW13zopob3uWSSs0rv7V0+zu7ssDqZC49+FFrI
         KGWhQ+xyS6ThffHwrcc5VVhgtoe6lcOi9ZyV9NlaUv6vnMxVzFaRI/GWI+hosDPr9+Qa
         yCF/NCMKa30EJ1D0vu2XRLKWKhZBtVg8TNNaNimU8S/0o0yXh2Pi7o9TvmEeKAHUZu/6
         aMv8sTDK2eA8F2xA9LtCRnSK5LlEyiPbGJgzCaUlRMsE8mIygdFvreK2hMFTn2qkljhV
         8dgGq1Q6qqL+lKCNzUew0j01KisOH+Xevv1XAYvcfMyFzd0remVS3o9d3I3IpDhQYRWe
         WB4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701506; x=1797306306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cXxk2zkE2zLXmMKbnPVaS0aFweXhsoiNVNgmQiFh280=;
        b=yD5KmRUcUFkTA3hDloIxWxLsGfCayYo+PoOUCvN7uBckby/vWuZryctjpL6lahQcBL
         pYfkJtV8AndzYILrXvW4NgRUMM0B7w3FLjNm19wcxo4NECAqbltQVM9t4vEnDx3KDL4p
         fNpmA7r7vku12GvZSL+yDmWRy5sJHS/aqvVTuu0QLWvbC+ek7U9jwgRmq4WE/tpIJgcf
         prPiVV/OrPn8rqCV8ee8DZQV2fN6AbBx5mRjA2uMdBpy9ZfZHW+6aZwKShGWYeH4+N2d
         H5pq7ISriee12GHFWVlVq029y2QBVp74HHieft4Zo1m28+zglhjIzW8IURbjprkqATWo
         pu9w==
X-Forwarded-Encrypted: i=1; AL+hErHtmzx5caZiDpHl5Ji0yoZqO6guzhauGcOblCwUzB8sH+e9g9Fa9/rDQLfognAH/jasJgTAR3hKGA==@kvack.org
X-Gm-Message-State: AB4q+uEreIJopcyI0HjCaUf4jFNvOq2RKOe6/p9JX+/htvfo1NeiEeQ2
	v2OZbMAr7EMjbo3hagitB4nd53mVRKWZqJKuyp9jhEBrPH3EKwXLfjZvK7LS8nS/qGA=
X-Gm-Gg: AZFdTZdy1oYmZIY40HYc5NFMu1gII+pqrFYNUh+fSyAp0JSy2z0d2+wKebGkLbXo4w5
	Flr5fzBJSMXxtc279nTuq3EOSGMUBG/Wp5OsViW/hEQ6vg+qcNQdaFHry1r+AOaLijMS5diXhwX
	zxTcpZoAEyXdtL351Ov3OKYpORiiyZaMEOuvNUBrvgwWeNl4wCdhVadqgBb681r6NmEnjBcuQ9X
	UZoP30Q/jE4sT7jp8WLYzN1Xgb0bq4pEaTyYrEF53YRBBnfdQz/VmvMwJJP9ReDVz2BDfAciso6
	oJ3b8qqE2e66UNqniEwIwEa50zHqf+LStb/HCvIulwRVNzwZvNeZrwjL0rjJY8qF1vpe54HOGKg
	CzXwI0QV+RnBPbWeAeKv6LiTrnWQEueb+mnfNZZoA7xckb7G+2v+LVMCYGChjXtSvfTMZ7FY+7Q
	57q3LeMpN4Jc2EThF1DlP3RHnw9j4WXy8ZwQFua7HgxtVtwswbTNFeaoEfIWJm7FSC8vncEGM88
	g75jGm3e2AAtJVi7Ck7CvmEoa74nAGuqlLLvBDpRF3ai830kKRXplW7EvAsv7m8YViO9kDAtaet
	1ST0+8gAAHMDPwwdDXoQzih0vrOdeN+HqZ0dDfdrRh/ADAKYXjw=
X-Received: by 2002:a17:90b:4acc:b0:3b0:e2a9:3466 with SMTP id 98e67ed59e1d1-3b5e0600a85mr11118964a91.16.1796701505693;
        Mon, 07 Dec 2026 19:45:05 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.100])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca72sm1925646a91.4.2026.12.07.19.45.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:05 -0800 (PST)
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
Subject: [PATCH v4 4/4] mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized
Date: Tue,  8 Dec 2026 11:44:31 +0800
Message-ID: <20261208034431.2106799-5-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208034431.2106799-1-songmuchun@bytedance.com>
References: <20261208034431.2106799-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: rhnakm1duw1pnnwq8r19ifjbfonn4bcd
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0095720005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796701506-842488
X-HE-Meta: U2FsdGVkX1+HkVAYCsZYYhqrTtUU00b1p1SiFdPhzjCWw9ABekenubMdGVKi8iE01YjW4a849HF8d37SYGO4Po6YxBhN7b7CcCam6dI7n45ok06S4+jsnuyBmIPsrZXDvOqwoET334oMS1M7xINph4LYxqLMwbiX2FjrpiWOi/3451GWf9vjCWpvglgxl05mu3pCln4asrnGcRN0gUOKT08+t2I4Zdpc6h5h1x9iFV49/jsf1wK+ZqVWagiz0enZ+6dUt41zycT+DoWkLJwfOYcOnLxCgLmRBwpeMOO2+nxmBJ5FHzGi3x3fH5OkdnorKrD0H3pDxlCXPq9i7+I3Hr3OssTFmiyWoZJWHoXCR9m6eoQtP8zkJjoBVolMvG6Zxk2N13gEs7iwxoVjSctY9TNJY97OaOSagKjfO2m7IfiSswGyy831+whx7O4N+aGjo//0bUHDX1bKukCeUcBih50Un6qv7gsugSsAVIiA1piEtpFeZEIh9IXV6W3KUM6FpuJxpnzRws6NHAx1SeWVT0+edI6wxYuCzFInjRNe/vAEzh+kS4u74NA3xCD4esBYWevb38hZpJIiMm5G/3heOU4Xf9sWdaoopb/m1/OJAa98L24l/lJQ66Zm0gYJw/WUV7QqGGoJ2EM925BmkQ1Dacdin+It4/5cIFkGg42n7cOp/nRESMB820DQOeJoI6Koz9w7YANwfQ7/A4ufzH7mlkq4sPbnO88RGww2Vwoc4mIRKVHCp2qbewJJGFx6/Yl0dXxKvO2VG9KIYis60J9pr9LYJo5BiQjXRbveasQGK7Ydqdpe4QPDiRFJb4pD4qOxxWfglEibjwNZgicX0RNLdjmGqBLwBqKqKT09HNwSHmazhdeyNQUfr671E0276uqU0G9ubvkwzHu5dggnIn6/ZV8qlqlfj1fdkPEY4HHarBkuZbjdlWA7YUWjwsk+kGwhR3TShOfqESVocaw/+Jn
 +lKS0ypL
 vvYBXO0DSzShogl5AihApVMg5nxablHok9e1BUtIn8B5UjIO64mPMezCQTGn+T1Pci6RistRRzqar262HIHuV0xvA5gMhP+g6hdSPF5U6zFmBrj8MEYXWPzdgev+Rjlaqzndu//IT7vsx3iJ27V+7SBoCc2cPORMjQp+Mfcb05dF2RQ/cKVIH9XdPvoNjtnlU2gVyFBQaXaDeSMraP7thkJ09N8ylet5CFvaTbW8PkKOdx7XPcAfFc/XCLTtV3SNOS8OyFiKfsu5rL1FxhVsGB8cuC9MpcmtfqavR/3YqllstyPn5qbi+gZQNMCzdiE+WB4Zew2Uqkaqfy+D8I2sgG/gYpSKkCZtmCyTcC4ZqJmmXmKxNl4lti/iyStcM04+XIvC3JDzAjZgKMfO7zdviQsSvPF0IclkgaJ2ZRmBA6WWy1BW42Jl6+X5KfUVC4Z2ED6CEtDY0o5PHnmS3wdxrosclVPN4e2b8aaf0wQ4LFI9Muj9fZkSRo5Bj7aioWeqxiaqeHI0vW58DvEqRzOejP++xLLdwCVZSD24I1MvIW7onDD2DwAoC0ibkx+FV14X3PcL/91TzfRxKMYw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HPG_vmemmap_optimized duplicates the state recorded in the shared vmemmap
backing page and must be updated on every mapping transition.  Derive the
state with folio_test_vmemmap_optimized() instead and remove the flag and
its explicit updates to simplify the code.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
v3:
- Use folio_test_vmemmap_optimized() after renaming the generic query
---
 include/linux/hugetlb.h |  3 ---
 mm/hugetlb.c            | 15 ++++++--------
 mm/hugetlb_vmemmap.c    | 43 +++++++----------------------------------
 mm/memory-failure.c     |  4 ++--
 4 files changed, 15 insertions(+), 50 deletions(-)

diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
index 14af4396de7e..98338392789f 100644
--- a/include/linux/hugetlb.h
+++ b/include/linux/hugetlb.h
@@ -612,7 +612,6 @@ hugetlb_get_unmapped_area(struct file *file, unsigned long addr,
  *	modifications require hugetlb_lock.
  * HPG_freed - Set when page is on the free lists.
  *	Synchronization: hugetlb_lock held for examination and modification.
- * HPG_vmemmap_optimized - Set when the vmemmap pages of the page are freed.
  * HPG_raw_hwp_unreliable - Set when the hugetlb page has a hwpoison sub-page
  *     that is not tracked by raw_hwp_page list.
  */
@@ -621,7 +620,6 @@ enum hugetlb_page_flags {
 	HPG_migratable,
 	HPG_temporary,
 	HPG_freed,
-	HPG_vmemmap_optimized,
 	HPG_raw_hwp_unreliable,
 	HPG_cma,
 	__NR_HPAGEFLAGS,
@@ -681,7 +679,6 @@ HPAGEFLAG(RestoreReserve, restore_reserve)
 HPAGEFLAG(Migratable, migratable)
 HPAGEFLAG(Temporary, temporary)
 HPAGEFLAG(Freed, freed)
-HPAGEFLAG(VmemmapOptimized, vmemmap_optimized)
 HPAGEFLAG(RawHwpUnreliable, raw_hwp_unreliable)
 HPAGEFLAG(Cma, cma)
 
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index a0f25fbb1a74..e5c1f2a7e586 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -1510,7 +1510,7 @@ void remove_hugetlb_folio(struct hstate *h, struct folio *folio,
 	 * pages.  Otherwise, someone (memory error handling) may try to write
 	 * to tail struct pages.
 	 */
-	if (!folio_test_hugetlb_vmemmap_optimized(folio))
+	if (!folio_test_vmemmap_optimized(folio))
 		__folio_clear_hugetlb(folio);
 
 	h->nr_huge_pages--;
@@ -1522,14 +1522,13 @@ void add_hugetlb_folio(struct hstate *h, struct folio *folio,
 {
 	int nid = folio_nid(folio);
 
-	VM_BUG_ON_FOLIO(!folio_test_hugetlb_vmemmap_optimized(folio), folio);
+	VM_BUG_ON_FOLIO(!folio_test_vmemmap_optimized(folio), folio);
 
 	lockdep_assert_held(&hugetlb_lock);
 
 	/* Callers must clear transient flags before returning to the pool. */
 	VM_WARN_ON_ONCE_FOLIO((unsigned long)folio->private &
-			      ~(BIT(HPG_vmemmap_optimized) |
-				BIT(HPG_raw_hwp_unreliable) |
+			      ~(BIT(HPG_raw_hwp_unreliable) |
 				BIT(HPG_cma)), folio);
 
 	INIT_LIST_HEAD(&folio->lru);
@@ -1550,7 +1549,7 @@ void add_hugetlb_folio(struct hstate *h, struct folio *folio,
 static void __update_and_free_hugetlb_folio(struct hstate *h,
 						struct folio *folio)
 {
-	bool clear_flag = folio_test_hugetlb_vmemmap_optimized(folio);
+	bool clear_flag = folio_test_vmemmap_optimized(folio);
 
 	if (hstate_is_gigantic_no_runtime(h)) {
 		/* Callers must filter gigantic_no_runtime upstream. */
@@ -1658,7 +1657,7 @@ static inline void flush_free_hpage_work(struct hstate *h)
 static void update_and_free_hugetlb_folio(struct hstate *h, struct folio *folio,
 				 bool atomic)
 {
-	if (!folio_test_hugetlb_vmemmap_optimized(folio) || !atomic) {
+	if (!folio_test_vmemmap_optimized(folio) || !atomic) {
 		__update_and_free_hugetlb_folio(h, folio);
 		return;
 	}
@@ -3481,8 +3480,6 @@ static void __init gather_bootmem_prealloc_node(unsigned long nid)
 		memmap_init_compound_page(page, pfn, zone, huge_page_order(h));
 		init_new_hugetlb_folio(folio);
 
-		if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
-			folio_set_hugetlb_vmemmap_optimized(folio);
 		section_set_compound_order_range(pfn, nr_pages, 0);
 
 		list_add(&folio->lru, &folio_list);
@@ -4115,7 +4112,7 @@ static long demote_free_hugetlb_folios(struct hstate *src, struct hstate *dst,
 		int i;
 		bool cma;
 
-		if (folio_test_hugetlb_vmemmap_optimized(folio))
+		if (folio_test_vmemmap_optimized(folio))
 			continue;
 
 		cma = folio_test_hugetlb_cma(folio);
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 7d43138dd569..b3d0a5c0127a 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -399,6 +399,9 @@ static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 	int ret, nid = folio_nid(folio);
 	LIST_HEAD(vmemmap_pages);
 
+	if (!folio_test_vmemmap_optimized(folio))
+		return 0;
+
 	start += VMEMMAP_OPTIMIZATION_SIZE;
 	ret = alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
 				      nid, GFP_KERNEL);
@@ -418,18 +421,8 @@ early_param("hugetlb_free_vmemmap", hugetlb_vmemmap_optimize_param);
 
 static int __hugetlb_vmemmap_restore_folio(struct folio *folio, unsigned long flags)
 {
-	int ret;
-
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
-
-	if (!folio_test_hugetlb_vmemmap_optimized(folio))
-		return 0;
-
-	ret = vmemmap_restore_folio(folio, flags);
-	if (!ret)
-		folio_clear_hugetlb_vmemmap_optimized(folio);
-
-	return ret;
+	return vmemmap_restore_folio(folio, flags);
 }
 
 /**
@@ -467,7 +460,7 @@ long hugetlb_vmemmap_restore_folios(struct list_head *folio_list,
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
 	list_for_each_entry_safe(folio, t_folio, folio_list, lru) {
-		if (folio_test_hugetlb_vmemmap_optimized(folio)) {
+		if (folio_test_vmemmap_optimized(folio)) {
 			ret = __hugetlb_vmemmap_restore_folio(folio, flags);
 			if (ret)
 				break;
@@ -489,37 +482,15 @@ static int __hugetlb_vmemmap_optimize_folio(struct folio *folio,
 					    struct list_head *vmemmap_pages,
 					    unsigned long flags)
 {
-	int ret;
-
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
-
-	/*
-	 * Very Subtle
-	 * If VMEMMAP_DEFER_TLB_FLUSH is set, TLB flushing is not performed
-	 * immediately after remapping.  As a result, subsequent accesses
-	 * and modifications to struct pages associated with the hugetlb
-	 * page could be to the OLD struct pages.  Set the vmemmap optimized
-	 * flag here so that it is copied to the new head page.  This keeps
-	 * the old and new struct pages in sync.
-	 * If there is an error during optimization, we will immediately FLUSH
-	 * the TLB and clear the flag below.
-	 */
-	folio_set_hugetlb_vmemmap_optimized(folio);
-	ret = vmemmap_optimize_folio(folio, vmemmap_pages, flags);
-	if (ret)
-		folio_clear_hugetlb_vmemmap_optimized(folio);
-
-	return ret;
+	return vmemmap_optimize_folio(folio, vmemmap_pages, flags);
 }
 
 /**
  * hugetlb_vmemmap_optimize_folio - optimize @folio's vmemmap pages.
  * @folio:     the folio whose vmemmap pages will be optimized.
  *
- * This function only tries to optimize @folio's vmemmap pages and does not
- * guarantee that the optimization will succeed after it returns. The caller
- * can use folio_test_hugetlb_vmemmap_optimized(@folio) to detect if @folio's
- * vmemmap pages have been optimized.
+ * On success, folio_test_vmemmap_optimized(@folio) returns true.
  */
 void hugetlb_vmemmap_optimize_folio(struct folio *folio)
 {
diff --git a/mm/memory-failure.c b/mm/memory-failure.c
index a45e0cfcb9e9..355fbcf97e33 100644
--- a/mm/memory-failure.c
+++ b/mm/memory-failure.c
@@ -2028,7 +2028,7 @@ static unsigned long folio_free_raw_hwp(struct folio *folio, bool move_flag)
 	 * hugetlb_vmemmap_optimized hugepages can't be freed because struct
 	 * pages for tail pages are required but they don't exist.
 	 */
-	if (move_flag && folio_test_hugetlb_vmemmap_optimized(folio))
+	if (move_flag && folio_test_vmemmap_optimized(folio))
 		return 0;
 
 	/*
@@ -2045,7 +2045,7 @@ void folio_clear_hugetlb_hwpoison(struct folio *folio)
 {
 	if (folio_test_hugetlb_raw_hwp_unreliable(folio))
 		return;
-	if (folio_test_hugetlb_vmemmap_optimized(folio))
+	if (folio_test_vmemmap_optimized(folio))
 		return;
 	folio_clear_hwpoison(folio);
 	folio_free_raw_hwp(folio, true);
-- 
2.54.0


