Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 158D8606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXFZ1vL3
Received: by kanga.kvack.org (Postfix)
	id 3C3BD6B05E8; Wed,  2 Dec 2026 04:13:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 36CD56B062C; Wed,  2 Dec 2026 04:13:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 282656B0628; Wed,  2 Dec 2026 04:13:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 807DB6B0637
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:13:11 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 09AA7140223
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:13:11 +0000 (UTC)
X-FDA: 85498478982.18.2AF7CAC
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	by imf14.hostedemail.com (Postfix) with ESMTP id 2E47510000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:13:09 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wXFZ1vL3;
	spf=pass (imf14.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.216.47 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796202789;
	b=B47yVL/qlpyFdyV+NH/FawU4K8Jg7XUvFWD8DbVY9oXIx0bMXI+bz7FSB9/92MMjLUYFM8
	db9V2oMo3GlGlbfO5S3546eZS0MjT2D53USVBIKnBdSKfQ5fBzYs45SlP+0ZE3xGjBN0z8
	83qlYGFIWfiMMPi8i5g3KKyH3HIU9LU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796202789;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s1j68ZDl9icq4D4Zj7VsWlR4J4avZgt3U9RzjuyIwWo=;
	b=358WPWWGh6uKN8LXuLISf6b9b2PxLbAcEdETtnwh/gVsMr0+UgQ4K6ZYjF0jXmxLQBURzz
	d0k2p8ruplv1/9GBkrXPnab1EnA40/KgdDmmNs0HLKKbid7PSlaJEtNneJNBYR3vDJoU1b
	O3YWTvRnCwuqDN9oI6StdvBKN2qnaag=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wXFZ1vL3;
	spf=pass (imf14.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.216.47 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso5225554a91.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202788; x=1796807588; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s1j68ZDl9icq4D4Zj7VsWlR4J4avZgt3U9RzjuyIwWo=;
        b=wXFZ1vL3yewyqShsFjKNIQbIDAwFizSpFQKxLGlfZaO+o5jra8osu2YIztTbgyXL3o
         m7lRU9+FguffUZNyw75sbDajappwrtrXdFPJmJpHT7te1z3WPAdgrrX31cXU8UVm+H5x
         KBtnXAZKmts66ycIZ5mBmUfK6ij3iv0n0Hoh+pXmHM/kSJTq2qsBU8Nn8HmBdq4CKfvt
         WTMIb3l755sFqaaneUumnOgeDFGvADq8DtlQsq41dCZMhYB8FKh3ThO0Vju3hdrmUOrg
         8QxUzW6WVigA67rBcHMp61utDPGoVx04ZMOwubTamCZWNdOeRcAO447ldGonu2sHAg74
         T7pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202788; x=1796807588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s1j68ZDl9icq4D4Zj7VsWlR4J4avZgt3U9RzjuyIwWo=;
        b=cYsCEOS4twKObNJF3VAuiUvCaBUyz4JRJ4EPyWHBXJZ/MyuiakGWdUVi4Hg9zRCYWb
         JvlZCgfmh0+MM5s2PiOvAOdGnag0kXiDm8dYU7fYjUGpNUuqXLAwZDJj4etHsaHNyuo9
         Tzqh8jBGb+47MmR20dtIU1vaXVZJPkTNzuPcl77ZZLGlmXOlbDUnXjZCJmUvrBkiRIv1
         Kq3pqVTYSS0ytqdWKNaenleiJMPFQbXZVrccEhcyRbGeuY4TK8jBWMhv6C1zD4KF+AcE
         XzPGvgXJsOYSbQTKO74PnpcS8rt+mWt54dfG0kAK6ReUaAKxHkt1JHxibZGsBr/F8HKM
         O4Zw==
X-Forwarded-Encrypted: i=1; AL+hErGiuprfCfasXI6rV4SC8ATQ8185lsh1u3tFz80ExSUWSEJsMWUxU2q31LdayxtYNAbby+6Y1mGhrA==@kvack.org
X-Gm-Message-State: APuU4Z8Y42rSNFDoo91/RLBqZfh4W2L3iWNvTLeLb7IqdEH57cq3FyPX
	z6+61TcdBK+FtKOTVfUX+LRG4hprm0bEM0ev7GEu+5NyUk5v/KhH+FFN
X-Gm-Gg: AZFdTZcsFCX6D6TpeoQ/13hDaxK+1iALMf/rSB2P/LXL0n9K4GMhpef8g4ytS36LlJ5
	WbCVjyYp+X3jlQTLUTDmqwD5cRzac6MZ+Q5I0ZXDKo+o3DiZRQA1SsVhoKpydsw1CkV1gSd98Uz
	yAR2LXBhEVBYYRnrnCkKKpAXlvzxGdhmvzSF8OiyseIWZk5AAlOk7nSP1YSOYjWMBjqAWr9FWBo
	nKvklr5INilvUQT3Q/bQ/XHUuKso7QUpKtlzB3voJySrGw9mcpwEC1ekpF7aS4N5Ultwl3ZDrE1
	GTmKh6snyHVRemwdSkyhKUAHkhymZngFl3aR/dP3ZxO287Ur5v0rZ3noGWZGs7bSrMME3rrvAtF
	7ecLstGx/jKLlv0wYXUM2qlxXxSwNnGDlpulORmVtkj80UIpt6KAlb52Jh277qy+AW30dm10vJa
	7PGdcs6716wjaOAw61iWDO4ZDFbpNBYz9UL71SAHuC5NqY3199DSGAc8POyIF86BsWRxy2ZxQjS
	WSD+d9MYVbfNt9VjB0e5fZv2CV2ceeBEM7S00Vdbk4hRH/09JjZMTtbJXlEBnVZKkOViXYJgT0R
	e3ksG1+1Nu8zTFhjHoJ6PKilLVBQD7eEJWxLqcJ/O+DknzANBjtvxiWas1Lc2/lhrmw+6oT8HZ/
	F0ig=
X-Received: by 2002:a17:90b:2f8f:b0:3b0:ad59:7199 with SMTP id 98e67ed59e1d1-3b41c942629mr36193228a91.32.1796202787786;
        Wed, 02 Dec 2026 01:13:07 -0800 (PST)
Received: from mi-OptiPlex-7060.mioffice.cn ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65347467a91.16.2026.12.02.01.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:13:07 -0800 (PST)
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
Subject: [RFC PATCH 2/4] mm/vmalloc: add VM_HAS_HUGE_VMAP
Date: Wed,  2 Dec 2026 17:12:10 +0800
Message-Id: <20261202091212.363755-3-jiangwenxiaomi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 2E47510000F
X-Stat-Signature: hrm8mk3ze9aw157nkpcfa6tmss53bhnx
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796202789-255663
X-HE-Meta: U2FsdGVkX1+2omd9yGCpsMaYXls4tmOZ+Xk4TGWcM8B6DHd5n+o/6vRPQjTWevw0R2IO8XO7/3bkxL6+i+UDB7EXHlTWLygLQDvIoYIyx0gsQx8e0dkqrkBCqYJS7G629Kc3FwnCHiGFUMzYwdtI8Y9cY4vMN0u7FzVQvXdClA2xWV+I383rj57jzmKgV30k2fnNhJFpL7ZaVyc+l7RuVNAsmWPVta4lkvuZ5DHAVv0WtnD8aOFkeIc5VqRKWcjfPHQ7vpqQbRyyKU/3Qa8+TxWRWWX3UqZVgwUpqW8YFhsl4AcQ9Yp89I1l/ursb9wZlTkiqWa81ruaCKWEZFWos3Xv3oiLJm1LZETzWwKlVU32zVEg/3uICcCfmfbAKBjY+dqFTmfKKQR0fx1Zo03s8Ek9MEKoc6X7qaFh0MueRTKLzforqM0ZLJ5Co1ka5wESglABvUWNq79V4OWrSoL0IneSZYkkbcFxFE5tcTLoASyaMOgL4sTINMfcJTqRNOqnOzlzoWF6luz6N/e8REeXkNdMYdYPPpMcVkSPxPHLeeiX+oSwFKmXiCHq6wUtPaLVhWkY4fn6vKPeSfmncNpVXVhIkLR8A+woDZImCh6pJ8CxVYcsgSjzHPxq2uMHRqeLCLZ5sxE0LI4wf3uETz8caU0wpMsZNo4++aPzg7mYh8mYG4PDtfVjTw36PsRD7PKBZQjjnn4/T6IMe2OpGPjWWYHxrarbR/qtyCtLqjSGkC6EqqpzBJi+vjoLJl8O5PIjOnRrc3X90aTsSo2Qx6UqHHPEa8jbuNuiUmX2zYVVykO4LxEo2Nhl3Vb3x4p0eLqCdVzA3kD7AOfV8wRXFYMjOR0XUyYwyVYL3jBwAiPCvZOtSVq3gATwpJv2YDr2ZlG+bCox8IQTdTRkm9VbmCaKeGuuUwdAtBX0YiHNCcN0jip+NJSqU7EQpDA7MyVKkw+uLTNsCYNYAnR7egEGYg1
 ut85HBmr
 JWFgYqu8x05wM9aMokO1R2HwUz6RZRwvmItckD/gN4KVbp9gEOGcpBW3e6b6eheQiwrkR4AvNj5LR8y22ALvNlCo0ZY+CPZkgZauOinIy7qYNtL+tm+OxIBqbd8Anz8votBdDuU9l9p7ycKwnWrgWGaAYPK+zJTa0w/4R3JNV3nJcAMipnXTFFJUzsaQChB/3HwH0EoozbtH4VyFmfTDeNgBo0J/8+9zVZOZkj3jJO/diBtgK7kSkWHq5hPmpQoGPipkAQGhSMfwpRcfMpLt3cafMrhezKhfEtjSB2IPjIEEwOlPOvsWaUjI4qeh8TSXyt5KTx2ig3VQX79WElU2QJi8tVI/NbcOAuQfXUi4fM3lnSrd0bg03BnZnDOq6Ojowyc8poZ6p6XVAyBU7xJ5lcwsDVB+4CHGl2YmgbXvHxFyT1c85oW9BmleCcn1dxbc7PDJrX7HEVqGHSpIAw+4mXKORNQgmKUoACPAf+rF2dEJXYVTTWHafEs+QiXOsWcF5zYtEdcimsLiH63pD5Q27D9TjcvLWptHMG7fXqcgeSE3NbbDVErNvMu0KxMVQkQ0HwSRA+SSYGs64rEHv7PWziG+SdYfmcx+2Q4FkbUIE2NiVP46I/WT4KO3QLZl33zxKwqLLaiv9joKWSURMB6x6nPMvqeLXbe4IyeOYhw9LPWEciwN6PxoIrFt3vovlx/puWovAi1bIact5Pio3/FXN3S9Xp+/f8cPj4vptLrX+4Pw512rCxfbe/BLOCEAWT3dMX4f4C+qRxRU8WqgplKXOhVDrRg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wen Jiang <jiangwen6@xiaomi.com>

vrealloc() frees the tail pages of a shrinking area unless its
page_order is non-zero, as partial freeing would require splitting a
huge mapping, and is_vm_area_hugepages() reports huge mappings from
page_order as well. Both rely on a huge vmalloc area being mapped
either entirely with blocks of 1 << page_order pages or entirely with
base pages.

A follow-up change lets a huge vmalloc area fall back to smaller block
sizes for part of the area. page_order then has to be the smallest
order used, so that the page array can still be walked in steps of
1 << page_order. It can be 0 for an area that still contains PMD or
contiguous PTE mappings.

Add an internal VM_HAS_HUGE_VMAP flag, set when at least part of an
area is mapped with entries larger than PAGE_SIZE, and use it in
vrealloc() and is_vm_area_hugepages() instead of page_order. Together
with page_order it describes the layout:

  !VM_HAS_HUGE_VMAP                  base pages only
  VM_HAS_HUGE_VMAP, page_order == 0  huge mappings plus base pages
  VM_HAS_HUGE_VMAP, page_order > 0   huge mappings only

For vrealloc() and the powerpc set_memory_*() guard, any huge mapping
is reason enough to back off. alloc_large_system_hash() only uses the
result for its boot message.

set_vm_area_page_order() sets the flag for a non-zero order, so for
now the flag is set exactly when page_order is non-zero and there is no
functional change.

Like page_order, the flag is only set by the vmalloc allocation path.
Huge mappings created by vmap() or ioremap() are tracked by neither.

Let kho_preserve_vmalloc() accept the new flag, as it rejects any flag
it does not know about.

Suggested-by: Barry Song <baohua@kernel.org>
Assisted-by: LLM
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
---
 include/linux/vmalloc.h            | 7 ++++---
 kernel/liveupdate/kexec_handover.c | 3 ++-
 mm/vmalloc.c                       | 9 ++++++---
 3 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/include/linux/vmalloc.h b/include/linux/vmalloc.h
index 034a693777ca0..31be61ad88550 100644
--- a/include/linux/vmalloc.h
+++ b/include/linux/vmalloc.h
@@ -40,6 +40,7 @@ struct iov_iter;		/* in uio.h */
 #endif
 #define VM_SPARSE		0x00001000	/* sparse vm_area. not all pages are present. */
 #define VM_REQUIRE_HUGE_VMAP	0x00002000	/* huge page mapping or nothing */
+#define VM_HAS_HUGE_VMAP	0x00004000	/* part of the area has huge mappings */
 
 /* bits [20..32] reserved for arch specific ioremap internals */
 
@@ -265,13 +266,13 @@ static inline bool is_vm_area_hugepages(const void *addr)
 	 * This may not 100% tell if the area is mapped with > PAGE_SIZE
 	 * page table entries, if for some reason the architecture indicates
 	 * larger sizes are available but decides not to use them, nothing
-	 * prevents that. This only indicates the size of the physical page
-	 * allocated in the vmalloc layer.
+	 * prevents that. This only indicates that the vmalloc layer mapped
+	 * at least part of the area with such entries.
 	 */
 #ifdef CONFIG_HAVE_ARCH_HUGE_VMALLOC
 	struct vm_struct *area = find_vm_area(addr);
 
-	return area && area->page_order > 0;
+	return area && (area->flags & VM_HAS_HUGE_VMAP);
 #else
 	return false;
 #endif
diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 42c6609a1766a..c2d5823b498a3 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -1288,7 +1288,8 @@ void kho_unpreserve_pages(struct page *page, unsigned long nr_pages)
 EXPORT_SYMBOL_GPL(kho_unpreserve_pages);
 
 /* vmalloc flags KHO supports */
-#define KHO_VMALLOC_SUPPORTED_FLAGS	(VM_ALLOC | VM_ALLOW_HUGE_VMAP)
+#define KHO_VMALLOC_SUPPORTED_FLAGS	(VM_ALLOC | VM_ALLOW_HUGE_VMAP | \
+					 VM_HAS_HUGE_VMAP)
 
 /* KHO internal flags for vmalloc preservations */
 #define KHO_VMALLOC_ALLOC	0x0001
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index eb28dbd29c2e1..595b07a6cc3d1 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -3222,6 +3222,8 @@ static inline void set_vm_area_page_order(struct vm_struct *vm, unsigned int ord
 {
 #ifdef CONFIG_HAVE_ARCH_HUGE_VMALLOC
 	vm->page_order = order;
+	if (order)
+		vm->flags |= VM_HAS_HUGE_VMAP;
 #else
 	BUG_ON(order != 0);
 #endif
@@ -4613,7 +4615,7 @@ void *vrealloc_node_align_noprof(const void *p, size_t size, unsigned long align
 		/*
 		 * Free tail pages when shrink crosses a page boundary.
 		 *
-		 * Skip huge page allocations (page_order > 0) as partial
+		 * Skip areas with huge mappings (VM_HAS_HUGE_VMAP) as partial
 		 * freeing would require splitting.
 		 *
 		 * Skip VM_FLUSH_RESET_PERMS, as direct-map permissions must
@@ -4629,8 +4631,9 @@ void *vrealloc_node_align_noprof(const void *p, size_t size, unsigned long align
 		 * GFP_KERNEL, which could trigger a recursive deadlock
 		 * if we are under filesystem or I/O reclaim.
 		 */
-		if (new_nr_pages < vm->nr_pages && !vm_area_page_order(vm) &&
-		    !(vm->flags & (VM_FLUSH_RESET_PERMS | VM_USERMAP)) &&
+		if (new_nr_pages < vm->nr_pages &&
+		    !(vm->flags & (VM_HAS_HUGE_VMAP | VM_FLUSH_RESET_PERMS |
+				   VM_USERMAP)) &&
 		    gfp_has_io_fs(flags)) {
 			unsigned long addr = (unsigned long)kasan_reset_tag(p);
 			unsigned long old_nr_pages = vm->nr_pages;
-- 
2.34.1


