Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC3DB606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 06:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GMlgcVEr
Received: by kanga.kvack.org (Postfix)
	id A52636B05BA; Mon,  7 Dec 2026 01:07:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B4856B05BB; Mon,  7 Dec 2026 01:07:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 807616B05BC; Mon,  7 Dec 2026 01:07:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 48E8B6B05BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:07:44 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2C223A08DC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:07:43 +0000 (UTC)
X-FDA: 85516155606.14.21AF9ED
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	by imf07.hostedemail.com (Postfix) with ESMTP id 079AF4000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:07:40 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=GMlgcVEr;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf07.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796623661;
	b=olK9kl8VBpd00HjL1uFtepvzpuAd5tnrXXTuy81dcn+tyL4Lo6xPCW2yi0dmKOI7wI18yU
	GfjiUe+xfvV5j0n567porsYrcgDJ1GF1TInrOxwD4qlryShe7yYHugCbEpoCndxhMYZwN2
	OqSKp5ML1OQXANuEgraBO6i3sToDkQw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796623661;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mdGbn4Fq58QnAmR7966yTZguxUbPfew+EibBOe3juVA=;
	b=2O+qUQ5/8SRALot8fJ57J8vAl8VAbAg9/86VmHt/HKO8DsRAAR4yqwfkpn/n8P3ghmo36g
	RqP4c9Oylk2qI7tQ947044VYcLsSCGVT8fA8MhhwqTDlxo53S6nJWsyCzeQ1l8DXsMobQr
	xsffMaHZhYvmqtrrG7BBLNlGgAy5C4I=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=GMlgcVEr;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf07.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf36e63so4538336eec.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 22:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796623660; x=1797228460; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdGbn4Fq58QnAmR7966yTZguxUbPfew+EibBOe3juVA=;
        b=GMlgcVEri1oIz0RmRxkHz1UzhqZgcK0rqRnfRG3mxcvKdVh5kkHQP1uBKDjHAt6vx9
         C5IwYFDT2izfJORhLB/lCex8dyjKgKacc0zTK/BlvsbFE+2lns9hOnxGMpk+y2qD86iC
         Xe9VVzKQwTBwiYm2HDH+GGqzNsFy3N1x8HoxYN0DbJdmM32eCaGpNyuQsXoIFZmvQKpw
         Vy4lD0eCBLUvNNCD/e8XGKGAoP5j/Ry3FLMQsj7VXh7bbjNcy4KuDR7Vt8X4oT8JKhif
         qd4Iz71k5m+crysxBUQ6gnZ7SiyYAM7upbI3yVrkF3OSUD4WBw278jlQTVLxKueWjaLR
         9hTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623660; x=1797228460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mdGbn4Fq58QnAmR7966yTZguxUbPfew+EibBOe3juVA=;
        b=MFQvEks8H0GI4IiIHReSpAuOtgYFKWH+EYStR3XEE2AgMdbhEigs8pysQ33YFAkLjW
         3mVaK/2EkLQwo/qp5tIXFC3aL4Ux8/h1TJFOtIc26wFDDP2VYiHBrUB1CIgmS/FGBt8M
         Vt21bVPCkaAyGLtk7KnnYedU8GrPc5XnmBQBo/dmpCp1FfpN4k3xH9KbhTdujRMKwa8V
         N70RJC8XUOgZe/BXGAOpPj9zejP+YfqsPMwkGDi0ZJRwyeMSHSpRiPLYJZ4zxdVUf0tV
         NGHNkOb8IBFPSPJECfucMQf7ermaFhQ4EQrtpiNJBDp2i/tBe3LH6VZyrsQ+8vohsRJa
         q3KA==
X-Forwarded-Encrypted: i=1; AL+hErG7nLl/mHywAyOxxAQcCgqe8lF/ROgcSUsc6f+OGc9mXCDrpGdt3BH2MBO+e2PXljqPB/LmgvRU2A==@kvack.org
X-Gm-Message-State: AB4q+uGPRqWwcIm6SX3kkRn/70ua0OkItxkrzea3mznCYb1d/Vd8hhHk
	Z/x3RfdPbqiIzp4SohtvsYI6PaTiKyAi6Tpy85Y8t+o0VZ8wKWFfGVLl+685CZQbT9U=
X-Gm-Gg: AZFdTZew+COJIv+4n/8kq2gug+r8b5FMYFoVohGbgMjHCS/4d1ZHTV2cTptORx+rdBR
	bIPNqlefsguVCM6cfzrt9eqyUCUZnSpczM8qB6nfhJ6M93fOHXVge7On/VzkvpGVQETo0A5CnQg
	52VNmb5LImu7iP3k0T9cxO3691euJokh+8gRiGpTgSOzZg5ngw6TiaWntR9POo5jbq61ywKqtUd
	o0PNPcVFg0pbfkR77BhZblZhBBR5JNiz60aurxHC813v5jl708+GoIhXtoz5cM+9p62Lic8USlc
	PoZebUfOk5heRSe1TAgWRsFU3ZsxJpef/jtSwNpTHkEERXYq4mGDX7hoYWWJthf4k3zDAw2Dprz
	DDUryFE2ilZMBTY+Cog8yrHM3YgUfvPmZwo3v79gRD7+wFudtSr0Thnyne1SoPsK4bxVXhby818
	SSC/aNBt0ROGZMU0QNflOUz1Za8Ou7ti50/9sHAOzwXFZ0CXMEFSO2f2K8shbUrHyOFt0XGP5wq
	nka2koA1c0ScpGJtwjFeihJutyo6X411lhAMOLdqevG26uICoTQzAT4NjvlynIpdjdmS5B4MhuA
	vql5UsucZ0H3oQl1AJPDH6WnHz/rqKDpZDHK6hfmHOZTozav2LiI4tsiBy1X4/4pwg8=
X-Received: by 2002:a05:7300:fb8a:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-387521455e9mr13526236eec.22.1796623659624;
        Sun, 06 Dec 2026 22:07:39 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm42439039eec.14.2026.12.06.22.07.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 22:07:39 -0800 (PST)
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
Subject: [PATCH v3 3/3] mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized
Date: Mon,  7 Dec 2026 14:07:13 +0800
Message-ID: <20261207060713.11094-4-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207060713.11094-1-songmuchun@bytedance.com>
References: <20261207060713.11094-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: d9158k9ukfspt8bhk3q9mn48kh41yyww
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 079AF4000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796623660-970478
X-HE-Meta: U2FsdGVkX19OZWH1llD6o+hRBOknfM1jp1Y2ivrsK21W+Vt8A9vyD7JLInH1CE3CITk3NLpYY261Ty4WsepXWNT5/CDZQWKbAM1wzi4d6mUvxFFBVENFIXK7oojAjcw2TL1I1LC/G5Src1rxpzuUp27/IGJOUXPh8pf5bTeYZG9xLYHDRX9HFA1U6bFR8TnVC1HRYDm+JI5Yf80cQRzhrquEPCxytQWxpSU33uLwrweTBwT+uQcP7qL/iJuBmjvr25AAHr3807/pkg9EoOHlE21BoUIcteEzbXd7xVMBVhB9mZFMVlwqdc50uNJnTobj4K6jkRZI5xRMjIg2C8s5voEDcJ+9ZFeeSmcv0zkYw85BGHW8Hfybh/rS9NNt26w2Y7JXxI9DnhYQdOK+EDAxxbqFP/xkRl+4NWN+g+X0CNvzQW09RT/iANy43aGbtspaUs3QJJitKDGuHZhIZU5rvsOIwSiTBT+9Xio13eWN+fI+2WxPalHS8OD2Arr7NLXP1PAAVlarZw8+szLg5GWtaWl0plsl+6WjhxC8b2BCuFTQvGMlZ3u0P4QuXpNJmjzTqOQ6CYIn3Q44dao2uAn/ftEMuY+jz+OL+8BziDpgPoF6u8RPJtbMi1ijlSnCwfdsiF5At9aNytykwDnKPaafSmuKfpJ++lqkm38BTGPIqbUJvbjojkpkGSFkvIEEBnHbUl8NNkCZihMGHAbib7JfdOEK8mp5MyKUtGEZk5lexrDqLAYWL6WuWtQI/H7zB15DwOjbzEOjXyWU49P6PVElNol8FHWpu0ELYHF6XJ0pMPA/3CIbstl3+6VHQzi6bvAhG9RILfBa4PD8EmZyqKy83g/7JFFnkFS8E1R1XutKoS6Ez+9JwTOzoOVmIWFQyn3S+pRkDTjDuqGkMHEupvDg6Wcd/eyldfc0D5CPq3Mym50vG9LpxFYpvAeCYYqpqX56HvQkfrCOXv0hEn+FYLk
 RawMYSKy
 sCjYTi7hyQ0kGcHblKpU+D9flWXTVUCybKrTneC28qd26vK9x91xduBm+pCqG72zNk5qNkeoy+FXMX8P8l9FGjAxPTI0gHcmDM72x5TSzIbaJPKaunCejE2M8Vo+3n7U0xY1AVS4wUnjdPkbdhtiuTbjVbQk5RK7wkBX2SGS2Doaf2oht6xXfdB0BtJtDswLoC+6IuZ+wChxBSiDMkb1vXOh5FG8wQIEfCb/c17ZIe2v/n6XO+8aIZdq4cAJOmXls6RrpvIMulF85OorQJNVpU/oVSUqAIwqgg4a6+v5Cu/OEUyVMKHxKmSysxyaZh2y25xpmMi5tuto3aTTbtLjbOCDT1AgdhjNvI9p7pG7V3LLsXgrs3w84VUAFZwkD1ZpFOOl9YLSEwdZSgeY83lYNrZsJEX243fDzNYOJBQVI68+xvLVEJN52MNmjW+FpbUkHtEP8/wIAcnvppDl4OIl8FTd/MIxZgxW48poUSYRBnx5GkGgLqtjzPGYi+9RYgiHxcGZCQBqIJz+PKfRixPDHgvAUMYzJrJxbWIEG9etHsnOFyTDdymoLng8MNxsd1eUS7e8VOSlyfZtXAj0=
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
index c8247a3d7bb8..aae5a65aaffd 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -398,6 +398,9 @@ static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 	int ret, nid = folio_nid(folio);
 	LIST_HEAD(vmemmap_pages);
 
+	if (!folio_test_vmemmap_optimized(folio))
+		return 0;
+
 	start += VMEMMAP_OPTIMIZATION_SIZE;
 	ret = alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
 				      nid, GFP_KERNEL);
@@ -417,18 +420,8 @@ early_param("hugetlb_free_vmemmap", hugetlb_vmemmap_optimize_param);
 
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
@@ -466,7 +459,7 @@ long hugetlb_vmemmap_restore_folios(struct list_head *folio_list,
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
 	list_for_each_entry_safe(folio, t_folio, folio_list, lru) {
-		if (folio_test_hugetlb_vmemmap_optimized(folio)) {
+		if (folio_test_vmemmap_optimized(folio)) {
 			ret = __hugetlb_vmemmap_restore_folio(folio, flags);
 			if (ret)
 				break;
@@ -488,37 +481,15 @@ static int __hugetlb_vmemmap_optimize_folio(struct folio *folio,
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


