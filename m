Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0709606A33A
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 09:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ieqd+L87
Received: by kanga.kvack.org (Postfix)
	id B00C96B05B2; Mon, 14 Dec 2026 04:54:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD7DF6B05B3; Mon, 14 Dec 2026 04:54:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9EE296B05B4; Mon, 14 Dec 2026 04:54:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 757416B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:54:07 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EBD86A8619
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:54:06 +0000 (UTC)
X-FDA: 85542127692.13.4E6B417
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	by imf30.hostedemail.com (Postfix) with ESMTP id 39B6280002
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:54:03 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Ieqd+L87;
	spf=pass (imf30.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.54 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797242044;
	b=k+mHKMimBWwPFw1b9OpuZpCgOuGdcrEsEVaLwSGNUyWI7qwbfPog/ZmurQXh1R4CUTwzHx
	/jYLtFMLyjLslLDXobfxtQs59Fk5R3lyvMEBAtovFW+XPfZ/a+xmFCDwl1HmEe+U83TQ+Y
	5va6xYCh0Kh6Wt89UFvgvQXJnqiEr+4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797242044;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=KSEr2CMrjLS47zZySL+J9XnF0YSpXiGREyArjOTDAFU=;
	b=aNjM5a508hqVIH5sEtcITCvAWl0iHcs9HMCFRj3d3Y9Os+ABerYCWVEnKLShJNOhK39lG7
	ElyDYJaNj3DAx6WkKc2TkpFpjvQpAvZGGXELSnljnSx2z5bdL0Ts3OkDJacH7GkpK7lLwp
	lk5IOdZdE6m7zR0pLztYasVOZEoicaA=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Ieqd+L87;
	spf=pass (imf30.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.54 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9070d53a7so365191a91.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797242042; x=1797846842; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KSEr2CMrjLS47zZySL+J9XnF0YSpXiGREyArjOTDAFU=;
        b=Ieqd+L87x0Pa2mw8aX0TMAee109YPIF0O5lw1repal0FsAv4Gdc4aa2JiXfUOXyJ76
         Doy9CvUnp9qlSWaEp+mHo2lH6pKXPB4Sk8mQr9J1oPz0TEEopP0b8q4nH6tdELwr6Dk7
         +pZGibwxr9jO0nMwOd8Dz0c2VDdJXAc8WypD0GSWDjSpaXhc48qF9cgH4C3o/u4s+eWD
         ahknm9TnJjsVBFe7thtFDygVCdy+Rf0T8yMsIFGLdof6n7dncc6DZesgYGnhmdXi9pK/
         j3r0V6NQ6i2U25JPF4JUDXszcCkpz1KcwakRfZ4wVbC+XWHJxnQ90zLncgRMf+kqbDKG
         6Ftg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242042; x=1797846842;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSEr2CMrjLS47zZySL+J9XnF0YSpXiGREyArjOTDAFU=;
        b=oBa+uU47OR1rUtPVfY+dQlK2QD2Y5gE8O8dykabiRs2vZzd35Y0U2oxsndgzWaYX2Q
         CtZXjTbR5ET/Hw60840z9NXdepKfgcB25Stv95UFipdgcL10xg5DJXPuKMuEyFeATDzg
         lzd8i9OkAVCg+3x96L1OBtuSAQ6Zcb60LUOUASDDv0WYfIJUbsQNlArW2XyjK+KPW9sP
         wpqbqBlWbf5U/9WAgzStKSYpyHvGAN+aMUj7XEqi9hwSz+4jjCUMfWLWso0aaRDp6USI
         Pbks1Up7pR7NCieUeNxZK4gbdY8cm3+kjDL2tyQl+ahueB86HSLnCmxSqy8lWtyg3kK4
         Q8VQ==
X-Forwarded-Encrypted: i=1; AL+hErHKQZ3KAbYL06vA+w3i7VMh10VGm15EZrrlUUYkEu8aqDgFq8JG/9jcE3JwN24RlqxQMug86On0pw==@kvack.org
X-Gm-Message-State: AB4q+uHkCjgAp0lhpmxTn4fSLwWVPEytNTYrS6UKkL6xDHAqBX8KVdKN
	o3aIvRUSAQB+hm4l1o3oTos8s2H+RzH2MhhwUjTBipLfIjWMI2JtTFe1ysDd/xW2Pa4=
X-Gm-Gg: AZFdTZdWDfJyYGj36NIEjQ5Pze+WhnNDI9SX1UzfsZy+Jit/CQhMK7LBwiOwP9QQcHW
	hTFuJ/h/YmTENWL1RhI7C5cibIctT+OIdAlNWL4vTP1v0ILfa7f5DF+eh9IBcX0fc+2N4ZPaIqr
	mM6IW1dtNM5XF7S6Q8LkDocptwO08ZKdlAu4sRleyCykKsDJ6mVc0BdffYHmCC5JsIyYBavYex7
	RARp9hgo118iid/exia1OiG5ixOvpahG3yBW4UwrzsE2x/mGla8oeHXV39E1C3ZlhebTtQQqNAV
	mcFFkZ3wg8b1C/zqU0GPSlp3UVWCZnPMV657JlZiAYg5+lZpwKY2C8UGBVXA7am02HVjnqftNKk
	IN1wdLLSwdqYtJssrtzp/+FytJ8rb0Qeo57ZbGiLotFdYs+TaVGVjLxphRa5fovmlrWHJM/FZ90
	JiJ2JXk3zsyfU0Y+Z581CCBGcYDUG0qejIt5UozBCiyWzGLV7JzNBrqwv4p+9MpU4wQ3uLsAgBX
	Tn6i2lU6iHzpEorBFrs5tbD4VidWZkah7MQ9mzgfbsubj6DQp/nUhfEUW1zCAtFP1eVq9GnX04O
	vy9wTnIWR/SKwHAJgMgED9TXEU13d0RUCMfYFv00Ven1AnCpozw=
X-Received: by 2002:a17:90b:3d83:b0:3ab:e588:c295 with SMTP id 98e67ed59e1d1-3b8ea012763mr3866875a91.42.1797242041606;
        Mon, 14 Dec 2026 01:54:01 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.100])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b90fdae64csm4342081a91.10.2026.12.14.01.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:54:01 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH] mm/vmemmap-optimization: remove the single replacement page assumption
Date: Mon, 14 Dec 2026 17:53:54 +0800
Message-ID: <20261214095354.4174174-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 39B6280002
X-Rspam-User:
X-Stat-Signature: 4yqox91cy8ksjm8wkccypdf7asjcpj4b
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797242043-946043
X-HE-Meta: U2FsdGVkX1+ZdFN1GbQZP4BZ7buz3PRJZWtXdZf7Yit1QLzSJMupwb2+/vc8IjgJh3keGk5Jid1IUbK0G/Vs2BQVkIqvEiOARmdsYu6DuGW0eTfas/63puhO4rmXK48RaH8Yj4ZJPEyDQD55JT3192QPwe37bm6Bma0ra5xRap0Fp0s7QesXbkzERAyY8YGw18oBKYA17QSzJhh2tTIuVi4x1zEnLSZs5HaoalkcbP66d1QZ738zefh2krgXy1T4Nd3qKpV3w1kZuWzfnrbpU7chg4j2W9ktJYw0YKdoL00u20B+gB5o4ZR5Yl5uCJNSWBr92VcZ1Wx8FG92g5iopTamerJfQZnu1GMwrAaMobB0TGqHUMZvlvTHyDVjL9+I99jkoqVFvIJJqvS1TaQYK5LGF4ZMsAGxVNOPXMIavvWg0PH/TxTeQcrKXIsc7MaDSG+Ux+Od49IKYegz41vYlFaUpx6I9UL23OEeHKl2os8+YCcV+n0K3DnzVWUdwSo1r5SaMSr6TH9zk9ZFh4s2x8mjdVXBh8oyiQ6kalxjk2wcc5ZSMDQsVSTWpTGBd4UpyRnloaMOCoDc6sCf02x49Ljx1V0NsM6uqYQ059pwL5emrhHRUj7IE6H3ZZYXx1aAfhkpXyQ2I2BnK7wjikPcY36BTgm8SzAKzkwBdHgj/w4wLW0Oj2mFOPWp5haB+b7ojahhjFcTW5CQEaUHT4iCSWEkT+9iUDK5x2hBvXSmVM7Y9DwGYcE1sW3dHDBKz1E+awcRMFH77Ibjrqv3d6Wsd1hy38xlZ2T2YPI7QytHsAcTzSq4dE26zGsfEX3HZjhCL1DxTBDHqTX7hLBj9uY7cn0bxTFpurkOQLhQ2SKJHulq8skKsgrIYqhn46xUEzHpUVBwJAZip/AOubBeudA9aADzSV0nFeLTzu16IICP6di/vqaGSA5/Py1JQfdhWINagXu/2aJWGbAgdKNcsHi
 E2/oZ6JR
 ibHamZj6+cKL/lxFt9gmaPlGCxB/YWzVR6nf91cnUkzY0Bt7V5HolFHGZZLZ1UDWorhmv1hHJxWiBanykiqLdJFJUBhPAuvf+Y7DNj7UA5rzct4F7JmjBAQXsmwhsdunsPhz0EtCAACGs5rUDN9xh6QFcXAWs49DOXJEVTbw1i1oROBvrOaLspG0hZJz8m+5o1AcF/gHrvPdu8KqAqQBJ1UqA7gTsN6oz2sfZClhQ/DBPcBtUviviBxPVB4ywYj0P+SdLdTfUmol/cQrKgNFEFoOPSri31qyaH//uvffpU/k8bIRNt7HtyLF2qNtiV//msp3ss4p8YYgEOg1ySvDG3hp6creuVcBdVF/uFBUph3Oexno9uTEgWm5hlnC+yo7jvGSOD+1Fn60k3z+nLI4U5a+vzGd30AXOBqMcGe3g+KR56GR9Nmow9YsYd1WROV8vnX7qB2JGzB6q3yomDgFNwh+SCvKMKUPm7MADTAUTbeIJbwgr4pAyEW8sUjpmgX5+tf2zHvt316cMSSb1nRCTF7qTDg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vmemmap_optimize_folio() uses the caller-provided list for both
replacement pages and displaced vmemmap backing pages. This works only
while VMEMMAP_OPTIMIZATION_PAGES is one: with multiple replacements, a
displaced page can be consumed before the remaining replacements.

Keep each folio's optimization state on a private list and queue displaced
pages after unused replacements. Rollback can then restore every walked
entry in address order. This ordering also keeps each backing page
populated with metadata for the address that stale TLB entries may still
reach until the rollback flush completes.

Removing this implicit dependency makes the list handling more robust.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
Note: after this patch, VMEMMAP_OPTIMIZATION_PAGES can be changed to a
value greater than 1 and everything works as expected. Without this
patch, such a change breaks the list handling.

 mm/vmemmap-optimization.c | 36 ++++++++++++++++++++++--------------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/mm/vmemmap-optimization.c b/mm/vmemmap-optimization.c
index 5b9b3a3c58d3..97c342a346c2 100644
--- a/mm/vmemmap-optimization.c
+++ b/mm/vmemmap-optimization.c
@@ -411,7 +411,12 @@ static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
 		dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
 	}
 
-	list_add(&src->lru, walk->vmemmap_pages);
+	/*
+	 * Keep unused replacement pages at the front for later non-optimizable
+	 * PTEs, and displaced backing pages in address order for rollback.
+	 */
+	list_add_tail(&src->lru, walk->vmemmap_pages);
+
 	/*
 	 * Map the shared tail page writable intentionally. A lockless get that
 	 * read a non-zero refcount before the remap can still do its cmpxchg
@@ -430,10 +435,10 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 	const struct folio *folio = page_folio(page);
 	struct page *src = pte_page(ptep_get(pte)), *dst;
 
-	if (unlikely(!vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio))))
-		return 0;
-
-	VM_WARN_ON_ONCE(folio_vmemmap_shared_tail_page(folio) != src);
+	if (likely(vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio))))
+		VM_WARN_ON_ONCE(folio_vmemmap_shared_tail_page(folio) != src);
+	else
+		list_add_tail(&src->lru, walk->vmemmap_pages);
 	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
 	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
 
@@ -482,8 +487,8 @@ int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
 /**
  * vmemmap_optimize_folio - optimize the vmemmap backing of a folio
  * @folio:	folio whose vmemmap pages should be optimized.
- * @vmemmap_pages: list holding replacement pages for the remap and displaced
- *		backing pages for the caller to free.
+ * @vmemmap_pages: list accumulating unused replacement pages and displaced
+ *                 backing pages for the caller to free.
  * @flags:	vmemmap remap control flags passed to vmemmap_remap_walk.
  *
  * Remap @folio's vmemmap so optimizable entries point at the shared tail page
@@ -500,13 +505,15 @@ int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
 int vmemmap_optimize_folio(const struct folio *folio,
 		struct list_head *vmemmap_pages, unsigned long flags)
 {
+	/* Stage this folio's vmemmap pages separately for rollback. */
+	LIST_HEAD(folio_vmemmap_pages);
 	unsigned long start = (unsigned long)folio_page(folio, 0);
 	unsigned long end = start + folio_vmemmap_size(folio);
 	gfp_t gfp_mask = GFP_KERNEL | __GFP_NOWARN;
 	int ret, nid = folio_nid(folio);
 	struct vmemmap_remap_walk walk = {
 		.remap_pte	= vmemmap_optimize_pte,
-		.vmemmap_pages	= vmemmap_pages,
+		.vmemmap_pages	= &folio_vmemmap_pages,
 		.flags		= flags,
 	};
 
@@ -522,17 +529,18 @@ int vmemmap_optimize_folio(const struct folio *folio,
 	if (!vmemmap_optimizable_order(folio_order(folio)))
 		return -EOPNOTSUPP;
 
-	ret = vmemmap_alloc_page_list(vmemmap_pages, VMEMMAP_OPTIMIZATION_PAGES,
+	ret = vmemmap_alloc_page_list(&folio_vmemmap_pages, VMEMMAP_OPTIMIZATION_PAGES,
 				      nid, gfp_mask);
 	if (ret)
 		return ret;
 
 	ret = vmemmap_remap_range(start, end, &walk);
-	if (!ret || !walk.nr_walked)
-		return ret;
-
-	end = start + walk.nr_walked * PAGE_SIZE;
-	vmemmap_restore_range(start, end, vmemmap_pages, 0);
+	if (ret && walk.nr_walked) {
+		end = start + walk.nr_walked * PAGE_SIZE;
+		vmemmap_restore_range(start, end, &folio_vmemmap_pages, 0);
+	}
+	/* Return pages left on @folio_vmemmap_pages for the caller to free. */
+	list_splice(&folio_vmemmap_pages, vmemmap_pages);
 
 	return ret;
 }

base-commit: c27a2b8918178edbb28c3ae5ed0317f10ce80295
-- 
2.54.0


