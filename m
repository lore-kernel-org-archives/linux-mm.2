Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3094D606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F7naufrb
Received: by kanga.kvack.org (Postfix)
	id BC1146B05F2; Tue,  1 Dec 2026 10:08:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B99066B05F4; Tue,  1 Dec 2026 10:08:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A86946B05F5; Tue,  1 Dec 2026 10:08:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6A9EE6B05F2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:23 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id EA05EA0F31
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:22 +0000 (UTC)
X-FDA: 85495745244.22.5F7693F
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by imf26.hostedemail.com (Postfix) with ESMTP id 23C0C14001A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:20 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=F7naufrb;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of 34-IOawoKCEQpznu0mnzutmuumrk.iusrot03-ssq1giq.uxm@flex--jthoughton.bounces.google.com designates 209.85.210.200 as permitted sender) smtp.mailfrom=34-IOawoKCEQpznu0mnzutmuumrk.iusrot03-ssq1giq.uxm@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137701;
	b=tiXqCsADTmicPg6+9n9viyBsae7npZ2rwBy9WXgNs1q/RU1CeN9ExuBoxyPNXjdxoWVqa3
	K3WcrvubVtx0VLp1CafYhgBQM5CpCe2FcYHq75YZpuJAyutnjPAnCU2UC5t+Gl31EngQYI
	zl/bSDV3wJje9JbwUP8Y1l8XqGvzTa8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137701;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FtHYFvsapbXbfOOVZLqdRnYECVT15ALx8DYlKccyNlk=;
	b=CcZuDsD8dYAFP3buXL8iPsc3Y8qLiaFx/JXAcfbNGpKugSaSsBm160Y5SgHkyNSa/S7hE9
	ZIckoqUhfG/pUYsR10NDNyZcPwj9zN+ASkGgE15BwUE5nRhWFrpWr/Vls2I2bXXm+hdFTM
	+5GdUNJUJteappB04FBmxYlo8KLEvL0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=F7naufrb;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of 34-IOawoKCEQpznu0mnzutmuumrk.iusrot03-ssq1giq.uxm@flex--jthoughton.bounces.google.com designates 209.85.210.200 as permitted sender) smtp.mailfrom=34-IOawoKCEQpznu0mnzutmuumrk.iusrot03-ssq1giq.uxm@flex--jthoughton.bounces.google.com
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b647bbf8a9so10615091b3a.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137700; x=1796742500; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FtHYFvsapbXbfOOVZLqdRnYECVT15ALx8DYlKccyNlk=;
        b=F7naufrbtLACprhtyvhEo36jeDjWNgnwGArHkZoauzeVWflYqF9AjwHAAhcJIFcYpa
         f29GFUhF1dLKmGRfqQpKQUZioyvHKe0NQE9vnexiIzG4FPUx10L4hO9oOXQ1oyUG/KHU
         /6+cL5ecPdOaSiCPpfeUXcE9AyKCy2qSqUzg0VkvFNcE+5ZQMxI4x0DCaNJoeAuiJQsp
         KKy07kD/UXOvZuUhrYC7SENndlglUKbAu8XANbyQC8xmsJayWcDrTAJmGiN4zV49x0/p
         Azbsk3NSpuOnUOzxNVrhPEM00fs+9ymDRXjeqru2ANpG3OKH9a91pyIWYOFj4OqhDDat
         hIEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137700; x=1796742500;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FtHYFvsapbXbfOOVZLqdRnYECVT15ALx8DYlKccyNlk=;
        b=GuAXbeD1MChs8vK9QYx/zWpkTVzBhpPRGvIyIIAkY1x0bLze3ZObmL/6TXQyOTG1ia
         v+FwvjoFY8IOzocg436lf7Zf36F6LPlH7MkSZQa6EZbjVJDIOCJP8JJyne+JFn7W0laR
         YmS1EyIeBE/Gw3mzwNykndCvdIgQBwB+gHYEPPeYUA2rZhb20Lf40bpVGRco0uUr/Veq
         0CA9ESmzM+5CFEfV0+Vitb2Xh5/vWBp+hkTgxZpuj0YV+yLycPHxDy1mFPmYBAIb8WWn
         i61L3MnzRID/ZBPznzu4mW5IWehkKkPvXH26B2RQsb1svsMf57/pJyqlTHGYSLZCZkjJ
         JSyQ==
X-Forwarded-Encrypted: i=1; AL+hErF9pHSjuMfGNOb6z5Q0eoenmAbiuCK3ZeH3DAk5ueWjz8GVb8Bmfj8f+g8wNeotKe4kOwZHx8mm4Q==@kvack.org
X-Gm-Message-State: APuU4Z9vyFDiRmmsNLNG8K+kETvpYuVbl6N9SqzGcuNdaFIu2IaqCr9i
	x+/o0jhgHLZu3jTrnygLz3wH5a0BJGvQM+6NLKjmbzDFFo65n1BodtZaFkIWllIznwjjonNhpy/
	wkqq0Zlss5KKkoE9p8VGngw==
X-Received: from pfbmy11-n2.prod.google.com ([2002:a05:6a00:6d4b:20b0:8be:87fe:7950])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:1ac9:b0:899:74d0:8a58 with SMTP id d2e1a72fcca58-8c87d11f274mr37073702b3a.55.1796137699457;
 Tue, 01 Dec 2026 07:08:19 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:56 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-15-jthoughton@google.com>
Subject: [RFC PATCH v4 14/18] hugetlb_vmemmap: Use vmemmap_update_pmd for
 replacing in-use PMDs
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
X-Stat-Signature: 1uptpdihtd1g4o3ncrcf1cmazrgtmkew
X-Rspam-User:
X-Rspamd-Queue-Id: 23C0C14001A
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796137700-262675
X-HE-Meta: U2FsdGVkX19npXvwTiPxQ2ZYPMCqvT/KsPk4K8OGu2itiNVF5Z0p2hRHpqnzgJTrlFIH0qdS1h0sNivc/Hy17smqScCJI25wfebIsEHpZU2n3gTpLEkOKiaObqk2uWghLoYq5azMHkh30fmBEEJr9U5ExLd4v4qmDdQtAvWI2HQMpW5pjKpWkd9JZiCU9/4P5s7hGiMIVv/Gv1NhW38dKgKPPKe9IT96h8cuCRw/Rq6Ji9jkH/qV4m408D+AUKT8KHO2MdeBeggd+mIyz1FuG4F7XwajAC1m6KSQIVwXRYDZmQsn/19mBrfryQY9mppRgdHgsQqZrjHGMGlHlUkhtziXDMSk0grPkUca6GAhgM7iD/L4hE3oZ8zLLlUBPtXMMDCgiR14IaHNtXRJ6f504+fcbQBsR5Wm69nbx7BMOQwRw48AkvM3JFuOTSjPUzQ6ew6GgrLP68Au+CIG799pYQMWT5ia7BwG79emh9leJoxNlPEn7yyd6FrD1JNGyj6A+2JpnSsCcrVo12EKx+z8RoRjmLKYTkDS45gsPG4Mxrajn/uQL+mPduqQmYmdHZB52WWiC+qnj4v4fY/BI1aTOmZixV8cNkMt0plKI7kPojXd3hjBoCdIfK4VFuhuw4KMBVlumdhnZbpHRoJrD7rtmFfSLvKbQw4gSHdDJoI2rCP5ch8CnAJDdUdh43LmMH2hX5BR30AftyD/PH+LdCOdYzfW0waVFXGQIFiLnOdcS/jzmF4S6sI19pUeldiKreFxD4y7MbfpYR8zOXgX+006WRGLlR2HSbAKhkYkd6kqu9DQyPZRsykMZh8lF7DiF/0e2LwTdWrYuPJ7WhqXiG7fHHVjpN9vZIE7EcEqQ9j6HuNUFBqhvUyJXQTZzvXf9msj4nw45Vgi/+QWxc1ChNHjaua7/oox3S/Lvnpd5/Ms3wpWRlKVG2JafZUaE6vVyo2+W6mik4ZPCeRBTGpQ6KF
 Y/rb/mys
 zQRfFfX/v1La9wuKMQMHSrOcGsQMab42tlHHCgQ9Ma1owTw4Vm7ryW1yK7PIlQ9gNnGJnqnD5jhdx7Q4vS254inYyPQRD01TjtsKO3z2VRcRcd/Msn9IdnAqru9nYYIBMbhkxEwQAr3difWExdVAIKa/Bv/rVCWMmMMn4pGXaG3UTRqo/t3zMIirkqzNSwTY7I4wqyBW5oQ25SlrKK2o7r8SeBfsa0JmYKKlTWpbSVCslYE1IQt+YAJmANq8DwRibOOfJnFL7uIw2kHB71M/QJfg46SFHSnJfF4YjvNSdBNTfx9WVjEFIr1oKIpyAIEABmKPXrZgFoWKXdaKCXNMOMk9BDTkVwFy+RYHg/6AYKkoA72nvIYAzixWvBSPpNKEAJAKprd9JGt0olVhcxF/dJmnGGi8CgEsjmEvWDpY7tlltHAMQOWkhldASGt7Op4QcB8FmTCIMoGK3/P0UaFYt1S8Y+s42V1Ln4T71KdcZaNYCX8ZIYVYsAxtQEurEgB7q/ZlVExZl5pUBqO/Fe8Ud1roO3bcwSfyWhu2PrfYAG1WEHsLHpYRGMqcE991JjTAbmRtFx+iXIi/y99oWFypXhtSikekYIvzkAwRP9itxKuRXfybcDpcxDrBTkHUGhuS/17+bB5JjTWykKdsOQmQkvfJNApK8Wihtrcj+DH4g39pOXu/ZxMqo1Y7MPPR5KOAQBlalcLk8nNbZD0FDZhYHtRzkLtnoFU4QZxKWkGoBRwHjgHWgaqcwZmumgZV60oeuTKWbKAZpRi+jqfhbbyo1CDtoz2hlPlF0kFgllrAr7gUcBGNoz8NDlRxZ0QqxeMDWc0l91f0rivTYKbfPTwMnDz/R+fjvGplMDEBP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This routine is to be used for updating in-use, leaf-level PMDs in the
vmemmap without introducing a window where vmemmap accesses might fault.

Because vmemmap_update_pmd() can fail, the split_page() call needs
to be moved to after the PMD update. Because both split_page() and the
PMD update are done under the page table lock, this rearrangement is
safe.

Only leaf-level PMD to non-leaf PMD (mapping the same physical pages) is
the only transition that needs to be supported.

Collapsing a non-leaf PMD to a leaf-level PMD is not used by HVO, so
vmemmap_update_pmd() need not support it.

This patch allows arm64's implementation to replaced with one that does
not require BBML3.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/pgalloc.h |  9 +++++++++
 include/linux/pgalloc.h          | 23 +++++++++++++++++++++++
 mm/hugetlb_vmemmap.c             | 21 ++++++++++++++-------
 3 files changed, 46 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/include/asm/pgalloc.h b/arch/arm64/include/asm/pgalloc.h
index 1b4509d3382c..421e07545cfd 100644
--- a/arch/arm64/include/asm/pgalloc.h
+++ b/arch/arm64/include/asm/pgalloc.h
@@ -121,4 +121,13 @@ pmd_populate(struct mm_struct *mm, pmd_t *pmdp, pgtable_t ptep)
 		       PMD_TYPE_TABLE | PMD_TABLE_AF | PMD_TABLE_PXN);
 }
 
+#define vmemmap_update_pmd vmemmap_update_pmd
+static inline int vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp,
+				     pte_t *pgtable)
+{
+	/* BBLM3 is required. Its presence has been checked. */
+	pmd_populate_kernel(&init_mm, pmdp, pgtable);
+	return 0;
+}
+
 #endif
diff --git a/include/linux/pgalloc.h b/include/linux/pgalloc.h
index 9174fa59bbc5..37f930bec1dc 100644
--- a/include/linux/pgalloc.h
+++ b/include/linux/pgalloc.h
@@ -26,4 +26,27 @@
 			arch_sync_kernel_mappings(addr, addr);		\
 	} while (0)
 
+#ifndef vmemmap_update_pmd
+/*
+ * vmemmap_update_pmd - Populate a PMD that is in use by the vmemmap.
+ * @addr: Base address of the remapped PMD.
+ * @pmdp: Page table pointer to be overwritten.
+ * @pgtable: Pointer to the page table that the new PMD will point to.
+ *
+ * This function is only to be used to update PMDs that map the vmemmap to
+ * point to a page of already-populated PTEs that map the same pages.
+ *
+ * Implementations of this function must ensure that, while the update is taking
+ * place, CPUs will not fault on the remapped virtual address range.
+ * Architectures on which pmd_populate_kernel() does not guarantee this must
+ * override this function.
+ */
+static inline int vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp,
+				     pte_t *pgtable)
+{
+	pmd_populate_kernel(&init_mm, pmdp, pgtable);
+	return 0;
+}
+#endif
+
 #endif /* _LINUX_PGALLOC_H */
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 0f424093581c..99b40d4540e2 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -82,6 +82,7 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 			     struct vmemmap_remap_walk *walk)
 {
 	pmd_t __pmd;
+	int ret;
 	int i;
 	unsigned long addr = start;
 	pte_t *pgtable;
@@ -101,8 +102,15 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 		set_pte_at(&init_mm, addr, pte, entry);
 	}
 
+	ret = 0;
 	spin_lock(&init_mm.page_table_lock);
 	if (likely(pmd_leaf(*pmd))) {
+		/* Make pte visible before pmd. See comment in pmd_install(). */
+		smp_wmb();
+		ret = vmemmap_update_pmd(start, pmd, pgtable);
+		if (ret)
+			goto free;
+
 		/*
 		 * Higher order allocations from buddy allocator must be able to
 		 * be treated as independent small pages (as they can be freed
@@ -111,9 +119,6 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 		if (!PageReserved(head))
 			split_page(head, get_order(PMD_SIZE));
 
-		/* Make pte visible before pmd. See comment in pmd_install(). */
-		smp_wmb();
-		pmd_populate_kernel(&init_mm, pmd, pgtable);
 		/*
 		 * Modern MMUs allow overlapping TLB entries with different mapping
 		 * granularities only if they map the same physical address. So
@@ -121,12 +126,14 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 		 */
 		if (walk->remap_pte || !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
 			flush_tlb_kernel_range(start, start + PMD_SIZE);
-	} else {
-		pte_free_kernel(&init_mm, pgtable);
+		goto out;
 	}
-	spin_unlock(&init_mm.page_table_lock);
 
-	return 0;
+free:
+	pte_free_kernel(&init_mm, pgtable);
+out:
+	spin_unlock(&init_mm.page_table_lock);
+	return ret;
 }
 
 static int vmemmap_pmd_entry(pmd_t *pmd, unsigned long addr,
-- 
2.56.1.839.g22a8290db9-goog


