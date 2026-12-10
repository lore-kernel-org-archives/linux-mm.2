Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1EC360A381C
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tl9gYaop
Received: by kanga.kvack.org (Postfix)
	id 2095E6B07C8; Thu, 10 Dec 2026 06:56:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E0DF6B07C9; Thu, 10 Dec 2026 06:56:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 081DF6B07CA; Thu, 10 Dec 2026 06:56:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D78846B07C8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:56:58 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 27879140696
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:58 +0000 (UTC)
X-FDA: 85527922116.18.2570BF3
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	by imf01.hostedemail.com (Postfix) with ESMTP id CF99940008
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:55 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=tl9gYaop;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf01.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903816;
	b=wErNQKcvqeW5T10Y21WM9FxjTd3Iz015648GPQ+SYVRdFU0d6wQZOASB/He+FEWZhVJ+96
	HvmkWxus72d6L44HCScVJDwOuXad8xzKR1TSC4ffFK8iASZV1BObBFsSsGxXEK4WseMZZy
	hcbWM8tXTYkF3mStcnBdZyVQwAmKf3s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903816;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N+3GYSK/csOmHSTH5zEjP0UnPA+5CkV5US3fUJaf5ig=;
	b=y1k+8S5lh0FzXXwTDdsOhdRN84STdIMfgZOp5A/BLUfCf5FXd9nf5zxo1++IIlTu9Tj0vK
	it90dqgdAZZHWtKR8GnnPOle0U7J2uZzT+BM9kX6a23b2DDVk7m0mhymvIBV+H1ehvPFBv
	Bzz1fwOGtinjng9H0eJHfvfW4C2mbjU=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=tl9gYaop;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf01.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5XUb1073257;
	Thu, 10 Dec 2026 11:56:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=N+3GYSK/csOmHSTH5
	zEjP0UnPA+5CkV5US3fUJaf5ig=; b=tl9gYaop7TFepNqGioxL0UXmdRjPbX9pj
	FNiiwyDRypPGHKgPx+P8eOgphKCG29BwkjCU2BY3V/oxRy/ZmmWIzM0oTPQx9cV5
	NiNpP37YwfAzwUuOd5OxsXNaZUI5XSpn38fDXAOFNdai12C1yX2CuU4jrmdDXpfW
	CoW7B7v8ep3UKhZ1vmHGiDDLpU84UzSU0OIGjPwP7nkn+LRRibhkyDEbSebUfCGx
	I3XheYqgYR5ZCO23rtTfpw0NweNHlzvES1czGrSmQowiHoLAXcIShj0euPlHoLA0
	3x17JhaVizaNSFLJxkbnftxx5hvioG7iYv4dzFN0Ihb14io+WCZLg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43h30u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:35 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7FKWc656036;
	Thu, 10 Dec 2026 11:56:35 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84pxgn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:34 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABtdoO26608182
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:55:40 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D7E1D58051;
	Thu, 10 Dec 2026 11:56:32 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 109495805A;
	Thu, 10 Dec 2026 11:56:30 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:56:29 +0000 (GMT)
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
Subject: [PATCH v2 5/7] mm/hugetlb_vmemmap: add hooks for live kernel page table replacements
Date: Thu, 10 Dec 2026 12:56:11 +0100
Message-ID: <20261210115613.2684136-6-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX9804kzU7iLhB
 f1YEXKiSDK6v44Xe582q6nnsXikEQLsb/VTn/x8VkMv0CzpX4E4+sg0Vmkv3jA00cc4fSS5KVtB
 VjVyZ6JL101FbhvZ60vySREP2g67nbkaaYEdFedADMPVm22gVMTpzPbrXaz9w/ejRWVfDR0fMdf
 NbiAM2MxQlZQreOQeYoef2jpsdGsmqGsYBGQhjAEV3sfMg8Hmi5J9N31kW1bRN9ZvoOkDuV4DNw
 XTxi4CSa4y5KQaLVGh6aecgZzoc82u7A30bdqCbu7ywG3/wm4qLmGPrp0EoyXhcQQXKTDraaktE
 qHLA1USNDPoyeYiTbohOFW0aozacNAD6ulQ+Wlq9Rn3E1MwkcenLVAVmSxAXao++mi5Eivjte+B
 mqQ2g/dRjBDeFeWsSTGvbmv5sTVNxI8m8dSFJ4vNoO0TTUDOGw1Kmt7obnP+5AXqJ3Qb/WSLhjA
 hGPX8YIok/kveAvUq/Q==
X-Proofpoint-GUID: i-BX-lgs6XeZfZK8uHalYxhx1GDmOWz6
X-Proofpoint-ORIG-GUID: i-BX-lgs6XeZfZK8uHalYxhx1GDmOWz6
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1a9373 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=4E0il4Xp6kO0EgcywMkA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXzmf5gkwl9LbL
 wGqad7I71jo51e6c4PnvcmcKhXNV+fNip/e40QkpwZlaAnZ0IgP1vfg7jj31WFTpMjE3btWKzts
 qVfKHqze6009XPgECuHMwZ63t5+QQqI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 3e5xo359n779ao1475w4oiiu1w7dkqww
X-Rspamd-Queue-Id: CF99940008
X-HE-Tag: 1796903815-731625
X-HE-Meta: U2FsdGVkX18GSb7GKpTBcMo/IZFpqzMwHT11YwqcnIkf/NeaWJ10E2je8Q2j+0KyUUQxOReU8eISaJd4i09Uq89a4bq1HttbolZEHBFN57jPHNkqFo1l1K8/K0CxEEWo9GVknFKt0REagAI9VaxdZuWCVeIK78brXHmVFC1WkAwm6eFybit0n0ue5DapzG3LO6VoQSm2J+q44/u8G9qSxebgWJzNIMvJWU4Uo4zu+5T854Fea9NjVUWbQD8BnulHaiH7JwYWYd2eQrX1h9mO8FEwwPibqBjHFKVUM+FW6DfTLGybd+hOD1kTQ2LV0/q7dKcGpGcw5ScNRamALzK4dzg+pCpHbObq6d3W/HbN6ybc9UtXKEJG/amVbvsHJEHbOKKAMWerf2q6BiZjoVq02csc3LJ82GFJpnbfEIqlWt7ExOP6uYyvs4c87b+YyOfJZMqdSqBU+j4t4UwytNFK4HHBs/LOv5Ne8ZOGM2cGLmCrSHBPVcsrxGex8M6dnCTO3QNByhdmQz3CRl4xIUZ7rL9wYxQjAHvf+FMcTp665afD1SajCtmKzEH6ugZkllEpWZmsaOgbQhpk6QKKcwkHWTaYuz/mACoeJmgYvFIjejQPz6UfEEU+WmxUXuAAP3nOFfQ7kEqMFRyQ6T0GuaWO+lJHtyOFW6zos8f0EF1k/HU6wgyw55qv2UkapoeoeFc4USifoXPv6P1AVEjX+Vzzf6FgHDpeklrZSnnlRlkSF65v6e7pjU1O2/IGBRkxdr2NfDWKQnccXs8ghHCHXBuz2mQQIts8UX/TxsYsg0Fzv3bXTP94X6HufMlNqOmMxUZSfV+5k4/3kk9N0F2QqppspaGq/B2bwQdb2qsOH8gJD9g9iHGYjAWAtQcufNEo0OAZjeOgMnAV74FbeAxNSbuMd0L/sEFGmxbcadYjGFPt2q0ijW0iRUkYZZDlLb2wJNaDvUhEq67rhgDYbOHhXg0
 EhzHsY5p
 UuEMt6GxN6pzzYIUXJxk9dCI2RjOBoKhINxS6ClBkhMkhEMd+NxlLusQbcPB3GaVwP0h1uCK/GwjeVmGcm7z30cwabnNCwtzjuNs5GzCIwyUXuEbRpAqBf9qaxkA4DRYPCbhPYHBj1k4Hl0XdiHreaPHLJoR7vdyLDxvKBo9bjQ5x0Lyuk2ccWl5GE+K0bxcshNcC9LMyjdunQlbwaDuIwsVVbcLpYJz53VJmKG3xDVCwPdfOitYP9hupjBzDz6xYGf+U+2bd0kFO9D3Kjl58+DUPVSoNABfvh0uXNHxkSa0w7PmS9vT15b/45cLEP5FDp0LlQmiZhKywxEOVEQwyVhHj6Ar3dMJwN6ekMICBT9W26f8DEQSA3OQHVcNmJ7yfIoMzWJEgLWW4UvsSdWEl/F86scfSdjgas57nrvZQSDolRVhmcIV1l0Of12JGrUpJmB0QrvyIpUgeQyR6Jmx9U1/jK/JCoJLm9qhgDPb6M9V7+CjX0g8dhPzxczJpQJd8gsxbLI7mX5eX0Qnj77rfUpp+Ng5aa/CEsD+PQea1Yvv+70VFPnuUnYWZu3koX53OhlLm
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

Introduce overridable vmemmap_update_pmd() and vmemmap_update_pte()
helpers for this purpose. The default implementations preserve existing
behaviour.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 mm/hugetlb_vmemmap.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index b3d0a5c0127a..bcb58eed656b 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -21,6 +21,32 @@
 #include <asm/tlbflush.h>
 #include "hugetlb_vmemmap.h"
 
+/*
+ * Replace a live vmemmap PTE with another valid entry. The entry may be in
+ * use on other CPUs, so an override must not leave an invalid entry in
+ * between. Architectures that cannot replace a valid entry with a plain
+ * store must override it.
+ */
+#ifndef vmemmap_update_pte
+static inline void vmemmap_update_pte(unsigned long addr, pte_t *ptep, pte_t pte)
+{
+	set_pte_at(&init_mm, addr, ptep, pte);
+}
+#endif
+
+/*
+ * Replace a leaf vmemmap PMD with a page table mapping the same range. The
+ * PMD may be in use on other CPUs, so an override must not leave an invalid
+ * entry in between. Architectures that cannot replace a valid entry with a
+ * plain store must override it.
+ */
+#ifndef vmemmap_update_pmd
+static inline void vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp, pte_t *ptep)
+{
+	pmd_populate_kernel(&init_mm, pmdp, ptep);
+}
+#endif
+
 /**
  * struct vmemmap_remap_walk - walk vmemmap page table
  *
@@ -79,7 +105,7 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 
 		/* Make pte visible before pmd. See comment in pmd_install(). */
 		smp_wmb();
-		pmd_populate_kernel(&init_mm, pmd, pgtable);
+		vmemmap_update_pmd(start, pmd, pgtable);
 		/*
 		 * Modern MMUs allow overlapping TLB entries with different mapping
 		 * granularities only if they map the same physical address. So
@@ -223,7 +249,7 @@ static struct page *vmemmap_dup_page_from_list(const struct page *src,
 	copy_page(page_address(dst), page_address(src));
 	ClearPageVmemmapOptimized(page_address(dst));
 
-	/* Ensure updates to @dst page are visible before set_pte_at(). */
+	/* Ensure updates to @dst page are visible before vmemmap_update_pte(). */
 	smp_wmb();
 
 	return dst;
@@ -261,7 +287,7 @@ static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
 	 * after it. The refcount is zero, so the cmpxchg fails and leaves the
 	 * page unchanged.
 	 */
-	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
+	vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
 
 	return 0;
 }
@@ -278,7 +304,7 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 
 	VM_WARN_ON_ONCE(folio_vmemmap_shared_tail_page(folio) != src);
 	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
-	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
+	vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
 
 	return 0;
 }
-- 
2.53.0


