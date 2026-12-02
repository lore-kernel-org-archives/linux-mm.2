Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41402606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M3a5Qk7m
Received: by kanga.kvack.org (Postfix)
	id 717B46B0637; Wed,  2 Dec 2026 04:13:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6EFE06B0638; Wed,  2 Dec 2026 04:13:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 568AF6B0639; Wed,  2 Dec 2026 04:13:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CC2B46B0637
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:13:17 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 767BFA023E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:13:17 +0000 (UTC)
X-FDA: 85498479234.08.9C865C2
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	by imf22.hostedemail.com (Postfix) with ESMTP id A4A5BC0009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:13:15 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=M3a5Qk7m;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.216.42 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796202795;
	b=45jKc7dgfgYiF5GDHivsXnh7U5AR8jHoS1u1kwvgo2QP8aaM+8rqlO0dH4z1osU0flYVxD
	VG/sQ5cXiXwTUvEqpv0Ep1c4k3iSGenHwjDtUaQCyvRY5OvnFtdlRkfzL4WC14nERHXw9a
	bYgo0+1n1f6vpb1mTddxjbPouFyqciM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796202795;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pIAuXWvqPSLpmatT8Z28WTvmr+uEa7NCi9hccso0Zgk=;
	b=x+dXiwD2FBTIqcO6+CaNvgSprIbIMR8KPCUFl4ZwdLTTJMlNe2vFCU0uIJHt9iKvPRHoRX
	NXUH92k/gdkjKDjy2Hm6kUWqsatF0CFSUc2g4gNn5ItfaRWG466GV14xG9/u2FgKMsrRh1
	2h7bm93CpQbgQdCjOctcIZ5ICtWeVlc=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=M3a5Qk7m;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.216.42 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so3478863a91.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202794; x=1796807594; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIAuXWvqPSLpmatT8Z28WTvmr+uEa7NCi9hccso0Zgk=;
        b=M3a5Qk7mCsCLW5wyqRK49/T+T8d8vZAZjeeBLI0YZ/dY0PaGC688vnbm3/IZzwjpDj
         2xWBThz2nVyE6fkiZHpgSCDh6KmKtQpf8Dov+1eAW0oBM5026aNRd8j6Xr6rDhtMNZ0u
         Uy+5IRYhCp5GVi0ZxSKC2RlvZUZ6lRzj7zS2teGHiCnsb2AqhadXwMOLIz3O/L4B1VRF
         ZIKvrFbP1KHF3veemnMt1Gbc7tpGTCFW/RtgkiE6HASsfFenUr5Mu+xH2+TNCrpFdPZL
         GZGbjvD8rJZ700R7IMYakqe/EqqqTyC6YWBhYdCE+OLJxmJuaVlD3cUjxVdAlWjtOeEZ
         nskQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202794; x=1796807594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pIAuXWvqPSLpmatT8Z28WTvmr+uEa7NCi9hccso0Zgk=;
        b=F8ExE+vrbSjOfYLaiBjt23z/hGg58g2eOuXQgBlkYpp6LNoPD14F2rNYcDKWuKqu8Y
         jQs+2JJiUbLm3Q8SyvJR95MB0GupTqPEpEpoNv2oqXz5Yojoi9GqS5j90gbV4wk2W/8G
         fdTKxjUIH7EyNr8a465ZdU7+p9N5EzJYqk0HKQKzai1DEfv6ui7QdRAdj+IQoXzLJn6t
         lIKuWeXo0QgfKBp3oFhlq6ButYHYIe5rsrPGYrYz1UUVaAW9uXLzBC5YP3dh0tTbp9Vq
         Rs45EAO4ozQa5PevgGEWqoThzweyAd7r6WWxaYZoUuAiDxF3RnNoHJx7e7oA71efLGr7
         cfxw==
X-Forwarded-Encrypted: i=1; AL+hErFHf3Dw+zDYgEv+WMcHKUgSqI5OckPV+kj3WEYj5L6h+cmSuexJpEIHD9sGyczRm7kOTgZw9zQ/yg==@kvack.org
X-Gm-Message-State: APuU4Z94/ZoPgjBimKXi11rthCSdEmfk3ERIXvTeJEetmpapsMsmhcm3
	4VlgE+B3xRSJIoxY11ZQDwHQy0QKhSkJ/4n4WBAh/x5nKfdpn44Mw0JZ0ORsw1mL
X-Gm-Gg: AZFdTZcoqVrGCBKmQVvAc9vzsZ6wY9oqsK7EQb3H9mv11L1sVoiozgJ2TgQJ/qu41jJ
	Ls9T0OYfoT53ZQG9SEpUQT9xWvRZc49W65AX+9s0KVC2IxkfNsfth+KvVV5jE1y9rw4FYGQRZmV
	bH4hsgXOQebzCYSHd/c2ToX1xKRKfymjlmdVVs7dtz0V+qSupnjJhtv7EcOHlfVb7+IHtVipieR
	upucD2UcPYPtDNEMPTw93O42ebfshwXImgNXP6kPrETY2yrdZFrS99QdbRAZ6eVlwGR0j9UEF1t
	y/rs/ihPameutKxo0BhGgM12tpG4n8a9uXfRWmG15Isg5mFnTfrxtzqVppryNj64KOy5n98eVkK
	yWcn1fhhc6TKAeuw+i+HAbA3eGB+zi70r/4AMeGurVK4E7MYrakjAnByT45I09m4d+JOCh2ltuS
	jvmWEMdzndSq7ILVbyFqQPQhAmiHNIoqXey3RjCSqT3cNNO4Mc0iMMj50YwtfJ+q+zKTU7nlxDz
	4/prU+QaujET7F/jOLvZMATySO64j1kEBHSCAGdVL/7KovQi9UE/q8y6xZh9mAubkIchOAX3tXn
	xqe3zR4BPxadp+f7ZZMERELyu2QOf5goE2buKdAjL/J5ROfOj1ekozkbcA==
X-Received: by 2002:a17:90b:3810:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b41c9cf6famr37406494a91.27.1796202794470;
        Wed, 02 Dec 2026 01:13:14 -0800 (PST)
Received: from mi-OptiPlex-7060.mioffice.cn ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65347467a91.16.2026.12.02.01.13.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:13:14 -0800 (PST)
From: Wen Jiang <jiangwenxiaomi@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	linux-mm@kvack.org
Cc: Barry Song <baohua@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	David Hildenbrand <david@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Leo Yan <leo.yan@arm.com>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wen Jiang <jiangwen6@xiaomi.com>
Subject: [RFC PATCH 3/4] mm/vmalloc: try smaller block sizes before base pages
Date: Wed,  2 Dec 2026 17:12:11 +0800
Message-Id: <20261202091212.363755-4-jiangwenxiaomi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: jg1abmr33z639owsgx7oubu6ntccaaij
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: A4A5BC0009
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796202795-790520
X-HE-Meta: U2FsdGVkX18hBP35/kKJ9pFHWZAOqYEk9X3vAWvuHkPWZWgiKNxHftk5iqqkmlAvBjSnOyjtbC0aojNstRkEiJD9OpY1csv4vXbki300A81VVdmWyEfnbUVsM4JSxdnsMwhI8CxiBHCQv4SMJjy2AHEwdbkMMqWT9btqEbtjys70MLCUxvYnvObnMbcMPElATkCrE88vaKLovxqFrerAnw/N8gvUSm3+EFWEsvN9FG7UKcOrQJiUVaYsPAJtNnW/rgskq39yNixMOtnSo/zvaws5lAJwHSKIgI54UNUBFyTk5nYdAoEeahHszhu1KE8ih2yG3CSvnx9po1SzbLnzpgdoenkeNYw0O7UFR+jOVvbCzwpQZqx0tX9e9K9yG3vZupHhiw9+URt8LATN3A5G/4rCuB/WNjRoNdErqrDw0oNE/u1yut/IWnCjJDy1nLUGhZmswvNX/mt3YUJiR5snTwYDFTAwc/uPOfESPRDovEs44tLpDJoYLJuoBxjTy8VTSi79iduwVxZP2oPe3TanQqU8uCB4Reew+f00z6d49houm/mc7lZoElmqyrv1dtd/jIS97LddcAGBXHy2dFbkjOtO0lRq0ehhBJJJUqy9l75ZdSpHzgS8HFbL1dUihD5ikaPsk590x3q7mzlZ/AlrEqPXw03bBOIvNZGLcemar4jWQkrV3+M5H47CJZcxBDKRbWHZ6IOSPurby4vP0GEhP3DFnDH+eAK+R6TbrhkNkLmct0/jdJrwV/eHyQsQwd6ql8is1yV4r/fBkHgoi51m8HWdOwe5SOpWRchOrpLde4X593x6N/lc+1p7iBz31Da+mUE9yrvHb7zDBKdFvBqFb/gZmkZ2eVFyZVElrjZkCwyvbhJo3G8wHN49szsvlbQyZDi8dvtBZKj4K4quSDDhluWWWJIcTJaM+sWUJLUaRPtfV5AU0849fflKRUVYvvxvYsjaL2ubWw6lTrPuk8X
 r+Ccr1pr
 kIetXfdlK5fzaGOJF5D1fBqaalU6S3ytKjyBemkNWB+AJwDR8Ghyfc8nxVCGIORko98a9MPqcw0KahDGr+E+65J5mEYpA5HY16abz09+OyAbLVYGnka0xA9DSs2t7nCa6UGirIqzOfZYhiWgpY12GzzlWXV9GsSrPU78IG5lbRtawcTbDxixiGEbK2hpeQLsu4MpZKWzBM46aAhZgnKBgQLS9gFRfIG22+vFkQnY4CObduutcky7cbZjqFEZBSDTYn9vDNf+jbJec+NCQnpd4EU1epxQSdh33mRjpQtN/VWbNOpAljlcC6AwnxjQIC1R1fmynwR5/C0Gjv0VY4zb0izVddB1AQDQx8B5UBvk1kfVp8kEkt6FZMfSQ1Hizd0VJdBvS7AiMKlgFERRAYzRa0Vwj42SkfY+YySVo4AcXV7hhn2vJ83iom8bxLCJiTErdq5seXlxE1Kc6rOwV2vi7BeH38Bhn5A7koPK7dFpOge55XJZeCctMIMDY5uva6CW6jhSqyjOMwVykJg83CkPYoLhEINXEdaMDaezUBOVpNuiGM3wx6d61bOucDwtJZRn0/R6NfWfQNJgX/UoqkwL2OXCFoeRoxW2UfaSrIOqzDDwBd4T3Me13u1+isMvGoeLfFYJmDZ7y1kxMlixWYAyNmLqiJtV9eyb0xomU0Iu+gBElOeEhpFt6hAV+bW+frka8y7vCU9v4Z3Gus9pWuP8PiGajLgx+KjrbD3yT2d4NT1DvNBQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wen Jiang <jiangwen6@xiaomi.com>

When a huge vmalloc allocation (VM_ALLOW_HUGE_VMAP) cannot get enough
pages of the requested order, __vmalloc_node_range_noprof() frees
everything it got, including the huge pages that did succeed, and
starts over with base pages. Sizes in between, such as arm64's
CONT_PTE, are never tried, so under fragmentation the area ends up
fully mapped with PTEs even though much of it could have been covered
by larger blocks.

Instead, allocate the area level by level, from the requested mapping
size down through the smaller sizes the architecture can map, e.g.
PMD -> CONT_PTE -> PAGE, keeping whatever was already obtained. Each
level asks vm_area_alloc_pages() for as many whole blocks of its size
as fit the remainder, and maps what it got with its own shift; the
rest is left to the next level. The next level is picked from what is
left or, if the level could not be filled, is the next smaller size.
VM_REQUIRE_HUGE_VMAP does not fall back below the requested level.

Since the level only goes down, each level starts at an index that is
a multiple of its block size, and the area is aligned to the requested
mapping size, so every run is suitably aligned for its shift. An area
that is fully backed at the requested level is mapped in one go, as
before.

page_order is set to the smallest level that was used, so the page
array can still be walked in steps of 1 << page_order. Since it is set
after each run, VM_HAS_HUGE_VMAP gets set as soon as one run is mapped
with a shift larger than PAGE_SHIFT.

__vmalloc_node_range_noprof() no longer retries the whole allocation
with base pages when __vmalloc_area_node() fails. For a page allocation
failure the fallback has already ended at base pages. Mapping with
base pages needs more page table pages than with huge pages, so
retrying after a mapping failure is unlikely to help either, and the
page array would only shrink by the rounding up of the size, which the
next change removes. __GFP_NOFAIL is still honoured by
the order-0 level, the page array allocation and the mapping. The
retry is kept for the case where the vm area cannot be found with the
huge alignment.

Suggested-by: Barry Song <baohua@kernel.org>
Assisted-by: LLM
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
---
 mm/vmalloc.c | 50 +++++++++++++++++++++++++++++++++-----------------
 1 file changed, 33 insertions(+), 17 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 595b07a6cc3d1..5edc6bd20969b 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4112,14 +4112,12 @@ memalloc_restore_scope(unsigned int flags)
 }
 
 static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
-				 pgprot_t prot, unsigned int page_shift,
-				 int node)
+				 pgprot_t prot, unsigned int shift, int node)
 {
 	const gfp_t nested_gfp = (gfp_mask & GFP_RECLAIM_MASK) | __GFP_ZERO;
 	unsigned long size = get_vm_area_size(area);
 	unsigned long array_size;
 	unsigned long nr_small_pages = size >> PAGE_SHIFT;
-	unsigned int page_order = page_shift - PAGE_SHIFT;
 
 	array_size = nr_small_pages * sizeof(struct page *);
 
@@ -4146,12 +4144,34 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
 	 * potentially dangerous (pre-mature OOM, disruptive reclaim
 	 * and compaction etc.
 	 *
-	 * Please note, the __vmalloc_node_range_noprof() falls-back
-	 * to order-0 pages if high-order attempt is unsuccessful.
+	 * Please note, the allocation falls back to smaller orders and
+	 * finally to order-0 pages if high-order attempt is unsuccessful.
 	 */
-	area->nr_pages = vm_area_alloc_pages(
-			vmalloc_gfp_adjust(gfp_mask, page_order), node,
-			page_order, nr_small_pages, area->pages);
+	while (area->nr_pages < nr_small_pages) {
+		unsigned int order = shift - PAGE_SHIFT;
+		unsigned long left = nr_small_pages - area->nr_pages;
+		unsigned long nr;
+
+		nr = vm_area_alloc_pages(vmalloc_gfp_adjust(gfp_mask, order),
+				node, order, round_down(left, 1UL << order),
+				area->pages + area->nr_pages);
+		if (nr) {
+			area->nr_pages += nr;
+			if (vmalloc_area_map_range(area, area->nr_pages - nr,
+					area->nr_pages, shift, prot, gfp_mask))
+				goto fail;
+			set_vm_area_page_order(area, order);
+		}
+
+		/* No smaller size left, or huge pages are required. */
+		if (shift == PAGE_SHIFT || (area->flags & VM_REQUIRE_HUGE_VMAP))
+			break;
+
+		if (left - nr < 1UL << order)
+			shift = vm_shift(prot, (left - nr) << PAGE_SHIFT);
+		else	/* this level failed, step down */
+			shift = vm_shift(prot, 1UL << (shift - 1));
+	}
 
 	/*
 	 * If not enough pages were obtained to accomplish an
@@ -4165,21 +4185,17 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
 		 * - a pending fatal signal
 		 * - insufficient huge page-order pages
 		 *
-		 * Since we always retry allocations at order-0 in the huge page
-		 * case a warning for either is spurious.
+		 * Huge page-order allocations only fail here when huge pages
+		 * are required, so a warning for either is spurious.
 		 */
-		if (!fatal_signal_pending(current) && page_order == 0)
+		if (!fatal_signal_pending(current) &&
+		    !(area->flags & VM_REQUIRE_HUGE_VMAP))
 			warn_alloc(gfp_mask, NULL,
 				"vmalloc error: size %lu, failed to allocate pages",
 				nr_small_pages * PAGE_SIZE);
 		goto fail;
 	}
 
-	if (vmalloc_area_map_range(area, 0, nr_small_pages, page_shift, prot,
-				   gfp_mask))
-		goto fail;
-
-	set_vm_area_page_order(area, page_order);
 	return area->addr;
 
 fail:
@@ -4335,7 +4351,7 @@ void *__vmalloc_node_range_noprof(unsigned long size, unsigned long align,
 	/* Allocate physical pages and map them into vmalloc space. */
 	ret = __vmalloc_area_node(area, gfp_mask, prot, shift, node);
 	if (!ret)
-		goto fail;
+		return NULL;
 
 	/*
 	 * Mark the pages as accessible, now that they are mapped.
-- 
2.34.1


