Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD481606A330
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 09:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=juVBWi8J
Received: by kanga.kvack.org (Postfix)
	id D2F4D6B05B3; Tue, 29 Dec 2026 04:33:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D04836B05B4; Tue, 29 Dec 2026 04:33:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C1A6E6B05B5; Tue, 29 Dec 2026 04:33:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 90A676B05B3
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:33:04 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F3A82A08BE
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:33:03 +0000 (UTC)
X-FDA: 85596506646.28.1051AB7
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	by imf13.hostedemail.com (Postfix) with ESMTP id E865D2000F
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:33:00 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=juVBWi8J;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf13.hostedemail.com: domain of fangyu.yu@linux.alibaba.com designates 115.124.30.110 as permitted sender) smtp.mailfrom=fangyu.yu@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798536782;
	b=uJSb8BazO1DVuMPhp39+Pr31fXwHLpvMgkbwEQ5t/uNoPdB9sj7iyDTSy1MzoBchcFDQdt
	DaV3GDf1at3RDxL1o4L1oW0pmXGSTHTlDCMuPXE2Pw1c4TG/jlv5PZSv6EBkwTTt+UftiZ
	nhoegaNsNEZ6eT6ZRHxGAhq+IKHax7g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798536782;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zzeGdfhireM5bqWjKuGZ2cjcKcRFXKkNtAzlqMJVndM=;
	b=ugtEOUQ9ilGkfUSuLw4U484DUSID+W79LUFkZ99uwn28gJqZeZSEVrjcurxYfwIeH9xJq6
	8fEeZ4yKYhF54Vf4lkNMvaini28znC7i9OUSQCo7Rovu0N3l2uRnxirHT/LARu0ZbNPFaZ
	uI3JOD1cOb78QeU5spvT8xWYSvfxE7Y=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=juVBWi8J;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf13.hostedemail.com: domain of fangyu.yu@linux.alibaba.com designates 115.124.30.110 as permitted sender) smtp.mailfrom=fangyu.yu@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798536778; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=zzeGdfhireM5bqWjKuGZ2cjcKcRFXKkNtAzlqMJVndM=;
	b=juVBWi8JsfO4ZPtiWckIoq0KMIuz6OSeL3YIaHK1Dw2glYm6PkCEVK6xp8zaxj0u54n6zayoB89UJZnHItEHWO92NmvodQULaJU2tkzZMPFVyshLVvUVG+YChMGT6m2WMgHvubGBuz+GdqDv2DPFpN3EOv2pJw5y78+EUGkZ9/k=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XJ28FjL_1798536774;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XJ28FjL_1798536774 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 17:32:55 +0800
From: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	anup@brainfault.org
Cc: david@kernel.org,
	muchun.song@linux.dev,
	jszhang@kernel.org,
	akpm@linux-foundation.org,
	rppt@kernel.org,
	fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Subject: [RFC PATCH 2/3] riscv: mm: Mark shared linear map table pointers global
Date: Tue, 29 Dec 2026 17:32:48 +0800
Message-Id: <20261229093249.78801-3-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
References: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 1ru8opd3ws943w9zefiqk56pjhqonsxi
X-Rspamd-Queue-Id: E865D2000F
X-HE-Tag: 1798536780-36263
X-HE-Meta: U2FsdGVkX1+XbF3ozNYvEPvrW2v/0E/rmyy0x2l269sT0tfRcqEYKHWxkUgCgq4hgKvy/uyg4VW44S9AIWJV0Bi/IGr27eJyG1ETnJd/zHvENaKcfNsH/ciu2fH0+fBrb2qyaB7SygLKbJ9Srl/nQIVxid0SJUoTIp+zdHUo6Q8kwgYCcQLHrK/uRf5ADv5CUisPTayCCJKf6WE82cHCSfaFn7Z4j/lHlrYf/wJQZhfIqxGPy6sP/npoj1Sep2mgPdW1kE7+4TQeAaA8lByY2TyCAJpagjN9V19JFgORBuIDEnpyR6wL6qpjs+Vtsvdu2HAyC/zhmcO0EbxKh6ug7hhDx9TgQBDZB/nU0gxBp2BNbiNCjUovGa9RUGeK8FT09x+8EjsbRHk4mMNdIW09iHPrcfGz57A6opz0LyHgBm1O54H0sujvN1SqganGgCobOPzk+VIlcLw+fVNgijXWs+zv6p8x67siod8nkM4Qg0kNBSm/7a8kQyCR03s84CZSEt3TR7FFFaxfCRAvbZuogNDELmTc0dxAZj28KV6kJM1DnlSFHV8+R6oaV/bsLY98iViUCIo3OkGIS8yRyjc8L7SqDXNPOb7OWq/9QdWxisyrv7yaP2pKtVKwrM+P5v2kH+zpzRzyRunsLzlvPfoMmKGNQFQR81/D2B+uz5GKFvrOGf+XQ0o0LngBZ18kPSHTdNzyHVD+Htn5dYpFPBMPD5rjmsDewIAEbeqhvmUaioQuJW/eLHQGk8o0esl/1AV0yqEntsj+aTKMoxRdOfP3y2iiHP5u2Ia01sjk9FbNixv9VlHn+6yDD1iLnkbIIoelbCom5PZLeXWfiSHARuYqy8fTTG2reHjhhg0pxPq0XJYcewAc29s4cSajezSqZ8OYmF1X55xrXGbIccCAqBf/9pxRNrzqWWU7Eym5fMdamXfvHaybXSy3NN1s/GNn9psmgNvixFh6XIidX31AodK
 Y1WPym1I
 0HJC6VflgPtj0HlGiIKG8t167DQCXzue2hOo2swh5lxwgKbfppyCE/LG+Hn0O/gKYVitUqDPNhiKNnrpTYAshtgRpMagT6dXl1O7P0kg+l8Lpx2ZgNG5Lfs0uZbZnB63IiXbUxXgpoFrOLBENn/lHLMeoXbaKf2WHs8PDqr9yNMnVui4Y1qHmfuJHBOcXsbUWtyZ9Di2OjBHCvJB+G9j7n6TSgFyUj+B6wXkBSVTTv5oVtW9ibHlH++HcmQy57HC/00WSGTb0V4XoPZ1Pz2x/pJYh5ANs7tmKOdI/23jaaKnkLftu/y9guZt2S2o3xVB67sk8OH9j5z1LGOvuEOw6aTdt2KGHMfKZwadSfBoqT1hiWUv9TXmKElprpzXIU9j5XqT5NkLLrG3kr9KAdEWvsMGxBg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The linear map is shared by all address spaces and already uses
global leaves. A page walker that caches non-leaf entries by ASID
can still fetch the same table pointers after an address space
switch. Which pointer helps depends on the leaf size and which
levels the walker retains.

With CONFIG_RISCV_NONLEAF_G, set G when creating a table pointer
at any active level of the linear map. Apply the same rule when
splitting a global PUD or PMD leaf. Leave existing pointers alone.

G covers every translation below the pointer. Check both ends of
the entry against the linear map and exclude the KASAN shadow.
On Sv57 the nominal linear map extends one PGD slot into the
shadow. Also require a present global leaf and an explicit linear
map request, since EFI can use the same VA in a separate root.

Signed-off-by: Fangyu Yu (XuanTie) <fangyu.yu@linux.alibaba.com>
---
 arch/riscv/mm/init.c             | 94 +++++++++++++++++++-------------
 arch/riscv/mm/pageattr.c         | 10 +++-
 arch/riscv/mm/pgtable-internal.h | 40 ++++++++++++++
 3 files changed, 105 insertions(+), 39 deletions(-)
 create mode 100644 arch/riscv/mm/pgtable-internal.h

diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index 3d4b5ebd89aa..836c49d31252 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -41,6 +41,7 @@
 #include <asm/tlbflush.h>
 
 #include "../kernel/head.h"
+#include "pgtable-internal.h"
 
 #if defined(CONFIG_64BIT) && defined(CONFIG_MMU)
 DECLARE_BITMAP(new_valid_map_cpus, NR_CPUS);
@@ -501,7 +502,8 @@ static phys_addr_t __meminit alloc_pmd_late(uintptr_t va)
 
 static void __meminit create_pmd_mapping(pmd_t *pmdp,
 					 uintptr_t va, phys_addr_t pa,
-					 phys_addr_t sz, pgprot_t prot)
+					 phys_addr_t sz, pgprot_t prot,
+					 enum kernel_map_type type)
 {
 	pte_t *ptep;
 	phys_addr_t pte_phys;
@@ -514,8 +516,10 @@ static void __meminit create_pmd_mapping(pmd_t *pmdp,
 	}
 
 	if (pmd_none(pmdp[pmd_idx])) {
+		pgprot_t table_prot = kernel_table_prot(type, va, PMD_SIZE, prot);
+
 		pte_phys = pt_ops.alloc_pte(va);
-		pmdp[pmd_idx] = pfn_pmd(PFN_DOWN(pte_phys), PAGE_TABLE);
+		pmdp[pmd_idx] = pfn_pmd(PFN_DOWN(pte_phys), table_prot);
 		ptep = pt_ops.get_pte_virt(pte_phys);
 		memset(ptep, 0, PAGE_SIZE);
 	} else {
@@ -603,7 +607,8 @@ static phys_addr_t __meminit alloc_p4d_late(uintptr_t va)
 }
 
 static void __meminit create_pud_mapping(pud_t *pudp, uintptr_t va, phys_addr_t pa, phys_addr_t sz,
-					 pgprot_t prot)
+					 pgprot_t prot,
+					 enum kernel_map_type type)
 {
 	pmd_t *nextp;
 	phys_addr_t next_phys;
@@ -616,8 +621,10 @@ static void __meminit create_pud_mapping(pud_t *pudp, uintptr_t va, phys_addr_t
 	}
 
 	if (pud_val(pudp[pud_index]) == 0) {
+		pgprot_t table_prot = kernel_table_prot(type, va, PUD_SIZE, prot);
+
 		next_phys = pt_ops.alloc_pmd(va);
-		pudp[pud_index] = pfn_pud(PFN_DOWN(next_phys), PAGE_TABLE);
+		pudp[pud_index] = pfn_pud(PFN_DOWN(next_phys), table_prot);
 		nextp = pt_ops.get_pmd_virt(next_phys);
 		memset(nextp, 0, PAGE_SIZE);
 	} else {
@@ -625,11 +632,12 @@ static void __meminit create_pud_mapping(pud_t *pudp, uintptr_t va, phys_addr_t
 		nextp = pt_ops.get_pmd_virt(next_phys);
 	}
 
-	create_pmd_mapping(nextp, va, pa, sz, prot);
+	create_pmd_mapping(nextp, va, pa, sz, prot, type);
 }
 
 static void __meminit create_p4d_mapping(p4d_t *p4dp, uintptr_t va, phys_addr_t pa, phys_addr_t sz,
-					 pgprot_t prot)
+					 pgprot_t prot,
+					 enum kernel_map_type type)
 {
 	pud_t *nextp;
 	phys_addr_t next_phys;
@@ -642,8 +650,10 @@ static void __meminit create_p4d_mapping(p4d_t *p4dp, uintptr_t va, phys_addr_t
 	}
 
 	if (p4d_val(p4dp[p4d_index]) == 0) {
+		pgprot_t table_prot = kernel_table_prot(type, va, P4D_SIZE, prot);
+
 		next_phys = pt_ops.alloc_pud(va);
-		p4dp[p4d_index] = pfn_p4d(PFN_DOWN(next_phys), PAGE_TABLE);
+		p4dp[p4d_index] = pfn_p4d(PFN_DOWN(next_phys), table_prot);
 		nextp = pt_ops.get_pud_virt(next_phys);
 		memset(nextp, 0, PAGE_SIZE);
 	} else {
@@ -651,7 +661,7 @@ static void __meminit create_p4d_mapping(p4d_t *p4dp, uintptr_t va, phys_addr_t
 		nextp = pt_ops.get_pud_virt(next_phys);
 	}
 
-	create_pud_mapping(nextp, va, pa, sz, prot);
+	create_pud_mapping(nextp, va, pa, sz, prot, type);
 }
 
 #define pgd_next_t		p4d_t
@@ -661,12 +671,6 @@ static void __meminit create_p4d_mapping(p4d_t *p4dp, uintptr_t va, phys_addr_t
 #define get_pgd_next_virt(__pa)	(pgtable_l5_enabled() ?			\
 		pt_ops.get_p4d_virt(__pa) : (pgd_next_t *)(pgtable_l4_enabled() ? \
 		pt_ops.get_pud_virt(__pa) : (pud_t *)pt_ops.get_pmd_virt(__pa)))
-#define create_pgd_next_mapping(__nextp, __va, __pa, __sz, __prot)	\
-				(pgtable_l5_enabled() ?			\
-		create_p4d_mapping(__nextp, __va, __pa, __sz, __prot) : \
-				(pgtable_l4_enabled() ?			\
-		create_pud_mapping((pud_t *)__nextp, __va, __pa, __sz, __prot) :	\
-		create_pmd_mapping((pmd_t *)__nextp, __va, __pa, __sz, __prot)))
 #define fixmap_pgd_next		(pgtable_l5_enabled() ?			\
 		(uintptr_t)fixmap_p4d : (pgtable_l4_enabled() ?		\
 		(uintptr_t)fixmap_pud : (uintptr_t)fixmap_pmd))
@@ -677,16 +681,13 @@ static void __meminit create_p4d_mapping(p4d_t *p4dp, uintptr_t va, phys_addr_t
 #define pgd_next_t		pte_t
 #define alloc_pgd_next(__va)	pt_ops.alloc_pte(__va)
 #define get_pgd_next_virt(__pa)	pt_ops.get_pte_virt(__pa)
-#define create_pgd_next_mapping(__nextp, __va, __pa, __sz, __prot)	\
-	create_pte_mapping(__nextp, __va, __pa, __sz, __prot)
 #define fixmap_pgd_next		((uintptr_t)fixmap_pte)
-#define create_p4d_mapping(__pmdp, __va, __pa, __sz, __prot) do {} while(0)
-#define create_pud_mapping(__pmdp, __va, __pa, __sz, __prot) do {} while(0)
-#define create_pmd_mapping(__pmdp, __va, __pa, __sz, __prot) do {} while(0)
+#define create_pmd_mapping(...) do { } while (0)
 #endif /* __PAGETABLE_PMD_FOLDED */
 
-void __meminit create_pgd_mapping(pgd_t *pgdp, uintptr_t va, phys_addr_t pa, phys_addr_t sz,
-				  pgprot_t prot)
+static void __meminit __create_pgd_mapping(pgd_t *pgdp, uintptr_t va, phys_addr_t pa,
+					   phys_addr_t sz, pgprot_t prot,
+					   enum kernel_map_type type)
 {
 	pgd_next_t *nextp;
 	phys_addr_t next_phys;
@@ -699,8 +700,10 @@ void __meminit create_pgd_mapping(pgd_t *pgdp, uintptr_t va, phys_addr_t pa, phy
 	}
 
 	if (pgd_val(pgdp[pgd_idx]) == 0) {
+		pgprot_t table_prot = kernel_table_prot(type, va, PGDIR_SIZE, prot);
+
 		next_phys = alloc_pgd_next(va);
-		pgdp[pgd_idx] = pfn_pgd(PFN_DOWN(next_phys), PAGE_TABLE);
+		pgdp[pgd_idx] = pfn_pgd(PFN_DOWN(next_phys), table_prot);
 		nextp = get_pgd_next_virt(next_phys);
 		memset(nextp, 0, PAGE_SIZE);
 	} else {
@@ -708,7 +711,22 @@ void __meminit create_pgd_mapping(pgd_t *pgdp, uintptr_t va, phys_addr_t pa, phy
 		nextp = get_pgd_next_virt(next_phys);
 	}
 
-	create_pgd_next_mapping(nextp, va, pa, sz, prot);
+#ifdef __PAGETABLE_PMD_FOLDED
+	create_pte_mapping(nextp, va, pa, sz, prot);
+#else
+	if (pgtable_l5_enabled())
+		create_p4d_mapping(nextp, va, pa, sz, prot, type);
+	else if (pgtable_l4_enabled())
+		create_pud_mapping((pud_t *)nextp, va, pa, sz, prot, type);
+	else
+		create_pmd_mapping((pmd_t *)nextp, va, pa, sz, prot, type);
+#endif
+}
+
+void __meminit create_pgd_mapping(pgd_t *pgdp, uintptr_t va, phys_addr_t pa, phys_addr_t sz,
+				  pgprot_t prot)
+{
+	__create_pgd_mapping(pgdp, va, pa, sz, prot, KERNEL_MAP_DEFAULT);
 }
 
 static uintptr_t __meminit best_map_size(phys_addr_t pa, uintptr_t va, phys_addr_t size)
@@ -860,18 +878,18 @@ static __init void set_satp_mode(uintptr_t dtb_pa)
 
 	create_p4d_mapping(early_p4d,
 			set_satp_mode_pmd, (uintptr_t)early_pud,
-			P4D_SIZE, PAGE_TABLE);
+			P4D_SIZE, PAGE_TABLE, KERNEL_MAP_DEFAULT);
 	create_pud_mapping(early_pud,
 			   set_satp_mode_pmd, (uintptr_t)early_pmd,
-			   PUD_SIZE, PAGE_TABLE);
+			   PUD_SIZE, PAGE_TABLE, KERNEL_MAP_DEFAULT);
 	/* Handle the case where set_satp_mode straddles 2 PMDs */
 	create_pmd_mapping(early_pmd,
 			   set_satp_mode_pmd, set_satp_mode_pmd,
-			   PMD_SIZE, PAGE_KERNEL_EXEC);
+			   PMD_SIZE, PAGE_KERNEL_EXEC, KERNEL_MAP_DEFAULT);
 	create_pmd_mapping(early_pmd,
 			   set_satp_mode_pmd + PMD_SIZE,
 			   set_satp_mode_pmd + PMD_SIZE,
-			   PMD_SIZE, PAGE_KERNEL_EXEC);
+			   PMD_SIZE, PAGE_KERNEL_EXEC, KERNEL_MAP_DEFAULT);
 retry:
 	if (!is_vaddr_valid(set_satp_mode_pmd))
 		goto out;
@@ -961,9 +979,9 @@ static void __init create_fdt_early_page_table(uintptr_t fix_fdt_va,
 				   pa, MAX_FDT_SIZE, PAGE_KERNEL);
 	} else {
 		create_pmd_mapping(fixmap_pmd, fix_fdt_va,
-				   pa, PMD_SIZE, PAGE_KERNEL);
+				   pa, PMD_SIZE, PAGE_KERNEL, KERNEL_MAP_DEFAULT);
 		create_pmd_mapping(fixmap_pmd, fix_fdt_va + PMD_SIZE,
-				   pa + PMD_SIZE, PMD_SIZE, PAGE_KERNEL);
+				   pa + PMD_SIZE, PMD_SIZE, PAGE_KERNEL, KERNEL_MAP_DEFAULT);
 	}
 
 	dtb_early_va = (void *)fix_fdt_va + (dtb_pa & (PMD_SIZE - 1));
@@ -1137,24 +1155,26 @@ asmlinkage void __init setup_vm(uintptr_t dtb_pa)
 	/* Setup fixmap P4D and PUD */
 	if (pgtable_l5_enabled())
 		create_p4d_mapping(fixmap_p4d, FIXADDR_START,
-				   (uintptr_t)fixmap_pud, P4D_SIZE, PAGE_TABLE);
+				   (uintptr_t)fixmap_pud, P4D_SIZE, PAGE_TABLE, KERNEL_MAP_DEFAULT);
 	/* Setup fixmap PUD and PMD */
 	if (pgtable_l4_enabled())
 		create_pud_mapping(fixmap_pud, FIXADDR_START,
-				   (uintptr_t)fixmap_pmd, PUD_SIZE, PAGE_TABLE);
+				   (uintptr_t)fixmap_pmd, PUD_SIZE, PAGE_TABLE, KERNEL_MAP_DEFAULT);
 	create_pmd_mapping(fixmap_pmd, FIXADDR_START,
-			   (uintptr_t)fixmap_pte, PMD_SIZE, PAGE_TABLE);
+			   (uintptr_t)fixmap_pte, PMD_SIZE, PAGE_TABLE, KERNEL_MAP_DEFAULT);
 	/* Setup trampoline PGD and PMD */
 	create_pgd_mapping(trampoline_pg_dir, kernel_map.virt_addr,
 			   trampoline_pgd_next, PGDIR_SIZE, PAGE_TABLE);
 	if (pgtable_l5_enabled())
 		create_p4d_mapping(trampoline_p4d, kernel_map.virt_addr,
-				   (uintptr_t)trampoline_pud, P4D_SIZE, PAGE_TABLE);
+				   (uintptr_t)trampoline_pud, P4D_SIZE,
+				   PAGE_TABLE, KERNEL_MAP_DEFAULT);
 	if (pgtable_l4_enabled())
 		create_pud_mapping(trampoline_pud, kernel_map.virt_addr,
-				   (uintptr_t)trampoline_pmd, PUD_SIZE, PAGE_TABLE);
+				   (uintptr_t)trampoline_pmd, PUD_SIZE,
+				   PAGE_TABLE, KERNEL_MAP_DEFAULT);
 	create_pmd_mapping(trampoline_pmd, kernel_map.virt_addr,
-			   kernel_map.phys_addr, PMD_SIZE, PAGE_KERNEL_EXEC);
+			   kernel_map.phys_addr, PMD_SIZE, PAGE_KERNEL_EXEC, KERNEL_MAP_DEFAULT);
 #else
 	/* Setup trampoline PGD */
 	create_pgd_mapping(trampoline_pg_dir, kernel_map.virt_addr,
@@ -1215,8 +1235,8 @@ static void __meminit create_linear_mapping_range(phys_addr_t start, phys_addr_t
 		map_size = fixed_map_size ? fixed_map_size :
 					    best_map_size(pa, va, end - pa);
 
-		create_pgd_mapping(swapper_pg_dir, va, pa, map_size,
-				   pgprot ? *pgprot : pgprot_from_va(va));
+		__create_pgd_mapping(swapper_pg_dir, va, pa, map_size,
+				     pgprot ? *pgprot : pgprot_from_va(va), KERNEL_MAP_LINEAR);
 	}
 }
 
diff --git a/arch/riscv/mm/pageattr.c b/arch/riscv/mm/pageattr.c
index 5b3cf326455d..a4e6f91c33fa 100644
--- a/arch/riscv/mm/pageattr.c
+++ b/arch/riscv/mm/pageattr.c
@@ -10,6 +10,8 @@
 #include <asm/bitops.h>
 #include <asm/set_memory.h>
 
+#include "pgtable-internal.h"
+
 struct pageattr_masks {
 	pgprot_t set_mask;
 	pgprot_t clear_mask;
@@ -112,9 +114,11 @@ static int __split_linear_mapping_pmd(pud_t *pudp,
 			struct page *pte_page;
 			unsigned long pfn = _pmd_pfn(pmdp_get(pmdp));
 			pgprot_t prot = __pgprot(pmd_val(pmdp_get(pmdp)) & ~_PAGE_PFN_MASK);
+			pgprot_t table_prot;
 			pte_t *ptep_new;
 			int i;
 
+			table_prot = kernel_table_prot(KERNEL_MAP_LINEAR, vaddr, PMD_SIZE, prot);
 			pte_page = alloc_page(GFP_KERNEL);
 			if (!pte_page)
 				return -ENOMEM;
@@ -125,7 +129,7 @@ static int __split_linear_mapping_pmd(pud_t *pudp,
 
 			smp_wmb();
 
-			set_pmd(pmdp, pfn_pmd(page_to_pfn(pte_page), PAGE_TABLE));
+			set_pmd(pmdp, pfn_pmd(page_to_pfn(pte_page), table_prot));
 		}
 	} while (pmdp++, vaddr = next, vaddr != end);
 
@@ -152,9 +156,11 @@ static int __split_linear_mapping_pud(p4d_t *p4dp,
 			struct page *pmd_page;
 			unsigned long pfn = _pud_pfn(pudp_get(pudp));
 			pgprot_t prot = __pgprot(pud_val(pudp_get(pudp)) & ~_PAGE_PFN_MASK);
+			pgprot_t table_prot;
 			pmd_t *pmdp_new;
 			int i;
 
+			table_prot = kernel_table_prot(KERNEL_MAP_LINEAR, vaddr, PUD_SIZE, prot);
 			pmd_page = alloc_page(GFP_KERNEL);
 			if (!pmd_page)
 				return -ENOMEM;
@@ -166,7 +172,7 @@ static int __split_linear_mapping_pud(p4d_t *p4dp,
 
 			smp_wmb();
 
-			set_pud(pudp, pfn_pud(page_to_pfn(pmd_page), PAGE_TABLE));
+			set_pud(pudp, pfn_pud(page_to_pfn(pmd_page), table_prot));
 		}
 
 		ret = __split_linear_mapping_pmd(pudp, vaddr, next);
diff --git a/arch/riscv/mm/pgtable-internal.h b/arch/riscv/mm/pgtable-internal.h
new file mode 100644
index 000000000000..3742dc048ad5
--- /dev/null
+++ b/arch/riscv/mm/pgtable-internal.h
@@ -0,0 +1,40 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _RISCV_MM_PGTABLE_INTERNAL_H
+#define _RISCV_MM_PGTABLE_INTERNAL_H
+
+#include <linux/pgtable.h>
+#include <asm/kasan.h>
+
+#ifdef CONFIG_MMU
+enum kernel_map_type {
+	KERNEL_MAP_DEFAULT,
+	KERNEL_MAP_LINEAR,
+};
+
+static inline pgprot_t kernel_table_prot(enum kernel_map_type type,
+					 unsigned long va, unsigned long size,
+					 pgprot_t prot)
+{
+#ifdef CONFIG_RISCV_NONLEAF_G
+	unsigned long flags = pgprot_val(prot);
+	unsigned long start = va & ~(size - 1);
+	unsigned long last = va | (size - 1);
+
+	if (!(flags & _PAGE_PRESENT) || !(flags & _PAGE_GLOBAL) ||
+	    !(flags & _PAGE_LEAF) || (flags & _PAGE_USER))
+		return PAGE_TABLE;
+
+	/*
+	 * G applies to all descendants. Require the entire entry to lie
+	 * within the linear map and below the KASAN shadow, which can
+	 * overlap the last nominal linear map PGD slot on Sv57.
+	 */
+	if (type == KERNEL_MAP_LINEAR && start >= PAGE_OFFSET &&
+	    last < PAGE_OFFSET + KERN_VIRT_SIZE && last < KASAN_SHADOW_START)
+		return __pgprot(_PAGE_TABLE | _PAGE_GLOBAL);
+#endif /* CONFIG_RISCV_NONLEAF_G */
+	return PAGE_TABLE;
+}
+
+#endif /* CONFIG_MMU */
+#endif /* _RISCV_MM_PGTABLE_INTERNAL_H */
-- 
2.50.1


