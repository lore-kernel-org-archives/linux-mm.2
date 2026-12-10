Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEF39606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=pRAyn3EC
Received: by kanga.kvack.org (Postfix)
	id 3B1086B0674; Wed,  9 Dec 2026 22:14:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3613D6B0676; Wed,  9 Dec 2026 22:14:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1DAD56B0675; Wed,  9 Dec 2026 22:14:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BE93C6B0673
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:14:24 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3C2F3405F5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:24 +0000 (UTC)
X-FDA: 85526605248.23.BBA2FFD
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	by imf13.hostedemail.com (Postfix) with ESMTP id 7793C2000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:22 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=pRAyn3EC;
	spf=pass (imf13.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.172 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872462;
	b=zh5ZdK84fDedHBI2pu7b9EoFqU5g1uh9QOyD9NMkORUjchYvsD70Lt7588T/qR65wCkcLe
	bbr7+iKooz+19+w1neSZM+MBRPNqwFtwqjfrvt9iUsX3ZmFpyTAWRFcwJJ595bOm+ZWvsi
	xxIB6e9oOjFdo4ter27A5hZuYDMIV8I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872462;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EdJb19rj9AU7Y5AJC0JHtHYBuu+ujETPSo/+Np++qaI=;
	b=KzWQzdRbgTjnDH/Nx/kkQ8l4TpGcTi5zlFkKMeB4nknQtfTwSeQgTxg0ChulWmGmBkinay
	hn+wXDOUZUSov2OGq1XrceC/UfGRzCxhnC4Fv+U9I0hck+Gci3ImdKPJiSSppQIsTj8gGd
	CB5rLvtygzGhUsRF4aPU4Q2GSygsOwY=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=pRAyn3EC;
	spf=pass (imf13.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.172 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-53634b8328eso1948631cf.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872461; x=1797477261; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EdJb19rj9AU7Y5AJC0JHtHYBuu+ujETPSo/+Np++qaI=;
        b=pRAyn3EC4srzdzsJiJku/uc2e0u4RBaagw/7oeJaMtH3X9ien0FXzU6FJEW7r4vT2P
         zNY/43C8ExEzvIX2PmsWxh8LgGQBFDE77u5dD72njBvdyp+hu7H4pQjnODpjasKQqjuK
         h87yJxVCIBoKDpc6PBRBTWFS3xjX28YzrnvLc6hZrjOP3BWms/GlQdnH6/oWtVOmW5C7
         ZuP3pONc8nSOrsQil+aHrxuUY0DXG9X5dDWicDlDvANQXLXBQi7s4+FDqEauaZD4Vt5k
         2pUt9TCwRedmZLAkN0/b6PdWXLAbc0a7Ky3YP7UzTR//DdMF17IQuX381aGs/yY3yp9J
         Z0LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872461; x=1797477261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EdJb19rj9AU7Y5AJC0JHtHYBuu+ujETPSo/+Np++qaI=;
        b=EoXMGq5c/P4LIzWe2e2Cf2LVdTt1Jo1erS1cTX2k2f5ibAxaCS1MJsQQHGj9rrdU3z
         T3cNPjgoVZ8JWNoUUwd45x7LvgdFSfJVE7Zj4vn4kX+gNWbB3K6PmrI1UZCkW8ue1GfN
         TFx+sw+fvhcJTZtKjs8Jvs34w97KcH4+5jr7aZlksqu5RvisiaeEtF76jNXLGgV4UB3P
         tGLBCP5p45rIafvpj+D1p7mF8owCrKcYHGR70BAfUdm/uKNFUFzJ6YjN1PgHcdugHW11
         oTPG723AEbQ2d93X4+/6jZRZMeeHTyW5exfj8BKcaSf+uturzLka2rIPopnJVtF2ccxw
         2XZQ==
X-Gm-Message-State: APuU4Z9bPy0Ht7TYgX2HRHww49SuFOfCAbZOaY2Sl9BXW04zUTmr1npN
	p4gxfPcUwXgfJuyd0IBt4asIK3Pz0ZnoGvwFiCzjz1zPPwTy29gCr1MOp6bfgq6beT1Ha3XgWoa
	V7ydA
X-Gm-Gg: AZFdTZepqibHiTk2I6pN5at1IkO4o/qqBfqs2AR1+M1n4H0MyWeypp/XoJ9BxbHNhi+
	n7MjNCI+ahhO/FQFlxrgbhfqy7McYon1frbW2d8blqmWdNq+U1+BfcYpb7cxv/9ygICQTs9Sn2e
	UwNpLGl7++H6/cIQ398XFKW8bnRiDOaCb/2dwiS2myJhpRjBmE1Nkcn41t2v/zSofE1c21WWTF+
	yNWOPw/Ct+iUBwDjjjK0B1LhmEJyvjAWCJBv+2DmN6S6V3fr0cOsZ2zrEX8LGO6GUpx9HS2x6ok
	PsNHynM6l6d8eJXC6udFG3d/Zlpkvlb62pd/hQSvW9WKnkacATcr5gcEJdEm8Qfkol1xZPth9MW
	n8/Q28MOUEXrxPLRxlAptazaviZ1ohKgGqtaVzQBYocsxB6VKPLPiqLxlmwQdO8nF0V5vXfT4T9
	wNnBT4JtLipwBobFXtbN8ol480lW6bx45bhO+zj7YLM4c2AGcOTfPsP9G78u4jJGqAC8yQX2J8C
	4CvdS0nT+x2EjCVnJSXX44L2zTscZS7FrCn5HT8q2kEjcKR+69hlSy2hOLrYIr10YkDzDYhq1H1
	Cu4s4EldTmn2xXgYTHmG2ggXqHOvjxSTpsUifgnuKPMypp7tWraIvy/msqBMb7s+Vcbf2IsjvLi
	kptOEBFddxPgKGjZAQXAq1PDWzunK
X-Received: by 2002:a05:622a:6114:b0:536:64fd:7b5c with SMTP id d75a77b69052e-55e7da75151mr75572921cf.58.1796872461529;
        Wed, 09 Dec 2026 19:14:21 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:21 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	ljs@kernel.org,
	liam@infradead.org,
	surenb@google.com,
	vbabka@kernel.org,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	david@kernel.org,
	jannh@google.com,
	akpm@linux-foundation.org
Subject: [PATCH v3 10/10] mm/madvise: share cold and pageout walk setup
Date: Wed,  9 Dec 2026 22:14:03 -0500
Message-ID: <20261210031403.3567263-11-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210031403.3567263-1-gourry@gourry.net>
References: <20261210031403.3567263-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: zq5sh5ddsfp96q5skjc1bgz79oa1cpob
X-Rspam-User:
X-Rspamd-Queue-Id: 7793C2000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796872462-856770
X-HE-Meta: U2FsdGVkX19dTFC+7y5Owu2EwwBpt+w7LR4fstweJVW1PCgwN3IIF7UnAEDi9RChB1DoATVXZ4yrBJZg3qaHAok00VJNEyqC55VNRo0iQjepKNmgDIMBp3BB6KjO6ByBzpH6mPRUWfPGhbZGk/M3AXn6uGLD+/sgzo9CB94+YyCC2RZTq55wyjdz6qgheYTMJlnlvn6NK76xVxkjR19mLvsKGsrrJd3bfqiDCx/LOBiy1/xe/5zHG+n8mcd1mTl052/zkth7mkJm3RC3zRgnKAU7bxwSnXl0LDZ6ldbPbjb80msUPVsLL4N7EzR69hZuYUxyPSSDod06hu5sUtMCWKK0qExVa8nKHoMRbRY8kaubbT+9fZEByDo0vimIk3Q9ZYwUft2CZyjhmrAvKEcSxrPkqlYemSGJrMRGNBl+MXfeNRI+N7Zpzml/H0Tp5IajUcmaYFUCyG50IGpkFlv3Hir5RSEYqR3n1tZ3jbglHtplMNihXSD8LAjBIWP5xWEUAInObT8YH171+k3OEHg8JefYHkxxzoBC6rvd3rjH8pXL+GKC7grMMaGlJj/XB/zfdBiYLc6BoKalUT2QcTGNxzGMb4hom3tGCctvhgHrV1Y954eyeF7VY/Zaam4RIiSswQtzduFXS4Zl7SuJblsJxSJ1fNyS6fSjq3I7wujn2qrUc0/9nJKucvi6d1aJGnnI8sOhZSyiNUH4TvRz8Hz6VCjUYnnEDqq+S++4ObSqEMTb1YuZ74Zq/1nDxZqokR+ABU9c7j7xqEpfHrPR74SRZGjkBnmktENsPYwSzVBTGaFpZMWI35OhDfMddhsxkTBescr64sgvQiEqgv/yzY7DUHOEeoef4y4+gJA67uWFE5E4c8rZ49SOIO8fA0Z79bt1Svpw+yeCQPEI1pCrkDxsN6n7P64A1qybbAXR61kJF+FXWojiZLoR612EnsrZ6JuedJf/JO70c4cyQ30am8R
 J1dIv/9q
 PdQAN5bQPYC2ydZTUKsvehFrb8JAe8O9GBbm7wi+rsWLJmjIeFLuX9Q0+7sQewLtS0KX7myoEAqgDTX3A5Ia6Zy6Z+OaR7PhhWdlIbZA0wkWMV8XizedrF66OleiHcRNNsipH5IcX+4zNR3ac94+rEKNLdSmF3q1rcD5AhIRU72vXqBLVThIo0/rpcQxtbNNxOvw1DPjRSEFcy90mx9IUNVUJeAvEdCV3yuAllYX5eUpyAk6zlaM5E5+fobhwEe2dwTkCYf1Lec6RvKhs8Tl2v/ISQg8cATFn8uDsFL9CeDSWP4ZLpAQf9xp/8US/0FlDZU9Pz6OUJzTD+gDVB4qilEgQxzrN0dmv/3iVkA5Cb8hMc8e0hJ/Sqmb9qIR7AeFxgNZClVMchv+QMciBWWmOgWtheTbqYaSAXmSMfqtz2U2YmXpmvyGLrZ50rsaxF/GGYHKB3Cit7MtJD2Z8Rdm70njzp6hArmmQvC9AmvgGOIloDaw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

madvise_cold() and madvise_pageout() each open-code the same mmu_gather
and page-walk sequence, differing only in the pageout flag they pass to
the walk.

Move that sequence into madvise_lru_vma_range(), which takes the flag.

The walk now gathers into madv_behavior->tlb instead of an mmu_gather
on each caller's stack.

madvise_init_tlb() and madvise_finish_tlb() leave that mmu_gather
untouched for both behaviors, since neither batches TLB flushes
across VMAs.

No functional change intended.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 37 +++++++++----------------------------
 1 file changed, 9 insertions(+), 28 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index 27e2ab72b312..96c3397cab3b 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -689,21 +689,23 @@ static const struct mm_walk_ops cold_walk_ops = {
 	.walk_lock = PGWALK_RDLOCK,
 };
 
-static void madvise_cold_page_range(struct mmu_gather *tlb,
-		struct madvise_behavior *madv_behavior)
-
+static void madvise_lru_vma_range(struct madvise_behavior *madv_behavior,
+		bool pageout)
 {
 	struct vm_area_struct *vma = madv_behavior->vma;
 	struct madvise_behavior_range *range = &madv_behavior->range;
+	struct mmu_gather *tlb = madv_behavior->tlb;
 	struct madvise_walk_private walk_private = {
-		.pageout = false,
+		.pageout = pageout,
 		.tlb = tlb,
 	};
 
+	tlb_gather_mmu(tlb, madv_behavior->mm);
 	tlb_start_vma(tlb, vma);
 	walk_page_range_vma(vma, range->start, range->end, &cold_walk_ops,
-			&walk_private);
+			    &walk_private);
 	tlb_end_vma(tlb, vma);
+	tlb_finish_mmu(tlb);
 }
 
 static inline bool can_madv_lru_vma(struct vm_area_struct *vma)
@@ -715,37 +717,18 @@ static inline bool can_madv_lru_vma(struct vm_area_struct *vma)
 static long madvise_cold(struct madvise_behavior *madv_behavior)
 {
 	struct vm_area_struct *vma = madv_behavior->vma;
-	struct mmu_gather tlb;
 
 	if (!can_madv_lru_vma(vma))
 		return -EINVAL;
 
 	lru_add_drain();
-	tlb_gather_mmu(&tlb, madv_behavior->mm);
-	madvise_cold_page_range(&tlb, madv_behavior);
-	tlb_finish_mmu(&tlb);
+	madvise_lru_vma_range(madv_behavior, false);
 
 	return 0;
 }
 
-static void madvise_pageout_page_range(struct mmu_gather *tlb,
-		struct vm_area_struct *vma,
-		struct madvise_behavior_range *range)
-{
-	struct madvise_walk_private walk_private = {
-		.pageout = true,
-		.tlb = tlb,
-	};
-
-	tlb_start_vma(tlb, vma);
-	walk_page_range_vma(vma, range->start, range->end, &cold_walk_ops,
-			    &walk_private);
-	tlb_end_vma(tlb, vma);
-}
-
 static long madvise_pageout(struct madvise_behavior *madv_behavior)
 {
-	struct mmu_gather tlb;
 	struct vm_area_struct *vma = madv_behavior->vma;
 
 	if (!can_madv_lru_vma(vma))
@@ -762,9 +745,7 @@ static long madvise_pageout(struct madvise_behavior *madv_behavior)
 		return 0;
 
 	lru_add_drain();
-	tlb_gather_mmu(&tlb, madv_behavior->mm);
-	madvise_pageout_page_range(&tlb, vma, &madv_behavior->range);
-	tlb_finish_mmu(&tlb);
+	madvise_lru_vma_range(madv_behavior, true);
 
 	return 0;
 }
-- 
2.56.1


