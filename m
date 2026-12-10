Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23362606A336
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EXqlkfiJ
Received: by kanga.kvack.org (Postfix)
	id 84A1E6B07BF; Thu, 10 Dec 2026 06:56:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D36C6B07C0; Thu, 10 Dec 2026 06:56:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C2E56B07C1; Thu, 10 Dec 2026 06:56:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 44E9C6B07BF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:56:47 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B394412069F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:46 +0000 (UTC)
X-FDA: 85527921612.23.CD19DFC
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	by imf04.hostedemail.com (Postfix) with ESMTP id 6C24640006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:44 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=EXqlkfiJ;
	spf=pass (imf04.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903804;
	b=SvhabMVbvhtJ42aDVMpVD7PQH1vMle2ODpYFW1nKfsfcdbnq8jFzTDH67SzA9akbyJpcxC
	2F9Da80hMKjDbVwHeiUhRAsDW9KwnsLAZJtAeUdSqCQDRpb5ZMPnv6aYWUTEp1EwFFvOQD
	R5FdXBDiczAh63uYR+6cjk1ik/XsOiY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903804;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wb5f3DzR6hHB1fAvl3G2fflUiYdw7f9JKH2h5L8R90E=;
	b=21DxeE2oIAYg00qeOgEMNBqyKpXn9Tck9ZA/NAZfg5Pcy74lIU+zg0Lz+oGtoOpqH3vLcs
	3ozMsPzh9XhmlsFzXVBhmVJT998bxqxWvIvT6+RZY9oHb1LDZ6JJ9SC/s/EKXu9jlKqVin
	NyE1CBUDvlKZXpL6aOurU5BuWhjyeLU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=EXqlkfiJ;
	spf=pass (imf04.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5XLBm2475163;
	Thu, 10 Dec 2026 11:56:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Wb5f3DzR6hHB1fAvl
	3G2fflUiYdw7f9JKH2h5L8R90E=; b=EXqlkfiJ81u1rce/TH2zWBdwT2/728C46
	3Uv6JbtTiyXRBGsTySPilCXqOESf/cnQS060bv3YuwO3EbmuVYUc5pBnfMtuet3w
	ZYMKMF/bWUn/dNbnBrc9fotR0FxAbaQzLexNcDzT62uG6sd4M9j79aosq/LZMC+h
	+mzid2F50DRaYULfZAghLH0qiqeStOgSO2mLJi9gMVdpfWNaF9AhBE+bcs66iRlS
	dZ6S7Znd5WZURhAmkfUjM1DHdreI+nwbm5m43TGEiEIdDWBu+mhv+vZ+dGkmDYtn
	+Z5fLiK87S4CiMeWnnpcX4HffZVidQOuqQoSWSN7DB9pW+W51CYKg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r1049-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:26 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA75DNr3523609;
	Thu, 10 Dec 2026 11:56:25 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxusphx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:25 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABuNMb24445666
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:56:24 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9B9235805C;
	Thu, 10 Dec 2026 11:56:23 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C02FA58065;
	Thu, 10 Dec 2026 11:56:20 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:56:20 +0000 (GMT)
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
Subject: [PATCH v2 2/7] mm/sparse-vmemmap: honor page-table allocation orders
Date: Thu, 10 Dec 2026 12:56:08 +0100
Message-ID: <20261210115613.2684136-3-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: uAVfrkdUFc2wRRV74TJlLEsa9ooRFWqt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX8DjOmmw04b8A
 SP3wx7Uy3r/InfwX/KV2MRSdhzGbDVT5BPqnCrvQR/Xrz4uTYGRuPOBsNHYGCqXzVdEEKpmzlUe
 D4QT2jdmy6Wju/MVsMxiSmLGmfXJUlj/E24Fe/uwxyf2aZOYyjOTRSzwE6jSoAv7bGts8vLTtji
 36KG41PKF29CpqymtzAjj0G09HwhDQRakPFEShi34AlTD5jto54/t5BucGFpWtMHA2f9cgKu89v
 4VxC1Y5P0J9S4xl3Vj3vhcmUwDcjlC8hHYn5UkoX3FHje0NCFkptntEjE/jEr654bFIH6dOptGd
 1kJmcqRt5kurpZHplvAEiiSISQ7AMl47wshlBWuBiGMSWS74mGhLZWeJ7wnjduWNfIOloxUQLSv
 lgemQm3Vwimck8zQfmMf2pfJ4Fj1I+ZyeECSFqTNPCXO1HgZ2DoWz6VaRuU3mXh+bp0//nwGl/0
 IvlxYcA+ZeeipGzp66g==
X-Proofpoint-ORIG-GUID: uAVfrkdUFc2wRRV74TJlLEsa9ooRFWqt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX6RYZGGCM9XUo
 l5ufL/id6vS69gP3NNs8BgQTh5MpMNUhikVlkBJb+gIaF5Gncdetan90HP6VL0D9ow8DzDgexTx
 Oyv2fIKwh3JKts9CaurJjh8LmPoGLQ4=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1a936a cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=968KyxNXAAAA:8 a=VnNF1IyMAAAA:8
 a=_KGvZBt0Qj6BdDrs_fIA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6C24640006
X-Rspam-User:
X-Stat-Signature: hc1ywp57mxyot3irucb1dr3gs9qp4hza
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796903804-958265
X-HE-Meta: U2FsdGVkX18S2Ze2fnDe7rGQbF7cfRoCbM8By62JHNKs+NAPanTgguRi+bsFxKzDVrHT7+LjaIclNXSWgNcttIjrou6XjHSl2ny1ySYfgrJQChF6kUch42q+MT2qMWK9DP22PlGmneY5u5T5IWv2R6g4isawm9L5LxWb8HYcVgLqhWUpFNSNPX0i7UmrLWp2Vjouiy52DPH6sX2IU996VWyNsOTugmwqgkE18FtCeccqzMnv02ONvh3eV4v4QISHbz/7dcPjPgLkxIClwy8SQIT3VZjXFMraRbYFaBBK5HhZhfpej+u94hcD+KxO8Xbk1xGXccLtipUnlqWa4MCCrpLlWXi37nBMEboMubNCAw1lGrkLXNo7ViPqE+JDj50nrFZjsM+vh6Pmiw7tWHQvBhLnlb4sl74XxeGtMOWwSIPWlF6HC1OhFKYz6bs4KGxzHb09YBSiRLTuQYb02yFG72tXZlYWa02rXPTpizmJApOdOvqiWU8TGJsJwoP5yQCkdScM5ItE4JPwzMlYGLDu76iv7ewyUnXrjKr/9IitzSoVu6XAoYI4JXsUnCHT+mBIiK4TOO2MHzqYm9B9A4yZQL7hiFicLHQIV87K+1StMC7129HnTbGxBK9JHSjl2GcpoCVTXEvmjvYo/gLi1fq0u6TkBzfnzERfMPJPG3NOWrPnQQj7f+DPGptsit4xCZkzYLQ8y438R+dQCj8G6dku1QSVwrtCIRPDkcu38mK5HWQmMNmIzfYJ7EKuYSgm/hL7OIhSIa7K3p3Nij9WZLQrFd7yS+g5u2XrvDNrZzemW6xFZhF6Abxwq0FZznu1jYjFl6NFDL893AQbzIndP2PK+j+Y0GTj5AcY5LkXTGn8VU3gcb7c9FfVAybdew0RTwPNuTla+nbH/efn2e/0pP5TfdkeAQVuWNe3ZQuUNeq52l22hEcojZaD9bj/Urx+2EUnAUsca6jALZLQAgcuCnq
 Pq8pkUfs
 36XG6M/+MGUxxHv+fWwyQ/qDoPLJ68n8tDj5MqAe+esjyRqAJt1pBOidvV8klP9Oe7GMpG4KT03ShF59dKCUDbX+7S9Vkhh6lYaXpHl4lgQAs3Q6fxe6wTrJqyxOe39j7p4CXY5bIabLNAH+CqHe8NVwtCGkoL+dnH2cSOf2Y0m4UyDosIgcQ4kaG6Zvy5KVIYDJRHv8Z1prUZ208G0mzwr/5tpcVs0dJTwgMK0d+HsmKozmKl2pJ2lEsgrizippO8nScZ9vbphaqXUKc6eXor4TSZ9hfOwYdXykkJv6hhqkjm29wXgP4BOrn0tOe4nVf62URTXGlV9G6C+KfFRr3K4L9QboiJzNpkMCmHUWBWt+WQfVsGu7e9ECkvUE5EDsOTYk9FkfHYylDISXNCHi+v2PU2TGyPQje6y+YLBkBHnPMBlAN9E39xY8uN8Hl/ZC0JTln
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Muchun Song <songmuchun@bytedance.com>

The early sparse-vmemmap page-table path allocates one base page at
every level. Architectures whose intermediate tables occupy a
higher-order allocation cannot use this path even when they provide
initialization hooks.

Pass the required order to vmemmap_pgtable_alloc(), use it for the
allocation size and alignment, and initialize P4D tables like the lower
levels. Runtime allocation continues to use the standard page-table
allocators once slab is available.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Tested-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 mm/sparse-vmemmap.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 7c41b751cc03..310951f4ff3e 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -317,12 +317,11 @@ static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
 	return 0;
 }
 
-static __ref void *vmemmap_pgtable_alloc(int node)
+static __ref void *vmemmap_pgtable_alloc(unsigned int order, int node)
 {
-	void *pgtable = memblock_alloc_try_nid(PAGE_SIZE, PAGE_SIZE,
-					       __pa(MAX_DMA_ADDRESS),
-					       MEMBLOCK_ALLOC_NOLEAKTRACE,
-					       node);
+	phys_addr_t size = PAGE_SIZE << order;
+	void *pgtable = memblock_alloc_try_nid(size, size, __pa(MAX_DMA_ADDRESS),
+					       MEMBLOCK_ALLOC_NOLEAKTRACE, node);
 	if (!pgtable)
 		panic("Failed to allocate page table for vmemmap\n");
 
@@ -335,7 +334,7 @@ static __meminit pte_t *vmemmap_pmd_populate(pmd_t *pmd, unsigned long addr, int
 		return pte_alloc_kernel(pmd, addr);
 
 	if (pmd_none(*pmd)) {
-		pte_t *pte = vmemmap_pgtable_alloc(node);
+		pte_t *pte = vmemmap_pgtable_alloc(0, node);
 
 		kernel_pte_init(pte);
 		pmd_populate_kernel(&init_mm, pmd, pte);
@@ -354,7 +353,7 @@ static __meminit pmd_t *vmemmap_pud_populate(pud_t *pud, unsigned long addr, int
 			if (!pmd)
 				return NULL;
 		} else {
-			pmd = vmemmap_pgtable_alloc(node);
+			pmd = vmemmap_pgtable_alloc(PMD_TABLE_ORDER, node);
 			pmd_init(pmd);
 		}
 
@@ -375,7 +374,7 @@ static __meminit pud_t *vmemmap_p4d_populate(p4d_t *p4d, unsigned long addr, int
 			if (!pud)
 				return NULL;
 		} else {
-			pud = vmemmap_pgtable_alloc(node);
+			pud = vmemmap_pgtable_alloc(PUD_TABLE_ORDER, node);
 			pud_init(pud);
 		}
 
@@ -396,7 +395,8 @@ static __meminit p4d_t *vmemmap_pgd_populate(pgd_t *pgd, unsigned long addr, int
 			if (!p4d)
 				return NULL;
 		} else {
-			p4d = vmemmap_pgtable_alloc(node);
+			p4d = vmemmap_pgtable_alloc(P4D_TABLE_ORDER, node);
+			p4d_init(p4d);
 		}
 
 		smp_wmb(); /* See comment in pmd_install(). */
-- 
2.53.0


