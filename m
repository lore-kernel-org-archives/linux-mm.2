Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1105D606A688
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mz8AC4kg
Received: by kanga.kvack.org (Postfix)
	id 6115C6B0661; Wed,  9 Dec 2026 22:24:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 59A186B0664; Wed,  9 Dec 2026 22:24:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B0986B0687; Wed,  9 Dec 2026 22:24:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1D7886B0661
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:24:41 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8ED1440605
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:40 +0000 (UTC)
X-FDA: 85526631120.10.37BDE71
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by imf31.hostedemail.com (Postfix) with ESMTP id D196F20005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:38 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=mz8AC4kg;
	spf=pass (imf31.hostedemail.com: domain of 3dRsaawoKCHQblZgmYZlgfYggYdW.Ugedafmp-eecnSUc.gjY@flex--jthoughton.bounces.google.com designates 209.85.216.72 as permitted sender) smtp.mailfrom=3dRsaawoKCHQblZgmYZlgfYggYdW.Ugedafmp-eecnSUc.gjY@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873078;
	b=reIacmyGizix9UoGRnkGGJiiTRCB+rkgukCL3ab/Gljap+17vMc31+DDL1PcEfiO0jyigD
	hX2dysiA56BgtBdJZKZM9ewjIwkudK8/tM0olyO9rdqGBa2s30jdDWrJ3cdYPUg/83hpoA
	E3rESMhD+F7jpnDrhlYjBHUQya/1zZc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873078;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6v7ak8IyVruM1wV7qRiTXMr0eOffp0Zrw4lmLT+Ry8k=;
	b=6/A3ScILkOU22QUn3wFAjaLGn0I6vrpjfxoq/15UfU4Dc0BCcmWb3HrQo1cNaevEkeZp/1
	E8PP9IboRVyTO09J5ahtXq+6XhqjMxqJYzAIzhKn0xKE/wMpQWYpBjE3BH9gwTadxvE8CH
	A9l4gn06Byj6G6lEPV5x2ltWc8O7U1g=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=mz8AC4kg;
	spf=pass (imf31.hostedemail.com: domain of 3dRsaawoKCHQblZgmYZlgfYggYdW.Ugedafmp-eecnSUc.gjY@flex--jthoughton.bounces.google.com designates 209.85.216.72 as permitted sender) smtp.mailfrom=3dRsaawoKCHQblZgmYZlgfYggYdW.Ugedafmp-eecnSUc.gjY@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so189405a91.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873078; x=1797477878; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6v7ak8IyVruM1wV7qRiTXMr0eOffp0Zrw4lmLT+Ry8k=;
        b=mz8AC4kgfv4339cQn3dtCHoVcokQ1m24Lfr37Zig+z8KGSWr6MyYTTpr6p9M+aAyFd
         M3HVMewViWP/ix4xYrtIUr518MtmZWdrHylDvHF+cmOtsz9w5mkfJKAQ9hDmSEV0lpY7
         l+uReXHuCeDTqo28gmnZVsGd3GRHSm5HS0pMyCMWHj/DwQfLbk3yGKEMCOovrdrxJPYX
         x8Ns2433IJK08NfaweoC6i8M+tMtsSVF229R0xUy+i/vN2QwH8uwMVoesTJWsDAF5Jyv
         8HMXvbnvfU8ZWf9sLE2vi16BeQPgfg/3N6/tdC5rqJNlLEQLH+tmdHIA1Y9O7fzpodZM
         MYhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873078; x=1797477878;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6v7ak8IyVruM1wV7qRiTXMr0eOffp0Zrw4lmLT+Ry8k=;
        b=lzhNHcZ4Sj01lSZXoQhnmEtVPREY4zL8btYH/9P2LrcAGjzzvDOXUZleigXMDaAkZB
         ZTo9q+rw2Vd3RCvZJExVTmph9f9iZu9i0MA5xw/VyHQQaFv+7AwIiqL8rdFIZMXYGAKm
         YpiOPWMd3FhWEjyFWdX8BcLPa7byjCIhHcsyhyKVTmN3TS5XgJGqnwdsK1Xwl7P/h7B3
         yEgd0MTvQP6s0UzBV19uiP/peE7BsZojSsvJ+Aj8HwcXoticMJaWrOiYGnfoogzuEAKB
         G3KgoaLg0GeQJwIlotRSm914eEhwl9Je+4ISKOwqJb5NWsuZkqZ22nCeinleKN0zc4+s
         Rc/Q==
X-Forwarded-Encrypted: i=1; AL+hErEyyQePB7N7c44MRPTDZ/tJtYlJZv4C3jkrXppxVhMHvUJHBvK56z6Gus4gtziZvNuKfhVv/H6ujA==@kvack.org
X-Gm-Message-State: AB4q+uFMj/EutlgiA5zmk6kee8l8YdZLVkklVT0VF65lmbZOygrRll8R
	YVL3kt3U4peF1yk1o+Fi6ZQBLzOrRYUI5XY4Wi8Tp8cUJa+yKhtiC5l7xBxdfzwTjOfXMfAoVik
	nbk0dQzUpmC9LSbSRSdYsXQ==
X-Received: from pjui1.prod.google.com ([2002:a17:90a:cf81:b0:3b7:d30f:9cb])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:c2c5:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b86f32e18emr4802854a91.35.1796873077483;
 Wed, 09 Dec 2026 19:24:37 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:10 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-3-jthoughton@google.com>
Subject: [PATCH v5 02/18] hugetlb_vmemmap: Always flush TLB if needed upon PTE remapping
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D196F20005
X-Rspam-User:
X-Stat-Signature: qn1yq7qwmegx5x1qnmjkpzpjqfig4ofp
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796873078-477671
X-HE-Meta: U2FsdGVkX18lY91WzMqqNv//67YQ0YCjJ4TnyjYrhWjduYBM0prFbvMsiir+FSiyh+vXSGpr85MxDL6G/V6s4nZPcWT/LztA2sadnqj8S8qT2h6dzuR/dHMo0i0rjjXJSIkS0ep3yj/j+T6sPecGSOGbe6lzAPHITZ3OGvDSpBOjdtNSCvMkPUn5zhi/os3C4Vywj3PggcMlljOVQknDMbxgHQswVXrCBBoz7Gy3qIRZAHf5CwaBjlRs7vFSaFxh3gaMf/TCdaboNY34NiYBIRoHh7zdME9hWzWamNMCQxJ6E4bi2onOUhzXPe6YXFCtSz5zOy69KkJz8E8zKKIOZiD3lPv35/z0DxzzIccPHYpNKI+TEyF8zJOf1wqrRIpSqpTk28OTRmA6c46AS8nrqo4IK8NrpTQ2tlam7JYWoU1o4T5EMf4LNrutvQ2Gj49YQdtf9zemtveB+EDMY26e/6ikkamW99+YdgZB48tfpzMro9Z3CTZ+QJUI7pEtcI14tGbBg5weY+7lE4VcK9erXjWfKKfrGQaZmFtn9LI6pMabK6ZEwGqT1dBDkrsdxD1TWMInMSmJbiIx2t8ZOAQii8+4WKNqntkSRARzswA4iFc9HX15VIG4tCVVOE1+gE1qqARPOfQ/GIJKKpOS7GQ60bgPZSyjFkF0/FkJUwciFilHRsPV0AtEJNLE0Sz8vSndQaGS2qG5h2r7mYdDm4sZq9ASa+43PZUITpFIJexiWjXQHNNsDknvx582fy9MQzYJTSQVXbUTSVolGSFggZ6MAr/cyTVtXg45U7+I8phn+YV9NBdhYl39+gSgZooakRfqC5OGE6t4e8iDD+FbL2I1/HGhhztA/5i0FuKQruTpZ9mQyuRpeYU/IjQyjBMhbR/xrSwt2lCSuUpsU/wEOeiXyDqmCO+b4ys2pGHzaVmwTAr32zHO/WHcsWvGRo/gusu7vGgFBFTJwbKLA3pBhD2
 6DSN8LkI
 VV7dU1U0IjM+lTKcO7ESZ4HJhp8h48Ut/0Vc41EgtMo6hyzHBirlqbHwVfwdFZLRCdkqEKUUK2Lue0pFsYSEomfUprWtadvBNcM+BcL6g0+OiBb8cmy5wLS0irzSXhTe3mnO1JD0nAPZPbfIz8N4uamb0afLAyzsPCjwPzjuAmZYRjYC/CqfZta5P8WFSWw+0ubUQfxhoacyMzXHtqEJk9PWjrnWyjMDFz/jmsiQKD+zOyecnfqAjyYLcSfYqymNPIFIE65itACZsDwIHfC+3pvT5iv513oxTSb9ZjcQGe2/aJHgP9Uii27TsIOGF7YmM0Cs49DJrncPO2YXXOIK75AKP2XUgQ81ztEsXVV4s1ZCQDJxjYK6BuTGYNi4vrFi5TkxGery1U0TzLsN6L4vOcNdbu1qe3KckxD4TV0LZwZGrKGf2G7KqDe+2tPHeLXkzwjdaIxJtsdGpsggLriFFC98+3XnwBmMW0pXqWakO1W4Pfq8dL8ZA2U6fJA3gYjxlW2h/vBMeoGgjXqo2Ikt7+uj1UbPWMb/+57666aFTlPCYiWJwiznhRe6TB3eHSmvuYQDoJN7p6Nrzdo3C7ehUNulbpz1NHAbpKcJWubNrPcoDIMdurKiPW5pL6X6WqdnLX+LsI63X322sPQcFO615BoeHLtM4zSujgwHD3P5hD7o5KhLk15yGvJsuIrnt+MSwhCnNFq7Ogp7irFalPA1wEv/O7TL3tqvYD7n9lrXD0W7HKsvCxOpEb+offIK+MEd0KvNDl42rtsWXzLokEorBun2Q/rUsgA4k+7GnE9r7ZMZBbHJbjWeE5rEGq2YrqcdSvpToCrnjDGIKPMl6lN/bIhK1Nw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vmemmap_remap_range() can potentially leave the vmemmap in a partially
remapped state. In this case, flush the TLB for the PTEs that were
actually remapped, even when VMEMMAP_DEFER_TLB_FLUSH is set, so callers
do not have to flush on error paths where nothing may have been remapped.

A follow-up patch will more completely deal with partially-optimized
folios.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/hugetlb_vmemmap.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 336b1405cd6a..15c87c001f40 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -163,13 +163,13 @@ static int vmemmap_remap_range(unsigned long start, unsigned long end,
 
 	ret = walk_kernel_page_table_range_lockless(start, end, &vmemmap_remap_ops,
 						    NULL, walk);
-	if (ret)
-		return ret;
 
-	if (walk->remap_pte && !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
-		flush_tlb_kernel_range(start, end);
+	if (walk->remap_pte && walk->nr_walked &&
+	    (ret || !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH)))
+		flush_tlb_kernel_range(start,
+				       start + walk->nr_walked * PAGE_SIZE);
 
-	return 0;
+	return ret;
 }
 
 static void free_vmemmap_page_list(struct list_head *list)
-- 
2.56.1.987.g2ec0ab4260-goog


