Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F7A1606A333
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kWBgq+sl
Received: by kanga.kvack.org (Postfix)
	id 3FF6E6B05D0; Fri,  4 Dec 2026 01:50:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D7196B05D7; Fri,  4 Dec 2026 01:50:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C5356B05D8; Fri,  4 Dec 2026 01:50:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DBF6E6B05D0
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:50:36 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0E736120117
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:50:36 +0000 (UTC)
X-FDA: 85505377272.29.0E5E95B
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	by imf29.hostedemail.com (Postfix) with ESMTP id 2F796120005
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:50:34 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=kWBgq+sl;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf29.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.181 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796367034;
	b=Mh8IcMwTAt1ozGRq8t3LzDIzz2iVGILsSAgLcxZbK/I6hKS/KbV93kOmMh1OJ4VZq8o5as
	N1TXh3UuXz2ALPVv/DE4jvfyAAGbOc0JDRCcVtPULZylgEK4lMB1VRYjBSeNBji+jPTif3
	5jNVDTPlZNdE+eujVzVDdyj3poS+VPA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796367034;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DFRXhlu+9T+YmM15J6ZdHOcKXHPYdRVIFvrpbtzXEgg=;
	b=COT9NKzAhbwJNToJn0VDdItws1i0Z0qQVQxGApwKwTxanulKniZSxRmk4v44CRqS1dmGDT
	NVpTXyrfDJ9G3VuGrS/JaqAgZJcyodmRzjaQC4baqX07vGiy/ujv/NQq2jk4laY1zd64kV
	rn4/X+fnum6cXoAFlIbwajIEQcwRj70=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=kWBgq+sl;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf29.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.181 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cded697ba49so311800a12.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 22:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796367033; x=1796971833; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DFRXhlu+9T+YmM15J6ZdHOcKXHPYdRVIFvrpbtzXEgg=;
        b=kWBgq+sldlfX4X5+SUTG3JAXLQ9T9HVg7SvCQW8McsxZbeZAOHlE06fAM0tUlkKaWy
         dg72Xhh+l/RUBPreVgOHUe5+hQIWVbZsPWrty6D9K41hRDKSZrnT4/8UhBq7Sc9ymvCx
         psyLv6UF0pppLJt+2WJl45gvFrvSTe5pN+/23RLauO8tvcpFWE1TImphY4HamRKsBMSB
         yVsQTIv9k3QoVeZQeqjLY2vSGBbLySGDnDYTtONAPPrxtmf9hHofc653OZoEdWnUXjIG
         /z5Z3y1oK3bId2A6KeTxtpAyDaTSGTWRAh+EUuux2D3UoEWZCir9yC4WecJ4Vouznyp4
         Wtqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367033; x=1796971833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DFRXhlu+9T+YmM15J6ZdHOcKXHPYdRVIFvrpbtzXEgg=;
        b=vS5etMBb3f0w64O+BqMlFwGyNg01fuyvMpjRVawgXmzIm0wpLZ18rQ4posEGL/v88K
         qp0zRFhzcLjooqwfWBmXsmnK66oRAoWHHRyYaojjRelXlYmh2teBdUt+iRtK8eIbydAW
         XAzdHJFP7LWRXY+/rEpm3fpbgmI7uNtwYshe8TM7QDllVaaTUAnGZKXdkb8dS65DivRT
         DPeATc3TGgUUyZw5y/r0eLN09dRFd17fjxQXWEbXe2Bb8nlTu2SZYxU8Wcg37z0zBAOm
         D58BPi1vxWYF15Th8WPNKW6UgOb5WH+w103aM5HgboAxGMVtFmPjGbxUwtVib3ThLCos
         wdiA==
X-Forwarded-Encrypted: i=1; AL+hErGbQH+T2t/ULf8LEF0nxlWShu6llW2rGiLEf2YjzNFgAulppAmT1NGbEfmm/8Wg990nrD6LvHdaxQ==@kvack.org
X-Gm-Message-State: APuU4Z/OQ6GIHLoB3NPI3ajnW28SXZHd02LrwSAhCUr4N40UPl2atE3A
	UY7UxlHjRadhEl28blirG+j09bRGGh5EpCXJLhyA7cRCpgWQ+GIC/zF53TkdjHYCaRw=
X-Gm-Gg: AZFdTZd/ufSCT7jXfIbdOJRfEt8lvqg0bHt1+M/znrQ1HqdVKamuewr3OR04tVNKHg5
	hR3dTi8/TPHabX1sQp8bSlQoH4TzCio6tuwGJ8f6yZ/oVfR96CZt8nalHGvAo19fFrn+BPCzvzO
	xzkLOyk8WaY5Ti8BKib2V4ERAKFLqFSszUeDEaYdheanJrcrUZYRXcLr+0fiwXETLLa/XNz+RmO
	P3Xp8EqQ9dxbHU2230j2A9B5CUqTfVE+t3tTyPi3c2iXxGm4tqQT92W7X6tXaghpXYGoEjEDFUl
	ICDy6CVPqOtbZEw7UIkbE4uwav+nGZpTE/NOM/qHUHWiu2+2Z/7GhmcJtyXe7OT4NImNakY1Ddx
	lupJOuKym3kwkAG0JlDPcLtePD4oTCxpXBBabUSZst+QAPI+gAIK5WYYFLhagak3gdEG9mXDaGX
	eICtfs9n03p8yZnV+D8EyXcinftS73kpm4q2RhUnfgG9pOkN1v1iToiHwcQAH+4ABBZoZe0RmLS
	JzfEqW6EtXvQEYGk7vprP8z14cOOiXIvsEGt3oHF/BBKqyUojOdqstG0kSl8ZHtTNACEZo5/+CY
	fWyGF1d5PUgNtKUagIgqVXj5/t9LHiqou+VRvpcbWmMy4d0RzPPh
X-Received: by 2002:a17:90b:17d1:b0:3b4:a7b8:7d97 with SMTP id 98e67ed59e1d1-3b5e0567a99mr1017004a91.9.1796367032693;
        Thu, 03 Dec 2026 22:50:32 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm7847684a91.10.2026.12.03.22.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:50:32 -0800 (PST)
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
Subject: [PATCH 2/2] mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized
Date: Fri,  4 Dec 2026 14:50:09 +0800
Message-ID: <20261204065009.1392156-3-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204065009.1392156-1-songmuchun@bytedance.com>
References: <20261204065009.1392156-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: w55gdt1cwuaq9oa9obesn1493gabcnsy
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2F796120005
X-HE-Tag: 1796367034-95624
X-HE-Meta: U2FsdGVkX1+DjvVAp04uXfJ1DEjcjfDppGajBNsL8EePLz/R5SxCocjSA+XMPSk82ZfSwyr4Xd/i0ArNm9Vw2lznRqTfAXA+EYKWNOvNvEkTdfqdReaHU4oXYsCSCKXAb4Y6tbCWgBsCgEKK+LY+iYIcrsfCkJUVEPtvk8yuHNVeFGHK95f2JjsAGFmYV0Q8OoOLTFDX66ku+8wofKPBSziaVpup51N7CEpA0y8ws0zoy6q//39Pp/wDInPNYtLbz6LYKvaRmghkg/S3BF/WEZYeC3I3Jbd0BKebkt0bHkqywWkkVt0UizTsXUYvi7yUUba8rt8I/cryoy6g6TiLYue9RyE8t7saLZRD5pwTTLKxG2mfYY5yc7G0IEt1eLmEv2HLCyBu/YBy+PTji8cqdB+0WkB2G2Cu62JrIMhue+HFzCvO6rkVqo7rXhtujsS0x4IRLId+2TTwibZcjRJekupnr1gjhd6qZYbx3jykK/+4Bq7vVTM3ge56EtX9zBPb4Q5M403Cy1nd0TpjUXIEIznhcT/KupxQWzhfWJBKEkKqmZJcfW/fKaHTHkC3+5waoGKWO7o9kVr3Denuzo57c6dQowIYD7R6iLkcrqpnvgQYF3qPG0wwj2r2xxIgQ9w59Qe+M+dbqEe3zk2W0f1Tsp8/aDpYRjJ+2kRvRBUzF8uJ485OECklsRHkEEYE3DsITKsK39KcsIQYUyJpFvBZm/ZVvI8Ao7HlESlpJdPKT20Nnud5ysHAspoa1EJTviW4uUpJ9cdGv6BnTuHNUnOYYvq6iPy/dEpzdg6xuAS6TocZYptuO1o6KkoGU4lww4h3zFAP9oWL3gp2c5gVy7XFwvi10IhTnwTF+FRYQdpss2uTcZohybDcuLQ4rrfHKUvdgMF7lu0lIy6PQQjPBpCUyOmG55YD1b27GFXNy2gmbLWxYKdPZZeoJ34BvUd5yuK27XUlLqV9rb1HRuXW0sb
 mr34jufi
 /+bvuptEvLDdTZnW+mUG7CGOVD8RDT4B7yjtek2HqUp6y+HREHMqfZ/seum7cFEa2VW0TCYMZ3S1Rkf7D754n7HyASNDll11++E1rkTosGLJZC0ce9ZWWAPNMoo4v8M5ZrIFpmdwqT4FM91JoNtN8+YuiHnXhB9FYjc59XgYdvtRDetEEGXo0cN6ZyW9dN99ChvUL7GFy7JJHA2dNnYmMplzK/cPBtDPTb0+9ICABsXj54wUxHoOp0OkZeKiZbqBN8amD/sdnrecn4r9rwmyR7JVc+h7AbjV21snqEwLK0niV0MzBWi964I8eIxr6odBU0K9TS1MvKFVTOR5OIByw2oLj/aQR0c1LCX5KjIWGqQYtIp1u4a2dNJBXboxB72vFCCB7ts2EhAkGajDetK8ReZrYe/Tm6z6Wn/8TjsJunuJ5m6++d4QFicVgF+SrUY9WsTSZpHolaID9E0aCKeqziXzhs4i+2n13J2mrCj8pHnMefysoE5qiSQAp0AgeeA6kO1ytX1OcoycJSRXULPBpVcCioBV2JV7yFnCIPXNVxW4Nop3SVfxC1nJnY0r0bMq1YYuyFGYnuUqwgiTPoAdAURICeBhxpO8L5f9Z7iPLo2zmyFjBE7sQiGP8ZSBdOwSZuVZ9RXD+b6EZjlGsB0QZWlFBHpSDiPUQdv/9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HPG_vmemmap_optimized duplicates the state recorded in the shared vmemmap
backing page and must be updated on every mapping transition.  Derive the
state with folio_vmemmap_optimized() instead and remove the flag and its
explicit updates to simplify the code.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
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
index 11ab74970738..781e5a8a99d0 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -1503,7 +1503,7 @@ void remove_hugetlb_folio(struct hstate *h, struct folio *folio,
 	 * pages.  Otherwise, someone (memory error handling) may try to write
 	 * to tail struct pages.
 	 */
-	if (!folio_test_hugetlb_vmemmap_optimized(folio))
+	if (!folio_vmemmap_optimized(folio))
 		__folio_clear_hugetlb(folio);
 
 	h->nr_huge_pages--;
@@ -1515,14 +1515,13 @@ void add_hugetlb_folio(struct hstate *h, struct folio *folio,
 {
 	int nid = folio_nid(folio);
 
-	VM_BUG_ON_FOLIO(!folio_test_hugetlb_vmemmap_optimized(folio), folio);
+	VM_BUG_ON_FOLIO(!folio_vmemmap_optimized(folio), folio);
 
 	lockdep_assert_held(&hugetlb_lock);
 
 	/* Callers must clear transient flags before returning to the pool. */
 	VM_WARN_ON_ONCE_FOLIO((unsigned long)folio->private &
-			      ~(BIT(HPG_vmemmap_optimized) |
-				BIT(HPG_raw_hwp_unreliable) |
+			      ~(BIT(HPG_raw_hwp_unreliable) |
 				BIT(HPG_cma)), folio);
 
 	INIT_LIST_HEAD(&folio->lru);
@@ -1543,7 +1542,7 @@ void add_hugetlb_folio(struct hstate *h, struct folio *folio,
 static void __update_and_free_hugetlb_folio(struct hstate *h,
 						struct folio *folio)
 {
-	bool clear_flag = folio_test_hugetlb_vmemmap_optimized(folio);
+	bool clear_flag = folio_vmemmap_optimized(folio);
 
 	if (hstate_is_gigantic_no_runtime(h)) {
 		/* Callers must filter gigantic_no_runtime upstream. */
@@ -1651,7 +1650,7 @@ static inline void flush_free_hpage_work(struct hstate *h)
 static void update_and_free_hugetlb_folio(struct hstate *h, struct folio *folio,
 				 bool atomic)
 {
-	if (!folio_test_hugetlb_vmemmap_optimized(folio) || !atomic) {
+	if (!folio_vmemmap_optimized(folio) || !atomic) {
 		__update_and_free_hugetlb_folio(h, folio);
 		return;
 	}
@@ -3459,8 +3458,6 @@ static void __init gather_bootmem_prealloc_node(unsigned long nid)
 		memmap_init_compound_page(page, pfn, zone, huge_page_order(h));
 		init_new_hugetlb_folio(folio);
 
-		if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
-			folio_set_hugetlb_vmemmap_optimized(folio);
 		section_set_compound_order_range(pfn, nr_pages, 0);
 
 		list_add(&folio->lru, &folio_list);
@@ -4093,7 +4090,7 @@ static long demote_free_hugetlb_folios(struct hstate *src, struct hstate *dst,
 		int i;
 		bool cma;
 
-		if (folio_test_hugetlb_vmemmap_optimized(folio))
+		if (folio_vmemmap_optimized(folio))
 			continue;
 
 		cma = folio_test_hugetlb_cma(folio);
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 34d44ad1228a..bba1c0adb622 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -393,6 +393,9 @@ static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 	int ret, nid = folio_nid(folio);
 	LIST_HEAD(vmemmap_pages);
 
+	if (!folio_vmemmap_optimized(folio))
+		return 0;
+
 	start += VMEMMAP_OPTIMIZATION_SIZE;
 	ret = alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
 				      nid, GFP_KERNEL);
@@ -412,18 +415,8 @@ early_param("hugetlb_free_vmemmap", hugetlb_vmemmap_optimize_param);
 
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
@@ -461,7 +454,7 @@ long hugetlb_vmemmap_restore_folios(struct list_head *folio_list,
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
 	list_for_each_entry_safe(folio, t_folio, folio_list, lru) {
-		if (folio_test_hugetlb_vmemmap_optimized(folio)) {
+		if (folio_vmemmap_optimized(folio)) {
 			ret = __hugetlb_vmemmap_restore_folio(folio, flags);
 			if (ret)
 				break;
@@ -483,37 +476,15 @@ static int __hugetlb_vmemmap_optimize_folio(struct folio *folio,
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
+ * On success, folio_vmemmap_optimized(@folio) returns true.
  */
 void hugetlb_vmemmap_optimize_folio(struct folio *folio)
 {
diff --git a/mm/memory-failure.c b/mm/memory-failure.c
index 227148d116dd..2e39a6d453e4 100644
--- a/mm/memory-failure.c
+++ b/mm/memory-failure.c
@@ -2008,7 +2008,7 @@ static unsigned long folio_free_raw_hwp(struct folio *folio, bool move_flag)
 	 * hugetlb_vmemmap_optimized hugepages can't be freed because struct
 	 * pages for tail pages are required but they don't exist.
 	 */
-	if (move_flag && folio_test_hugetlb_vmemmap_optimized(folio))
+	if (move_flag && folio_vmemmap_optimized(folio))
 		return 0;
 
 	/*
@@ -2025,7 +2025,7 @@ void folio_clear_hugetlb_hwpoison(struct folio *folio)
 {
 	if (folio_test_hugetlb_raw_hwp_unreliable(folio))
 		return;
-	if (folio_test_hugetlb_vmemmap_optimized(folio))
+	if (folio_vmemmap_optimized(folio))
 		return;
 	folio_clear_hwpoison(folio);
 	folio_free_raw_hwp(folio, true);
-- 
2.54.0


