Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6567606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WWQRvVLJ
Received: by kanga.kvack.org (Postfix)
	id 753996B05E9; Tue,  1 Dec 2026 10:08:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 72B0A6B05EA; Tue,  1 Dec 2026 10:08:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CBE56B05EB; Tue,  1 Dec 2026 10:08:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3134B6B05E9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:15 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9A3B3407D2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:14 +0000 (UTC)
X-FDA: 85495744908.08.7C1452F
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by imf06.hostedemail.com (Postfix) with ESMTP id D62E318001F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:12 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WWQRvVLJ;
	spf=pass (imf06.hostedemail.com: domain of 32-IOawoKCDwhrfmsefrmlemmejc.amkjglsv-kkitYai.mpe@flex--jthoughton.bounces.google.com designates 209.85.214.199 as permitted sender) smtp.mailfrom=32-IOawoKCDwhrfmsefrmlemmejc.amkjglsv-kkitYai.mpe@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137693;
	b=GUztuZKQK67AD1y+hGGNfkGB+qtrppal3r0HGeRTfRqmUOz4v6O+wRVSMG11D84U/OBcIY
	5yvXl1KhMijV+ZOU8INSVLuTSyXv1MpKn0tt5RCT81fU1u5770Dz0CMiTx3s9x/ME9q4xB
	/e2UCkTGj6hZMVevyDEAr+LjzQAEQv8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137692;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dTaB/lfnKvDQA9HdPQaWb4quIkvC3s2jxOaKawbYZ3w=;
	b=0Y04K70uQ+WUHMpyVyk60XQs6c2zxlr0Ie7dKO0A9I5fL2V8a7nuA73RQsKeW/IkZgcwVb
	Js2x8dTLUNVghIQilev6AqZwWODDQV/rXNIDL6bgqJ7TMk9JFK+29up47Hi+XJ4/mX9ITu
	nKmBHpO3fCtUF6u7z52gRvxANnSisFc=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WWQRvVLJ;
	spf=pass (imf06.hostedemail.com: domain of 32-IOawoKCDwhrfmsefrmlemmejc.amkjglsv-kkitYai.mpe@flex--jthoughton.bounces.google.com designates 209.85.214.199 as permitted sender) smtp.mailfrom=32-IOawoKCDwhrfmsefrmlemmejc.amkjglsv-kkitYai.mpe@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so98799135ad.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137692; x=1796742492; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dTaB/lfnKvDQA9HdPQaWb4quIkvC3s2jxOaKawbYZ3w=;
        b=WWQRvVLJ3U/S4yfaHtXOMkLR+nCiKaCn+hr3bblZeLXS5p4vLw6indiiZH6h0T0UXb
         mx5Kh3fFbVbOh9HPTSkp4s1468l0iiE5wkGZHTH41Y2oOfjhumLOrJthyon+efQNVess
         nQBtw0vvSnR93pjLU/gjCQ8MYDW2XNI8lixY+rID3WlFNuBMjXAeYF7TK0xjxXH3QfD2
         nI7bqgc62uEsq3Du7JzI9jWJ4x2b4JM/PDcXEJvKidRhZ41Cc/HMRmhq2aZgwJyKWkqH
         CdNFZkUkwhBripsGam6CL6HKk6dxJx61smxxbd25CLrCy/n6R5vkk5bn6NzQb2lpS9zx
         UYlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137692; x=1796742492;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTaB/lfnKvDQA9HdPQaWb4quIkvC3s2jxOaKawbYZ3w=;
        b=cj6B+/V1mwYGUx5xPnpHT0ctc76/sAEPAbaWb8RSP+yxszR8UnRpNz+Yli6IKjbjOr
         /P9XXsqoenxi8vARbktDagTjKvJouewZFllNN4b/Ur4d7aqUyCO+nbFxvHoLpvGl7v39
         SeBgVZ/y9dNBtherKpA/XUB2bgahFVzVaDqiQSWKjVYj8KVooNJ+b8Q1xFmPl/VL8SVN
         jWW6HDYM4nwF4KmhsaJytUUytosxkNwZkRhi225gUAuqR4A+zXTcvXK2f7AdnIosc0yp
         RR88r0M8/WkymaB2smrRiGALXH5TOZSoVurwY5nt8JCGByZCH7VI2Z0qSjAfte/UBFdV
         OpFA==
X-Forwarded-Encrypted: i=1; AL+hErHOH0F2dpefZDcHRHyWDTDqbrrdkoNNU87RKySC+UYVxws4m6jotjvFsRiLnrL76MsOm4tGm8Sk+A==@kvack.org
X-Gm-Message-State: APuU4Z/2a/tUoGQTSb53msAj9NcGV9bP+a0whSrS0Nipp5astXVnswhy
	EK7YG2lbnOv8O2sOgIGIlKIjy3mAYVPlMd9Gimczvh1DoHgGH7+w3/aLsRaO5CgHBJyp6GieDfP
	cTQ24uGh6e8HsYCG+T6wIog==
X-Received: from plho3.prod.google.com ([2002:a17:903:23c3:b0:2f0:3f10:25fd])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:3910:b0:2f1:2d37:6e93 with SMTP id d9443c01a7336-2f12d376fd6mr120263225ad.45.1796137691472;
 Tue, 01 Dec 2026 07:08:11 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:46 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-5-jthoughton@google.com>
Subject: [PATCH v4 04/18] hugetlb_vmemmap: Use vmemmap_update_pte to update
 in-use PTEs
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
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: D62E318001F
X-Stat-Signature: ngphfzwt5f389to6qbo31ai5kbh1kbao
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796137692-895357
X-HE-Meta: U2FsdGVkX1+dXhCW3tyW3dU0QKePSkIuvPINmFknrrurdaMVswuB12MuVSRQ+mxcFBRhDuXMnvFyoxRYzrAdBB5dAqH06KGfD/vseXTAsb0sLoj20ZYLtwsOrtKaDYCx4qTiBucSjW2IMlvTrzajsnqQNhW475DWPDX1VevYbUoy4i5rmyeVwPRfaXfodM9e+l3tGi6hU92TsjI4L/GTbZoCQgtkbqMdlPdhl2LWpgVd5/UapZH9N2KhhwIHHMID40ddzFcN8xKr2PE3EuIgyQwYwfCgZ4clB0KBU2sxh5jbgf38mwQIrneT/JhpDPUKbOGYV7T4BXYNCRsn5SjiEFe6mKzOhysFebVYYXcPWrmdDDY3yxvbbJAxu60czKA2/KB91zdvyGuuCBVhrmEU1wjVn1QZ9+1oDuL6nSB4v3NQTyhpgQFk9wyh3dvhGiU3Uj7SlFGTyuziBiPL0QsRTaWttD4hXlmV9TpDmf7xISQdBZo1x4zKa+4YaInHjHv2/vcg1ZNFhrxwuk8E5VXp3QrK4egsAwGCteTobfqEy0AelnGJsFf1j57ciMy5v3Vd7E50PxCQXmospLfMS3fOUQUbRbClN2VygJV6NsIh2SBY1zcS0qENMrbgquf4X+kz/4dHcUAT/MuUbNefgymAh0pWDNfCPFRIX69vGqjBBdsGWlRwSANBL0uvwgS3Ztq5cXKsR/CF4ZGKDxC71OfvjoZT0vUmvqkOz3D/QvPhvwNsyFTwyTwb+2ymy1HAslxmCPhWnvRdX9EOydZwVN5zz8rjTQKV9UE/txj2CYsYUXfJPY7gCdBg1jy+jLs2aeJV/gi0BtzpVgicMH/jcsNph12hQbW6FJlYfLy7w/tFqqjW4V+3zv5W2vTK0wj2HWLWLvorULvRM4Xe2PK+Vjj/8/IKbMaITFusjqwbn6Q9lpPb1yWyS1YCZKbC4ta4c2YATUJmf6L2qHvBim4QJAu
 S9PQOF7n
 yDE9OYhIwQrXOrPaqOXV0S2jGfq1fboTB7AwBo/VNPQZqN0iA9lybq+hWKsFevnjyIWkjrm9+RouKReDEtu9WgdBdvTnhlvL78uZMK+0FG1BpPVwdlk1AmaD5t5/aWSkPV6mNnwy3P+Qelx3H03c279KYLnY2ELqY5xbFNKUpB7dEFCh3ZolYlvzbVIKqU+fQkaaXXvx+JsalaymX17BTbPsx3fjylYVXYK0PpjKauffqEqSrm/9a0Lr5nS3pyDqLt1CyNfU+XfN0Jxv8hSJE8FkBW2JuQsz/6BxsfMtzux9vpkmUVvz0ZHD9FqrM/46xdSY82JThmBynXV+2PrbV48rwdPWPN153QQl0W+qJsv9subgzdUWfq7NAzJzkGlDCfm5Z2tVRCO+LOFRwRnUKap8w86X+U0vXmfWdl2UPy5oVQVAecYrbwB3iziI2cwyIjxKazlFVeWYUmr72c5DWuZd2er/3vjytdH/FglJ6o+1syVfZsmXjyBt9EKsj1TAXVkQ8LcQESjzeovcgh2GLcCJcTPbpERRVIIS2bUkJg0Jz1uqQggjpDzMo4PQlasgRCkQCZMbiJip1n6KqWtyiAfe9lZNrFNRNjP9/vCBc5CRahxnst8lqtIlxg7aqMhHLKQJvcxV7fLVYSNCvx1AQ/NF9qi9K8Ms2jUeaqhD10GPVDBVuXRJsqpPmMTAT8TPCqXqsDaFCVUnszBnX83bp5YyrYra4tuzWJ2aFFJ3EdZrhuc0pJ+c9mz3b/ceStzR4hnu6WhvgXtc/sccNoD+5konv5J5y+PGtF9uNxDo4wKvN968X5cEHAeJChwzS1tXRp+3U2JonL71AKqAD1vw3rhWfrJGbqn2uERFL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

set_pte_at() cannot be used to replace in-use vmemmap PTEs on arm64, so
replace it with a more specific routine, vmemmap_update_pte().

vmemmap_update_pte() is used for modifying page table entries such
that there is a guarantee that no fault will be taken.

The generic implementation still uses set_pte_at(). Architectures that
cannot safely update in-use vmemmap PTEs with it must override
vmemmap_update_pte().

Signed-off-by: James Houghton <jthoughton@google.com>
---
 include/linux/pgtable.h | 23 +++++++++++++++++++++++
 mm/hugetlb_vmemmap.c    | 35 +++++++++++++++++++++++++++++------
 2 files changed, 52 insertions(+), 6 deletions(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index bc1353f03b08..13edae56c7e0 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -458,6 +458,29 @@ static inline void set_ptes(struct mm_struct *mm, unsigned long addr,
 #endif
 #define set_pte_at(mm, addr, ptep, pte) set_ptes(mm, addr, ptep, pte, 1)
 
+#ifndef vmemmap_update_pte
+/*
+ * vmemmap_update_pte - Remap PTEs used by the vmemmap.
+ * @addr: Base address of the remapped PTE.
+ * @ptep: Page table pointer to be overwritten.
+ * @pte: Page table entry to write.
+ *
+ * This function is only to be used to update PTEs that map the vmemmap. The
+ * only valid transitions supported by this function are: leaf-level
+ * (PAGE_SIZE), valid-to-valid. The pfn and prot bits may be changed.
+ *
+ * Implementations of this function must ensure that, while the update is taking
+ * place, CPUs will not fault on the remapped virtual address. Architectures on
+ * which set_pte_at() does not guarantee this must override this function.
+ */
+static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
+				     pte_t pte)
+{
+	set_pte_at(&init_mm, addr, ptep, pte);
+	return 0;
+}
+#endif
+
 #ifndef __HAVE_ARCH_PTEP_SET_ACCESS_FLAGS
 extern int ptep_set_access_flags(struct vm_area_struct *vma,
 				 unsigned long address, pte_t *ptep,
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index deafbe9b8141..8ec80f450123 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -220,15 +220,19 @@ static int alloc_vmemmap_page_list(struct list_head *head,
 	return -ENOMEM;
 }
 
+/*
+ * Copy @src into the first page on @vmemmap_pages and return it. The page is
+ * left on the list; the caller must remove it only once it has successfully
+ * been installed in the vmemmap.
+ */
 static struct page *vmemmap_dup_page_from_list(const struct page *src,
 		struct list_head *vmemmap_pages)
 {
 	struct page *dst = list_first_entry(vmemmap_pages, struct page, lru);
 
-	list_del(&dst->lru);
 	copy_page(page_address(dst), page_address(src));
 
-	/* Ensure updates to @dst page are visible before set_pte_at(). */
+	/* Ensure updates to @dst page are visible before vmemmap_update_pte(). */
 	smp_wmb();
 
 	return dst;
@@ -250,6 +254,8 @@ static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
 	const struct page *page = (const struct page *)addr;
 	const struct folio *folio = page_folio(page);
 	struct page *src = pte_page(ptep_get(pte)), *dst;
+	bool dup = false;
+	int ret;
 
 	if (likely(vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio)))) {
 		dst = folio_vmemmap_shared_tail_page(folio);
@@ -257,16 +263,27 @@ static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
 			return -ENOMEM;
 	} else {
 		dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
+		dup = true;
 	}
 
-	list_add(&src->lru, walk->vmemmap_pages);
 	/*
 	 * Map the shared tail page writable intentionally. A lockless get that
 	 * read a non-zero refcount before the remap can still do its cmpxchg
 	 * after it. The refcount is zero, so the cmpxchg fails and leaves the
 	 * page unchanged.
 	 */
-	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
+	ret = vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
+	if (ret)
+		return ret;
+
+	/*
+	 * We successfully overwrote the vmemmap PTE, so the page that was just
+	 * unmapped can be freed, and if we mapped a duplicated page, remove it
+	 * from the list so that it doesn't get freed later.
+	 */
+	if (dup)
+		list_del(&dst->lru);
+	list_add(&src->lru, walk->vmemmap_pages);
 
 	return 0;
 }
@@ -277,6 +294,7 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 	const struct page *page = (const struct page *)addr;
 	const struct folio *folio = page_folio(page);
 	struct page *src = pte_page(ptep_get(pte)), *dst, *tail;
+	int ret;
 
 	if (unlikely(!vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio))))
 		return 0;
@@ -293,7 +311,11 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 		return 0;
 
 	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
-	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
+	ret = vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
+	if (ret)
+		return ret;
+
+	list_del(&dst->lru);
 
 	return 0;
 }
@@ -499,7 +521,8 @@ long hugetlb_vmemmap_restore_folios(const struct hstate *h,
 		list_move(&folio->lru, non_hvo_folios);
 	}
 
-	if (restored)
+	/* A failed restore may have remapped part of the folio. */
+	if (restored || ret)
 		flush_tlb_all();
 	if (!ret)
 		ret = restored;
-- 
2.56.1.839.g22a8290db9-goog


