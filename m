Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58797606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=akBM+G0o
Received: by kanga.kvack.org (Postfix)
	id 0BA406B06A3; Wed,  9 Dec 2026 22:25:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 092426B06A5; Wed,  9 Dec 2026 22:25:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EEA4F6B06A6; Wed,  9 Dec 2026 22:25:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B622D6B06A3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:25:03 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 288501A05DD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:25:03 +0000 (UTC)
X-FDA: 85526632086.15.94FE602
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by imf10.hostedemail.com (Postfix) with ESMTP id 52293C0015
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:25:01 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=akBM+G0o;
	spf=pass (imf10.hostedemail.com: domain of 3ixsaawoKCIox7v28uv721u22uzs.q20zw18B-00y9oqy.25u@flex--jthoughton.bounces.google.com designates 209.85.216.69 as permitted sender) smtp.mailfrom=3ixsaawoKCIox7v28uv721u22uzs.q20zw18B-00y9oqy.25u@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873101;
	b=51/vj7k4Mv5dyKveR9JKTY73+t3BlazYECImmqyYPUQkthoAtUCSg3JZZiTyhqATVmns2g
	a1ph2vGR4HpjyoV7HeAd9CfrVbITNXlk/MRabJf1f710gAWgcJeuiU1Z2ufK6eKW+ejxJW
	RcA7WkbMKSdw1LSuF5nZBA2aOxOPkcA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873101;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/XFgX6MkbZoRAELA0WK03GKONdTWUyD+jjwf7Wr+djc=;
	b=RyxRFPUidPMHvjyGdCmJvW6DeJ3rFpqQS5Gy5F3Jr339IB9vvQLo/mYG6AaEm1RuDmPtA1
	R0c5c2I9W/GBCGnkBgH67UEkNYfTetiZsX21gnPGF1NTAr6jkSqO8r6TOygNfOkNvVY97r
	i3XA8WGsaHTAv7OtWAjic7o1b2/Ir0U=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=akBM+G0o;
	spf=pass (imf10.hostedemail.com: domain of 3ixsaawoKCIox7v28uv721u22uzs.q20zw18B-00y9oqy.25u@flex--jthoughton.bounces.google.com designates 209.85.216.69 as permitted sender) smtp.mailfrom=3ixsaawoKCIox7v28uv721u22uzs.q20zw18B-00y9oqy.25u@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso517853a91.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873100; x=1797477900; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/XFgX6MkbZoRAELA0WK03GKONdTWUyD+jjwf7Wr+djc=;
        b=akBM+G0olzDpvaeJIB5zM9BKgAgK6xYvkVWtRMn1OUKLj8kCNBfjJ1h3SwE+5ucPGE
         XA0mTTZUQy0KhEM/uMbA+GGrqngNeYY0lZYdcen3rP+wt1oOvnuBYkGfhIrmnda/dqQ6
         i4mSfAtFN0Xv2snSHtaXzfku8xI579Kk2cbc6ozjRK0oZqNDsYtQh8uwXtEVjhYcPwCE
         sN3wcPw4oZAR7D0B9KNbqOBc6E/fP/2pdnSvbdRAy0q1oxr2gooWcfj7PqDsw4cZxPTm
         tp9b5qHxLK8FGW5nnrk603CoHLy5gmV65LWLH1AmxUWR+MkbsJTMAqnYa3Xh3Cw21RJQ
         uRAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873100; x=1797477900;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/XFgX6MkbZoRAELA0WK03GKONdTWUyD+jjwf7Wr+djc=;
        b=FhUgQ0w1I+McVxNj1FTXRefJVTJZTCGa8gnj4GPaAq+/I+hpR8BcyVGVZ7eGUxBttS
         uWC6nG1AL0HUOI65hZbrIP3NogT2nccEAq8+3iGek7u9wmixLPKak6T097jCwsvB0vf+
         YkDqlShc7rRpHOEG2UuSRVcTFhJnL9mDMvUCfn/suFpTfs06hDxsEa8x9VCFLhgOS8dC
         avjF5IVcWJSAo3qP/sGosF+mOBh1wBxZd9gZhCg86RY6FQZrWPf2aA8dzlBuMPIfvGXF
         Dv8xuMghIsbvh2rjgONaJTk7xT+7GpgPu8wDiLlND3WSU28xxgW3hafekMQz+AShL2Fu
         1abw==
X-Forwarded-Encrypted: i=1; AL+hErGCKTLoeqxpni7JGFGD11s0C78ZV62HSZ9Jx3I59pAiPUlljW4yz0m9saA+Y5y+43HL+2tAIIOOAA==@kvack.org
X-Gm-Message-State: AB4q+uGO+IGjV0SG62cvwGk/NQA6tu+7M6ezGs0VDnWfyf0JbPfqw7No
	eDZSEU9fIqwdVrW7lPw0VMSr8uZHNPqj7OLXHguDlpHpfDyW12gImmrUFm8+o0uGQNUrgfVXtWw
	yxmFOKrJxd9k6grHtJ9inUQ==
X-Received: from pjbpm14.prod.google.com ([2002:a17:90b:3c4e:b0:3b4:2165:2e77])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4fca:b0:3b0:a1c6:95ae with SMTP id 98e67ed59e1d1-3b89cffaf09mr799522a91.31.1796873099985;
 Wed, 09 Dec 2026 19:24:59 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:22 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-15-jthoughton@google.com>
Subject: [RFC PATCH v5 14/18] hugetlb_vmemmap: Use vmemmap_update_pmd for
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
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 52293C0015
X-Rspam-User:
X-Stat-Signature: do546ntpa99dswch8dr6scmcgs6at9wc
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796873101-664654
X-HE-Meta: U2FsdGVkX1+pIy2E4FD/SctJsH40OvOzOXtWwS347Qb0HReFkcP6fkTPB81GI17kNEa4VyhyXqKGyE3lZS2mqhCm87FnpGF42U9VTzZ+I4GnJQ8X2iwPhetJI4NRlxqwJbTl1GA5mQtETB3w1EImjL0gZFimncW8hd841NFjAoQ1xQSsYmlvm1ceLgAA72YVKO0zf32F5mkQKxHrrczL+8k7Rz48vS7t6lRCmgOVD/6ccw4K2Oz3NJ8oexa1bn37t+ZAxqXNjKCJwhH5VKubi8d/bn5qQocFi2kp2Dk3aNNWwYt6fDfDQCnqSjhEA5R0P4S/f8BZ7yp6BRjdJIgeov85Hdyoosr2xwazhe3XMQEEOP3ZpuJx3vkJsU3Da540XzFLdkgxVijy6uOQhEMwiuSFD+kyvms0LiXaXm7EkZqWdCwNT3NhmHPB3L1Rmjdfubv5P4L3/1fB0xPt/WC/RR0js20bsFlEcec9f0mVv5O8td8jNwwjtoXfe4SAaqBF54PklWg+xjpYw5yC0u+5NPNl3/N2usm2xDwxjUtz8JJVODvAdqR4xoS6vnrYd8VpUcvLuAB90tqz6RVXMRxUYPsDhpcP7E4jJFkftlDoZU+DGgbN7ZxUdU1qWMGQaKhltYhYP9PDEKYxFEPOzjjiRfzn+ri+Fx9dl4MI7d0fuAXQBSpZkT1NSx8dSvyysVIRlrIxcBKz3SAjKNnWws0fuJstNipgSSiIo4kztqisYdInRanw1evrB61CWhkkLyQkiPQt/6cseZwQuELgOdVv2BILFNOKWKFCHhKU6x7NDoRc160KCd87Uv9y3HHBKKx+bJaeC4VuCUg5oYWiKCUOA2KkxpXhzgJnWXQ8lXFhplbL/hlY7UcVnk29zxp0jhdvfL1U7mlJkLoulaaNuEZBtEEVY/t4PBuCKbKwGFP/fiZ2Jd38ZkiGnUtSOm/Fo5yCcHpWWuVplw82QDsHclU
 Xq7pMnqx
 tEFUXDiTCKNsh3tcuen+DABQynPB6ZcnVROBqttJLotOPTYmZvfxC0VXOMNa2cb4fsNeUPSBNy2iYyYwnxwaA7IuZ/LdpWZZYPIRSidyKzMdxPlzbbRnXci+4AP2HRAaQby9hfWzdMBOCo6eZ5h8lzSjt7krPKWpkNUAiMtJx5ud2GT0pghASde7KNxIfpcs/+wd8FY1u5hCmugeE6kjROl0A2FoKNlE+8+g6huQ8MXFY15AeAXOpaeqVIANaWMYm80y8MyE5uF27LOPrWUmiaF0I0ax1z9MSxMATmFccQGM7XCij8z+LKVUtb3FM+gcpCZarRLYD/A8smJSJPsO3HLEifj+pZSUHym7rCjpnOh5fEo3BthpI0GwzsRHzke1M3K54W2YXrrKN8ZDbpEAsbUCrebWM8ma2TxrwbeF4HOz2AHUAzwohGCDbw5r2jtyhlfNm3/o1Ovoa1pW2xlwZUgf56LfSTAWCzaZ4rQzVmzSvPsnClhqfFqo3cRPyVrYvXRa+GBGuEMGS4nagdMNGZ175YuSCl3VattgjzEJErWyIK7gkdgEPZwvnHJUqoTqnoDsqt6vEOXMf4Os0Knq04A2eP3kSdKyYpmb/gKgbhFHUkCmkcz+bRr35w1sWzgRqDrBUB0pQYGcghxlR22UFQe1khYPh+IljOcoweBjI/+DNDRp4Q7SPEDDlo/obk6+k1SmZOYGtGjIG+C2AZiUfFgwBvToD1huogdMR24yE7HWPCgZMGCYUXiQ+dp7T1/zsLhV9AqRzkWkGPxopJyqgLz/eduZtPJI9Ua2nvIcoxNBsJ1fGk9crcC3kIvFx5Glpum8+Uf5Dd8craHUWQ6tZKwoQkogOPNjpqCO0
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
 include/linux/pgalloc.h          | 27 +++++++++++++++++++++++++++
 mm/hugetlb_vmemmap.c             | 21 ++++++++++++++-------
 3 files changed, 50 insertions(+), 7 deletions(-)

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
index 9174fa59bbc5..eb71141af306 100644
--- a/include/linux/pgalloc.h
+++ b/include/linux/pgalloc.h
@@ -26,4 +26,31 @@
 			arch_sync_kernel_mappings(addr, addr);		\
 	} while (0)
 
+#if defined(CONFIG_MMU) && !defined(vmemmap_update_pmd)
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
+ * override this function. It is called with init_mm.page_table_lock held,
+ * so it must not sleep.
+ *
+ * Return: 0 on success, or a negative error code if the PMD could not be
+ * updated, in which case it must be left unchanged.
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
index 5033dc23cada..9d91d1717a87 100644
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
 
 static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
-- 
2.56.1.987.g2ec0ab4260-goog


