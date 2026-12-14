Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4B77606A6A7
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VL3N3rY1
Received: by kanga.kvack.org (Postfix)
	id B66686B05B5; Mon, 14 Dec 2026 11:42:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3E656B05B6; Mon, 14 Dec 2026 11:42:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A82696B05B7; Mon, 14 Dec 2026 11:42:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7F7D06B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:42:23 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 187361C3CAD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:23 +0000 (UTC)
X-FDA: 85543156566.23.D4B22EE
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf31.hostedemail.com (Postfix) with ESMTP id 375F420013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:21 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=VL3N3rY1;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf31.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797266541;
	b=MiXqK87ip5xcFcvGj5k6x5G2kj8sxdGCBcIdd6C7R9lSl/4+9gJPeFSZMaJ6z12tsIyF87
	i128elHZjtdJTx0GD7UbteThwZj1ClmwAJWcDuj61eeV70SPgro68s7C2wldPGWDbl1lNP
	6MkNq7YVI8ruFsr+0t0EaAGbStuU8fU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266541;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QletNwN0WqBQXn+6QqaQXtNrAbcWjiq575x3PQ2yUoA=;
	b=3EDb0uFwcvYTKluOeZv2XMwoHomsjzIrXegk83seVo14zzzG9RAP6j0e2Q8HFVkJWBiEiz
	nhgraCU/YhqxyFZ07npnIXAJAiltHbsWNBZ8iUCGicfFp+nRXyvpKa+osClPPTcqN49vLy
	vG9u76Sfa68s17DgCsaozTlUkXD+Ej0=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=VL3N3rY1;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf31.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A27681476;
	Mon, 14 Dec 2026 08:42:17 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C60EC3F628;
	Mon, 14 Dec 2026 08:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266540; bh=7Pf/7iXxDUm3G0syGdoYDxaFQfIBzo3ljgqTMhYSr2Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VL3N3rY1WJ5flrLoLK6O7nHngdUvkN/uNMhqPVDpE0iOKKlWO5N5g/Yn/2c7Wrnvj
	 X8M0QNzWtDycJPdLkR4f1NCXBjN+ERq+flLRGHmXc8yHngkQwDOy5D33nlJWorPfJb
	 OajR7nL1cSZ8gyQria30P6IVByGJXPkU9ZTB5xzI=
From: Ryan Roberts <ryan.roberts@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	Linu Cherian <linu.cherian@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v1 03/14] mm: synchronize pending TLB flushes before installing page tables
Date: Mon, 14 Dec 2026 16:41:43 +0000
Message-ID: <20261214164156.176202-4-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 465torqipbtjegiu3rjzqxe6nd3zxc8u
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 375F420013
X-HE-Tag: 1797266541-173256
X-HE-Meta: U2FsdGVkX18nhwTBGl0wtpIT7mPlrR1sCDZLMhzb3ivtP5inRMyRnJJqKeRnR09C0/FwfD9bBF04OKH6aw38QQtfXDuJkrD/cGxX9mJ254ekGW4VyVZ4EQnbfA5TjE1a9TwROZ3JkHVly0i72J6Un9vnfJSaN9gPEJp2ZpuFf+38fmUwAs8mQPVt0qwmWSzsPxR0Oufci0AHf08QrOmCj/6W/QaQmEgp78N0o1r3rHegELkHvj4JkMT/Su1Eg94farIRp/3u2tpKSP87BCeiTpEZadId3fhNzo4d2WWQFO7SJcDLRcfezmVqmpqjaTfrizVW9fFMiMtF6y8A3GYLm7xR8M6orXTJgLQ7NvJ7vTpFZWjcUsqb5rogdzQD/bDGHOAhVwQmgJckDf2xWTdnaU0hWJK3JDBde36V5YlgK4wEAc4XJaD0NWNWxpMzi3nJsr8/wMBTTSfZy6YPSFOF5Uo3WS7EDKnOVJI1Abh0zqXTuGVog0O+jmUUf/1+DESE26ag+41+f4H1ZgvfUplMksvEA5KFxqWlDkrrAXzd7XsPD7mKUb/rxHAG6USnu7EC0vh+VEMUMSHRJ2HRi6NTEuqS13JPT9/AtYIM/C1fvGrIbbufqLOdUXxFB5Gnr0jq47V78afjJ23CsxttC+Jp5cDZh17VEvdJVQTTzipliPCT5pTI9244rm/UXmMEHJkgFLtzsixJp5CXvy/kieRGyBVuLOEA24z9RAr5i3g5ccIHNDKq/WyKlW56Bk1cCSejhbjqk6V+r22B4yQfz6OCw3vLwfCvntt70McHNiKAciEIeXv4UCPfdAcc+GB6HTrCRe3WNcx158xbRJj0ePH+VjiUZpG+fiydjsTKjazvxWtLu37n80LimgHQVNs2rzbVzdLe8BFNzm3BEQP5vOBlacGa8KG6Fg4ijI/s8Y/pytL+Zt7sXMhOunjZ0zLhDaqrQi7hqyrKFDBJunRWOAT
 9rs3BTLC
 o13upRc4fJqk91f25hou39yLjAygSW2O3we3u9fr6DAVGIRFKw4d6Bx1I9FoatrjC9iLJtOyuLnxsuiuw2CIWwRLkMn/JTTOlwIDr2GzJU/yzegTtF8o3BtbksgNrViqAX9FobA8h9xYyp7E7ZjECQMB6yeL3kryt6hllqFxUW9YiDfYPcfPBhVGZi+B0FInNTjnZEPl10SzTWKBRttF3u1jyTxjDV8UXR+5jqRLBzpSd+LGwye2Cxg24AuKJGdbQPXHi6ZdkCa5Djxsbk+sGhca8jXTlbGUysgDftjSih6jiTkPboqqvZFOuDCV5f+51fnbRgOKQE/zI5ZXDCmiaXTyp7Wciq5mXrJrLWTaW/yfu4iQkXJKvqLI4meQjG4GMNDUoGO0Jdux0JmI6jvn+p14sYyfTQhh3eVxfDbJq7/3rBig=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A PMD may be none while translations through its previous entry are
still cached. Zapping a huge PMD can leave its invalidation in an
mmu_gather after dropping the PMD lock. Reclaiming an empty PTE table
can similarly clear the PMD and defer the invalidation. Either way,
pmd_install() can acquire the lock and link a new PTE table before the
old translations have been invalidated.

For most architectures, this is not a problem (actually in general it
could lead to loss of coherency if different CPUs transiently translate
the same VA to different PAs, but I think the only way this particular
race can be triggered is via a syscall (e.g. MADV_DONTNEED) which
doesn't guarantee coherency if user space concurrently accesses the
memory the syscall is operating on).

But arm64 requires break-before-make (BBM) here (see R_WHZWS, Arm ARM
DDI 0487 M.c, D8.17.1).

Introduce ARCH_NEEDS_TLB_FLUSH_FOR_BBM and sync_tlb_flush_for_bbm(). If
the arch opts in, flush the mm if it has any pending tlb flushes when we
install the table. Apply the same check when linking a PMD table on
architectures that can zap a transparent huge PUD.

This could have been done more optimally if pmd_install() had the VMA
and VA, but it's a lot of churn to add those, so let's live with
flushing the whole mm here, on the assumption that installing a PTE
table is fairly rare, and racing a concurrent flush is even rarer.

Fixes: af07484863e0 ("ARM64: mm: THP support.")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 arch/Kconfig              |  8 ++++++++
 include/linux/mm_inline.h | 24 ++++++++++++++++++++++++
 mm/memory.c               |  3 +++
 3 files changed, 35 insertions(+)

diff --git a/arch/Kconfig b/arch/Kconfig
index 1163736de1f9..d06e2e264a05 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -1110,6 +1110,14 @@ config HAVE_ARCH_HUGE_VMALLOC
 	depends on HAVE_ARCH_HUGE_VMAP
 	bool
 
+config ARCH_NEEDS_TLB_FLUSH_FOR_BBM
+	bool
+	help
+	  For architectures like arm64, which require break-before-make
+	  semantics when changing a page-table entry. This ensures any pending
+	  TLB invalidation is completed before installing a replacement present
+	  page-table entry.
+
 config ARCH_WANT_HUGE_PMD_SHARE
 	bool
 
diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 034575d7c5ea..7009d24f7e1b 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -11,6 +11,10 @@
 #include <linux/leafops.h>
 #include <linux/page_idle.h>
 
+#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
+#include <asm/tlbflush.h>
+#endif
+
 /**
  * folio_is_file_lru - Should the folio be on a file LRU or anon LRU?
  * @folio: The folio to test.
@@ -821,6 +825,26 @@ static inline bool mm_tlb_flush_nested(const struct mm_struct *mm)
 	return atomic_read(&mm->tlb_flush_pending) > 1;
 }
 
+/**
+ * sync_tlb_flush_for_bbm() - Synchronize an address space for break-before-make
+ * @mm: Address space.
+ *
+ * A non-present page-table entry can still have a cached translation if the
+ * thread that cleared it dropped the page-table lock before flushing. On
+ * architectures requiring break-before-make, flush the whole mm before setting
+ * replacement ptes if the mm has a pending invalidation.
+ *
+ * Context: The caller must hold the page-table lock protecting the entries
+ * until the replacement is installed.
+ */
+static inline void sync_tlb_flush_for_bbm(struct mm_struct *mm)
+{
+#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
+	if (unlikely(mm_tlb_flush_pending(mm)))
+		flush_tlb_mm(mm);
+#endif
+}
+
 #ifdef CONFIG_MMU
 /*
  * Computes the pte marker to copy from the given source entry into dst_vma.
diff --git a/mm/memory.c b/mm/memory.c
index bf132a3bef2e..20a4b10a374e 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -427,6 +427,7 @@ void pmd_install(struct mm_struct *mm, pmd_t *pmd, pgtable_t *pte)
 	spinlock_t *ptl = pmd_lock(mm, pmd);
 
 	if (likely(pmd_none(*pmd))) {	/* Has another populated it ? */
+		sync_tlb_flush_for_bbm(mm);
 		mm_inc_nr_ptes(mm);
 		/*
 		 * Ensure all pte setup (eg. pte page lock and page clearing) are
@@ -7181,6 +7182,8 @@ int __pmd_alloc(struct mm_struct *mm, pud_t *pud, unsigned long address)
 
 	ptl = pud_lock(mm, pud);
 	if (!pud_present(*pud)) {
+		if (IS_ENABLED(CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD))
+			sync_tlb_flush_for_bbm(mm);
 		mm_inc_nr_pmds(mm);
 		smp_wmb(); /* See comment in pmd_install() */
 		pud_populate(mm, pud, new);
-- 
2.43.0


