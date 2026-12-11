Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A826606A6A1
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=e/pF3LCM
Received: by kanga.kvack.org (Postfix)
	id 21E5C6B06AB; Fri, 11 Dec 2026 04:43:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F5C16B06AD; Fri, 11 Dec 2026 04:43:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BD516B06AE; Fri, 11 Dec 2026 04:43:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 979E46B06AB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:43:49 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1A74B1A0950
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:43:49 +0000 (UTC)
X-FDA: 85531215378.12.2DA2C26
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	by imf23.hostedemail.com (Postfix) with ESMTP id BFE11140010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:43:46 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="e/pF3LCM";
	spf=pass (imf23.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.46 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796982227;
	b=EvRC/uRWhDmo+d++akWWdedTCzUz2IWotmYxQ9NEx8PvnFU8f56SIsy2zWaEbg1S3C56xZ
	P4WA3MYC2C0u9Sdth9WV3h9JoCi2dVBMS303uwkSUZcdZURekOWua/5U0VolXWeEC4F+Ba
	GzsUFeJGyZuCILGzNAYLqYpBjflDzxY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796982227;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mlENkpoIIRZf6pTij3I4n5X2ZT0mOPxHN9JBpMJI3CI=;
	b=Kg0iPEBdMhp0Av1BTCsZPPhqa0DaXtUik1TUJv4jljoHywI8wLoAoAuv1/M6Uh919GJMSk
	nFPLuRIinPQBdKEnKWTK73V1YXEB0hbbShgAgpxcPGSFDyp7yp0DX+A8xCpmw7chh8Jggn
	Wn/VNo/Jf7blkZY1ub6A39yXlCL3amo=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="e/pF3LCM";
	spf=pass (imf23.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.46 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so674543a91.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796982226; x=1797587026; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mlENkpoIIRZf6pTij3I4n5X2ZT0mOPxHN9JBpMJI3CI=;
        b=e/pF3LCMsLN+4+lAYa75V0xDgp0qHsMkB8uksxbnPX8k9TXZU8dZxePoUMUI7/Chqg
         me612RUkndlmCpaYEye2w6qNwYFLT8w0+CO74J8IbKq4pqZ8SDUkI0THkpk1V0IFkkRy
         poeZGgl7wwUYL42BfKzCrGyA9V904s/00fZ8dQnk6rL8o8o0MdoM1CHZhuIhh+XDXIgf
         5J3dOHNTdSnpZswlr04/YYXW7qRFlqiBt4xcMo28xZ8IGRz08+fzEEKcz8t2b6wV94xp
         9DdgG2+rMDe0IovPeMuwR/j9HcBtq1939Zkq7Bt3/FwwVEGyWRrGNRXVF+nNP4z1Bp9G
         yUhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982226; x=1797587026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mlENkpoIIRZf6pTij3I4n5X2ZT0mOPxHN9JBpMJI3CI=;
        b=f6GjsJKOOxn8OPcph4H024o50Ul2qAKXt8RejG3efFk4F6PYu2csKaO2VlyDq7R1EP
         et6W3EhFyHlqgiFtcWtChhi1PxWxr770VVod4nQvBDrmMAspGtSUbTLSqs2X8/JgiSHZ
         VxrgfwWxxgLkBt9nW0kSLn1qSadmeQM1bXBVgWGlfAFvpQu+0ZhUhlrqiGkJZX0OBj5j
         WdWmlM6pSMvFIWfk2aLydsJGf095YLEAaG/1VqkLDd3kiY+CzzkAc5X35P4cpLpoY2D2
         xLPpqNzfawrApZFnQKuJvNpfRzCL9BXvVFKOL8NIBqy2qEev7pK2LM+qX8S9F0T+gK2p
         T4Kw==
X-Forwarded-Encrypted: i=1; AL+hErEpo3Xe7PE3UFRrq1FXq9MkIDVBIWq0vBs4ljjNYsSYOMsizTu1fupJ3QYRQKApIwPT2bttWOGd8Q==@kvack.org
X-Gm-Message-State: AB4q+uHbNGLmo6ZvOFHAKh32e01nTleiZzdMi+SgioD/HoUACnlozD2O
	Y3HeQe7eHh0+0l/o0MJ6+zEMesHhsDXkCzIl9n280OqipNIaTSxtZigct6fRiXha+Eo=
X-Gm-Gg: AZFdTZf3wKzO2f/ik7CRBV+8GJL3ssz8kSiQ4CsMZopsT2lfmolJy6lHTrN6SbdXVH8
	xJu+JJmYtmHTZWCOETUxveRvWq1DbSoilUXsKDAu8LXniEwuvXTQ2MOwGbZ1//6J7VP3brkL+V7
	adU8s+0XWXFJHVJbi7OHqUwxRwklSy45G4URwH+f+XXH65ABt+roMA2WOg4I1JZeAheRXomKYWE
	27CtiSb4s4A4r/mWJk5bBd2dZYDpnKDlSUnYJoq7uzZm71ti36EBYTmHX9GyoyPf4d7e1ij39pt
	Ss06MINev9ZGCe/KwKhpwMdZW14c+GwxIzz1xacg5MJHbvekZ4YYpBlhhM7q6J3BIRlqmAp3pnb
	Sm76jE8Bfxyfzd31lxEnz1mY08puMg/PoYnRTduLa7jZwAv23cCRiSNRwLGKH3WqyVGeQsAdAgr
	wYznLoI/kCM/nzwT712hA4sv73N5nfzjyC4IYetNGz9CiTXUTY5A9cMe0x8fz4Orx9hvLnAoR+1
	jt8R2CUa0+CWH/yw8uQc4q8ZucRVKTtrqkLwGP7hxqcQTVqbYza3/HFHL4XuSw6n0hS4GaC3Gi2
	a0gCf5/J0CcOjvRRNY9RLW2yOXgp3uVfbwZUtdsoHiFgc29PLQ==
X-Received: by 2002:a17:90b:224b:b0:3b0:9310:b255 with SMTP id 98e67ed59e1d1-3b8c3009819mr713968a91.36.1796982225279;
        Fri, 11 Dec 2026 01:43:45 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm1335869a91.2.2026.12.11.01.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:43:44 -0800 (PST)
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
Subject: [PATCH v2 4/7] mm/vmemmap-optimization: move folio vmemmap remapping helpers
Date: Fri, 11 Dec 2026 17:43:17 +0800
Message-ID: <20261211094320.1731184-5-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211094320.1731184-1-songmuchun@bytedance.com>
References: <20261211094320.1731184-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BFE11140010
X-Rspam-User:
X-Stat-Signature: aagm6aqy4warqt7emyededhtbjntfqr4
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796982226-648572
X-HE-Meta: U2FsdGVkX19ug1S3Xdf+O6OsSJOS5XdD+Rs2SXjOJ94HE826Bz1WRrmNiHbSWbEXPfyk073RQDouWxZQCKtb4cj4/oG5/9I22WiAP1vrKZXhh4nsB7BgtSAJUpTKPHWJmHO8i2kiFbYmOMZipESF9SjAEK1kjU6dBwgk+8qSmWheXQtD4+Dw/EUulS521xMgfD+/fwSHz+HxmirlxkkDVl5kPXbuZbXAW/MYuYQLqwX2LEBxmu4X9FYlRBIy5wmOSI6Setb3izoaOLb2jRIIm2dVmyTyScND2xEhOvXw3Zbg3A2iFcaExcbGpH63/DZa1uLDMbHBJKPMVFTQuoM0i0PBWMwpYsMMMx52HJK5m4R7pNxVyaQQU789Hj/GrZGpwcsW0b5cv8/kjoTGnFTWZioIqFHQpNPQ8QNdkAZSXd2WDU+xDuWaDIhcAC2r0KSRXH32MpsPGeguFGfv5g8QN/6PWtZiW3j33QA3AIoEeRLrkQvwjO4ImlN4waOHTEmzyO6IgJlnmGrNUP31YpWwWMqrPaIYH/5cQYDbh4DJ01BoCew0E53Uunz9e+5y+IgqXmRv4PGulCBrTjcAu8ZdymEvJtT3rWPmn2UCMTWEKIOA5FSeehFxyZ7OFkyShKYSscRORjRnwgCYjm3KlzQpZFXL67XA2+4WVGMVJxxVCa6y/B7PsS495aeHjb+Nv+v7+CVLVAxqiN24cGZvwA32mFEj+YBcokOq1UuLd6SvU/4KKhfDwjsxUDMoCDvyKkNn0/T/wN2bob+ltapA57WirBmx9SlP5HhkpXn2rKyQJJEeN/UwJV5/MdNmrzaPmJJ20Wd3O3B3lwUc1cU1sePvJOLkxF4eMHViVDLtpiFd342yFn7Xp2XGcFCcHfKVKRfaRXYfJldfKxTso27x2Ol1jODc7HCqoomPre8TylaR9ugOY7Bz2amqVGe0y7qcJTCuRJSPgMMhP2mjfBWGwFc
 orR4VTpx
 32kRxEwSijjQkvoSI93gPfmZuPiXGoz8WznrlsjJUMg+UcJ5O2WiJXZmWyVKYWyzRxkad4YR/2zGzGXGeifPRU250fA2iPSC7RiO83Tu/ABn6RN/fdUSwIDN7GWQlmdaHZUwEdC6fp6Z2fz13nI4ETo/ShnwlVE01l7Hy6QORJt1Bebx+e+DKA9iDOHMdCAEuV4CyeXiZ0VZhWNwcvSA5SupHje+HdBLF8nS3SesqHBd41F9b1NPtJum54n0RaLx1AB78St6/9Y1iM2tY+hcXexE0qZOxGn6r20AhbDKYatKHUWWQXABGPczJz0QdqC9+cf/M2OOnpIQU1op7bRe1Lnwr7g5+XSmsRYwzLB+cJs+k7TMe+gHciIsKkW4+DSkI7/pxoYGYJQU8QTktBJxPR5h8G8RXQG758WVJpxFquV3ktQsN2IezIOOA3RDkc6i///EpsaNyEZXgQFkd4LjlC/bXyIhuthhdiD9XgmwFdEkOpSMIiLfbwGWvyRhVqLvhlGrAUgCTN2ZNUFT6FI1orU7GM4lwBXPbBEc5lhKwz9jemobUSCan/d1rdbfr3nWqgRauY+MPNO7Wg6ELqeVsCGTLuX2/iHP3PZgboS9L74kV9Z6YnWJX2UZFM3Bzd6nAAnHhUVxxx2HfmvasSAeiys1NgM2CVHqpY7uJQmOCzg1FtjW3AZ0xaXsAwfps1UNgLP+v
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
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
---
v2:
- Collect Reviewed-by from Qi Zheng
- Collect Acked-by from David Hildenbrand
---
 MAINTAINERS                          |   5 +-
 include/linux/vmemmap-optimization.h |  32 +++
 mm/Makefile                          |   1 +
 mm/hugetlb_vmemmap.c                 | 399 +-------------------------
 mm/hugetlb_vmemmap.h                 |  24 --
 mm/vmemmap-optimization.c            | 403 +++++++++++++++++++++++++++
 6 files changed, 442 insertions(+), 422 deletions(-)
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
index b3b9fdfa687f..92dd407a60a7 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -10,406 +10,13 @@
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
-	 * When using memmap_on_memory, vmemmap backing pages are at the start
-	 * of the hotplugged memory region. Due to the natural alignment of
-	 * large folios, it is sufficient to check whether the first vmemmap
-	 * backing page of the folio is self-hosted.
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
index 000000000000..e893995e3628
--- /dev/null
+++ b/mm/vmemmap-optimization.c
@@ -0,0 +1,403 @@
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
+	 * When using memmap_on_memory, vmemmap backing pages are at the start
+	 * of the hotplugged memory region. Due to the natural alignment of
+	 * large folios, it is sufficient to check whether the first vmemmap
+	 * backing page of the folio is self-hosted.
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


