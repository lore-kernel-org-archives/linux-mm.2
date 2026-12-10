Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6B0F606A6AB
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Xm9yRzWP
Received: by kanga.kvack.org (Postfix)
	id 5D9846B07CB; Thu, 10 Dec 2026 06:57:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 58C2D6B07CD; Thu, 10 Dec 2026 06:57:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4790B6B07CE; Thu, 10 Dec 2026 06:57:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C4E396B07CB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:57:05 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5B1FF1A0689
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:57:05 +0000 (UTC)
X-FDA: 85527922410.20.EF55BB9
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf17.hostedemail.com (Postfix) with ESMTP id 1105140015
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:57:02 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=Xm9yRzWP;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf17.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903823;
	b=EZPqIwrSxrx3DIHgCp5+whutNuCO5YtKo7hq0w6I+Yt8JF++i/379Q6WApZFNZsoSRlYap
	sxRMpGASpn/mNAFqhoDudHILljQxKgXWud1bRw8NhmqqQgoXsDhVhe1VpF5dpYzlfjwFnl
	RMKy4pWARRMbOPzCQmjVY55ni2/nz1c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903823;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aabLx5ggP3n+XT4WWq5xzIc4/T0taOyG0C2ZxzcGfzE=;
	b=cjH0wIB8fVEzsPofdEUl7itnpIdZQWsJaHOY46Q22vqzTWLeurrOCagZGIxXxTH3dgQWfa
	EW9otu/NGWKDN58/6beSrhQKbY59FF2LEra7sP5cNZcQBfWbiqq3puYZbZ7qq2Q8k8AJlK
	usDXhqOMkHd3ZDPZQYur6VJVipD4zIs=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=Xm9yRzWP;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf17.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LpeAh3495366;
	Thu, 10 Dec 2026 11:56:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=aabLx5ggP3n+XT4WW
	q5xzIc4/T0taOyG0C2ZxzcGfzE=; b=Xm9yRzWPbFnIhfIvt07rkSY55IJ/Ab5C0
	cL22AS6qOZ6iyvbth5QHuIe1HhBeJaHPhrRrAalqAB3aRlSAKTSVoFX8TjQdReWt
	IMTz0XRG+rbYHfof+k7J87THLxB+Y+FPOZHreED28Ygf92zMxUGTgoZ5pNlLDz4j
	O2/00tLJk0gTY/JmgsJC21bH91mkZ23tiG5j6DBOQZHDKMJuVtNTCQcNOjVnAvT6
	UIhS0iOD+tiCvGC2Wk9LA5i/K10CM1qR00pQOofzNvhuzpG3KSn6zHsRfKgwNH5B
	ePx8kRSG1SCKftOeeX7RsfAd5XmRXlLU+Eh4WLaAX1w839RtKEJbw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qnefv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:41 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7ABV31052789;
	Thu, 10 Dec 2026 11:56:40 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6dkeg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:40 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABudOH45089046
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:56:39 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0C1B15805C;
	Thu, 10 Dec 2026 11:56:39 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 381E75805A;
	Thu, 10 Dec 2026 11:56:36 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:56:36 +0000 (GMT)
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
Subject: [PATCH v2 7/7] s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
Date: Thu, 10 Dec 2026 12:56:13 +0100
Message-ID: <20261210115613.2684136-8-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: AxO_3KWMYaPU0IrX8L6z7sl7gZAic5gi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX0EfCcypdF4/7
 ZCPLsfv/xMQDunWJYclj7ado/4RYLLL2WjuukeUbqPXdkPFfyTWNvIb6N5MEjvLLLKB2ylbL+40
 CzICB0Ga0EaLpcOWvkr2mJSGQCqQblURf9QIi7Q2I/rFLocZ6vtli86PHTB2fNO9uzOELXc3gh0
 NzvOPzVwpJjYtHPAJVdwC8G/udlIg4D3soj/bpUAC8/CODiZyovYkUEcmmMIack2S9gGduFxEDk
 KzZRmnoE89RT88lUvnZBNhMfS7J6fhcHTaqkRsyyP1Fu95XURV5l28964Lmzcsk1oGlGFZoF2DE
 Le8e6Gf7CbU1FIooEAdxinpu7QMC4wOa3G+wjzl62bz4TgMfgpNCmToGqPU+FfWiz8vxt3WkK6V
 d9X0n05fHFAQiMIWvLqfh4mdPztH2UGg1bOYivnvcZq6SzJ0ccG4OuxRyYKI2U0zukcc2I7o5Sx
 2csGX1mByqqCrdf4tZA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXwYdUQHYOhsuQ
 QDuU7JKMgvTfiuqx7MHXzxC5/fpxoA8Yaf29kjNdsUexfTwKoKCznwK+10IwlMKqh3s75IjCXFQ
 AxkPZw5MhrqkyWqMZOFcfEGn4NCGr0k=
X-Proofpoint-GUID: AxO_3KWMYaPU0IrX8L6z7sl7gZAic5gi
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1a9379 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=qpQjZc4ZBBN4QVRS-0kA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100045
X-Stat-Signature: yzbf3eoppdc6y8fwre91onfpczyxoss5
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1105140015
X-HE-Tag: 1796903822-921924
X-HE-Meta: U2FsdGVkX1+ku+6PyzN+P3xwAm6aeQPfBUb8+By/nL1HCe4nJcm1bEfbXx6QyPFfgf1U11SIYUP1vL/n9DBoWsfo8DY9X3fPoSDGzuSQfpbsq/eCkCrKcjEBURV5sLCVT6Gl4aBQIGq6LL74WZZfYyKBwTRU8B+r69p/iHvZmh6qVI83C7tk2+zicHmP/gxkUaKLZ6iTjnr8Hb9h69OlJtEeunsiBrdj6cZum4tyFUcYpTetf/s7N8mFS7WXmxCFkIzyp2sb3n/9wFXDnz567I0MLXS4+Zw4SI+T+pmjrPpLQWojkcHrHgo741tXw4YEItz0P9+GbNFnjCNFpqew91p/0M6pfQk6MgG+OV90QXe2/mBYrSWx1gT7wWndWJqjLl7jDoVaVVMnzaw+HlWghBmHPJjGZAOLZNK4CIngCytwB8v1uKzYDGcX5N2zk/Ma7FP705XGZZwTfaWq2gTV++g1nVOHWs64x3TZrroSp8Z9+HoEfwTTe4IvdydqWaqT38QZ1vKatGghMPeNDqj7UxN0HqEAWjxypn5Mmy2omXLWI6fn+M3PZcj3BUfhIeRyFyQt/lAQ+fDkwD0R0Bn3ApdACzuxUW737DZA9NkXegZK2ZoZbJW5xfRIApqTTVrfWrguXKe2ff4bl7JfbNL60aGF+bg/LIQrTTqHtsPzYT/6priOWlxkWBQCdnf//AVwVcBuNQR04jFfdmdL7HsVgljhCn+T1COMzd18pGldBhyfX63yOB+7x82l87PT8UP0yQVFDN/0cmqe5WVkuZOtK0n/3+vBs5IwbnmJWttG89fnim4gEb7kYILrDvWMOSTxyBPgZmiR3+uukscvSgvWnMnC+lYEqhfinuUQXquRLkEv1Ji4o+jJE+dASOtUdJ5sWYgIbn0hSd+QMCe749osjXX8UWlqgSWL0fSKymEY2aiVnQhr4SucknymFpoSNpl8Qbg3GimDHAl6Ojvf4NG
 gOB02ixY
 S/LsMS0p8CDI/muIznI8S/ea3WvfCXZyl513EgZTOfKv5rAZBe50E5krChJmN+/X0F1j1bu7pejjOyxOjvjCWgRtRUGNgV3s4mFtv3NV6Win9LG0MXUejIdeMw3hqFGNI9pUXngFOwneiSgu7GuWnzTJS3stRA2lkVyk9ZR4KEfhPML16y+DEHZjITW+1ajprRnVem64e8hax3pPa7hQLeIM2KO4eHxYB75veibmpxZHsIkYY/yR3k5NLjBcNFNDkl833vttM4RNo0vOWW80sLqMQQBSTeQrosyqCyDevD6ammLoBS8nj0wwvK8RBOsNxEQIm0oLawHSTYdQaxA/9UU8urz0T8t+V2vx/W3VOlGtvweg3f0j4ZGXVNRxqdgK67NVNJ4RTQHY1yFjZ0NGmF89cRabSgOh9ZCfXk7NOarooCcTVk00m/k9WRFupl9x5VNyGZDdJbC3JmMkPgXeT3yb5uZm/KBtDV0x9xfvG7eHzVWrn/0myngDgZoZ7vJ+HSqMjKrIAWWy7pOzvbSriyi3ACqJ1LNBJrf23N9/EmJSKKzZHvbzzC3Hf+w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 64e2f60f355e ("s390: Disable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP")
disabled HVO on s390 because the HVO code performed direct valid-to-valid
kernel page table updates via plain stores, violating s390 architecture
rules.

Now that generic HVO provides vmemmap_update_pte() and
vmemmap_update_pmd(), implement them using the existing
ptep_replace_kernel() and pmdp_replace_kernel() helpers.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/Kconfig               |  1 +
 arch/s390/include/asm/pgtable.h | 14 ++++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
index 7138d923d86f..50969070609d 100644
--- a/arch/s390/Kconfig
+++ b/arch/s390/Kconfig
@@ -167,6 +167,7 @@ config S390
 	select ARCH_WANT_IRQS_OFF_ACTIVATE_MM
 	select ARCH_WANT_KERNEL_PMD_MKWRITE
 	select ARCH_WANT_LD_ORPHAN_WARN
+	select ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
 	select ARCH_WANTS_THP_SWAP
 	select BUILDTIME_TABLE_SORT
 	select CLONE_BACKWARDS2
diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index f7ebe667b9c6..e16be3c55a6a 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -2059,4 +2059,18 @@ extern pte_t *vmem_get_alloc_pte(unsigned long addr, bool alloc);
 #define pmd_pgtable(pmd) \
 	((pgtable_t)__va(pmd_val(pmd) & -sizeof(pte_t)*PTRS_PER_PTE))
 
+#define vmemmap_update_pte vmemmap_update_pte
+static inline void vmemmap_update_pte(unsigned long addr, pte_t *ptep, pte_t pte)
+{
+	ptep_replace_kernel(ptep, pte, addr);
+}
+
+#define vmemmap_update_pmd vmemmap_update_pmd
+static inline void vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp, pte_t *ptep)
+{
+	pmd_t pmd = __pmd(_SEGMENT_ENTRY | __pa(ptep));
+
+	pmdp_replace_kernel(pmdp, pmd, addr);
+}
+
 #endif /* _S390_PAGE_H */
-- 
2.53.0


