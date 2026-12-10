Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A7BF606A68E
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jnNzs1Ad
Received: by kanga.kvack.org (Postfix)
	id D056E6B07C5; Thu, 10 Dec 2026 06:56:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CDD256B07C6; Thu, 10 Dec 2026 06:56:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF3026B07C7; Thu, 10 Dec 2026 06:56:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 929626B07C5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:56:56 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 18771C06FA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:56 +0000 (UTC)
X-FDA: 85527922032.20.8359322
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	by imf03.hostedemail.com (Postfix) with ESMTP id B84CF20011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:53 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=jnNzs1Ad;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf03.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903813;
	b=Slc+Ci1w/Wenj8Uyae96ak7l1IERyLiZi5B3vJak2lnEHQxjn2KEo98/2kYf7I7BQpbep3
	aCODkKGdt1jHQzU+r8N16fGEJbGgHtCBVVYSe9wNQ6zb1Mw3v2G1xcJoKvsIkbZD0N9mNU
	/V3nhgHIik3DVxm9WpmsJ3AkR1SFMuU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903813;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e4Ku0M7E12YQWNwcwmCYNqhzbGfpSgGkHAt2Yllqv90=;
	b=zKaLdVVs/1orpHVxzp/ttvclbkT+kzwPO/afhtfahFcS494e/BIapJo/Em/xopDzrbTlDy
	TkPeHn37zzVK2I0z4WqXjlehsfRGgAzpGtuVZ6HWChEcF/2X9z/8wYBukdL3PWGENI8gk2
	3Xo876TW5yfrfhQMaN5JbxE3onlOjyE=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=jnNzs1Ad;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf03.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9NN98E1844562;
	Thu, 10 Dec 2026 11:56:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=e4Ku0M7E12YQWNwcw
	mCYNqhzbGfpSgGkHAt2Yllqv90=; b=jnNzs1AdiAIgPZxvmNoeyPy/Da9+hK+Aq
	9THSf/sjrniIRJfeaGrKmmtRZtOm0/Che9IYoE1gmampAO4b5XmSMXsKoWFY0KAC
	1HY9mdmD7kXnluak8GSF7lh3LhcCQOvqTZArxWXcPGXbImes8xIs8skR7QAkgAJR
	kfixgyhY1YBNeY62ZhExuAntjHApr6CfOv+gkN5Ie+oX1ULxWb/h9HlTwrxwRbwh
	PDmcM7Vm0j43SOBjudpBS8FSSLfNnmha0xelsG712ju16xfa0096ITAPpWm1iqm+
	yHa/NoXQk2KZ3VX2UuA/OLgkI/v+i6Ao2TXJyKUhgUW0HCEGXfTKw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r104n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:32 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7A2Xh3523598;
	Thu, 10 Dec 2026 11:56:31 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxuspjg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:31 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABuTep30474814
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:56:30 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C3C8758066;
	Thu, 10 Dec 2026 11:56:29 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F0A6D5805F;
	Thu, 10 Dec 2026 11:56:26 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:56:26 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Andrew Morton <akpm@linux-foundation.org>,
        Muchun Song <muchun.song@linux.dev>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
        kasan-dev@googlegroups.com, linux-mm@kvack.org,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/7] s390/vmemmap: Use the generic vmemmap population
Date: Thu, 10 Dec 2026 12:56:10 +0100
Message-ID: <20261210115613.2684136-5-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: OzFUdoB5Bm8Eem4zpkmui01DlXsyhojG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXzsU24tPUtgXm
 I96N56/tTdOrExMZkhGkz3B9wnXpBbvTCtYRUf3t00XFEEeGgg/GZ9+sPSx5KrhghAeP/fE+SeV
 4zSLJse7mqPCqek+D9jvgERQWu+oRBmrwMxw01V/OmeysPYsCQQofhZw8o78K2xZ6gzzDdCUcgO
 hD9BJmGhKoI2NswTneCSxCAb25f4g+LQtxnt5DK5BX5qE5CVyLDwpKNAhNBN1mXVb1BBZYh6r8f
 Bfa/dkB2cIJTFkxQaZZKcPv5HdGd4oKQRy9MCossAEXAFYBTyANlWojif8LU27o+X1W5mFDT7kj
 JG44ubYFITRV5POzNbM+y/0t63hmUPwOga6xkIjyP0zaa4YisPTp/xPjTV9qNzv8SQfSfFbWcEd
 T5+Gbz3aJAt9MR227ccVQKiCYQ8sHAaZhVoRMhcH1c5izTbW19htdEpgG8RcO1F1vjbAjr8rzr+
 qfZf0s8AvQIJJ61h54Q==
X-Proofpoint-ORIG-GUID: OzFUdoB5Bm8Eem4zpkmui01DlXsyhojG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX6g1WV/YOTJx+
 PuxowVzJII35C71KEW2NrqNH4OylVyPkLn/uQV+HWQvqrJrcU6p85sOGW5RusxwvnirOcW13BvD
 18a/KmBO3IpsWzJ2Qsi4BCupjXzrJtY=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1a9370 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=968KyxNXAAAA:8 a=VnNF1IyMAAAA:8
 a=qrmLvETITM6H8_FDgFkA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045
X-Rspamd-Queue-Id: B84CF20011
X-Stat-Signature: b6wdtmjx5twn5o39puqco5wqpwqayao4
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796903813-670377
X-HE-Meta: U2FsdGVkX18b1C2TKGrNNuNFzFZIwCfRubiyvoGuFxEWYMG+RFwq71llOdnDcdDREi2HchrwlHqSgK47nUZnv+wk6CwkmgpSB/mYb9cKE6PzoiBahvOOZpCci9toTSuMoRBsPWARfF+py0xNbI+2E1OaIeiLQjVQVt9tfuJFmK5dPp55DzDf4GoVuu/ul2bw+TWf1akMfguNTmmo/NArzusBtZurrm15V4tgRFxhdw/wlC65NO8ov3BnxU1z2ND88XiLkJ1yPw9bCxGPmuWAj/VwBtFQZ+QROkCvYlTsWrpIf5TzAy19WXCs+rIXUy8oi3iSMEzdoBR52YQes4TqXCsUaSVpwhpENVlFKk4+OHsGMdMTLmoXO8Qg2IhsKrFt5p0gBQUEUtlU4im1hD1OPgm+gQdsrEhDTAxeyzOz0CpoC0lhytsSL/KU1Xt0j+i5Xh6ZeXgqgOpwYiCoYVjHtQLbKmO95yb12Y9YTPaUArft3Z8+bNmu3EwbDAwQ+CmcSQyHQSsCYdn0Zm9J0dSm6/BDMq4z9wr3hv0RUE2Jjr1PitRjR/CFqiQxz3tOE2Ui1hbvI5SSWTtEqG7Da6KDUpAg8MVorvnhB0lb2ZdYq48xlVQmcudoKDujn4jkS97Z7seYMSfrDghgBKEpnYJ13OCnsuJpV3F5/tBLdzRr3Jou2JaiQmFpV6KAOr7R2RKKa5IBX96fQlBSWPpX2NGBw0FGr5afjMY+80WfiXrjZNdp+2cC8ZJr/8TBLBNAII2pMIPDW5nmBCZLpt1mq7IzfOGYBtdcppCvtJG2kMuizxTb5PG3BaXWwlUgfJ1J46NNmCE/zly5kVkJD7j3lIEclNxsuPGSA/lFhcuZ3OKnjULOmF+/hU10iev4p3HlXa5jitYh4lGJujO9Gosxq03pMr3sgb2PwJdIPZAtehWddj2b2mZZbHz3UtlIReFQxSYU1WrLMqzz1tnAPiMLVMs
 Sd1/mRIg
 9GsgySQjB+c8TUgeQ/6f1K0W3AdGWkKgsVDUbHTVt9MKILVVMFHsaHsN9qwlKhwvMiCTNnK1MvL7zXpKX6sx4UF4uhZQagdMoUCXK8BF7gzuJa2kgLzfK5ul4I1tnGHRTg4al4XQFYDtFic4TOCIrQteN4Z97Tb6Op9GXph53pTOLuhaUx3pY2VTn9E3Y31CsejIXv9GExjjRvz1HnUhK3wIe/aTZCtXYspifiE6F4Xx4RTkTx5ITm9jgdhtEmTc4f9zzmZqDlMqQ5pq62at0kbsqaYYJX2tSET3g5XQEm+6ZvSk7oQTl4zVhmlQh58GOs3IId5X2ZSTI+CEXQMiE8yHWxvZIbN1SkYEowbrvhxoERZlmF3bdQ3ZzOHWb2dfXfz7pJKgkqkMQQw6mdk1bGOzKAr/p4ZXZoeF94WmF/JOgGd0mDbh7/FRPUaioHbxqURK5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Muchun Song <songmuchun@bytedance.com>

The s390 vmemmap population has a private implementation because its
region and segment tables are 16K and their empty entries are not zero.
The generic early path can now honor architecture page-table orders and
initialization hooks.

Define the s390 orders and initialization hooks, then use the generic
hugepage or base-page population path. The PMD callbacks preserve the
tracking of partially used 1M frames, and the private non-direct
population branches are no longer needed.

Runtime vmemmap tables allocated after slab is available now carry
page-table constructors. Release those tables through pagetable_free(),
while retaining the existing raw-page path for early and direct-map
CRST tables.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Tested-by: Heiko Carstens <hca@linux.ibm.com>
Acked-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/pgalloc.h |   7 --
 arch/s390/include/asm/pgtable.h |  40 +++++++++++
 arch/s390/mm/vmem.c             | 113 ++++++++++++++------------------
 3 files changed, 90 insertions(+), 70 deletions(-)

diff --git a/arch/s390/include/asm/pgalloc.h b/arch/s390/include/asm/pgalloc.h
index d554c475c61f..a6436c0bc5db 100644
--- a/arch/s390/include/asm/pgalloc.h
+++ b/arch/s390/include/asm/pgalloc.h
@@ -17,8 +17,6 @@
 #include <linux/gfp.h>
 #include <linux/mm.h>
 
-#define CRST_ALLOC_ORDER 2
-
 unsigned long *crst_table_alloc_noprof(struct mm_struct *);
 #define crst_table_alloc(...)	alloc_hooks(crst_table_alloc_noprof(__VA_ARGS__))
 void crst_table_free(struct mm_struct *, unsigned long *);
@@ -27,11 +25,6 @@ unsigned long *page_table_alloc_noprof(struct mm_struct *);
 #define page_table_alloc(...)	alloc_hooks(page_table_alloc_noprof(__VA_ARGS__))
 void page_table_free(struct mm_struct *, unsigned long *);
 
-static inline void crst_table_init(unsigned long *crst, unsigned long entry)
-{
-	memset64((u64 *)crst, entry, _CRST_ENTRIES);
-}
-
 int crst_table_upgrade(struct mm_struct *mm, unsigned long limit);
 
 static inline unsigned long check_asce_limit(struct mm_struct *mm, unsigned long addr,
diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index 2d5c2ab06de9..7b309c21f946 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -20,9 +20,11 @@
 #include <linux/radix-tree.h>
 #include <linux/atomic.h>
 #include <linux/mmap_lock.h>
+#include <linux/string.h>
 #include <asm/ctlreg.h>
 #include <asm/bug.h>
 #include <asm/page.h>
+#include <asm/page-states.h>
 #include <asm/uv.h>
 
 extern pgd_t swapper_pg_dir[];
@@ -340,6 +342,11 @@ void setup_protection_map(void);
 #define _CRST_TABLE_SIZE (_CRST_ENTRIES * 8)
 #define _PAGE_TABLE_SIZE (_PAGE_ENTRIES * 8)
 
+#define CRST_ALLOC_ORDER 2
+#define PMD_TABLE_ORDER	CRST_ALLOC_ORDER
+#define PUD_TABLE_ORDER	CRST_ALLOC_ORDER
+#define P4D_TABLE_ORDER	CRST_ALLOC_ORDER
+
 #define _REGION1_SHIFT	53
 #define _REGION2_SHIFT	42
 #define _REGION3_SHIFT	31
@@ -382,6 +389,39 @@ void setup_protection_map(void);
 #define PTRS_PER_P4D	_CRST_ENTRIES
 #define PTRS_PER_PGD	_CRST_ENTRIES
 
+static inline void crst_table_init(unsigned long *crst, unsigned long entry)
+{
+	memset64((u64 *)crst, entry, _CRST_ENTRIES);
+}
+
+#define kernel_pte_init kernel_pte_init
+static inline void kernel_pte_init(void *addr)
+{
+	memset64((u64 *)addr, _PAGE_INVALID, PTRS_PER_PTE);
+	__arch_set_page_dat(addr, 1);
+}
+
+#define pmd_init pmd_init
+static inline void pmd_init(void *addr)
+{
+	crst_table_init(addr, _SEGMENT_ENTRY_EMPTY);
+	__arch_set_page_dat(addr, 1UL << PMD_TABLE_ORDER);
+}
+
+#define pud_init pud_init
+static inline void pud_init(void *addr)
+{
+	crst_table_init(addr, _REGION3_ENTRY_EMPTY);
+	__arch_set_page_dat(addr, 1UL << PUD_TABLE_ORDER);
+}
+
+#define p4d_init p4d_init
+static inline void p4d_init(void *addr)
+{
+	crst_table_init(addr, _REGION2_ENTRY_EMPTY);
+	__arch_set_page_dat(addr, 1UL << P4D_TABLE_ORDER);
+}
+
 /*
  * Segment table and region3 table entry encoding
  * (R = read-only, I = invalid, y = young bit):
diff --git a/arch/s390/mm/vmem.c b/arch/s390/mm/vmem.c
index d2879ce860a1..c53bbc3409e7 100644
--- a/arch/s390/mm/vmem.c
+++ b/arch/s390/mm/vmem.c
@@ -54,6 +54,20 @@ static void vmem_free_pages(unsigned long addr, int order, struct vmem_altmap *a
 	}
 }
 
+static void vmem_free_pgtable(struct page *page, unsigned int order)
+{
+	/*
+	 * Tables allocated by the page table allocators carry a constructor
+	 * and must be released through the matching destructor.
+	 */
+	if (PageTable(page))
+		pagetable_free(page_ptdesc(page));
+	else if (PageReserved(page))
+		free_reserved_pages(page, order);
+	else
+		__free_pages(page, order);
+}
+
 void *vmem_crst_alloc(unsigned long val)
 {
 	unsigned long *table;
@@ -81,11 +95,6 @@ pte_t __ref *vmem_pte_alloc(void)
 	return pte;
 }
 
-static void vmem_pte_free(unsigned long *table)
-{
-	page_table_free(&init_mm, table);
-}
-
 #define PAGE_UNUSED 0xFD
 
 /*
@@ -161,13 +170,11 @@ static bool vmemmap_unuse_sub_pmd(unsigned long start, unsigned long end)
 	return !memchr_inv((void *)page, PAGE_UNUSED, PMD_SIZE);
 }
 
-/* __ref: we'll only call vmemmap_alloc_block() via vmemmap_populate() */
-static int __ref modify_pte_table(pmd_t *pmd, unsigned long addr,
-				  unsigned long end, bool add, bool direct,
-				  struct vmem_altmap *altmap)
+static int modify_pte_table(pmd_t *pmd, unsigned long addr,
+			    unsigned long end, bool add, bool direct,
+			    struct vmem_altmap *altmap)
 {
 	unsigned long prot, pages = 0;
-	int ret = -ENOMEM;
 	pte_t *pte, entry;
 
 	prot = pgprot_val(PAGE_KERNEL);
@@ -181,25 +188,16 @@ static int __ref modify_pte_table(pmd_t *pmd, unsigned long addr,
 				vmem_free_pages((unsigned long)pfn_to_virt(pte_pfn(entry)), get_order(PAGE_SIZE), altmap);
 			pte_clear(&init_mm, addr, pte);
 		} else if (pte_none(entry)) {
-			if (!direct) {
-				void *new_page = vmemmap_alloc_block_buf(PAGE_SIZE, NUMA_NO_NODE, altmap);
-
-				if (!new_page)
-					goto out;
-				set_pte(pte, __pte(__pa(new_page) | prot));
-			} else {
-				set_pte(pte, __pte(__pa(addr) | prot));
-			}
+			set_pte(pte, __pte(__pa(addr) | prot));
 		} else {
 			continue;
 		}
 		pages++;
 	}
-	ret = 0;
-out:
 	if (direct)
 		update_page_count(PG_DIRECT_MAP_4K, add ? pages : -pages);
-	return ret;
+
+	return 0;
 }
 
 static void try_free_pte_table(pmd_t *pmd, unsigned long start)
@@ -213,14 +211,13 @@ static void try_free_pte_table(pmd_t *pmd, unsigned long start)
 		if (!pte_none(ptep_get(pte)))
 			return;
 	}
-	vmem_pte_free((unsigned long *)pmd_deref(pmdp_get(pmd)));
+	vmem_free_pgtable(pmd_page(pmdp_get(pmd)), 0);
 	pmd_clear(pmd);
 }
 
-/* __ref: we'll only call vmemmap_alloc_block() via vmemmap_populate() */
-static int __ref modify_pmd_table(pud_t *pud, unsigned long addr,
-				  unsigned long end, bool add, bool direct,
-				  struct vmem_altmap *altmap)
+static int modify_pmd_table(pud_t *pud, unsigned long addr,
+			    unsigned long end, bool add, bool direct,
+			    struct vmem_altmap *altmap)
 {
 	unsigned long next, prot, pages = 0;
 	int ret = -ENOMEM;
@@ -252,38 +249,16 @@ static int __ref modify_pmd_table(pud_t *pud, unsigned long addr,
 		} else if (pmd_none(entry)) {
 			if (IS_ALIGNED(addr, PMD_SIZE) &&
 			    IS_ALIGNED(next, PMD_SIZE) &&
-			    cpu_has_edat1() && direct &&
-			    !debug_pagealloc_enabled()) {
+			    cpu_has_edat1() && !debug_pagealloc_enabled()) {
 				set_pmd(pmd, __pmd(__pa(addr) | prot));
 				pages++;
 				continue;
-			} else if (!direct && cpu_has_edat1()) {
-				void *new_page;
-
-				/*
-				 * Use 1MB frames for vmemmap if available. We
-				 * always use large frames even if they are only
-				 * partially used. Otherwise we would have also
-				 * page tables since vmemmap_populate gets
-				 * called for each section separately.
-				 */
-				new_page = vmemmap_alloc_block_buf(PMD_SIZE, NUMA_NO_NODE, altmap);
-				if (new_page) {
-					set_pmd(pmd, __pmd(__pa(new_page) | prot));
-					if (!IS_ALIGNED(addr, PMD_SIZE) ||
-					    !IS_ALIGNED(next, PMD_SIZE)) {
-						vmemmap_use_new_sub_pmd(addr, next);
-					}
-					continue;
-				}
 			}
 			pte = vmem_pte_alloc();
 			if (!pte)
 				goto out;
 			pmd_populate(&init_mm, pmd, pte);
 		} else if (pmd_leaf(entry)) {
-			if (!direct)
-				vmemmap_use_sub_pmd(addr, next);
 			continue;
 		}
 		ret = modify_pte_table(pmd, addr, next, add, direct, altmap);
@@ -308,7 +283,7 @@ static void try_free_pmd_table(pud_t *pud, unsigned long start)
 	for (i = 0; i < PTRS_PER_PMD; i++, pmd++)
 		if (!pmd_none(pmdp_get(pmd)))
 			return;
-	vmem_free_pages(pud_deref(pudp_get(pud)), CRST_ALLOC_ORDER, NULL);
+	vmem_free_pgtable(pud_page(pudp_get(pud)), CRST_ALLOC_ORDER);
 	pud_clear(pud);
 }
 
@@ -343,8 +318,7 @@ static int modify_pud_table(p4d_t *p4d, unsigned long addr, unsigned long end,
 		} else if (pud_none(entry)) {
 			if (IS_ALIGNED(addr, PUD_SIZE) &&
 			    IS_ALIGNED(next, PUD_SIZE) &&
-			    cpu_has_edat2() && direct &&
-			    !debug_pagealloc_enabled()) {
+			    cpu_has_edat2() && !debug_pagealloc_enabled()) {
 				set_pud(pud, __pud(__pa(addr) | prot));
 				pages++;
 				continue;
@@ -379,7 +353,7 @@ static void try_free_pud_table(p4d_t *p4d, unsigned long start)
 		if (!pud_none(pudp_get(pud)))
 			return;
 	}
-	vmem_free_pages(p4d_deref(p4dp_get(p4d)), CRST_ALLOC_ORDER, NULL);
+	vmem_free_pgtable(p4d_page(p4dp_get(p4d)), CRST_ALLOC_ORDER);
 	p4d_clear(p4d);
 }
 
@@ -425,7 +399,7 @@ static void try_free_p4d_table(pgd_t *pgd, unsigned long start)
 		if (!p4d_none(p4dp_get(p4d)))
 			return;
 	}
-	vmem_free_pages(pgd_deref(pgdp_get(pgd)), CRST_ALLOC_ORDER, NULL);
+	vmem_free_pgtable(pgd_page(pgdp_get(pgd)), CRST_ALLOC_ORDER);
 	pgd_clear(pgd);
 }
 
@@ -511,15 +485,28 @@ static void vmem_remove_range(unsigned long start, unsigned long size)
 int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
 			       struct vmem_altmap *altmap)
 {
-	int ret;
+	if (cpu_has_edat1())
+		return vmemmap_populate_hugepages(start, end, node, altmap);
 
-	mutex_lock(&vmem_mutex);
-	/* We don't care about the node, just use NUMA_NO_NODE on allocations */
-	ret = add_pagetable(start, end, false, altmap);
-	if (ret)
-		remove_pagetable(start, end, false, altmap);
-	mutex_unlock(&vmem_mutex);
-	return ret;
+	return vmemmap_populate_basepages(start, end, node, altmap);
+}
+
+void __meminit vmemmap_set_pmd(pmd_t *pmd, void *p, int node,
+			       unsigned long addr, unsigned long next)
+{
+	set_pmd(pmd, __pmd(__pa(p) | pgprot_val(SEGMENT_KERNEL)));
+	if (!IS_ALIGNED(addr, PMD_SIZE) || !IS_ALIGNED(next, PMD_SIZE))
+		vmemmap_use_new_sub_pmd(addr, next);
+}
+
+int __meminit vmemmap_check_pmd(pmd_t *pmd, int node,
+				unsigned long addr, unsigned long next)
+{
+	if (!pmd_leaf(pmdp_get(pmd)))
+		return 0;
+	vmemmap_use_sub_pmd(addr, next);
+
+	return 1;
 }
 
 #ifdef CONFIG_MEMORY_HOTPLUG
-- 
2.53.0


