Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7D4E606A333
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=G/8UDegC
Received: by kanga.kvack.org (Postfix)
	id D24A86B05B0; Tue,  8 Dec 2026 08:32:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CAEAA6B05B1; Tue,  8 Dec 2026 08:32:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B75C16B05B3; Tue,  8 Dec 2026 08:32:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 929256B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:32:49 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1F44E80C2E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:32:49 +0000 (UTC)
X-FDA: 85520906058.07.1D703B8
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf29.hostedemail.com (Postfix) with ESMTP id D0FC312000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:32:46 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b="G/8UDegC";
	spf=pass (imf29.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796736766;
	b=qRQISzWCZIgaLI4RQz2IKXUzBDagEu0vb34Zw/GperFi+fkOlt9iPdhKTaN69sChWdxQcK
	nsmgGmod81rT167wFpnNoDIYl0y8OSXdaH/l0euNwvXCDUjiTxoCy/TRRYj7l7qdEDMiPc
	UE37R3bsAxrVnQ85bUSb2Bg7HcSL054=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796736766;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G5XjIUVQyoLDjaEtD1sig/HrCseNqZ3VkUQJJBfOkP4=;
	b=cOeeaVJhHYCe2VC/2eu1RuxBQNEuwpFJF4f1FQCl4y+kMbN2P7js0rFk0tm25NjzNg6D2U
	c9fArrHtaqFl+9jTtFYAi6R/ADiVUDxuaaCuTfX3JIoLGfrA6MozTLNLQ8rhp75/Cr/VHu
	PG3W9TBiAlTl0lGbyYjtSyDYRhTFhQI=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b="G/8UDegC";
	spf=pass (imf29.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUEl0848661;
	Tue, 8 Dec 2026 13:32:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=G5XjIUVQyoLDjaEtD
	1sig/HrCseNqZ3VkUQJJBfOkP4=; b=G/8UDegCwkIUGu9yWhc3kHU1c7BTGu4Ba
	aqSvlN0hMbdxK8Y3BhqaNhMVH7AmJ1ngGIJhUfuKRVQILGMKy8VTlNVmTzbR5AAm
	7A1r9TkMhb5soQxVS9h62+zpNddqNd/mMajwNmmDqYlwSOVPHxYEvt2BcqcQ3b1N
	n4TGjbGFcga90FGmUNYfJQwyRfnx/MoUj+3Ka5zwEQkU/hIiQF2tmP02R17gIIN8
	AfvH8us/kwORFxgJXMihljveTLoV7vURt+JZ3PE2z3N3l+lhLYADrHITxSpQN1no
	Xf9ymnVBAQl9yHZLRanymQ36mwwDo0x4N9GvQBSBlNaPyfJYmtPoA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uajmj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:32:27 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYGL81365644;
	Tue, 8 Dec 2026 13:32:26 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee280xwb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:32:26 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8DWPUf12124718
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 13:32:25 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8344C58068;
	Tue,  8 Dec 2026 13:32:25 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E88CA58056;
	Tue,  8 Dec 2026 13:32:22 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 13:32:22 +0000 (GMT)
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
        "Liam R . Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] mm/hugetlb_vmemmap: add arch hooks for live kernel page table replacements
Date: Tue,  8 Dec 2026 14:32:17 +0100
Message-ID: <20261208133219.1559914-2-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208133219.1559914-1-hca@linux.ibm.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX7ZhMKmuKMtkY
 Gd9mJvz/OJh2/wiJ5m7iuDeMzS/sWo0kkY/kF9Py0IkjL1VPVfII5H3N+16gRFDlIdyqqvjve6N
 qg6nis/VlA9SHu3901f6ugTVRFe4zGrwgY4Ng1KCbTdj5rvWrLFWYhl5RC3HgGSMRw+6W7A7hSN
 03imJsZV6O1HWurGgVzkcNoRBiehExQkDBXXJha9TXn6Pgl52oT0YRnBP6DSWBLzV5eIFv7sGaQ
 OZkyLvfLpvq+gYmQeeurBkVOsQtxAaE0uvOtHpXXph7HCDlFTDF5JQWFoCzB5MdL1pkKAL0fA+4
 n62+lpujNmbEoA/oHo9RwVLvP3jRoFLmmSKX5u1EstHjH0DeHeN8RjPmKYCz33rn9/1iGRkDcwp
 wmb8upElfEXTXV+iJffwDfm8FjwBUYxRdluufSkEfWq2YoUS1WbAMGQ6cwrWrmRPF/wgYLHB6v+
 PWW0F7LM5ZhjuBOiMuw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1806eb cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=aP4BmJ73HYCavh8wQ3gA:9
X-Proofpoint-GUID: D2NbYQNZRrw8HAeOfFkuTQ8O7vORI43R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX+ddj7NfAkwDt
 myPt7Ad1QleJuiVPhL3f5fTnQpyMBi739YI0M0fZZaoIBz+pexYorMhMlDfW9n/mpabxjB7V7bN
 ReJb6S7xqSIUzFEXImKGxCfDlH/TSow=
X-Proofpoint-ORIG-GUID: D2NbYQNZRrw8HAeOfFkuTQ8O7vORI43R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D0FC312000E
X-Stat-Signature: 8r8876btfr7c3j6hs3njy4t616u3dnc5
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796736766-788783
X-HE-Meta: U2FsdGVkX1/nvBln+IOn9oXII5oLyS3OfzBzSokWOnDelVYSnX2WlTS+JJnwRA5phoiALD1jvcwJahWcCfL9oqtnRgBENPWW9eYlKV/kGEjZZANEpyxVnY+S8oe9/K6VexsPDYr8sNq3lWhoMLfmimQAYOKwiPQZn3BqDPx9CpUTk5xV8pm3sDca277P7+dTAxiwZtIpw+bLEFnHrZm7W8AmnQVxf4lslJ27q1vmSYFalOfZk0HIl1JCnd0agPmlixoWJjVxssaTyF2ahMNtpcU8T00XdSvRpdzSOJRZ976C6d6FSqr/W20HAvaiHeebGDDBzoXGTrNCINjToqTxEG3+abWYChxQMSm2OrFPO3FzsJJAYZKYL7cjef1EG9p9SXJExvJwJyC+vQ8ab+LPGMuMWc92zlB6aDxGDVIEnIslE8rZLNek+PsXFRDZspV2+EdaowL7858Ey0RlkugK7uBqnLV41ecz3P5nJA+/7O2wV+lbSKA90lmb/idy5U5HJdbXGcGY/E/BLrwLZZGb/7s23VWeLwVBHIDTCUb6AI7d7zq2/FEfU/fYxljwRx4/tX6Aw1prWa9y2v6iP7EZSXq/Pw9wdtq4XuIZ8mxhx2mDqXlDX8GUGaZiGOB/YMxoNMnxJVUJtcSPdn0N5luSZLV7JiUKhP+AoIjVfdqB9lFw3LFuEs8VQz0rfmbG7wN7UzY/P5wKLlJEwklzcinZb/eQHdB9D+03uVGNva6eigI0ixc1tkNLuMy+yNV/78crTEtvnRR6RbsGd/NUdTJOEbf97EVDpKZ6ewPu4RF2WCnzpU+ekOBn/FlcbYAAY4wx2BCEWti5tDWXYuFU7z4+raml5Ct0K5dckFcFqCmGDokm3Vxw3piqcpVx7ihB7sl0dluHD8fQdmTMEQrMZ5DDYB9d8JKjOjLbdN6HvWGiMa0VirMp18hnlGBtJH1EGfe1buVYxTFyTbaJ6TEryP1
 I82RGHFy
 4mNv1gzv0WbVhltd+gVCjV220HGe8fBzYBdkjNZapF0+fYw5t+cxtYEn8tYxMsns9Tg9i4Q8B9MRSFAzxDTzkD+KrP8AkwzUWPsd/+GoBEb7cF/QxPDeStcZLDe+tq7UhXS1UsXX/UcwhmNwkk95phJVPTV1wprbruXfE3DeynjWs4BqoFspAzc5EMKi0KcJSPb+e9Liz+dBCjlJw8VPNZjAcR9kkmRT9UiKPLyscrhKHUaihBhW4D7MxfIBbaHVPX7RxlvfC9P6+SpzdPSccseEZwoarwi4OLBrAlKbdlqNYNA60kFT4HxxQMg6XIjSc0dacHtVDo3LJYW4olePDXQ3N0TBKZmwHgWfdTmYd7a4qCoyO9WLsvJHmgMCdNVI3j6x4sYYAImp6n6iIkUsG+U6OIkZIntrRpnJ45CGROH+x+FbIgPsd2uR8mfNIb8409BkugZfXI0VUdf8mGh2o8gdNNg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The HVO code replaces live kernel (init_mm) page table entries when
splitting huge PMDs or remapping/restoring vmemmap PTEs.

Currently this is done via pmd_populate_kernel() and set_pte_at().
However, architectures that do not permit direct valid-to-valid page table
entry transitions need to perform the replacements differently, e.g. by
using special instructions.

Introduce overridable arch_vmemmap_replace_pmd() and
arch_vmemmap_replace_pte() macros for this purpose.
The default implementations preserve existing behaviour.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 include/linux/pgtable.h | 16 ++++++++++++++++
 mm/hugetlb_vmemmap.c    |  6 +++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 66d369870a74..654486210ad6 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -458,6 +458,22 @@ static inline void set_ptes(struct mm_struct *mm, unsigned long addr,
 #endif
 #define set_pte_at(mm, addr, ptep, pte) set_ptes(mm, addr, ptep, pte, 1)
 
+/*
+ * arch_vmemmap_replace_pte() and arch_vmemmap_replace_pmd() are called by
+ * HugeTLB Vmemmap Optimization (HVO) to replace live kernel page table entries.
+ *
+ * Architectures that do not permit direct valid-to-valid page table entry
+ * transitions (e.g. s390) must override these macros to perform the
+ * replacement correctly.
+ */
+#ifndef arch_vmemmap_replace_pte
+#define arch_vmemmap_replace_pte(mm, addr, ptep, pte) set_pte_at(mm, addr, ptep, pte)
+#endif
+
+#ifndef arch_vmemmap_replace_pmd
+#define arch_vmemmap_replace_pmd(mm, addr, pmdp, ptep) pmd_populate_kernel(mm, pmdp, ptep)
+#endif
+
 #ifndef __HAVE_ARCH_PTEP_SET_ACCESS_FLAGS
 extern int ptep_set_access_flags(struct vm_area_struct *vma,
 				 unsigned long address, pte_t *ptep,
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 9aa8af5c8856..8e2b7744f3e9 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -84,7 +84,7 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 
 		/* Make pte visible before pmd. See comment in pmd_install(). */
 		smp_wmb();
-		pmd_populate_kernel(&init_mm, pmd, pgtable);
+		arch_vmemmap_replace_pmd(&init_mm, start, pmd, pgtable);
 		if (!(walk->flags & VMEMMAP_SPLIT_NO_TLB_FLUSH))
 			flush_tlb_kernel_range(start, start + PMD_SIZE);
 	} else {
@@ -231,7 +231,7 @@ static void vmemmap_remap_pte(pte_t *pte, unsigned long addr,
 	}
 
 	list_add(&page->lru, walk->vmemmap_pages);
-	set_pte_at(&init_mm, addr, pte, entry);
+	arch_vmemmap_replace_pte(&init_mm, addr, pte, entry);
 }
 
 static void vmemmap_restore_pte(pte_t *pte, unsigned long addr,
@@ -258,7 +258,7 @@ static void vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 	 * before the set_pte_at() write.
 	 */
 	smp_wmb();
-	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
+	arch_vmemmap_replace_pte(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
 }
 
 /**
-- 
2.53.0


