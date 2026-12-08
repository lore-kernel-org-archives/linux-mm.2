Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE177606A333
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Qx6ZaXJE
Received: by kanga.kvack.org (Postfix)
	id E35C76B05B2; Tue,  8 Dec 2026 08:32:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE76E6B05B3; Tue,  8 Dec 2026 08:32:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFC4E6B05B4; Tue,  8 Dec 2026 08:32:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A8B1F6B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:32:56 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 031CBA8AAE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:32:55 +0000 (UTC)
X-FDA: 85520906352.09.6296F52
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf13.hostedemail.com (Postfix) with ESMTP id B008420013
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:32:53 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=Qx6ZaXJE;
	spf=pass (imf13.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796736773;
	b=VAoIk1JLBZJhSiqRTjbI4JFULborPxe6g+E721qnYuJWrxmvNHgZF7EISdXRR9tWnsOkyJ
	fZFddOwYXkFApg/A3/FFyMeCxaLdYvGq60aSPckIb3dlZbKRgfuhTKyDbuHJOWwYmdyYqm
	r3m1SPsb2Dn60qhbC0opUFB8nwSTt00=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796736773;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PKEXwOl/WnwPWm/cjmCItJ25WWBpoTxgQRufJKrC7jc=;
	b=cTk+AgsdneJ5hU1b4oGt3/gERKbdL9zFRUUyhfHloZF+J2SmoCvZlRncBM244rVcvHWPYg
	DGfKf3fN8qZIuEyRtIADczSKhuhT7bLZih3eMOlHNlcbGmENmyblFyPHYQDSAEKdSAvWD7
	dAFHI3LNeeH/g9AsjPQ+ZdsPkS5JVvg=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=Qx6ZaXJE;
	spf=pass (imf13.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUwvl850408;
	Tue, 8 Dec 2026 13:32:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=PKEXwOl/WnwPWm/cj
	mCItJ25WWBpoTxgQRufJKrC7jc=; b=Qx6ZaXJEef3kkisRgzxJETV3qYou5e9vv
	S9DaOQavmbp/W761QkskRqlhkkhPARKWSDVHgSd5AwT97s6Xq7736cGifXhfuicH
	E9cV+kLNLM4ddcbcFLDoUHec6+SIjD6TDVn/hbhmEI96XKIoIbGKpwukgiUFBdmM
	Rr/VOVVBGIbGulpllgnaf8VkW+o07LIjvGyGp9fED8RkiivpaHgo+eJVsf/4Luc0
	DFggoalhhE73zu9R4dyDsoOmvBHH9Zn0IOBgTpXmKQKu8ByLUJnGK9iyO/4GQC44
	GAj0kL5EGo9TUrCmyCRoRnthA+D8gwG3xA7qKyEA5MtpoBz6IMzJQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uajnx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:32:33 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYNhv3008375;
	Tue, 8 Dec 2026 13:32:33 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5h2axd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:32:33 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8DWWLx31916778
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 13:32:32 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5F4F358063;
	Tue,  8 Dec 2026 13:32:32 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A9F9D58061;
	Tue,  8 Dec 2026 13:32:28 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 13:32:28 +0000 (GMT)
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
Subject: [PATCH 3/3] s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
Date: Tue,  8 Dec 2026 14:32:19 +0100
Message-ID: <20261208133219.1559914-4-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208133219.1559914-1-hca@linux.ibm.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX8jZVi+Zl2ZZD
 A/Yyd35iFBtfpkZGH7pg149SfoltfXsTZtHaXJWrN4F84AFsjzfILPzTtIhUcLWnIMPsyCscoGZ
 3S8844cYO4TTUw26ADMlq4Qs4TL1/Oio2fTqX6ClToQlj8pYXccNfCE+a/vewi2u8xjrYepoK+t
 M1jGIO+OnQ+xjL2FyTGBceY8Vi2wfRlxx+bg4evnBxjO+7+76TBKJPDO8us4svYBodKQstoxiJ4
 h/IAv73fKbbNS7cEPCQLjyOQlbqFxJiMQGsD+oQNI1A3EZTbL5BOGhTxH35EHnGtcy0YRuwEE9G
 1vd3p/WSRFWLMsCxcbV/oWYc+pWe7rGnl1kZPy97SMzjER93dvAogGCT8zh7PPNoy3qWSxkHtnW
 cMyx7/So2m9wazNObBU0QRi751MB42Kn1L9wv3W/NPf+iAqF8qcWanjxbjTHYXGKlvnp5GFi8ke
 sgNapQqfs+XBLvl+k5g==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1806f2 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=qpQjZc4ZBBN4QVRS-0kA:9
X-Proofpoint-GUID: 2Wi5G3r1037zMG2Wqw2v-t9yhKMium0R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX7Bp8ZfV+3Jwj
 P1TAo2C2wuVhYeZNf7dW4HSrzfJQY3e5h5tkqxWb5dgB2XbMjXvpCJ8mAEAvJbffatRMTB0SppB
 kqndelcmHeJWDnlNmDhZKktuFdjLW8k=
X-Proofpoint-ORIG-GUID: 2Wi5G3r1037zMG2Wqw2v-t9yhKMium0R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B008420013
X-Rspam-User:
X-Stat-Signature: 7yrt9mma91f3qeq9mr5k77ednj33t8xm
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796736773-830700
X-HE-Meta: U2FsdGVkX1+vxBNgLSNuBhHoyD0RPv+fgQVbYvpTrsEJEqKiEF/m8obBpKUSM4ibZy3arhIqkjBDvvaqCAPaG+GqGLZ8+faGBEZEa4BZZJLuWdJZB5AgWUOjZuyWeX0z2vO6jbtpvskKiFqUtMmdPCfN1WByqbaJgzznMKY9oSL6zlmHhn8f8Kmi+LrZAZ6ypSVJ7jHkthiCwccy6r5SRorW7FveCEb28454GnEpJSkgLZesmw5pOOwWxT5yVnK9SK8pqhRSL89J0Ted+9P1jXXBMjF+4M34stGtemyBFYAketmGMFxo5gjp+/YF6UxwyXxN1oBBI8YtqIUumnmqoHZ7DpRqrVkClGQACJvwn9f/VH/VW1L90cVts4/PxxPd6uOkQ/+3IHhDF5WZPkWIvHch7IjQ1vR+xtXZI6wPuJMJ7SUlrniJSUvgujSKbZvd7kWDxpqmqAG1k+KVNZo0x6pBrG9WKfCygAtw9xS1cyXswe1snC326nm1/ZRfdJSPXxUKxLJLCIQ5vqOMgxnbfBDsVAo7RP+cXL6IKPCsAXY7I1Q7mDZIH8Ay7GpMvimfC8FEKBV8PlCTMFIs+fkS4P9HZCn5LII9kD6Z3UMLHgx5ypJH8bXyGKsK+Su2GrrPTXsjlfJzaaEhQj36umeAtE5l4tbHGCxZyJhhuShA5Udq5gjDB1+o14sSzfSW7k2QMoqOHdFvz4wpTwxFXOVq3IpiEY6Nz6bl5+SD+geezhqP/V1He/Tg7PdJwe2nKwjarOvnazjt51DmnNioRBISi1/ebsNMTjotLlMQRwXP1knI7bcc2qK1lZO4OWalbz8o6To16qIDv7iXBK2oYhf6KT5uQ1QOIl1KqpJHovC0iU5mZLhVTuErd1uGuNEbdkIzDIdRuZ4WOBdDvOI5G0pRkmt/TaCHt6rJFpfbWV36MeX+KKHbdJRSszRnYn1Yi7kVqFFEfXGOjxr+MJJy3XG
 P5PkV0SZ
 IB4XH0F4fEUgy7tJ26qE74el7HHoW5SZR4yly8SPojIeoqDhmk3g+W1EwievxwYvyjXO/Ibwk1Bt6vbl3x9gY6kP+YIzDufGP/QcuQ2kFUSyfOc9pBohuAlGP8SbBEZFxqblYevT9ncrEYuV11v9CQALLqcrsDihhFbj3XbR0jRLxQOEH7/vbGESWn/9comTEJNpv4YcwixwiNrywpkc4GbwwZAyGUVOyWvmNgriBiDiXdkKrZlBi2XkHK1PiqlWFs6wYF1dSAU9QJwolyMSrYRISIhKQs0uLb+CwCvzwqYdHn9qoNl6UZajqnRnHpScjURjsznij8cS6TKVP87MFUO/FLWcogCHNZHsY3UnjNGvYK8TzJnVK4g9sTdV3s46h8DLQw2XSM1xOo0j112fISCeH6Lm8eRXwsXmD+v2tQ0vnrwjkShsGgKpLFuVyl9DAQ0VkYCliRt5OrW0JQz+iaViLSPkcIYcnzk23JpLrG+3B6Wyndkc8VTywGaHvodMlOtayaYY8MUCASaWV2TwOic76RLiYn5a2GSreWtYn00LBLEwvh/eUcmvDG0/toTrNo7Wz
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

Now that generic HVO provides arch_vmemmap_replace_pte() and
arch_vmemmap_replace_pmd(), implement them using the existing
ptep_replace_kernel() and pmdp_replace_kernel() helpers.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/Kconfig               |  1 +
 arch/s390/include/asm/pgtable.h | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)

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
index a4ad6eb361d3..bb833908890a 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -2019,4 +2019,20 @@ extern pte_t *vmem_get_alloc_pte(unsigned long addr, bool alloc);
 #define pmd_pgtable(pmd) \
 	((pgtable_t)__va(pmd_val(pmd) & -sizeof(pte_t)*PTRS_PER_PTE))
 
+#define arch_vmemmap_replace_pte arch_vmemmap_replace_pte
+static inline void arch_vmemmap_replace_pte(struct mm_struct *mm, unsigned long addr,
+					   pte_t *ptep, pte_t pte)
+{
+	ptep_replace_kernel(ptep, pte, addr);
+}
+
+#define arch_vmemmap_replace_pmd arch_vmemmap_replace_pmd
+static inline void arch_vmemmap_replace_pmd(struct mm_struct *mm, unsigned long addr,
+					   pmd_t *pmdp, pte_t *ptep)
+{
+	pmd_t pmd = __pmd(_SEGMENT_ENTRY | __pa(ptep));
+
+	pmdp_replace_kernel(pmdp, pmd, addr);
+}
+
 #endif /* _S390_PAGE_H */
-- 
2.53.0


