Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D83D606A68E
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YLKjv+PS
Received: by kanga.kvack.org (Postfix)
	id C90AC6B07C9; Thu, 10 Dec 2026 06:57:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C68516B07CB; Thu, 10 Dec 2026 06:57:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B7D9E6B07CC; Thu, 10 Dec 2026 06:57:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C43446B07C9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:57:01 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 34F47140688
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:57 +0000 (UTC)
X-FDA: 85527922074.28.12C8E4C
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf29.hostedemail.com (Postfix) with ESMTP id 004CE120011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:54 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=YLKjv+PS;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf29.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903815;
	b=RdZYHGO1QsL/ecFv9mtiVBicDooFrTsplk3OECKpFkloceoP1DSyjlGyByKhtQXTj0cS+Y
	Scm+Z5+G3ccUe2GTkk1KjVs3IwfNx5E9CGo85hK48k8G6/ale1rcztMGr14Yz7EqO9hzhV
	J3LIo4x/ERNIjY7gXT8ZV9tB35VNff4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903815;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e2WgayingNDgAdLkYn/uGsto9jm/oRtO25MWR+9CEC0=;
	b=56FP30jeGKlQQH7idkCZOyrnwaEygi/srXA6B9HM9jlzN5gqKplST6vwwwRk4biR/ssKdO
	IAhTGxCB2hkcCVJLEwQOUvQ0+TdSxdwvH5LCLpBgPt61GPYP0Dwc+9Z6okx2vGmLtt7CIg
	iqf2fNFQ7cKxJTfVNgqyWMIoay0T25c=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=YLKjv+PS;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf29.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LuXLv3495491;
	Thu, 10 Dec 2026 11:56:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=e2WgayingNDgAdLkY
	n/uGsto9jm/oRtO25MWR+9CEC0=; b=YLKjv+PSteXGa8RmJdZojG76vkUc10U7p
	QJgCiyjqnpFeSuWqQJyOxrYCyCvRdaXSnIFDQHkTVWYUQDh9IM+hN6co93dGbQyX
	mynwJUtpLpuBIxlx4FnEjjBPGCQFbjBT352nhgfubmhkRtI2SR2IqnU4PzDqFfM/
	ujk/LzCvthr63S9lElU+pX0ZcmotlziUEFScicRc0wNUYfpjlxurlu2DCPmqzJ4y
	232Ba05K4+bA0LTmgH6MQC1Mb/tKpIzcvdbsFBErJAm2lPVyIJ4zmmmUPRDqwzGp
	4LaO3n1apJa3dw93mNGf5luFseXR6M9GGKjFdIiFMpqJOUbiaKYGQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78un0qv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:38 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7EEP81052784;
	Thu, 10 Dec 2026 11:56:37 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6dked-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:37 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABua1d26870298
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:56:36 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EB4015805C;
	Thu, 10 Dec 2026 11:56:35 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 24FE65805A;
	Thu, 10 Dec 2026 11:56:33 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:56:32 +0000 (GMT)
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
Subject: [PATCH v2 6/7] s390/pageattr: Add helpers to replace kernel page table entries
Date: Thu, 10 Dec 2026 12:56:12 +0100
Message-ID: <20261210115613.2684136-7-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX4SfcVKN0JB42
 IOyQ7OQYsbivLEVLgyTA11XEqWt/9hrQKC6QewbVA9HrpSFdXIHJ7mKeAoDRudRSmcitGB+K5jI
 flJ9Ry7htDmHP4hw+aPCk9SPvYpY82bWetvsdPmmNrdE0ExLoAjmgPiR442i3QgRgcSMpCdtBxi
 kVfvR4yVtnBp9xJmkiYUhmcz/6S0d6sqNtwLLx74CpV9pFKWAj6cN8YYCkeq2slcYhOYZcgT7s2
 MHsrDynYEu32q8I+4pOBcqzedCfOjegS+/rqaFmGnGnGS6KBMuiT58IwPtZXP2VyLQuDplx43E3
 aKK9tGXJwGrW768mxThNFIxLAvkZjukSIymCIY0gbnTiGwh4SfMHeYm5+FbKugbKi92lV0JthY/
 pafToE1MST5gl3TyCAqPyLfmd4t70pVWE3yACdKu+/j+USFKnlbFAcxHUHHhY0KYrn6p6K8VlzR
 Y62JiqqKR1My1OUgqFw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1a9376 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=SxT5cWqB_cYO2zCymNIA:9
X-Proofpoint-GUID: Y120Kw4hub2qn8Y8IT4seGYm5mJbA1nX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX4TtBLymS+iRs
 DjN9/KyX0+XBzV7LElY2jrKgFsKjbdjZFc4vYBgk3ZWjKsOKsdErvwvEJ6OolyAtYfxB9OufbJw
 W/5sKKYx0a0GW1bpwKnlzXWWNkvjOvM=
X-Proofpoint-ORIG-GUID: Y120Kw4hub2qn8Y8IT4seGYm5mJbA1nX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045
X-Stat-Signature: gasbc7tqohzxe6tbmqjs7pbfij9yhp8m
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 004CE120011
X-HE-Tag: 1796903814-406041
X-HE-Meta: U2FsdGVkX1+Ia6KSSCw2oWn+gVugBLragZGNDkIM3RJ7kD65uFWXgFE6Tb0W7HZnNWnhvllFYvX1h/ceQ2PGETqsk03ihlAWFR1FEyDQCOD/XX+NWtwatAsn/JXfVMFtzfk3rnU3uCvvA0x+D6DwE+i6vWK7AebRXQ1uBJPjBTvVWV+phc/jTSZE4K3G37dPi0mKY1pFTei/LirmEfSxpBFvoMofpuzFwSyhSh4qzQSrmMTWIyYoaGOOyKuT0BV2rah6AyVfXEsXkIT/8dSTdV/8NiFlZ8U5lYq10xkZ9KpQ8dIKZoIcQsUO+dRelVkoORvqPHIMLQPKfQu7/hmhojvSiEp5gOVLU86ese2nJ0nnRqpWjPtWQDYeNjnPvILsyNZuT7EluKfZ5c5J3t0+LQpJ+7MlcUOccHaJvb7OIeOFeEyaCaZmbafOtTxychv4IhDG9qdFzclX8zzz3JSmflEdCn0zkDEWnl5WmAgRDIwzpJ0DNk2sxim2qCKSwfLW+sTkcKzPbJDAd1u1x7v4r0TIxMB3fX/KH5FA07GrcrWeU1vRH2cGppJOWSzI1f7AQ1q8dI9Fk3J0tPcN7u/2RqL1iq0doM8f95WZIX7INEzJJcTnBls6mQRMyAw7Odnj4D29GnItQtDcIJ/CTg/29I8uYj7nuqdpkmgkrzNUIgZQEBOtrTS9GyU7nkaxwWsfW+RWk8YfOjHacvWkr7rrTW5zv0PZtC7z6MoCq8hGKG1QQ/cmCrlBzAwa+b8clKklaYCMYaEm9EVReTTOdWymQi9xZrfXN/fgvZor4ldPy6wgEOFpoujrIiQcstPH3iBgE3wBflUGGx1my+CeyTWMDIZn95lDLqpwxzwALpVuRqrN/sHZpmLregqUWAUWAttY5HruY29SNkid/OhlvwBj/Ydu9hLOh77Wp26mUGEsMzR+rZN+Idboqzm8x4PrXbxvLlC2pFoB4o/ADzQYufe
 biPb9JBR
 qQeh1R2OK+Zxvz2Qg6feiv5r1I8ububysxZ5T1l+kwAqWYx4hSJpu9n52im1b4U7j+7Spx3C3SSp89CrpjEu2w7iTOFoQ+o97wowoJF0G5wV3LOeVHzFlX3Tzt3AV9+urhRprsnhqZjSEPx1Erbn6MNXZ1GFASAJucyTTbZ3FR2uGS4fFbM6hdWByO35anELye57ou7n5BA3X2BpgduKq46+tlKMPs91ehgQUb6SVGkWmmjfQL5wOY0IDdTs0FqqzWGiAC71dW7rEX/1D7HObebqnG9cdAm8YgWHqL7PSbUWKifrWEyXHThcaGKqa+HhYLiW7UyNbQYEWsDgXo+bTEZ6Q+RZGm9OxZGfhDS7IafaVM0xNQS32E0nYQroFfE3a/4KqPc8g8noDQjfXQ0VSt00djSOD7ZQ+V7c556DIYRneKvPxAH+cgGFTaEO67Yv6+VLEFJzWUG5ZSoeboyELQ5OA7sLIFauBzj1qRn8nCraWfszc506LjfBDSmoFIAf9qZTNvrvcWcR3JXM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add pXdp_replace_kernel() helpers which can be used to replace live
kernel page table entries. The new helpers avoid having to use casts,
and passing non-obvious CRDTE_DTT_* constants, when calling pgt_set()
or pgt_replace().

Replace all existing pgt_set() callers with them.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/pgtable.h | 24 +++++++++++++++++++++++
 arch/s390/mm/pageattr.c         | 34 +++++++++++++++++++++------------
 2 files changed, 46 insertions(+), 12 deletions(-)

diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index 7b309c21f946..f7ebe667b9c6 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -1721,6 +1721,30 @@ pmd_t pmdp_xchg_direct(struct mm_struct *, unsigned long, pmd_t *, pmd_t);
 pmd_t pmdp_xchg_lazy(struct mm_struct *, unsigned long, pmd_t *, pmd_t);
 pud_t pudp_xchg_direct(struct mm_struct *, unsigned long, pud_t *, pud_t);
 
+unsigned long pgt_replace(unsigned long *entry, unsigned long new,
+			  unsigned long addr, unsigned long dtt);
+
+/*
+ * pXdp_replace_kernel() - replace a valid kernel page table entry without an
+ * intermediate invalid entry and without stale TLB entries.
+ * Return the old entry.
+ */
+#define DEFINE_PXD_REPLACE_KERNEL(type, dtt)						\
+static inline type##_t type##p_replace_kernel(type##_t *type##p, type##_t new,		\
+					      unsigned long addr)			\
+{											\
+	unsigned long old;								\
+											\
+	old = pgt_replace((unsigned long *)type##p, type##_val(new), addr, dtt);	\
+	return __##type(old);								\
+}
+
+DEFINE_PXD_REPLACE_KERNEL(pte, CRDTE_DTT_PAGE)
+DEFINE_PXD_REPLACE_KERNEL(pmd, CRDTE_DTT_SEGMENT)
+DEFINE_PXD_REPLACE_KERNEL(pud, CRDTE_DTT_REGION3)
+DEFINE_PXD_REPLACE_KERNEL(p4d, CRDTE_DTT_REGION2)
+DEFINE_PXD_REPLACE_KERNEL(pgd, CRDTE_DTT_REGION1)
+
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
 
 #define __HAVE_ARCH_PGTABLE_DEPOSIT
diff --git a/arch/s390/mm/pageattr.c b/arch/s390/mm/pageattr.c
index 80e834e8b8e1..a2e26369af60 100644
--- a/arch/s390/mm/pageattr.c
+++ b/arch/s390/mm/pageattr.c
@@ -51,14 +51,23 @@ void arch_report_meminfo(struct seq_file *m)
 }
 #endif /* CONFIG_PROC_FS */
 
-static void pgt_set(unsigned long *old, unsigned long new, unsigned long addr,
-		    unsigned long dtt)
+unsigned long pgt_replace(unsigned long *entry, unsigned long new,
+			  unsigned long addr, unsigned long dtt)
 {
-	unsigned long *table, mask;
+	unsigned long *table, mask, old;
 
-	mask = 0;
+	old = *entry;
+	if (old == new)
+		return old;
 	if (cpu_has_edat2()) {
+		mask = 0;
 		switch (dtt) {
+		case CRDTE_DTT_REGION1:
+			mask = ~(PTRS_PER_PGD * sizeof(pgd_t) - 1);
+			break;
+		case CRDTE_DTT_REGION2:
+			mask = ~(PTRS_PER_P4D * sizeof(p4d_t) - 1);
+			break;
 		case CRDTE_DTT_REGION3:
 			mask = ~(PTRS_PER_PUD * sizeof(pud_t) - 1);
 			break;
@@ -69,11 +78,12 @@ static void pgt_set(unsigned long *old, unsigned long new, unsigned long addr,
 			mask = ~(PTRS_PER_PTE * sizeof(pte_t) - 1);
 			break;
 		}
-		table = (unsigned long *)((unsigned long)old & mask);
-		crdte(*old, new, table, dtt, addr, get_lowcore()->kernel_asce.val);
+		table = (unsigned long *)((unsigned long)entry & mask);
+		crdte(old, new, table, dtt, addr, get_lowcore()->kernel_asce.val);
 	} else {
-		cspg(old, *old, new);
+		cspg(entry, old, new);
 	}
+	return old;
 }
 
 static int walk_pte_level(pmd_t *pmdp, unsigned long addr, unsigned long end,
@@ -102,7 +112,7 @@ static int walk_pte_level(pmd_t *pmdp, unsigned long addr, unsigned long end,
 			new = __pte(pte_val(new) & PAGE_MASK);
 			new = set_pte_bit(new, PAGE_KERNEL);
 		}
-		pgt_set((unsigned long *)ptep, pte_val(new), addr, CRDTE_DTT_PAGE);
+		ptep_replace_kernel(ptep, new, addr);
 		ptep++;
 		addr += PAGE_SIZE;
 	} while (addr < end);
@@ -133,7 +143,7 @@ static int split_pmd_page(pmd_t *pmdp, unsigned long addr)
 		ptep++;
 	}
 	new = __pmd(__pa(pt_dir) | _SEGMENT_ENTRY);
-	pgt_set((unsigned long *)pmdp, pmd_val(new), addr, CRDTE_DTT_SEGMENT);
+	pmdp_replace_kernel(pmdp, new, addr);
 	update_page_count(PG_DIRECT_MAP_4K, PTRS_PER_PTE);
 	update_page_count(PG_DIRECT_MAP_1M, -1);
 	return 0;
@@ -158,7 +168,7 @@ static void modify_pmd_page(pmd_t *pmdp, unsigned long addr,
 		new = __pmd(pmd_val(new) & PMD_MASK);
 		new = set_pmd_bit(new, SEGMENT_KERNEL);
 	}
-	pgt_set((unsigned long *)pmdp, pmd_val(new), addr, CRDTE_DTT_SEGMENT);
+	pmdp_replace_kernel(pmdp, new, addr);
 }
 
 static int walk_pmd_level(pud_t *pudp, unsigned long addr, unsigned long end,
@@ -221,7 +231,7 @@ int split_pud_page(pud_t *pudp, unsigned long addr)
 		pmdp++;
 	}
 	new = __pud(__pa(pm_dir) | _REGION3_ENTRY);
-	pgt_set((unsigned long *)pudp, pud_val(new), addr, CRDTE_DTT_REGION3);
+	pudp_replace_kernel(pudp, new, addr);
 	update_page_count(PG_DIRECT_MAP_1M, PTRS_PER_PMD);
 	update_page_count(PG_DIRECT_MAP_2G, -1);
 	return 0;
@@ -246,7 +256,7 @@ static void modify_pud_page(pud_t *pudp, unsigned long addr,
 		new = __pud(pud_val(new) & PUD_MASK);
 		new = set_pud_bit(new, REGION3_KERNEL);
 	}
-	pgt_set((unsigned long *)pudp, pud_val(new), addr, CRDTE_DTT_REGION3);
+	pudp_replace_kernel(pudp, new, addr);
 }
 
 static int walk_pud_level(p4d_t *p4d, unsigned long addr, unsigned long end,
-- 
2.53.0


