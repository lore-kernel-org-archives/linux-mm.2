Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9603C606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=diaqmpzy
Received: by kanga.kvack.org (Postfix)
	id 7552E6B05B7; Wed,  9 Dec 2026 06:30:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 704D86B05B8; Wed,  9 Dec 2026 06:30:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 57EC16B05B9; Wed,  9 Dec 2026 06:30:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 08BE16B05B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:30:47 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 832F01A039A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:30:46 +0000 (UTC)
X-FDA: 85524227292.18.F04AC0A
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	by imf17.hostedemail.com (Postfix) with ESMTP id 30A2C40017
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:30:44 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=diaqmpzy;
	spf=pass (imf17.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796815844;
	b=tWNZeYCmfeKkFQMd9vwHoNXf6h+nsKphTCfsHlJ3MvKsxYeAXiUaBTXTM4tIyR+RFDPmE7
	UB8N6fg2Mm5Ol/p0cDQRGyos2KdYbyCTDZ+F9VZL1qArZpQfsJ9Lh3E4FkE3JMbhqHuSyZ
	JijBl00+nkwKFXfRrAyl26f31t+XR34=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796815844;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5tS8gVc9CqoHyAtxMsrVYJoHTdhUfp6D8U+1hxcsfYg=;
	b=GqoIrtQQb8wsS1WzcIx6l3G+sJCCsuW0jHJfKZPuzlw3CR6jgHelNJ0YME74JVkz17I1Qh
	wn+tQP2rQVqRREhZqJRkmjp86YPerGMop/c/j02BgUDt0sjIbrKYffkr31wnaJYSsyVjfw
	USNw6n3rsTKGY+h18Y4ObIgRs7aSfCQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=diaqmpzy;
	spf=pass (imf17.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385c497bf94so1666773eec.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 03:30:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796815843; x=1797420643; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5tS8gVc9CqoHyAtxMsrVYJoHTdhUfp6D8U+1hxcsfYg=;
        b=diaqmpzyNKk/d4fGLlu3Rirvva+vD6baynLsiv7fxkWmD5itoBkx5nwjKPvONQSOzx
         HJvojQA5qlnKDY88w0bWHFedmn0tXPuqtiQbjT06zgAtA1sJBbe5mJHHxTs/nO33LnD4
         EdkfkYBZ5Ve38MwApIIMzYd/bZEXcc8rtuiIGNhmJ+NBJBbXlHkNNZKV+Xx5pyYv1B0t
         LxUyomDVUCzQqzC+WByVHvetEP6wnYk3Xe6y2ZpWdzWQZ06tZqDP1eaE83TJZqc/sfWz
         niI70lHTW/a7G1yToW6ebfBO1bXETHqmBi0su2JEpSxwtrrQ8GObIl1FnB2mo6ZOxdPy
         jFzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815843; x=1797420643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5tS8gVc9CqoHyAtxMsrVYJoHTdhUfp6D8U+1hxcsfYg=;
        b=NhlIZWnfchwEkEbywnlIdF5PG2FBQxrDrqrJ0WJSSNkMRadiM0eyELBA+Q+DhI2f3i
         5csOlF+1g+uFWoG33fkQc3FGUdora4VLtWJjBCFiKdjXGds6CiLG8dYYAJBJl/1q+Nvg
         IzinBALyEP9nXWS6kVSUeWZbBpaBlFE7QBeo/nG7NS8+EpwIXAaZH7X4RSI5hNcnNrTU
         kT0i51mc6mKkAySK6gKd29WEY3CTTAV/krbp3cop2x9YechGF77aEVgGxmU5CrhsENuB
         oW1mGjBUdhhkuZynH9/8IvGU4TwE4CTq/jOI6hXzwoXRFSF2I2aedfSXhVCpotnJUSJ1
         Vg2g==
X-Forwarded-Encrypted: i=1; AL+hErG2prVpoJMgD4ioJ+tWZxX0Gxf+LK9UE1tr4viLVmO+bdXgs/92rfkmTKnU4PSniTr7nhuPOBfNLA==@kvack.org
X-Gm-Message-State: AB4q+uHZ2vyikjfqsKTM40Pq2+vBpSMa2yrW/lG+JV8h+pfNrWqeW0OQ
	BB0KI8fkbCprSvnvGUT2v6nI212VRhJwkOZz4cjNMi2q5AdSwFtMPer0LzPXuyx7zUs=
X-Gm-Gg: AZFdTZdHLVhb2EgQ8iaxmqplmRpyV7b27+g9oPmkLEJUY6aWT+Hy9XmIDucQJjCl9+S
	2vzS4V4HAbFx4ODcst1pYJeOyI4eJ67ALc3VzWPwAUu1fo0oZiStnYuHJBUgd1Ip/L8WkWDvYVd
	0jEtfI1CFcSFq0uNhU534EHhUNnN7Bar4fBUhrP81ohn+2Lg0o2wbKV0XToGIlZnztJNyfFKEF5
	kv8EQCmmbaPnRotYklceagLQp4AU12wa5Zogkl1UYRTeCH6z5ko2vuEAVwbVRIlSnVxMQVV/kTn
	zl+nYY1TvQEWIjWepqUx8n/wOqo5nUnP2Zh3yR6N42BazTQBjQGnukaPIdc1/yZVqd0g+LHUrJF
	xXQMWEXaSz/qW+1WB/YABYCmDQErjmPAwftmWxe+o47GPb4IGr7Z8hMfywfMjH1UGZgLBbPlRN6
	1dwC2oa+znIQD7hnjD2fR5gFcnQpJne5O4UxGhFTR4CMpEwnvIs9NN4zoPXQ32fBSJoxwk8vbA2
	Q3pwN6jwuF3RxpJYlMDCHyqxaGTbGiIpyRrGoRGV8vSEejM6IhvhwmyGwGWqPGqeswBbAJm/ojo
	RPPMhTAyNG9Qp3g0G6CLH829x8VOtSefEp1o9SHqrUyfZqGjxYGee7RjbIs1Nok=
X-Received: by 2002:a05:7301:4288:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-389bc541eaamr2594834eec.22.1796815842734;
        Wed, 09 Dec 2026 03:30:42 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.12])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm8545380eec.17.2026.12.09.03.30.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 03:30:42 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 4/7] mm/vmemmap-optimization: move folio vmemmap remapping helpers
Date: Wed,  9 Dec 2026 19:30:06 +0800
Message-ID: <20261209113010.86993-5-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209113010.86993-1-songmuchun@bytedance.com>
References: <20261209113010.86993-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 30A2C40017
X-Rspam-User:
X-Stat-Signature: 4wawmhuemni8zk57gu8u9mwmaxrj91go
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796815844-225488
X-HE-Meta: U2FsdGVkX1+MBsXvBqg4S9AY6AqiAc0SyBCKbbeOb9C1uR+lSNYA6TLIiqLAWu5derkIYGLKv2DW4s9Vb7u8jW0PpFGn4XEvRpOR5Ntjxe5b6o3iq6+ivZ8CQNo+LQmIseuGnd1eSvvw8ZDsBsqqTRemSlFtXoD3K9Bz+ZjoeI4YzAM9EmLBYlp66oPtAU3RIjo5QJX4XiXDHhuu35LY9FE4CRLOoh/Ipt+ZIjE+MLwdmPhx4BH5LbKX+/4z+KqH+yMLwKKamytYq1j801fWSOAvZ+9YB24dWqGeXGCA3cm0gQXniPz3Vky5SQ7u8iN1w5b+LBJgLK507PwKS4ryEhHbTBEj0uq3/y57JoBnq/eKDI66TtMAt3nwo7Ux7K4mTBiCrJF3JMe+LrSYdMGssDtXUQCwR9ikk8AVdKqC8eVP8kUV4zFGBkc+n52ycAc4GU2zLW1pXDtAc6QiCx/3lwtfz73U1qmqOs53UmCK9dhc2eukNqRaE+YH6fRdPqohvCNXxntXbD4KynWn7ceKwmM0D9mW1ExPHyol3oRxneF6HUMIiwkDOdMg5Y4oDWdzihDdEJvSks/W0dE75TK9SpbfPhDV5e1i0gLbvnzSaZrTM5SpF5FEScv6zPwvOFR77Xhz0INOuIa9jC93ajnxsoZLUtGLv+FbBPMxJjzgpEi3O5Cd37szcR/8n11djtb9muqr8lUiUI8MMrMVuiOqBayt9WgEIRUyP3ZqJzRCDEWn/2eB7XPsSiCAmIYt3qWgzLEGO45FzKztAeq6uFj19gm/5UioUSxaddd4HiHNcgTR/bzK8jiMGnv4CLX1jZcDEF41NOAPgTx4d3B0QKZr9sIH+9uMQnUZcjLZFeyQlt4xaSztYTFaPbnilglfVxFQlJXuVL0uWk6ffoFoIw6z96RgA9KlfmeIKUipr8/7D3VTUUswSqasjt630WDkobaYPU0jCQdXfyzCqttn+9W
 pPmayZh5
 FkSm/epba1HdsXdDthZW+0URYO4I+8YqmrS4EGEIBy5u6evSd3NAC6nR7aImOz+KCnhdca6SKCJlM1uxZLncMvW9PsmFLhwGvdagEgQvOw1FrB2rniDXOCT2PH2WLj2yHFebn8H0d34P2Vad/fhdC5h9hPl3YinNaaPEn9gdiwwxAO+sac8+zsTMan049kA/ycTsut6IyrUrUDT6uNOijOFTkyFoAScYVX3hC8Q8wDLxQOGqUyeIGdiLaBChmIjn0Wl/G6eu+31MXE+e+/QgxlSh8IYe6c+6A6Gy1cWcgQ07FOP4CFABN5VmbuEHLYbOttfqfbrV+5HEAkF01fg+t+AG0YDiiqcmdH+CIWtMxhOm8FZ9eJS0wfr3nopf6G5v9m9Sw9spLvN0/EE34Z/zVPzGcDlnOrjofrzzyeBzvEZtDAeDSEaiva2BYJpSaDHq/+4hka4hYR1lumcNxUPAVNHvILoBBm4DsseqbCdgMf4C1pwbU2lheMtMzEdabrloGaqSGMw2A6z5u8lRDouSROVa8yJOm14qkDHot4qM2d5WYl8BqaysA+LYnflYwlvxVuDsbUjYmTwBdi0RId8/wUExigZ9lNe2bfqrHWWa61ZtYSmboU21renam6s+5KTEsCnrGpVpTZxRYb9sCswQVsIFxPG7VnmOjRH22QkJLyieCZjIVy0jQEc38Up7ypAIjPeH5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The vmemmap remap, pteify, optimize and restore helpers operate on
folio vmemmap ranges rather than HugeTLB policy. Keep these mechanics
with the common vmemmap optimization code so HugeTLB-specific code only
owns the enable policy, HugeTLB validation and entry points.

Move the implementation and its locking interface into the common
vmemmap optimization source and header.

No functional change intended.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 MAINTAINERS                          |   5 +-
 include/linux/vmemmap-optimization.h |  32 +++
 mm/Makefile                          |   1 +
 mm/hugetlb_vmemmap.c                 | 400 +-------------------------
 mm/hugetlb_vmemmap.h                 |  24 --
 mm/vmemmap-optimization.c            | 404 +++++++++++++++++++++++++++
 6 files changed, 443 insertions(+), 423 deletions(-)
 create mode 100644 mm/vmemmap-optimization.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 87fd8c40cad4..422447e55e88 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12364,10 +12364,8 @@ F:	Documentation/ABI/testing/sysfs-kernel-mm-hugepages
 F:	Documentation/admin-guide/cgroup-v1/hugetlb.rst
 F:	Documentation/admin-guide/mm/hugetlbpage.rst
 F:	Documentation/mm/hugetlbfs_reserv.rst
-F:	Documentation/mm/vmemmap_dedup.rst
 F:	fs/hugetlbfs/
 F:	include/linux/hugetlb*
-F:	include/linux/vmemmap-optimization.h
 F:	include/trace/events/hugetlbfs.h
 F:	mm/hugetlb.c
 F:	mm/hugetlb_cgroup.c
@@ -17622,11 +17620,14 @@ L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
 F:	Documentation/mm/memory-model.rst
+F:	Documentation/mm/vmemmap_dedup.rst
 F:	arch/*/include/asm/sparsemem.h
 F:	include/asm-generic/memory_model.h
+F:	include/linux/vmemmap-optimization.h
 F:	mm/sparse-vmemmap.c
 F:	mm/sparse.c
 F:	mm/sparse.h
+F:	mm/vmemmap-optimization.c
 K:	(?i:vmemmap)
 
 MEMORY MANAGEMENT - MGLRU (MULTI-GEN LRU)
diff --git a/include/linux/vmemmap-optimization.h b/include/linux/vmemmap-optimization.h
index 8f70c7d9e7d6..32ae8f637211 100644
--- a/include/linux/vmemmap-optimization.h
+++ b/include/linux/vmemmap-optimization.h
@@ -13,6 +13,7 @@
 #include <linux/log2.h>
 #include <linux/mm.h>
 #include <linux/mmdebug.h>
+#include <linux/rwsem.h>
 
 /* The number of retained vmemmap pages with HVO enabled. */
 #define VMEMMAP_OPTIMIZATION_PAGES		1
@@ -29,6 +30,11 @@ static inline bool vmemmap_optimizable_order(unsigned int order)
 }
 
 #ifdef CONFIG_VMEMMAP_OPTIMIZATION
+/* Defer safely batchable TLB flushes to the caller. */
+#define VMEMMAP_DEFER_TLB_FLUSH			BIT(0)
+
+extern struct rw_semaphore vmemmap_remap_rwsem;
+
 static inline unsigned int section_compound_order(const struct mem_section *section)
 {
 	return section->compound_page_order;
@@ -62,6 +68,21 @@ static inline unsigned int pfn_to_section_compound_order(unsigned long pfn)
 	return section_compound_order(__pfn_to_section(pfn));
 }
 
+static inline void vmemmap_remap_write_lock(void)
+{
+	down_write(&vmemmap_remap_rwsem);
+}
+
+static inline void vmemmap_remap_write_unlock(void)
+{
+	up_write(&vmemmap_remap_rwsem);
+}
+
+int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags);
+int vmemmap_optimize_folio(const struct folio *folio,
+			   struct list_head *vmemmap_pages, unsigned long flags);
+int vmemmap_restore_folio(const struct folio *folio, unsigned long flags);
+void vmemmap_free_page_list(struct list_head *list);
 struct page *vmemmap_shared_tail_page(unsigned int order, struct zone *zone);
 void section_vmemmap_optimization_disable(unsigned long start, unsigned long end);
 #else
@@ -90,6 +111,14 @@ static inline unsigned int pfn_to_section_compound_order(unsigned long pfn)
 	return 0;
 }
 
+static inline void vmemmap_remap_write_lock(void)
+{
+}
+
+static inline void vmemmap_remap_write_unlock(void)
+{
+}
+
 static inline struct page *vmemmap_shared_tail_page(unsigned int order,
 						    struct zone *zone)
 {
@@ -97,6 +126,9 @@ static inline struct page *vmemmap_shared_tail_page(unsigned int order,
 }
 #endif /* CONFIG_VMEMMAP_OPTIMIZATION */
 
+DEFINE_LOCK_GUARD_0(vmemmap_remap,
+		    vmemmap_remap_write_lock(), vmemmap_remap_write_unlock())
+
 static inline bool vmemmap_optimizable_pfn(unsigned long pfn, unsigned int order)
 {
 	const unsigned long nr_pages = 1UL << order;
diff --git a/mm/Makefile b/mm/Makefile
index f49994e61b03..149195570b59 100644
--- a/mm/Makefile
+++ b/mm/Makefile
@@ -88,6 +88,7 @@ obj-$(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP)	+= hugetlb_vmemmap.o
 obj-$(CONFIG_NUMA) 	+= mempolicy.o
 obj-$(CONFIG_SPARSEMEM)	+= sparse.o
 obj-$(CONFIG_SPARSEMEM_VMEMMAP) += sparse-vmemmap.o
+obj-$(CONFIG_VMEMMAP_OPTIMIZATION) += vmemmap-optimization.o
 obj-$(CONFIG_MMU_NOTIFIER) += mmu_notifier.o
 obj-$(CONFIG_KSM) += ksm.o
 obj-$(CONFIG_PAGE_POISONING) += page_poison.o
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 1537e023fc0d..92dd407a60a7 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -10,407 +10,13 @@
  */
 #define pr_fmt(fmt)	"HugeTLB: " fmt
 
-#include <linux/pgtable.h>
-#include <linux/moduleparam.h>
 #include <linux/mmdebug.h>
-#include <linux/pagewalk.h>
-#include <linux/pgalloc.h>
-#include <linux/rwsem.h>
-#include <linux/vmemmap-optimization.h>
+#include <linux/moduleparam.h>
+#include <linux/sysctl.h>
 
 #include <asm/tlbflush.h>
-#include "hugetlb_vmemmap.h"
-
-/**
- * struct vmemmap_remap_walk - walk vmemmap page table
- *
- * @remap_pte:		called for each lowest-level entry (PTE).
- * @nr_walked:		the number of walked pte.
- * @vmemmap_pages:	list supplying replacement pages for the remap and
- *			receiving displaced backing pages for the caller to free.
- * @flags:		used to modify behavior in vmemmap page table walking
- *			operations.
- */
-struct vmemmap_remap_walk {
-	int			(*remap_pte)(pte_t *pte, unsigned long addr,
-					     struct vmemmap_remap_walk *walk);
-	unsigned long		nr_walked;
-	struct list_head	*vmemmap_pages;
-
-/* Defer safely batchable TLB flushes to the caller. */
-#define VMEMMAP_DEFER_TLB_FLUSH	BIT(0)
-	unsigned long		flags;
-};
-
-DECLARE_RWSEM(vmemmap_remap_rwsem);
-
-static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
-			     struct vmemmap_remap_walk *walk)
-{
-	pmd_t __pmd;
-	int i;
-	unsigned long addr = start;
-	pte_t *pgtable;
-
-	pgtable = pte_alloc_one_kernel(&init_mm);
-	if (!pgtable)
-		return -ENOMEM;
-
-	pmd_populate_kernel(&init_mm, &__pmd, pgtable);
-
-	for (i = 0; i < PTRS_PER_PTE; i++, addr += PAGE_SIZE) {
-		pte_t entry, *pte;
-		pgprot_t pgprot = PAGE_KERNEL;
-
-		entry = mk_pte(head + i, pgprot);
-		pte = pte_offset_kernel(&__pmd, addr);
-		set_pte_at(&init_mm, addr, pte, entry);
-	}
-
-	spin_lock(&init_mm.page_table_lock);
-	if (likely(pmd_leaf(*pmd))) {
-		/*
-		 * Higher order allocations from buddy allocator must be able to
-		 * be treated as independent small pages (as they can be freed
-		 * individually).
-		 */
-		if (!PageReserved(head))
-			split_page(head, get_order(PMD_SIZE));
-
-		/* Make pte visible before pmd. See comment in pmd_install(). */
-		smp_wmb();
-		pmd_populate_kernel(&init_mm, pmd, pgtable);
-		/*
-		 * Modern MMUs allow overlapping TLB entries with different mapping
-		 * granularities only if they map the same physical address. So
-		 * remapping must not proceed without first flushing the TLB.
-		 */
-		if (walk->remap_pte || !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
-			flush_tlb_kernel_range(start, start + PMD_SIZE);
-	} else {
-		pte_free_kernel(&init_mm, pgtable);
-	}
-	spin_unlock(&init_mm.page_table_lock);
-
-	return 0;
-}
-
-static int vmemmap_pmd_entry(pmd_t *pmd, unsigned long addr,
-			     unsigned long next, struct mm_walk *walk)
-{
-	int ret = 0;
-	struct page *head;
-	struct vmemmap_remap_walk *vmemmap_walk = walk->private;
-
-	/* Only splitting, not remapping the vmemmap pages. */
-	if (!vmemmap_walk->remap_pte)
-		walk->action = ACTION_CONTINUE;
-
-	spin_lock(&init_mm.page_table_lock);
-	head = pmd_leaf(*pmd) ? pmd_page(*pmd) : NULL;
-	/*
-	 * Due to the natural alignment requirements of large folios and the
-	 * vmemmap pages being at the start of the hotplugged memory region
-	 * in memory_hotplug.memmap_on_memory case. Checking the vmemmap page
-	 * associated with the first vmemmap page if it is self-hosted is
-	 * sufficient.
-	 *
-	 * [                  hotplugged memory                  ]
-	 * [        section        ][...][        section        ]
-	 * [ vmemmap ][              usable memory               ]
-	 *   ^  | ^                        |
-	 *   +--+ |                        |
-	 *        +------------------------+
-	 */
-	if (IS_ENABLED(CONFIG_MEMORY_HOTPLUG) && unlikely(!vmemmap_walk->nr_walked)) {
-		struct page *page = head ? head + pte_index(addr) :
-				    pte_page(ptep_get(pte_offset_kernel(pmd, addr)));
-
-		if (PageVmemmapSelfHosted(page))
-			ret = -ENOTSUPP;
-	}
-	spin_unlock(&init_mm.page_table_lock);
-	if (!head || ret)
-		return ret;
-
-	return vmemmap_split_pmd(pmd, head, addr & PMD_MASK, vmemmap_walk);
-}
 
-static int vmemmap_pte_entry(pte_t *pte, unsigned long addr,
-			     unsigned long next, struct mm_walk *walk)
-{
-	int ret;
-	struct vmemmap_remap_walk *vmemmap_walk = walk->private;
-
-	ret = vmemmap_walk->remap_pte(pte, addr, vmemmap_walk);
-	if (!ret)
-		vmemmap_walk->nr_walked++;
-
-	return ret;
-}
-
-static const struct mm_walk_ops vmemmap_remap_ops = {
-	.pmd_entry	= vmemmap_pmd_entry,
-	.pte_entry	= vmemmap_pte_entry,
-};
-
-static int vmemmap_remap_range(unsigned long start, unsigned long end,
-			       struct vmemmap_remap_walk *walk)
-{
-	int ret;
-
-	VM_BUG_ON(!PAGE_ALIGNED(start | end));
-
-	ret = walk_kernel_page_table_range_lockless(start, end, &vmemmap_remap_ops,
-						    NULL, walk);
-	if (ret)
-		return ret;
-
-	if (walk->remap_pte && !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
-		flush_tlb_kernel_range(start, end);
-
-	return 0;
-}
-
-static void vmemmap_free_page_list(struct list_head *list)
-{
-	struct page *page, *next;
-
-	list_for_each_entry_safe(page, next, list, lru) {
-		if (PageReserved(page)) {
-			memmap_boot_pages_add(-1);
-			free_reserved_page(page);
-		} else {
-			memmap_pages_add(-1);
-			__free_page(page);
-		}
-	}
-}
-
-static int vmemmap_alloc_page_list(struct list_head *head,
-		unsigned int nr_pages, int nid, gfp_t gfp_mask)
-{
-	struct page *page, *next;
-	LIST_HEAD(new_pages);
-
-	for (unsigned int i = 0; i < nr_pages; i++) {
-		page = alloc_pages_node(nid, gfp_mask | __GFP_RETRY_MAYFAIL, 0);
-		if (!page)
-			goto free_pages;
-		list_add(&page->lru, &new_pages);
-	}
-	list_splice(&new_pages, head);
-	memmap_pages_add(nr_pages);
-
-	return 0;
-free_pages:
-	list_for_each_entry_safe(page, next, &new_pages, lru)
-		__free_page(page);
-	return -ENOMEM;
-}
-
-static inline void ClearPageVmemmapOptimized(struct page *page)
-{
-	clear_bit(PG_vmemmap_optimized, &page->flags.f);
-}
-
-static struct page *vmemmap_dup_page_from_list(const struct page *src,
-		struct list_head *vmemmap_pages)
-{
-	struct page *dst = list_first_entry(vmemmap_pages, struct page, lru);
-
-	list_del(&dst->lru);
-	copy_page(page_address(dst), page_address(src));
-	ClearPageVmemmapOptimized(page_address(dst));
-
-	/* Ensure updates to @dst page are visible before set_pte_at(). */
-	smp_wmb();
-
-	return dst;
-}
-
-static inline unsigned long folio_vmemmap_size(const struct folio *folio)
-{
-	return folio_nr_pages(folio) * sizeof(struct page);
-}
-
-static inline struct page *folio_vmemmap_shared_tail_page(const struct folio *folio)
-{
-	return vmemmap_shared_tail_page(folio_order(folio), folio_zone(folio));
-}
-
-static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
-		struct vmemmap_remap_walk *walk)
-{
-	const struct page *page = (const struct page *)addr;
-	const struct folio *folio = page_folio(page);
-	struct page *src = pte_page(ptep_get(pte)), *dst;
-
-	if (likely(vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio)))) {
-		dst = folio_vmemmap_shared_tail_page(folio);
-		if (!dst)
-			return -ENOMEM;
-	} else {
-		dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
-	}
-
-	list_add(&src->lru, walk->vmemmap_pages);
-	/*
-	 * Map the shared tail page writable intentionally. A lockless get that
-	 * read a non-zero refcount before the remap can still do its cmpxchg
-	 * after it. The refcount is zero, so the cmpxchg fails and leaves the
-	 * page unchanged.
-	 */
-	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
-
-	return 0;
-}
-
-static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
-		struct vmemmap_remap_walk *walk)
-{
-	const struct page *page = (const struct page *)addr;
-	const struct folio *folio = page_folio(page);
-	struct page *src = pte_page(ptep_get(pte)), *dst;
-
-	if (unlikely(!vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio))))
-		return 0;
-
-	VM_WARN_ON_ONCE(folio_vmemmap_shared_tail_page(folio) != src);
-	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
-	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
-
-	return 0;
-}
-
-static inline int vmemmap_restore_range(unsigned long start, unsigned long end,
-		struct list_head *vmemmap_pages, unsigned long flags)
-{
-	struct vmemmap_remap_walk walk = {
-		.remap_pte	= vmemmap_restore_pte,
-		.vmemmap_pages	= vmemmap_pages,
-		.flags		= flags,
-	};
-
-	return vmemmap_remap_range(start, end, &walk);
-}
-
-/**
- * vmemmap_pteify_folio - convert the vmemmap backing of a folio to PTE mappings
- * @folio:	folio whose vmemmap range should be converted to PTE mappings.
- * @flags:	vmemmap remap control flags passed to vmemmap_remap_walk.
- *
- * Convert mappings covering @folio's vmemmap into PTE mappings. If TLB flushing
- * is skipped, the caller must flush TLBs after all pteify operations are complete
- * before remapping the folio's vmemmap pages.
- *
- * Note: The caller must hold vmemmap_remap_rwsem for write from the first
- * pteify operation through the final TLB flush.
- *
- * Return: %0 on success, negative error code otherwise.
- */
-static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
-{
-	unsigned long start = (unsigned long)folio_page(folio, 0);
-	unsigned long end = start + folio_vmemmap_size(folio);
-	struct vmemmap_remap_walk walk = {
-		.flags		= flags,
-	};
-
-	rwsem_assert_held_write(&vmemmap_remap_rwsem);
-
-	return vmemmap_remap_range(start, end, &walk);
-}
-
-/**
- * vmemmap_optimize_folio - optimize the vmemmap backing of a folio
- * @folio:	folio whose vmemmap pages should be optimized.
- * @vmemmap_pages: list holding replacement pages for the remap and displaced
- *		backing pages for the caller to free.
- * @flags:	vmemmap remap control flags passed to vmemmap_remap_walk.
- *
- * Remap @folio's vmemmap so optimizable entries point at the shared tail page
- * while non-optimizable entries are copied into replacement pages. Caller is
- * responsible for freeing the pages left on the @vmemmap_pages list, even on
- * failure.
- *
- * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is deferred,
- * the lock must remain held until the final TLB flush.
- *
- * Return: %0 on success, with folio_test_vmemmap_optimized(@folio) returning
- * true once the TLB flush has completed, or a negative error code otherwise.
- */
-static int vmemmap_optimize_folio(const struct folio *folio,
-		struct list_head *vmemmap_pages, unsigned long flags)
-{
-	unsigned long start = (unsigned long)folio_page(folio, 0);
-	unsigned long end = start + folio_vmemmap_size(folio);
-	gfp_t gfp_mask = GFP_KERNEL | __GFP_NOWARN;
-	int ret, nid = folio_nid(folio);
-	struct vmemmap_remap_walk walk = {
-		.remap_pte	= vmemmap_optimize_pte,
-		.vmemmap_pages	= vmemmap_pages,
-		.flags		= flags,
-	};
-
-	rwsem_assert_held(&vmemmap_remap_rwsem);
-
-	/*
-	 * The refcount must remain zero to prevent concurrent users from
-	 * acquiring a reference and writing to the head struct page while it
-	 * is copied during remapping.
-	 */
-	VM_WARN_ON_ONCE_FOLIO(folio_ref_count(folio), folio);
-
-	if (!vmemmap_optimizable_order(folio_order(folio)))
-		return -EOPNOTSUPP;
-
-	ret = vmemmap_alloc_page_list(vmemmap_pages, VMEMMAP_OPTIMIZATION_PAGES,
-				      nid, gfp_mask);
-	if (ret)
-		return ret;
-
-	ret = vmemmap_remap_range(start, end, &walk);
-	if (!ret || !walk.nr_walked)
-		return ret;
-
-	end = start + walk.nr_walked * PAGE_SIZE;
-	vmemmap_restore_range(start, end, vmemmap_pages, 0);
-
-	return ret;
-}
-
-/**
- * vmemmap_restore_folio - restore the vmemmap backing of a folio
- * @folio:	folio whose vmemmap pages should be restored.
- * @flags:	vmemmap remap control flags passed to vmemmap_remap_walk.
- *
- * Remap @folio's vmemmap so optimizable entries are restored from the shared
- * tail page back to distinct backing pages allocated for @folio, while
- * non-optimizable entries remain unchanged.
- *
- * Return: %0 on success, with folio_test_vmemmap_optimized(@folio) returning
- * false once the TLB flush has completed, or a negative error code otherwise.
- */
-static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
-{
-	unsigned long start = (unsigned long)folio_page(folio, 0);
-	unsigned long end = start + folio_vmemmap_size(folio);
-	int ret, nid = folio_nid(folio);
-	LIST_HEAD(vmemmap_pages);
-
-	if (!folio_test_vmemmap_optimized(folio))
-		return 0;
-
-	start += VMEMMAP_OPTIMIZATION_SIZE;
-	ret = vmemmap_alloc_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
-				      nid, GFP_KERNEL);
-	if (ret)
-		return ret;
-
-	guard(rwsem_read)(&vmemmap_remap_rwsem);
-	return vmemmap_restore_range(start, end, &vmemmap_pages, flags);
-}
+#include "hugetlb_vmemmap.h"
 
 static bool vmemmap_optimize_enabled = IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON);
 static int __init hugetlb_vmemmap_optimize_param(char *buf)
diff --git a/mm/hugetlb_vmemmap.h b/mm/hugetlb_vmemmap.h
index bd00037e4d42..376790a1564c 100644
--- a/mm/hugetlb_vmemmap.h
+++ b/mm/hugetlb_vmemmap.h
@@ -9,12 +9,9 @@
 #ifndef _LINUX_HUGETLB_VMEMMAP_H
 #define _LINUX_HUGETLB_VMEMMAP_H
 #include <linux/hugetlb.h>
-#include <linux/rwsem.h>
 #include <linux/vmemmap-optimization.h>
 
 #ifdef CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP
-extern struct rw_semaphore vmemmap_remap_rwsem;
-
 int hugetlb_vmemmap_restore_folio(struct folio *folio);
 long hugetlb_vmemmap_restore_folios(struct list_head *folio_list,
 				    struct list_head *non_hvo_folios);
@@ -22,16 +19,6 @@ void hugetlb_vmemmap_optimize_folio(struct folio *folio);
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list);
 void hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsigned int order);
 
-static inline void vmemmap_remap_write_lock(void)
-{
-	down_write(&vmemmap_remap_rwsem);
-}
-
-static inline void vmemmap_remap_write_unlock(void)
-{
-	up_write(&vmemmap_remap_rwsem);
-}
-
 #else
 static inline int hugetlb_vmemmap_restore_folio(struct folio *folio)
 {
@@ -53,22 +40,11 @@ static inline void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list
 {
 }
 
-static inline void vmemmap_remap_write_lock(void)
-{
-}
-
-static inline void vmemmap_remap_write_unlock(void)
-{
-}
-
 static inline void hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsigned int order)
 {
 }
 #endif /* CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP */
 
-DEFINE_LOCK_GUARD_0(vmemmap_remap,
-		    vmemmap_remap_write_lock(), vmemmap_remap_write_unlock())
-
 static inline bool hugetlb_vmemmap_optimizable(const struct hstate *h)
 {
 	if (!IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP))
diff --git a/mm/vmemmap-optimization.c b/mm/vmemmap-optimization.c
new file mode 100644
index 000000000000..c57115e8b5b9
--- /dev/null
+++ b/mm/vmemmap-optimization.c
@@ -0,0 +1,404 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Generic vmemmap optimization.
+ *
+ * Author: Muchun Song <songmuchun@bytedance.com>
+ *
+ * See Documentation/mm/vmemmap_dedup.rst
+ */
+#include <linux/mmdebug.h>
+#include <linux/pagewalk.h>
+#include <linux/pgalloc.h>
+#include <linux/rwsem.h>
+#include <linux/vmemmap-optimization.h>
+#include <linux/vmstat.h>
+
+#include <asm/tlbflush.h>
+
+/**
+ * struct vmemmap_remap_walk - walk vmemmap page table
+ *
+ * @remap_pte:		called for each lowest-level entry (PTE).
+ * @nr_walked:		the number of walked pte.
+ * @vmemmap_pages:	list supplying replacement pages for the remap and
+ *			receiving displaced backing pages for the caller to free.
+ * @flags:		used to modify behavior in vmemmap page table walking
+ *			operations.
+ */
+struct vmemmap_remap_walk {
+	int			(*remap_pte)(pte_t *pte, unsigned long addr,
+					     struct vmemmap_remap_walk *walk);
+	unsigned long		nr_walked;
+	struct list_head	*vmemmap_pages;
+	unsigned long		flags;
+};
+
+DECLARE_RWSEM(vmemmap_remap_rwsem);
+
+static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
+			     struct vmemmap_remap_walk *walk)
+{
+	pmd_t __pmd;
+	int i;
+	unsigned long addr = start;
+	pte_t *pgtable;
+
+	pgtable = pte_alloc_one_kernel(&init_mm);
+	if (!pgtable)
+		return -ENOMEM;
+
+	pmd_populate_kernel(&init_mm, &__pmd, pgtable);
+
+	for (i = 0; i < PTRS_PER_PTE; i++, addr += PAGE_SIZE) {
+		pte_t entry, *pte;
+		pgprot_t pgprot = PAGE_KERNEL;
+
+		entry = mk_pte(head + i, pgprot);
+		pte = pte_offset_kernel(&__pmd, addr);
+		set_pte_at(&init_mm, addr, pte, entry);
+	}
+
+	spin_lock(&init_mm.page_table_lock);
+	if (likely(pmd_leaf(*pmd))) {
+		/*
+		 * Higher order allocations from buddy allocator must be able to
+		 * be treated as independent small pages (as they can be freed
+		 * individually).
+		 */
+		if (!PageReserved(head))
+			split_page(head, get_order(PMD_SIZE));
+
+		/* Make pte visible before pmd. See comment in pmd_install(). */
+		smp_wmb();
+		pmd_populate_kernel(&init_mm, pmd, pgtable);
+		/*
+		 * Modern MMUs allow overlapping TLB entries with different mapping
+		 * granularities only if they map the same physical address. So
+		 * remapping must not proceed without first flushing the TLB.
+		 */
+		if (walk->remap_pte || !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
+			flush_tlb_kernel_range(start, start + PMD_SIZE);
+	} else {
+		pte_free_kernel(&init_mm, pgtable);
+	}
+	spin_unlock(&init_mm.page_table_lock);
+
+	return 0;
+}
+
+static int vmemmap_pmd_entry(pmd_t *pmd, unsigned long addr,
+			     unsigned long next, struct mm_walk *walk)
+{
+	int ret = 0;
+	struct page *head;
+	struct vmemmap_remap_walk *vmemmap_walk = walk->private;
+
+	/* Only splitting, not remapping the vmemmap pages. */
+	if (!vmemmap_walk->remap_pte)
+		walk->action = ACTION_CONTINUE;
+
+	spin_lock(&init_mm.page_table_lock);
+	head = pmd_leaf(*pmd) ? pmd_page(*pmd) : NULL;
+	/*
+	 * Due to the natural alignment requirements of large folios and the
+	 * vmemmap pages being at the start of the hotplugged memory region
+	 * in memory_hotplug.memmap_on_memory case. Checking the vmemmap page
+	 * associated with the first vmemmap page if it is self-hosted is
+	 * sufficient.
+	 *
+	 * [                  hotplugged memory                  ]
+	 * [        section        ][...][        section        ]
+	 * [ vmemmap ][              usable memory               ]
+	 *   ^  | ^                        |
+	 *   +--+ |                        |
+	 *        +------------------------+
+	 */
+	if (IS_ENABLED(CONFIG_MEMORY_HOTPLUG) && unlikely(!vmemmap_walk->nr_walked)) {
+		struct page *page = head ? head + pte_index(addr) :
+				    pte_page(ptep_get(pte_offset_kernel(pmd, addr)));
+
+		if (PageVmemmapSelfHosted(page))
+			ret = -ENOTSUPP;
+	}
+	spin_unlock(&init_mm.page_table_lock);
+	if (!head || ret)
+		return ret;
+
+	return vmemmap_split_pmd(pmd, head, addr & PMD_MASK, vmemmap_walk);
+}
+
+static int vmemmap_pte_entry(pte_t *pte, unsigned long addr,
+			     unsigned long next, struct mm_walk *walk)
+{
+	int ret;
+	struct vmemmap_remap_walk *vmemmap_walk = walk->private;
+
+	ret = vmemmap_walk->remap_pte(pte, addr, vmemmap_walk);
+	if (!ret)
+		vmemmap_walk->nr_walked++;
+
+	return ret;
+}
+
+static const struct mm_walk_ops vmemmap_remap_ops = {
+	.pmd_entry	= vmemmap_pmd_entry,
+	.pte_entry	= vmemmap_pte_entry,
+};
+
+static int vmemmap_remap_range(unsigned long start, unsigned long end,
+			       struct vmemmap_remap_walk *walk)
+{
+	int ret;
+
+	VM_BUG_ON(!PAGE_ALIGNED(start | end));
+
+	ret = walk_kernel_page_table_range_lockless(start, end, &vmemmap_remap_ops,
+						    NULL, walk);
+	if (ret)
+		return ret;
+
+	if (walk->remap_pte && !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
+		flush_tlb_kernel_range(start, end);
+
+	return 0;
+}
+
+void vmemmap_free_page_list(struct list_head *list)
+{
+	struct page *page, *next;
+
+	list_for_each_entry_safe(page, next, list, lru) {
+		if (PageReserved(page)) {
+			memmap_boot_pages_add(-1);
+			free_reserved_page(page);
+		} else {
+			memmap_pages_add(-1);
+			__free_page(page);
+		}
+	}
+}
+
+static int vmemmap_alloc_page_list(struct list_head *head,
+		unsigned int nr_pages, int nid, gfp_t gfp_mask)
+{
+	struct page *page, *next;
+	LIST_HEAD(new_pages);
+
+	for (unsigned int i = 0; i < nr_pages; i++) {
+		page = alloc_pages_node(nid, gfp_mask | __GFP_RETRY_MAYFAIL, 0);
+		if (!page)
+			goto free_pages;
+		list_add(&page->lru, &new_pages);
+	}
+	list_splice(&new_pages, head);
+	memmap_pages_add(nr_pages);
+
+	return 0;
+free_pages:
+	list_for_each_entry_safe(page, next, &new_pages, lru)
+		__free_page(page);
+	return -ENOMEM;
+}
+
+static inline void ClearPageVmemmapOptimized(struct page *page)
+{
+	clear_bit(PG_vmemmap_optimized, &page->flags.f);
+}
+
+static struct page *vmemmap_dup_page_from_list(const struct page *src,
+		struct list_head *vmemmap_pages)
+{
+	struct page *dst = list_first_entry(vmemmap_pages, struct page, lru);
+
+	list_del(&dst->lru);
+	copy_page(page_address(dst), page_address(src));
+	ClearPageVmemmapOptimized(page_address(dst));
+
+	/* Ensure updates to @dst page are visible before set_pte_at(). */
+	smp_wmb();
+
+	return dst;
+}
+
+static inline unsigned long folio_vmemmap_size(const struct folio *folio)
+{
+	return folio_nr_pages(folio) * sizeof(struct page);
+}
+
+static inline struct page *folio_vmemmap_shared_tail_page(const struct folio *folio)
+{
+	return vmemmap_shared_tail_page(folio_order(folio), folio_zone(folio));
+}
+
+static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
+		struct vmemmap_remap_walk *walk)
+{
+	const struct page *page = (const struct page *)addr;
+	const struct folio *folio = page_folio(page);
+	struct page *src = pte_page(ptep_get(pte)), *dst;
+
+	if (likely(vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio)))) {
+		dst = folio_vmemmap_shared_tail_page(folio);
+		if (!dst)
+			return -ENOMEM;
+	} else {
+		dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
+	}
+
+	list_add(&src->lru, walk->vmemmap_pages);
+	/*
+	 * Map the shared tail page writable intentionally. A lockless get that
+	 * read a non-zero refcount before the remap can still do its cmpxchg
+	 * after it. The refcount is zero, so the cmpxchg fails and leaves the
+	 * page unchanged.
+	 */
+	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
+
+	return 0;
+}
+
+static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
+		struct vmemmap_remap_walk *walk)
+{
+	const struct page *page = (const struct page *)addr;
+	const struct folio *folio = page_folio(page);
+	struct page *src = pte_page(ptep_get(pte)), *dst;
+
+	if (unlikely(!vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio))))
+		return 0;
+
+	VM_WARN_ON_ONCE(folio_vmemmap_shared_tail_page(folio) != src);
+	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
+	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
+
+	return 0;
+}
+
+static inline int vmemmap_restore_range(unsigned long start, unsigned long end,
+		struct list_head *vmemmap_pages, unsigned long flags)
+{
+	struct vmemmap_remap_walk walk = {
+		.remap_pte	= vmemmap_restore_pte,
+		.vmemmap_pages	= vmemmap_pages,
+		.flags		= flags,
+	};
+
+	return vmemmap_remap_range(start, end, &walk);
+}
+
+/**
+ * vmemmap_pteify_folio - convert the vmemmap backing of a folio to PTE mappings
+ * @folio:	folio whose vmemmap range should be converted to PTE mappings.
+ * @flags:	vmemmap remap control flags passed to vmemmap_remap_walk.
+ *
+ * Convert mappings covering @folio's vmemmap into PTE mappings. If TLB flushing
+ * is skipped, the caller must flush TLBs after all pteify operations are complete
+ * before remapping the folio's vmemmap pages.
+ *
+ * Note: The caller must hold vmemmap_remap_rwsem for write from the first
+ * pteify operation through the final TLB flush.
+ *
+ * Return: %0 on success, negative error code otherwise.
+ */
+int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
+{
+	unsigned long start = (unsigned long)folio_page(folio, 0);
+	unsigned long end = start + folio_vmemmap_size(folio);
+	struct vmemmap_remap_walk walk = {
+		.flags		= flags,
+	};
+
+	rwsem_assert_held_write(&vmemmap_remap_rwsem);
+
+	return vmemmap_remap_range(start, end, &walk);
+}
+
+/**
+ * vmemmap_optimize_folio - optimize the vmemmap backing of a folio
+ * @folio:	folio whose vmemmap pages should be optimized.
+ * @vmemmap_pages: list holding replacement pages for the remap and displaced
+ *		backing pages for the caller to free.
+ * @flags:	vmemmap remap control flags passed to vmemmap_remap_walk.
+ *
+ * Remap @folio's vmemmap so optimizable entries point at the shared tail page
+ * while non-optimizable entries are copied into replacement pages. Caller is
+ * responsible for freeing the pages left on the @vmemmap_pages list, even on
+ * failure.
+ *
+ * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is deferred,
+ * the lock must remain held until the final TLB flush.
+ *
+ * Return: %0 on success, with folio_test_vmemmap_optimized(@folio) returning
+ * true once the TLB flush has completed, or a negative error code otherwise.
+ */
+int vmemmap_optimize_folio(const struct folio *folio,
+		struct list_head *vmemmap_pages, unsigned long flags)
+{
+	unsigned long start = (unsigned long)folio_page(folio, 0);
+	unsigned long end = start + folio_vmemmap_size(folio);
+	gfp_t gfp_mask = GFP_KERNEL | __GFP_NOWARN;
+	int ret, nid = folio_nid(folio);
+	struct vmemmap_remap_walk walk = {
+		.remap_pte	= vmemmap_optimize_pte,
+		.vmemmap_pages	= vmemmap_pages,
+		.flags		= flags,
+	};
+
+	rwsem_assert_held(&vmemmap_remap_rwsem);
+
+	/*
+	 * The refcount must remain zero to prevent concurrent users from
+	 * acquiring a reference and writing to the head struct page while it
+	 * is copied during remapping.
+	 */
+	VM_WARN_ON_ONCE_FOLIO(folio_ref_count(folio), folio);
+
+	if (!vmemmap_optimizable_order(folio_order(folio)))
+		return -EOPNOTSUPP;
+
+	ret = vmemmap_alloc_page_list(vmemmap_pages, VMEMMAP_OPTIMIZATION_PAGES,
+				      nid, gfp_mask);
+	if (ret)
+		return ret;
+
+	ret = vmemmap_remap_range(start, end, &walk);
+	if (!ret || !walk.nr_walked)
+		return ret;
+
+	end = start + walk.nr_walked * PAGE_SIZE;
+	vmemmap_restore_range(start, end, vmemmap_pages, 0);
+
+	return ret;
+}
+
+/**
+ * vmemmap_restore_folio - restore the vmemmap backing of a folio
+ * @folio:	folio whose vmemmap pages should be restored.
+ * @flags:	vmemmap remap control flags passed to vmemmap_remap_walk.
+ *
+ * Remap @folio's vmemmap so optimizable entries are restored from the shared
+ * tail page back to distinct backing pages allocated for @folio, while
+ * non-optimizable entries remain unchanged.
+ *
+ * Return: %0 on success, with folio_test_vmemmap_optimized(@folio) returning
+ * false once the TLB flush has completed, or a negative error code otherwise.
+ */
+int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
+{
+	unsigned long start = (unsigned long)folio_page(folio, 0);
+	unsigned long end = start + folio_vmemmap_size(folio);
+	int ret, nid = folio_nid(folio);
+	LIST_HEAD(vmemmap_pages);
+
+	if (!folio_test_vmemmap_optimized(folio))
+		return 0;
+
+	start += VMEMMAP_OPTIMIZATION_SIZE;
+	ret = vmemmap_alloc_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
+				      nid, GFP_KERNEL);
+	if (ret)
+		return ret;
+
+	guard(rwsem_read)(&vmemmap_remap_rwsem);
+	return vmemmap_restore_range(start, end, &vmemmap_pages, flags);
+}
-- 
2.54.0


