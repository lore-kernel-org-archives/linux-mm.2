Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2475606A33C
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=sDN49e2E
Received: by kanga.kvack.org (Postfix)
	id 3897C6B0672; Wed,  9 Dec 2026 22:14:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 312CE6B0673; Wed,  9 Dec 2026 22:14:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 201E46B0674; Wed,  9 Dec 2026 22:14:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BD1906B0672
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:14:23 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2E5CB1C3A9C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:23 +0000 (UTC)
X-FDA: 85526605206.20.1C882C0
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	by imf05.hostedemail.com (Postfix) with ESMTP id 45D56100007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:21 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=sDN49e2E;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.169 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872461;
	b=fVuspNUrQOsrc9+thz1U2we7asrc3SSizjv/g+yOSjJT3jMSjkhjNSTEcF2M9JG79tAIFE
	2FNvG9m8mKtG8Psx+QTPIs3pcuk0LF9GErsDVQm8UyyL81tpvp8NmBnQ7z+H8F9XCvarb7
	lX1zZrh1iV2DJenKOn/Us0ANJQxHrtI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872461;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/88fyNoRb98ojVf7S38duIapmEXldr0zmyiPEPxpwgc=;
	b=4yePwhwjYSxK50oTN3Y9a3PiofoxplQFex6/7RD67NbcupSKxXO+B3Cfk+witpJqza/7M+
	ckGX2WOhxP2g6wcL8gRqJgWP/StAZv7USni4Z7vE+spdMaTv2oxIkv4sc51JXoqfl6GE8w
	ZDnWt7TzzjfbLXkWJPJGTBLcsC1uhaE=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=sDN49e2E;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.169 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5364d86f7f0so17472941cf.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872460; x=1797477260; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/88fyNoRb98ojVf7S38duIapmEXldr0zmyiPEPxpwgc=;
        b=sDN49e2ECa6YWX2fmDyKtix/LYXFb9r+h2/iLwCuKE2sMRgPEJyJl5W7FdFQV/2hl0
         YJ266TvsndaXJDNKQuEAKxaSIXGfbOm8eemCzQNB+ZrThU4eVycG16UY0x0b/33BV22i
         nATnjU2zx8AwkEBQiPUVKq8E8y0oo9ztbOqtkK9SPruU2Qx1395svwbY/qCm+HgttFl/
         wbSyQ2da8fsXUtYOC0bA0KSO3sHET4Bx1D5+8u/97BPC1Sh3rlx99MObnlZUKM17l3vw
         f2xPxbyTSB+0yc9QoqNdhaxNlmF0VqdZ+L7BbGWPd6G9f8xXcydzxu8iaVGOKS/0kAJD
         tKag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872460; x=1797477260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/88fyNoRb98ojVf7S38duIapmEXldr0zmyiPEPxpwgc=;
        b=TO7OTP4FbEG3ZFWaxY06CgMp8emJ/iSDpF4qWtesGAJxsp+XDJG2NGTaWWSOfATWOb
         iHhVUeoPh/heDeckJzU/iVG7OlhcHqRiUCFTzyi3ghwCwJAPDzgR4anmUecvhcba8Nmy
         Z4uCn+KuRGJ+QjJidwbWePL/NLCbgoUErGO9wNBLMWkHIOo+bxo+sBg4B4btti5NtcEH
         Yz+tYg6zuJy7+F/P0/RF6p7Es11Rc4cB6hODW1D4fkq7UHzuvY7PV52LYww9tx7o/HcN
         hMDTWPStEcYWxzYzWmr4yKKBWdFRsxhRFpNbOFJTqRon4SOmH4s6I8oV9Bb6EsTq/tUG
         hPCQ==
X-Gm-Message-State: APuU4Z/E2a+Ca5yy/b8yMBlEvVgGj/yR96IEKdlQ8zI297x4VvKH3qTb
	1TiNH50Qt5JWayANRyf5Rx0cvOHGbkiEKYyJz+GdRxNBq8xDnVbFz+PL630dvVtomw/CsdX+eIO
	w7BDh
X-Gm-Gg: AZFdTZd7WKGJxAKA9DV6675twvhVdmbUMo3wwuDg4ie5pRf4V/WpSonC4fvkCClnC9r
	eqnzjw8qZsmUatbqYN5MsWbWAkpqPd46SUJ7lXvDbHt2YhY0x+nYqak5nblbyK7K6iHmaxccM4x
	qcY1Nz9kFHPhdCIVIJMf70ztwTNY8emMhr+OLObkQDD4a6uB27/+2oYb3kEg/bOCChUwJu4YOEu
	NZAa5dUeMNMPSdV0blaRQZg/N6+PKAF0ZIxekuFm+q87vTT+TOR5B5Xiz53yTspfYLsCIjwfRgM
	xMDP5BDgZXTItn6md3VTACFr4dJV5zYc/IQJJUDmIPcAPj3Tz3bWu9lDMy8pK05Zy0dnzXi2XUo
	rj4aL72hXTti2Ndj+JFI4kU7iCMLDpD1TW9AWRAcI6HNpDXhzhoKj4uWTGlgXdJQoUL1RHvCajY
	Ux1zq3rHIh2UfMpmi2bFEDHCymNVTXFlempFnONTMpINg5GlTJRBgaW5iaSb9a4jEuAsbjJHSYa
	KikPaboA1Y+8N0BITv2W5O/N4Srhey/261ny4jWlZyk4GdwdTnvn0rP4ANPsC3m3mKH/kj0gljl
	Ab//WeEMQ/hxFUPlWa+R13IiNZtbXNtAIL/fHRMc0zcK7JHtAN8Vk7zE37tCFzEuBWuALR0CnQ4
	W3arwO9B79CyUOzbWO0tsbTl8NL0n
X-Received: by 2002:a05:622a:5448:b0:537:f05d:6ae9 with SMTP id d75a77b69052e-55e7da31b6bmr72374561cf.13.1796872460319;
        Wed, 09 Dec 2026 19:14:20 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:20 -0800 (PST)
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
Subject: [PATCH v3 09/10] mm/madvise: make cold and pageout PTE lock ownership explicit
Date: Wed,  9 Dec 2026 22:14:02 -0500
Message-ID: <20261210031403.3567263-10-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210031403.3567263-1-gourry@gourry.net>
References: <20261210031403.3567263-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: m368i8b65t8r9re4o5mgmgdnb9rpqfht
X-Rspamd-Queue-Id: 45D56100007
X-HE-Tag: 1796872461-839658
X-HE-Meta: U2FsdGVkX19Ya0LpS/5n6OFem9+m6M7/L/tDu8180hPp34fbW50RhZHADisuEKIxX8Rf74Yqmm8pL4CNmI/h+YzZG/c0Ta27V9uVrbIWLLxIusOdZG2yi83FnEjp4rc9Pj8caut0ji73qlY4S7eeMU56oMg9x8JNPhJ5piC8KynaRC0nTNMiu2kfYKv8jJcG3GZzE7SSourAfceZA0jeghgCZylmmCQy+8M+r9yYEd2IosjpAB1TpH/oIqz2r4nIBGm0vlB8iMlRDzfCjXQ7PDxGjLRBRJtJaA5om1JzSM2cjqvCiMGyuFhwJRfZYDKIpfdNR+v+7PY9guAaQVhdQTq2BxnG+UoanGM+kCogYrmPtEIQLfNtEa6uVKzAALlTVQ49z/K80J+pfDNG5yLVJv8wPGNLtxf9GzDjWySryE/4VIH6+L9myGjB6PcDfVXhbVN06645oMansUuLmDUELaSrSHoB8nogjeEZgY8VI4DIOrzOH0Lxgu8EkkA7c3pPclHcTOWTMk+foDFLVlRjgsGKJoLt588dPpWhFbpjVrMvctFMyf2usCpILy9fYZ1DaBWTh15vNooWKUMNvPOQxVh1cmd8NSNdz4dfvqlTSfEuFj55Lm5Pb88uPznlAaTQwQKzBeuePFCYI7ZTjOQOSlJvRBSloAvPTf7UehFqEd81Mi8BUFt6S8eQBaOUzm/T0HmKiDD60D8+wtmRw7BXMvM/BQKK/Mvbjr7ULxeX/7jjRF6dU2tW/Z3qWkGNyS0VbU/ocUpXil+cOE1SQ5obe5zWqpe8432ppqqE76gaOTrHxmZTpBDsW0UbRGpu+U1/RXGA21Gh9mvz3I/oa+/j7EMnMNWrGhP8TROC8vWLw3bDAjX5x6fT0rzmpEcEKI8G+j4xULPoX22jemUZNbj/gnnHGGP0JzDrs006zw7WPQB7+mmb/1uh3kBwt7G+zAzR21e3SlC9F0tiKF+nnjH
 3Lc2KBxa
 fy1Z8jF17p0fVNCO/4iJtEhdFgYe4ziIC84noql3ZCRfdsNIAO0JxEoPr+jv5a9Cku3int8Fvkb2q6woZAwr2x2aj6sq95a+S1vGfEx+RAQpZtb13JJm+yMBcpIUJs6Lc7x8Ma71FLjvApRSe0NTcZ/NSo7JdfNQAggA5WjZ94/LUWnjYYjlyqeqjfu/JAW7I1Dp6UdsQ/EZ6BLZBiHwlum34pSMYiPQc+TzbBqOQjClgn959M5nRDCuBvX5AxUtbVxO15kwNEXrtcjczwod77Qq02TPIx5LaN1dqN4l/x+PzA34HCEcOhVsTsLjJU63OyKy3eyFDt7O0GbGYghRVk+Jezdj6lHmbW0P5G4VNM/LiOeCKPJ50cwqGGo+ZH30H3lRn1EM/uIzBAzFaK6pnVH92fXD60+MufGU92KKbsOx8tcnx/IVBKxejZr1lPvLLTT0+XkGBEwD5j0FHEXk1nIZIrxQ3QBjzsAAW5PpKZklMq6I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

madvise_lru_pmd_entry() maps and unmaps the PTE table through a
restart label and an out label, so finding where the PTE lock is
held means following every goto.

Move the PTE path into madvise_lru_pte_range(), whose loop takes
the lock at the top of each pass and drops it before splitting or
rescheduling.

madvise_lru_pmd_entry() now only checks for a fatal signal, computes
the anon-only filter and dispatches to the huge-PMD or PTE path.

No functional change intended.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 91 +++++++++++++++++++++++++---------------------------
 1 file changed, 44 insertions(+), 47 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index f79c2015a49a..27e2ab72b312 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -625,64 +625,61 @@ static struct folio *madvise_lru_pte_range_locked(pte_t *pte,
 	return NULL;
 }
 
-static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
-		unsigned long end, struct mm_walk *walk)
+static void madvise_lru_pte_range(pmd_t *pmd, unsigned long addr,
+		unsigned long end, struct mm_walk *walk,
+		bool pageout_anon_only)
 {
-	struct madvise_walk_private *private = walk->private;
-	struct mmu_gather *tlb = private->tlb;
-	bool pageout = private->pageout;
-	struct mm_struct *mm = tlb->mm;
-	struct vm_area_struct *vma = walk->vma;
-	pte_t *start_pte, *pte;
-	spinlock_t *ptl;
-	struct folio *folio = NULL;
+	const struct madvise_walk_private *private = walk->private;
+	struct mm_struct *mm = private->tlb->mm;
 	LIST_HEAD(folio_list);
 	unsigned int batch_count = 0;
-	bool pageout_anon_only;
+	struct folio *folio;
+	pte_t *start_pte;
+	spinlock_t *ptl;
 	int nr;
 
-	if (fatal_signal_pending(current))
-		return -EINTR;
-	pageout_anon_only = pageout && !vma_is_anonymous(vma) &&
-			    !can_do_file_pageout(vma);
-
-	if (pmd_trans_huge(*pmd) &&
-	    madvise_lru_huge_pmd(pmd, addr, end, walk, pageout_anon_only))
-		return 0;
-	tlb_change_page_size(tlb, PAGE_SIZE);
-restart:
-	start_pte = pte = pte_offset_map_lock(vma->vm_mm, pmd, addr, &ptl);
-	if (!start_pte)
-		goto out;
-	flush_tlb_batched_pending(mm);
-	lazy_mmu_mode_enable();
-	folio = madvise_lru_pte_range_locked(pte, &addr, end, walk,
-			&folio_list, pageout_anon_only, &nr, &batch_count);
-	if (!folio && addr < end) {
+	tlb_change_page_size(private->tlb, PAGE_SIZE);
+	while (addr < end) {
+		start_pte = pte_offset_map_lock(mm, pmd, addr, &ptl);
+		if (!start_pte)
+			break;
+		flush_tlb_batched_pending(mm);
+		lazy_mmu_mode_enable();
+		folio = madvise_lru_pte_range_locked(start_pte, &addr, end,
+				walk, &folio_list, pageout_anon_only, &nr,
+				&batch_count);
 		lazy_mmu_mode_disable();
 		pte_unmap_unlock(start_pte, ptl);
-		cond_resched();
-		goto restart;
-	}
-	if (!folio)
-		goto out;
-
-	lazy_mmu_mode_disable();
-	pte_unmap_unlock(start_pte, ptl);
-	start_pte = NULL;
-	if (!madvise_lru_split_folio(folio))
-		nr = 0;
-	addr += nr * PAGE_SIZE;
-	goto restart;
 
-out:
-	if (start_pte) {
-		lazy_mmu_mode_disable();
-		pte_unmap_unlock(start_pte, ptl);
+		if (folio) {
+			if (!madvise_lru_split_folio(folio))
+				nr = 0;
+			addr += nr * PAGE_SIZE;
+		} else if (addr < end) {
+			cond_resched();
+		}
 	}
-	if (pageout)
+	if (private->pageout)
 		reclaim_pages(&folio_list);
 	cond_resched();
+}
+
+static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
+		unsigned long next, struct mm_walk *walk)
+{
+	const struct madvise_walk_private *private = walk->private;
+	struct vm_area_struct *vma = walk->vma;
+	bool pageout_anon_only;
+
+	if (fatal_signal_pending(current))
+		return -EINTR;
+	pageout_anon_only = private->pageout && !vma_is_anonymous(vma) &&
+			    !can_do_file_pageout(vma);
+
+	if (pmd_trans_huge(*pmd) &&
+	    madvise_lru_huge_pmd(pmd, addr, next, walk, pageout_anon_only))
+		return 0;
+	madvise_lru_pte_range(pmd, addr, next, walk, pageout_anon_only);
 
 	return 0;
 }
-- 
2.56.1


