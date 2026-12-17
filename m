Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8144606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OG+9re3p
Received: by kanga.kvack.org (Postfix)
	id B87466B05BC; Thu, 17 Dec 2026 07:18:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B5F0D6B05BD; Thu, 17 Dec 2026 07:18:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A74DC6B05BE; Thu, 17 Dec 2026 07:18:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 386046B05BC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:18:19 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C01D31C2716
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:18:18 +0000 (UTC)
X-FDA: 85553377476.29.EBD281E
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	by imf09.hostedemail.com (Postfix) with ESMTP id CE111140015
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:18:16 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=OG+9re3p;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of zoucaox@gmail.com designates 209.85.215.169 as permitted sender) smtp.mailfrom=zoucaox@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797509896;
	b=MOIGT7rvVbzctyEHjv3H6QCD1VZh5ND7PLFDcPXUmHp/g7ltZxHmbue17l4Z5LU3kqMzX3
	W2ZX4e2o/g32thgHXqspFt8iEMeP5MvcISjXPHbAS//8f7iBoFv+q3BmX5gEm5A1DMWGuy
	Q5z855JS2730SoA/c2hQOtLC0SxuY4k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797509896;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0bhH0sx4q16fAC5oSIn1coOn1nFiMoNaPHU0/qrbNF8=;
	b=tmGKZm4g/WQUGunpxpiyxDdeUfWWcCJ9qW2TqTCP00ImTajhAwKSFpRkWadkgrc2v6Jb4M
	91ZcDE9eJKszb7NbfWVqhzjtE+pdZPN9kEuVk5op7Ja256epMKRYhQbCwin0ROHDLbsLgs
	2jlZ7air33IeEFh5T9KJXLTkRGuvTdM=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=OG+9re3p;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of zoucaox@gmail.com designates 209.85.215.169 as permitted sender) smtp.mailfrom=zoucaox@gmail.com
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so452042a12.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509896; x=1798114696; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0bhH0sx4q16fAC5oSIn1coOn1nFiMoNaPHU0/qrbNF8=;
        b=OG+9re3p15LizYtJmU+ZA/rDhrIcJsZxXm65+0b3XU2L/+TJtTs6mS5uMx1HWOzoNO
         4eerxvXGGyG7ET7/taICkgul9G2duATT4IRAnbX7BoLM80pQbTvy7A6FN6lvXTLY559s
         KcTuJjocq/Qoz00nVjz8eeYwX3DVHg5eCZPBqNqdlZnjyMeDZrfumjTRrrPt6lZOAS6g
         usMykhG16TFUDyS4hcpms0ONHIKY2tU9IAT2Q/llPxh6knTENzEXFMptkpN3huapVPbF
         BtU5xbYhVF76my4k3H92Rc6kYTYEnljef+MCt1DFRBGhMO2ANR5zwqe0YbeM4dA55N5o
         q2Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509896; x=1798114696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0bhH0sx4q16fAC5oSIn1coOn1nFiMoNaPHU0/qrbNF8=;
        b=DYaw5PipNOAAOFL6E9XSB+1jc4OfIy5sodnoS8PY+fcN9O4XifuHrtziD5YC1trfYV
         Jfticqx5DrbJRjQ0iIDHZPCDQUY7VjRS47fcL4oReKjw+c9MJIAeDqAVxE2oIzdla0ev
         MAjz9YH5XkxjSNqCEPkr/8LFgwFCy1aM2zEX9UL6i0bKEdasCSNzysxu5l1h22yx0XOR
         aaD1Wz9LmxDmAYe7C0yUC3CeGVb3Z4AquAuI9T4ojvN0iI+HrNP6WXM1MpR9pZvHRR9R
         /7S2h8FtYXODDRBfCkQNmVpXKVGCq5S6zBF3PiOC2c5PYfgsjqTOJwLMT++nqluGD4qB
         mpKw==
X-Forwarded-Encrypted: i=1; AL+hErHy0EYyUKpIGDQKe9IDNb7MoSbz6g4g9AUNIo2wgw5EdJZX8VIIH4ElKApF5gxKBfLVkVV92zebTw==@kvack.org
X-Gm-Message-State: AB4q+uFOv6tYn5Jl9VZSfxVlgYxdYTuTFJzmazsxhUfSUHu29+b5KSRL
	kKMaVwymtWqVo46wKv2+vtTPAuK/SwfsnS37CMKklf5YlxtSFThNx+wg
X-Gm-Gg: AZFdTZfLmcmWZ7Dqh1QPPkH7jm6lAq8efHKBMqntXKRgbNnoKLkyVaHY4GK6jSP15g+
	l13XJSDQ9Q4OIWCrXRE7CtyqOR65eb1yMEKJsz2y8g0TmBtciSCqBWmOTnX688XnXpo39rhBsB9
	+WBIhN+i8YDB5xsd17wUALRLnHk3NNznw1mUAshIJkzWM/BoIKf3dEXZzQooj8rN8uaQOWBRZZW
	+2gxeGj4MjnqmsYgu4b++GR3TLwzZqPTSLdutKn3HzsalVWJSPMFNC3M+Mwg4GOSTW8jtmKqzJB
	BONBsxm7+2i39UHscqlcxLv+a/eih/KsfygJiAytrV3m42OZQ012v4CnEk1z7+g163Cx9y9xtoj
	TorAKF0KmT/xx3rtzB6o/23i56ugG2CMuK3PklxR+SRubrPozIEs56Bx80/o2t53exuG2fECPTl
	nrUU65Yntfop2LV6MruLtlD7qJZuXqYweoVZYvEeKoHtbxHp5VPOcj49JQRP/6SP4da3AuE+7hm
	vee9gP0QwiCNYXQnYGCnCEsjms7kSKI48lQviKeo4BLeI1X45Di8BqHJ3N0BxgM0IwqihQR667d
	9UThQXi02Y3P1dbTvqfMDaKgn9y7ajU0L7wRjOoF6Q==
X-Received: by 2002:a05:6300:2795:10b0:42a:1a3e:6467 with SMTP id adf61e73a8af0-42a1a3e6636mr734667637.27.1797509895629;
        Thu, 17 Dec 2026 04:18:15 -0800 (PST)
Received: from [30.26.58.38] ([119.147.10.200])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm6111913a12.1.2026.12.17.04.18.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:18:15 -0800 (PST)
From: Olice Zou <zoucaox@gmail.com>
X-Google-Original-From: Olice Zou <olicezou@tencent.com>
Date: Thu, 17 Dec 2026 20:17:05 +0800
Subject: [PATCH RFC 4/5] mm: thp: partial: support deferred split of
 partial huge
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-partial-huge-v1-4-9a3fbb223444@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
In-Reply-To: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-trace-kernel@vger.kernel.org, Olice Zou <olicezou@tencent.com>
X-Mailer: b4 0.15.2
X-Stat-Signature: fmqautc636uxbsb8uzoiqa48p6tr9jfc
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CE111140015
X-HE-Tag: 1797509896-586806
X-HE-Meta: U2FsdGVkX1/wti98uso/23h+5a4JmKBWhGnmm8Os2dvjpXvJ5KJoI+6chYl9hZ6jwJoJO+ZFQmZQP6P9Bx1ttkfUqw/RtTroLeVVKfTg4Tc70g4B1K8MynRhjSnsGvn0fjqrBtKBcrsi89tucSJCRxd5iEdB8Xg94ahRKuiQMbFQA4jzmKRJIssbR2VaJpyjOe3fOdHLRILn2r2sA4sGPAynjierrWTCXdn3Q6RexwzjNulUKr84ZmdQB5M3o9dCxSCo7jTR9sYFD9+zVO716Xb+QeGtidI14pb8jURQzPxuIBuOxEbx/feiuVp73Dc8Eijjkole9lj6AXNdWCaB+pIoonz4oFDICTwuXDMWBrGrwC37+jMHnMGXU1H4dD/B0SBncSqHxs4NYNjeBrpZYV1GidAwCcHhBZ+gLfVMHCynT7jTkp/fbpN7wbJ7bAiQaRhjPrncPreIt8XINdAbYagIr4lhamAfujzcHgfCSip0TlPbvHR50Zp1VQxupxCamDR5brLTe+NiJ7Bzt0vIHFr7Uk5tvUJJT3F04o0HSJqE8hkQ+lFDyyezGLAWzdAqu7EDiUYkiIP3mVAq39hUz3xrVriURCQXG9YORNXwATOH1y0bFTq1FTcX/obNGJHI7YFgAJr/yuUaO8G/u5sZeLB16BypqeyFp/9ezHuWirlL7hlC4jC/dDe0F7Un3ZWkOMl8u+Zcj/6aRcu2KdQ5yzNUW6YHTHy+dYyHnqtsQEJc28mqlwSSCykWGGp/w5e05vsxfV7LtRBjapHQG0pl8AEEctYZOWuLPxrcHEEum9ClPq8O13KQJDnL1/RzkBowRvbsfU8Nj0GlAcYMqYd9XZlxRPEEwPd8MNfqX8haT4jtqStsf6+f3emE0KF7JHoz+j8lC85Mj02uHx6CizgaEjw0l1Z2TOPzWZm6+fyBHuKoHeLTDral3LjuLIVB4CovEy/OeskT7dKIbQ1/Pav
 7/rSvfAI
 X+czuwj9DYh/rIkXa5Xx9Fq+iX2+9NBpEZbcCVr6tUtx1v5PDYAaP+ItfWXlP9dMs3+7a7T0PxJmspxnFxVPvfyYBr2pOXwZx5qUm2vONwO+EpzcCl/2e3qp++yP1GNYNN6KXidHqt4RRqqgrSOF0Wrper1jdSK8RbF8oyyU940o3AL9eVANuLSEBUOvJ/+Y6TfTUI4Bx34pxfNrvdutG4rTsFqTVhoJIAkTTy8XXHerI8Hc+iqf/Jpyr85RRSFz+VW0wU4IMlW2Sv/3tXQTgomGwI6+PGPzrm9vApidgy4qtpzdzf7hjjYCTLGkXT+SvC+f3YhRl6ozoyfyyF+tpjOndlXFHopfmmsHWmVKETGLCrzYA82fGa4RnwI9TjF2WBRK8hvvedTUkg7tKo5UHVa/+O8gJZlrGw6VzLNyHJ/0+lrrI+M0rr2DJQldO6CDYK6fsfWFskgf3wEnMKa4+mNpEkuNVeOhnM/A3NJ3fVhkjIaZqrcfUQ03mLQ5OLBJscecReXhjNSh53PJiFoWuM+JihiJ9UbKT6+GPJdX0BfSh25wfOkx+p0kPdS1DxjsNyd7U0d/z20BFiQC+aSyb7xJ1rW3lrKemtf0cbKKxP35+g/c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add TTU_SPLIT_PARTIAL_PMD in the anon walk. It splits the partial huge
page and clears the anon map in rmap_walk_anon().

Signed-off-by: Olice Zou <olicezou@tencent.com>
---
 include/linux/huge_mm.h |  1 +
 include/linux/rmap.h    |  3 +++
 mm/huge_memory.c        | 52 +++++++++++++++++++++++++++++++++++++++++++++++--
 mm/rmap.c               |  9 +++++++++
 4 files changed, 63 insertions(+), 2 deletions(-)

diff --git a/include/linux/huge_mm.h b/include/linux/huge_mm.h
index 917d4a2279e1..9d17dcbf8a93 100644
--- a/include/linux/huge_mm.h
+++ b/include/linux/huge_mm.h
@@ -349,6 +349,7 @@ unsigned long thp_vma_allowable_orders(struct vm_area_struct *vma,
 }
 
 #ifdef CONFIG_PARTIAL_THP
+extern void partial_thp_remap_clear(struct folio *folio, struct vm_area_struct *vma, unsigned long address);
 extern int zap_partial_thp_pmd(struct mm_struct *mm, struct vm_area_struct *vma,
 			pmd_t *pmd, unsigned long addr);
 extern vm_fault_t create_partial_huge_pmd(struct vm_fault *vmf);
diff --git a/include/linux/rmap.h b/include/linux/rmap.h
index c4a307ee0b9d..1c9b0f0994a7 100644
--- a/include/linux/rmap.h
+++ b/include/linux/rmap.h
@@ -102,6 +102,9 @@ enum ttu_flags {
 					 * do a final flush if necessary */
 	TTU_RMAP_LOCKED		= 0x80,	/* do not grab rmap lock:
 					 * caller holds it */
+#ifdef CONFIG_PARTIAL_THP
+	TTU_SPLIT_PARTIAL_PMD	= 0x100,	/* split partial PMD if any */
+#endif
 };
 
 #ifdef CONFIG_MMU
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index cd8faf9dd5ee..2fffa1b471bb 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3680,6 +3680,11 @@ static int unmap_folio(struct folio *folio)
 	if (folio_test_pmd_mappable(folio))
 		ttu_flags |= TTU_SPLIT_HUGE_PMD;
 
+#ifdef CONFIG_PARTIAL_THP
+	if (folio_test_partial_thp(folio))
+		ttu_flags |= TTU_SPLIT_PARTIAL_PMD;
+#endif
+
 	/*
 	 * Anon pages need migration entries to preserve them, but file
 	 * pages can simply be left unmapped, then faulted back on demand.
@@ -5449,6 +5454,46 @@ void partial_thp_faulted_sub(long val, struct folio *folio)
 	return atomic_long_sub(val, partial_thp_faulted_ptr(folio));
 }
 
+/**
+ * partial_thp_remap_clear
+ *
+ * need pte_lock to clear pte0.
+ */
+void partial_thp_remap_clear(struct folio *folio, struct vm_area_struct *vma, unsigned long address)
+{
+	struct mm_struct *mm = vma->vm_mm;
+	pte_t *pte0;
+	unsigned long pmd_start = address & HPAGE_PMD_MASK;
+	spinlock_t *pte0_ptl;
+
+	pmd_t *pmd = mm_find_pmd(vma->vm_mm, address);
+
+	if (!pmd)
+		return;
+
+	clear_partial_huge_pmd_lock(mm, vma, pmd, address, false);
+
+	pte0 = pte_offset_map_lock(mm, pmd, pmd_start, &pte0_ptl);
+	if (pte0) {
+		pte_t pte0_val = ptep_get(pte0);
+
+		if (!pte_none(pte0_val) && !pte_present(pte0_val)) {
+			//swp_entry_t entry = pte_to_swp_entry(pte0_val);
+			softleaf_t entry = softleaf_from_pte(pte0_val);
+
+			if (softleaf_is_thp_partial(entry)) {
+				struct page *page0 =
+					pfn_to_page(swp_offset(entry));
+				folio_remove_rmap_pte(folio, page0, vma);
+				pte_clear(mm, pmd_start, pte0);
+				folio_put(folio);
+			}
+		}
+		pte_unmap_unlock(pte0, pte0_ptl);
+	}
+
+}
+
 /**
  * split_partial_thp_pmd - Split a partial THP folio in-place into order-0 pages.
  *
@@ -6013,10 +6058,9 @@ vm_fault_t create_partial_huge_pmd(struct vm_fault *vmf)
 	page = folio_page(folio, 0);
 
 	folio_add_new_anon_rmap_pte_partial(folio, page, vma,
-						pmd_start, pmd_start);
+					pmd_start, pmd_start);
 	folio_add_lru_vma(folio, vma);
 
-
 	swp_entry = make_thp_partial_private_entry(page_to_pfn(page));
 	entry0 = swp_entry_to_pte(swp_entry);
 
@@ -6038,6 +6082,10 @@ vm_fault_t create_partial_huge_pmd(struct vm_fault *vmf)
 
 	spin_unlock(vmf->ptl);
 
+	/* Enqueue for deferred_split_shrinker so memory pressure can split
+	 * the partial THP back to order-0 pages for individual reclaim */
+	deferred_split_folio(folio, true);
+
 	return 0;
 
 out_free1:
diff --git a/mm/rmap.c b/mm/rmap.c
index bd449404a56a..a61720a7ace6 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -2485,6 +2485,11 @@ static bool try_to_migrate_one(struct folio *folio, struct vm_area_struct *vma,
 	if (flags & TTU_SYNC)
 		pvmw.flags = PVMW_SYNC;
 
+#ifdef CONFIG_PARTIAL_THP
+	if (flags & TTU_SPLIT_PARTIAL_PMD)
+		partial_thp_remap_clear(folio, vma, address);
+#endif
+
 	/*
 	 * For THP, we have to assume the worse case ie pmd for invalidation.
 	 * For hugetlb, it could be much worse if we need to do pud
@@ -2809,7 +2814,11 @@ void try_to_migrate(struct folio *folio, enum ttu_flags flags)
 	 * TTU_SPLIT_HUGE_PMD, TTU_SYNC, and TTU_BATCH_FLUSH flags.
 	 */
 	if (WARN_ON_ONCE(flags & ~(TTU_RMAP_LOCKED | TTU_SPLIT_HUGE_PMD |
+#ifdef CONFIG_PARTIAL_THP
+					TTU_SYNC | TTU_BATCH_FLUSH | TTU_SPLIT_PARTIAL_PMD)))
+#else
 					TTU_SYNC | TTU_BATCH_FLUSH)))
+#endif
 		return;
 
 	if (folio_is_zone_device(folio) &&

-- 
2.34.1


