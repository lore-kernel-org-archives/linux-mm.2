Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4E00606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FglvtIDY
Received: by kanga.kvack.org (Postfix)
	id BF3E06B07BE; Thu, 10 Dec 2026 06:56:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BCB1C6B07BF; Thu, 10 Dec 2026 06:56:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE1076B07C0; Thu, 10 Dec 2026 06:56:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4A94F6B07BE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:56:45 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C82DF1606B5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:44 +0000 (UTC)
X-FDA: 85527921528.24.F29E401
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf27.hostedemail.com (Postfix) with ESMTP id 89D7840009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:42 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=FglvtIDY;
	spf=pass (imf27.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903802;
	b=CUPtH+3cP+/XvnxWOIx40e+pTxC4Do8AvCsdpFEokGMqbuudv81mnz5ApxpcX0ZXuxDLd1
	d32fT0kh0Vd4kaP0DcjsCMLoPwIvtwUnu55MndV+KOoXkRfnXt12SYDt40MaYVpDeBvnny
	ZcDas2BoLsIz1u7u2S8C9cgVFY/82F0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903802;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SHCcxd1UmiDJt9VJw7bO5sPYPVdtIqasf6QjYy5FX+w=;
	b=b3G8OZcKR7antaAovwuOOLEN/phXHagxM75UNvGj9CJBI8NpmS7oAS34XQ5VS5dGKgWsMz
	wnhyL+kp6wT60/dIBVeGk7taJItDCTMY+HHPItuSwwUI0RZnyZz3MWA5cdmkymN/Hj3SHI
	QEl8rwEIGMwnqudr5swQP6z+pddS7Q8=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=FglvtIDY;
	spf=pass (imf27.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9KM5i22219741;
	Thu, 10 Dec 2026 11:56:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=SHCcxd1UmiDJt9VJw
	7bO5sPYPVdtIqasf6QjYy5FX+w=; b=FglvtIDYuTKhNVsPVkLblLIjISrg8YU/D
	7qo+Ld9e4EVOfXH0yTOnxndL5uZx0xZg+Zx58MwfrYY1by8wE38TlZnTEtTGp03C
	1u/FQaJtLqy085pdosuiY6a5JJXrYylNTqqaogRoy0PZvHGbBTcqr4bXTTSXelFw
	XkunTFCOgKmQI06gGWDZX0hpHFoeKYw4JE+Dk9zsnTxexSpOE9ZHDPKmT5DKiVYR
	0C3R627SUZ39NTmrdQHRGsFo01NZtpnFoE7C+IOC867COcusqrhD+5MA//jHLOZb
	iuJoNao93zaC/u6UpRj6uIrmZxBkiChKGq3mnUBHYKi3UR40LohmQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7wuvm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:23 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9cMSi146081;
	Thu, 10 Dec 2026 11:56:22 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfsmj0chf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:22 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABuK8D26936026
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:56:20 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7EECD58060;
	Thu, 10 Dec 2026 11:56:20 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AB94D5805A;
	Thu, 10 Dec 2026 11:56:17 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:56:17 +0000 (GMT)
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
Subject: [PATCH v2 1/7] mm: make page-table allocation orders generally available
Date: Thu, 10 Dec 2026 12:56:07 +0100
Message-ID: <20261210115613.2684136-2-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXx7CD/emZdniH
 qRW3fpufEgoaB9ixO+HwIFneMx35PrLSekZ0oUPZRpsRUU+KXTSkumL90Ria5k8XdpG6reJzn/U
 Zi6M12auPXleohsU9TF8S8PBSMtMTv6jMaKG05ptzewUXrhunP8B9C/Jkk3Jf9fj9YqxWW4YWhk
 k9Csfa5w+aanKIGVXT9jSI9PQRpEtdS2Dpv7wKEHcHbbaOS6Lb4U+wDbZy1aj26kJRQ9+Chn3dw
 WARx9NHE+/V/zMC+zrV33j4PFE06ZKBOfL6Ku7cmMYKO2UsHeWokMKxVXXQk6YIJiwKPeNGUXgo
 +E9FHfckDZWRWKc7FP+42PP1nm++qsW30ZjviZIW/Yo6R+4ThhLh9wlb9F8VQVXmegvyfF7Z5ZZ
 4GkPyxegZFDF3k2SjqdrHx5OO0J64FMgfa9KYW9b86ALHwOikOeJ+zX6ttJOMzOXaEOl04SR5X+
 xI/81WAldjV9QlCP6VA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX7GZTQpAspklT
 P5O0jdwUtbMlzpwRWexznvEdgD17GCOG2SnSVJbPHaB6Brjgg5tVFH3/vdQHRZKhK+jp08sQdhf
 CWpKmVwaSBv96gxvmmNZIWazUP2PiMY=
X-Proofpoint-GUID: SpykWXH7te9q_maOQmmqnY_u-w53qFnH
X-Proofpoint-ORIG-GUID: SpykWXH7te9q_maOQmmqnY_u-w53qFnH
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1a9367 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=968KyxNXAAAA:8 a=VnNF1IyMAAAA:8
 a=mxFrXN5xdPvb78ApwlEA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 89D7840009
X-Stat-Signature: 5ktpof9xdw5zggedeuiy1w5u9axt5zni
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796903802-281319
X-HE-Meta: U2FsdGVkX1+ePjPvyMy+udTodH0jA07xJeU0RdPTHp3/+XWlhchliw3WV2iCwyfeULe84/PQQZwL79hyB4zc43HttahVi72VH494YV7jlYUT+GXNtRIveofws4ZxbHUEifZFJA751iHEdCqSYAwoCvVpy4kU4kw5KKyC5BK9UTFMmbtwdcW8AU2GF2bT63zEIKiLcp/SuHDBq1/RqpQxR8gYDIJFvE/jbJ+vII9JcGm8kRJvYVjda6LeZsbUHwcPQL9q/RomZZBGBAkT310LfWEi8emuJn/nf1kK9mf6fBM1e4FvdVoXXBbvTeMcfGCecgbr+I+3tKUOx8I94YPvKeP62tr93W4IxqwJWifBfptixuVU3wCk9UVnymT4q076m/CXEtfgamAVXXLimUplRyBKTdl+O8z+TXWZoPge63SdA4KdgjnoGWgnLcHNZ4dpx56FpKVzVP1C4xPbQrXROJHv7m1vfoubBCX2mu468sPX9ee7Oc//IStyvu23V81hu/QRe9M5ZqTyYSuSDLRgM/xN0nBJxVSN1IpJf2WYop4zcgYk5P3f0MpNaNFBlPbaccXXot+xej03ePCn+sCkOG1vFtfuB0gJPrjLYOL5cXNUfIeVVUbXdjhItXhF8BdbdgOfj8z8fQeMp4Udd4391u4ux26UE7M1Ec+O65k3SfHq6Zz8oflm7ixK2cBWGMdJWgpYXXyhb+ShVeD8vTKTQkikY74kscggUvBsKr5KAGgHTKGOgvUKpRwgWl+a+GifxnTeTJNvjHLD6anRHO0WwzCSJh8n1mmpIxtFmdGDnjn/a5559oN5GeaTDJD6Uud1B3wLSd9N6bcy6pI/7ENfCg9qEmzND16oYyewkxQxFKYI1CPqstcpT5lkJZEB3OURtwGhhfVDBwdG98ydvzUUWFMVAtWK3OUt6KVq5/O+Y5sqDFhe8qTAuyZHAiqJhC84wxeLUQ4CQ3F8BtUthJv
 027kd+rc
 CXCRd44TWGldSzfRawZ4JiFFmx97yBTXrdYDaC0k+eEv/w8HYqQtlg+5xXsqo4SW4ztQK+f56HMzdytci2SWc0q+HDfpZIhPk6XgJVefoS+V6lmqdfad/bzBoRE81fp4wlTOPXwHP65pYzCcSmX6dc42gSVzCztXv9ccOIKC/idSiWOAp8A75mdFdTHFPGbRTulvDFGk9YLduPGOFvbcOvpKApSzyvsndMUaSjTsLkf2RyJM1Xiu6pLQC50QWJAkj8kCV1ab70dzSY39aycrBLcsoJMU7Mu9wTbJgATqzEiHrBeTmqGkD2wf/RDY1OtWu8ZHU1pzK3tcSW3mYXwwHsqfrZ/Ati/DCFsyyzIHO6PXQbefmxrvargJTk/TK/9umQp7cAQkPeSb1hTDCKPmQ5RpVVzK570zJ+71qns7w4qqzT8mj0IwXW4dB1Eiv2y6BRxrN+oECGwWZoVvqysJNQRXna2POiHqeNB3TDysGJnyl4AZDaV8wpbCBXhKwgAd/0tm12wAZvJfpc0R3R/sHtFywEsvaZfylVl1Z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Muchun Song <songmuchun@bytedance.com>

PMD_TABLE_ORDER and PUD_TABLE_ORDER describe the allocation that
backs a page-table level, but their defaults live in
asm-generic/pgalloc.h. Generic page-table users outside that header
therefore cannot rely on them.

Move the defaults to linux/pgtable.h, add the corresponding P4D order
and initialization hook, and make the generic P4D allocator honor both.
Architectures that need multi-page tables can now override the orders
and initialize the complete allocation, while the default remains
order zero.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Tested-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 include/asm-generic/pgalloc.h | 11 ++---------
 include/linux/pgtable.h       | 24 ++++++++++++++++++++++++
 2 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/include/asm-generic/pgalloc.h b/include/asm-generic/pgalloc.h
index 58847ebcb9dc..69d34f26dbb5 100644
--- a/include/asm-generic/pgalloc.h
+++ b/include/asm-generic/pgalloc.h
@@ -125,10 +125,6 @@ static inline void pte_free(struct mm_struct *mm, struct page *pte_page)
 
 #if CONFIG_PGTABLE_LEVELS > 2
 
-#ifndef PMD_TABLE_ORDER
-#define PMD_TABLE_ORDER	0
-#endif
-
 #ifndef __HAVE_ARCH_PMD_ALLOC_ONE
 /**
  * pmd_alloc_one - allocate memory for a PMD-level page table
@@ -182,10 +178,6 @@ static inline void pmd_free(struct mm_struct *mm, pmd_t *pmd)
 
 #if CONFIG_PGTABLE_LEVELS > 3
 
-#ifndef PUD_TABLE_ORDER
-#define PUD_TABLE_ORDER	0
-#endif
-
 static inline pud_t *__pud_alloc_one_noprof(struct mm_struct *mm, unsigned long addr)
 {
 	gfp_t gfp = GFP_PGTABLE_USER;
@@ -254,11 +246,12 @@ static inline p4d_t *__p4d_alloc_one_noprof(struct mm_struct *mm, unsigned long
 	if (mm == &init_mm)
 		gfp = GFP_PGTABLE_KERNEL;
 
-	ptdesc = pagetable_alloc_noprof(gfp, 0);
+	ptdesc = pagetable_alloc_noprof(gfp, P4D_TABLE_ORDER);
 	if (!ptdesc)
 		return NULL;
 
 	pagetable_p4d_ctor(ptdesc);
+	p4d_init(ptdesc_address(ptdesc));
 
 	if (mm == &init_mm)
 		ptdesc_set_kernel(ptdesc);
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index bc1353f03b08..c3d17046c51f 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -72,6 +72,23 @@ static inline unsigned long pud_index(unsigned long address)
 #define pgd_index(a)  (((a) >> PGDIR_SHIFT) & (PTRS_PER_PGD - 1))
 #endif
 
+/*
+ * Order of the allocation that holds a page table of the given level.
+ * Architectures whose page tables need more than one page must override
+ * these and fill the whole allocation in their pXd_init().
+ */
+#ifndef PMD_TABLE_ORDER
+#define PMD_TABLE_ORDER	0
+#endif
+
+#ifndef PUD_TABLE_ORDER
+#define PUD_TABLE_ORDER	0
+#endif
+
+#ifndef P4D_TABLE_ORDER
+#define P4D_TABLE_ORDER	0
+#endif
+
 #ifndef kernel_pte_init
 static inline void kernel_pte_init(void *addr)
 {
@@ -93,6 +110,13 @@ static inline void pud_init(void *addr)
 #define pud_init pud_init
 #endif
 
+#ifndef p4d_init
+static inline void p4d_init(void *addr)
+{
+}
+#define p4d_init p4d_init
+#endif
+
 #ifndef pte_offset_kernel
 static inline pte_t *pte_offset_kernel(pmd_t *pmd, unsigned long address)
 {
-- 
2.53.0


