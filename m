Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5783A606A336
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kA3w+H9T
Received: by kanga.kvack.org (Postfix)
	id 7970E6B0689; Wed,  9 Dec 2026 22:24:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 747CB6B068A; Wed,  9 Dec 2026 22:24:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65E506B068B; Wed,  9 Dec 2026 22:24:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	by kanga.kvack.org (Postfix) with ESMTP id 313486B0689
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:24:45 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id ADDD81405ED
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:44 +0000 (UTC)
X-FDA: 85526631288.17.991B44B
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by imf15.hostedemail.com (Postfix) with ESMTP id F0E3BA0007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:42 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kA3w+H9T;
	spf=pass (imf15.hostedemail.com: domain of 3eRsaawoKCHgfpdkqcdpkjckkcha.Ykihejqt-iigrWYg.knc@flex--jthoughton.bounces.google.com designates 209.85.215.197 as permitted sender) smtp.mailfrom=3eRsaawoKCHgfpdkqcdpkjckkcha.Ykihejqt-iigrWYg.knc@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873083;
	b=ogJxpLNa5cY3IrI65rP0iqCodSwom3vjVy708QeWq60qJiWEBi3OTsJC8SetTRzGBCf4iT
	mNLEjB2bujUCIjjexCIoCIznUa9zZ3rExrqvc/AFbgFQiIwF9ZzJyhcQHL3yEmO2BVaNMV
	9N2zDVmfzHQdC43zEnxann6maqWKHwA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873083;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t5Q0BYJIGi61instXsndvG0gAzNTkIedTxyYJI5pJ/g=;
	b=soXpnqPVq5e9M7vkuGn8BptV0tnLZjPSsnLcIKntJDkfJAniIg4L2Hypyo97m6ggvphDCQ
	PSa9+WJkq5cuKl66lntvYhsKS3Clp7VphkheB2lK7LJA4wI4grjQy1E5G7W+INCz2NH+2C
	oXVam0W6bH4y1iH9VPckJqh/UR43eYU=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kA3w+H9T;
	spf=pass (imf15.hostedemail.com: domain of 3eRsaawoKCHgfpdkqcdpkjckkcha.Ykihejqt-iigrWYg.knc@flex--jthoughton.bounces.google.com designates 209.85.215.197 as permitted sender) smtp.mailfrom=3eRsaawoKCHgfpdkqcdpkjckkcha.Ykihejqt-iigrWYg.knc@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce14038fce3so1085209a12.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873082; x=1797477882; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t5Q0BYJIGi61instXsndvG0gAzNTkIedTxyYJI5pJ/g=;
        b=kA3w+H9TD/ZH+WAVn8r0Nz195HZytI04akUp7SeJRqmBBrUDK7I6b5L61d0tKUWTW8
         x+mRlaMeKYl+kpT3/bp2uVfVWVxtLexVHBHYNBvegoBhRZnD9jeYvTN4/YuQmrpYzDvj
         mNgZlefu893B0XCUb7enpFRwvfbOn27pnR8bmYp0EPUjFYaL/ijMBndOTUHrWcA6y1lA
         jZ8in4ugzLskYrc9Hcj6AthG3zZlMDz/l8KjMHybQT41kDw8kRp6WeSA/NVm5vMkRj+U
         W0eSah0pnYmcfXM7+Eoy6OUBOR+uTK4DfoFAkVAt4nQFA6yvuj3PcEmvi+fz4Qeb0xhz
         oByg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873082; x=1797477882;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t5Q0BYJIGi61instXsndvG0gAzNTkIedTxyYJI5pJ/g=;
        b=s2je4VBHLhN3F9FxGxBoSHgbFsbFFsizIunn2Y4gygJeyIaz0QL0jaItCuKF6x4Bpj
         sG+LtA1VurYhNYndg5QorV/nzli2Ks4H8XUe2qLo7s1X/WWeSi0MTH2InPEm19jzoNS2
         zj8+QYCKsugzQyUMNV5H9w05KLMVwTvG3Ho+4maFiXu9s3A9yDxDKPMWgVux1ih0V/kU
         b5CDhe2WLdUPuxUEFvbVA7cJhbGEgv5F4UI/k5qVIOweaQiaV5WbcaW1TfhlYKSkr3cQ
         aeBEmqc6cbB1XqfRcH+BxUjmKOZ2ztABZtEBkrdSKZU2srWjIznnrS/73UI3IHk4isvU
         AQZA==
X-Forwarded-Encrypted: i=1; AL+hErFbJ+F5aFVBfHQDcY7hUw2Anq/NS7Cxhu6NtZNlRMRZLa4h7pn6ilKhOOyhVifWR6Gf19EiZa3YhA==@kvack.org
X-Gm-Message-State: APuU4Z/NQWPGYDRIyu41Mhb17D+VCHtJ6yir/wPBFRYNoGR0wKjgnl7z
	AovPewd1Rshy8ftWNM5uk7i52kCFDlKkMMoggLkN/JKvftt5nweZkizM/CtNHkc0W0lhm5YSOXb
	yOY7/nT7vF4Zf4uH0Lw805g==
X-Received: from pgbx13-n1.prod.google.com ([2002:a05:6a02:63cd:10b0:ce1:50cd:1de2])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:3d8c:b0:3e2:8f4:ce69 with SMTP id adf61e73a8af0-41c56ca502bmr4404234637.5.1796873081703;
 Wed, 09 Dec 2026 19:24:41 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:12 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-5-jthoughton@google.com>
Subject: [PATCH v5 04/18] hugetlb_vmemmap: Use vmemmap_update_pte to update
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
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: F0E3BA0007
X-Rspam-User:
X-Stat-Signature: psobrxqdxn86h1ykjwwzruby4ddbgmcu
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796873082-176078
X-HE-Meta: U2FsdGVkX18KQkbeIWIQkFgVir52yH/iTdm+olN7kAvxrOuwHz1hg5Llc378v7qspSOMGu9cVVh+5pJwQdfq2YI/PIJ1RDlnbD4LtQNqR2pQsECRSrGB50pxIoqZu07N8eX3fmd3Lb25UwtoOxcGay44NADU03UJdiRfa9eJ+jFfOLeqp+DTZAP5AdUtTGpIPrme8lRqomUSOQy0F3ce8/+CyvLQTFOIdt8VhojdeCC7JXj+pOER5Gzh0xafxop6xz37TjjtU/NB6aaVgywA1NqE2nGKRVz7byeDJdVhWViiAixKoKvGWpPPVNVwGwgH4fuf0yXSx2n77B4HHmQsHV5JR1VSB8lrJe2uPK1n/kKQadmj8eB+MQeSLTu4tHY+AvJwbRJVm1bdRGE9HqCj486OoFzb02zLIeKU4bq+TogyZL8PHA4cuwHGY5kRGfacFIRhRCEWvaAeX6y7MwK1te48dYgt7sQ/6SX4BUYCjtMynzMrCYP5yvGHPEMnHHY+51L1cvVbIy2zFPzrWEOMNHqvYOuJfU1WdxT5XLBO6UFfcq9id7DUpCS5IDtCt+taQLkcI1G0JzXHlMibvalxxjuyPCDdyYfHAawAoRAfRNrQ4rRU7pi8yLIifhVaWl015BFDQA0SZbX6dXHl+nVoSZz94S9zHjpIOCU6oahUYMSqh/lb9UIIxvR3WjHGldkDihxAeQalfJ3Dd9R6SYo3eyrknoWqvb0AyN0ifiMSjYsu7O0wDNOCAWMMYWrtfoMtR9ELmaG7Ow1kvpAGhQ9fOR6FbnBJke5gjzNqv0PcSoiL0YDRGt/+QtEkiSoXH0K5yTtmtP/MMxn9yBo9E17fxbu5p6K1Mmgql4TOF21jJ3mMPEgPHYY430unbyBd0YPulF4Ea7uySbkr8KLwtf5QxkpspYzfHIlysLYfjowN5EqJDeP4BMuDanzNXz/VBhS+4qKIgrojAilFr2sIgFI
 Ughy6FPw
 GCgYDRvOCo/clmKEmwZMpOu+LfptlNIFZxuWrCS8y5rS81m7aHRakg1SJnmBQXAx7uCSfpXw9X6/NRlmSaa0WWvwggaMNml6xSyletkmol/qAcVyROwtqA383TwklwPHXfZZ23AgMnw5027yT45I1lJZ1wch77reqRcVENwcBvF/ZGWfBu0oMHrWj3+HhFgoNfFPZHDKcGU3JCy+N85iugrQITJw+KrSorXafkGFLmQvYAE07JZQHcOaEtn5H3p6rf3u8rF1DfUn/emirEcgwbxCdYzg4itlhL98YjrDHHhw3t+7rylxk27JRF/zI3jGk9ypOgb8mnbZyOF93Joxmu5xmLbpbpLc4wUh84gRKNqgG09J3RfF6nV0uby1sGaur3NczeR6pZT81mCp1vlq6YBhAlo74L4SuM0B9zHFEweTUOfzjPAs9dpBsPetDsek6kteo814meNLAaZEwbmbPRbdP6Edy/NvbGqeKJ6Rz8rg7BIw2oDv0dEhcpuPCfMNGggiOoVdXxVr8IQb+IfEVMxXhUfGkdhhuvO6XS4l3VZkk0NDgu567zK0EveGBCQ0e1gbkXvDMMdNR41+lt7iju9z1b4uwE8wssDLvZE0qZbnQF2g4JSyIEuT7tiUpYhiXhaO5RqSYq9rZm6gh9GpHFyJ765/mkdORnyXW+kuO8utZDVmMLPJ+JvqWcxpqTyY2Nk5O/D26pvp31AkTgbjNHUgH99ObBe70MlKGrNNNNaJr4fLrPERoioq+t4Zb9pS1DUg+f/eVLTA7j+gSFQQGEs2xM0SkrubvFMWKLi4ZXRUMvOoJKX2OOGaP4DWwCG5JfievDoMblxArzkvk3fkuXQOwuxFZihbKQCMI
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
 include/linux/pgtable.h | 27 +++++++++++++++++++++++++++
 mm/hugetlb_vmemmap.c    | 32 +++++++++++++++++++++++++++-----
 2 files changed, 54 insertions(+), 5 deletions(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index bc1353f03b08..d785dcd06a89 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -458,6 +458,33 @@ static inline void set_ptes(struct mm_struct *mm, unsigned long addr,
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
+ * Callers flush the TLB after the update.
+ *
+ * Return: 0 on success, or a negative error code if the PTE could not be
+ * updated, in which case it must be left unchanged.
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
index ca36602cf131..a4fe5e835333 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -221,15 +221,19 @@ static int alloc_vmemmap_page_list(struct list_head *head,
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
@@ -251,6 +255,8 @@ static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
 	const struct page *page = (const struct page *)addr;
 	const struct folio *folio = page_folio(page);
 	struct page *src = pte_page(ptep_get(pte)), *dst;
+	bool dup = false;
+	int ret;
 
 	if (likely(vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio)))) {
 		dst = folio_vmemmap_shared_tail_page(folio);
@@ -258,16 +264,27 @@ static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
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
@@ -278,6 +295,7 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 	const struct page *page = (const struct page *)addr;
 	const struct folio *folio = page_folio(page);
 	struct page *src = pte_page(ptep_get(pte)), *dst, *tail;
+	int ret;
 
 	if (unlikely(!vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio))))
 		return 0;
@@ -294,7 +312,11 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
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
-- 
2.56.1.987.g2ec0ab4260-goog


