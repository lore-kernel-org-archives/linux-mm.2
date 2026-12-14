Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE37D606A334
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dJuquBnX
Received: by kanga.kvack.org (Postfix)
	id BCC116B05B4; Mon, 14 Dec 2026 13:35:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B80686B05B5; Mon, 14 Dec 2026 13:35:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A6B886B05B6; Mon, 14 Dec 2026 13:35:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4654F6B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:35:09 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D757C1C3CBB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:35:08 +0000 (UTC)
X-FDA: 85543440696.08.ABD24FA
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf10.hostedemail.com (Postfix) with ESMTP id 92D9BC0019
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:35:06 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=dJuquBnX;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf10.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797273306;
	b=J6BSecjyiy/Lm29p6SjJPFKGeZi0Ovt9B9VEAJVo9w7uo9h6tRWRoxpW3WRGWMU05Fi1qt
	utmFNHGSiNAmRfzwHHkWWhoGXp9As5Q//voMnah8wSribvdmWjO795ctxKQtXdItEyEOUl
	nD8GW5Z7rLARGnEk7mOjvuoiX/PRuHk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797273306;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=5H+TNTggx3zmGVHtcKSQl0bDfqvp6HX6TrdS7eaPlfk=;
	b=IlQBCteuQIwk42wJ6H71vi2IMEOdJtIDMVHrAYklnbDO8asjUEZOcBdJmz1jGQz17ZZ4B+
	Zfw8CYTa1+7RL6euKEQtAIm8UUWF3wzSG5eiA/zqoW2NuznHThdPsnrYhn6Vdp+dAHEMXD
	PuCTwOphTg3dzhcZH1J4hJwqiezncJs=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=dJuquBnX;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf10.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGUP4n2164579;
	Mon, 14 Dec 2026 18:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=5H+TNTggx3zmGVHtcKSQl0bDfqvp6HX6TrdS7eaPl
	fk=; b=dJuquBnXvbT/EaZqIXNCglq5pzTxRjVdxd2bJGbHOibIlDbhpsQhDXgkk
	6IaHBeGAPkLURWv3vnP4PMazYZh5EjrdlgYqTktZkPFvJlcAMs46ElwH3ySD+unb
	5F1mqYYN6fgDSnJIrB7qCcz/NYrH+u+yu/6CzEhmfHrMeGh2LYD/izAsdMGuYSGY
	pZFkSmcOts3TokQRa+hnZs71itmJ2Q2Qa6dkccHqkyxUbQF+lFIg9WxMv+DEpWDZ
	8eOdI+HvaJpraMzZTFzSh5ga2wMpyGPIuDA/XUW7KDSPalGS+QUFvxOW74tEdeUY
	oeDRtZGthae5mNySRIHMrV+X4TrJw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmadu2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 18:35:03 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGJgI31144953;
	Mon, 14 Dec 2026 18:35:02 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ydvab-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 18:35:02 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEIZ1Dg36176214
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 18:35:01 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 55A645805D;
	Mon, 14 Dec 2026 18:35:01 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 330A358054;
	Mon, 14 Dec 2026 18:34:59 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 18:34:58 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        Uladzislau Rezki <urezki@gmail.com>, Mike Rapoport <rppt@kernel.org>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2] mm/vmalloc: Acquire init_mm read lock in vread_iter()
Date: Mon, 14 Dec 2026 19:34:58 +0100
Message-ID: <20261214183458.976462-1-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b2036d7 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=auK_vw826HTkpJbyJvwA:9
X-Proofpoint-ORIG-GUID: jEHI5-gsl7OImbWf1zYAI9SzhmZaD7F_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MyBTYWx0ZWRfXy4Nlamx2+Aqp
 gMl6ZBlEcvyqpup7dH9CCrrEC6SvVGerOcDnmhvX5DViaRxo7tPYbM2UcxQEtcfgniR5JayizTw
 uvrZovBsHXeK/qPnxD37UoMLyEtNmUA=
X-Proofpoint-GUID: PFdt_HKAEJ5_pmHWvUO_s8KJfMhjTkM5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MyBTYWx0ZWRfX3E8a0lhX1Cox
 oV7F52RBB+L8/+Lc5uYJG57Pia+lTRwZLtTcGTwzRKkDBXz+dbTg7a2fWHGVearrQflrNcyDSh3
 cbuNjBBH7SRIgULFBObS8kuj6eQuAnxuhBedVNWjCrf0jGwodowN6LSFxC1wMA3cKd0VeB5wYwf
 dwmgCNp8eiDHWerWcSS8OlYr0NET897vPq5+/Izd1bCglb3yY+b8V08szwUrsUyFNYWA4m5uBT6
 OLQAqVSSH+t2+VwomgYvlLwnzC0vLPXEcZ2peciQfqHv9EStvg/0ydCVCRa3CybsZX1rLutf/4/
 rlw399hwgrpa7AaF3XE2k2SNWNOeS4XQ6HJGHiI6n+8kWxl+9zroDw6vBVleRV6WwDcAut/EtjW
 UyTLPo2zFI9VgCak2OLAWejunblt8QRj3yfrkSs4aLzHFyqrBPg4MqJUwBBKZFdX6rX6HtheZYa
 ufvzlAxXaz3HaTTBFVQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140073
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: fctauswj1ezna3krjdopg37hrdrdz4r4
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 92D9BC0019
X-HE-Tag: 1797273306-179306
X-HE-Meta: U2FsdGVkX185778qXHDMPCcE6VnDHdvJ5206QLFwAL73LZPh9jTDz+jRblC5kUo1eA8QHd3rtQUFmVvXBEX7XpzKfeAvp20rodIWkBkXh+6QaMkWJ4Q1H0QYxyXEMDz4i8DSKA1zTvUId1hOEImRT/hSIwJBXWSSIMJKyDKWSoir6qkYF5k/jnYO3sSvx7EDXohy7fMrqGrr7BagKaBKiKjWNg/uxGcTu7w+Nyj2zfArb18yCUIQX1xD3mubgPqWJVsh3DDw9uBZyDWfaCxkwgG6zAjafxtCJ9I3AffcAuPajl1Lb1iMz8UC6o9fct4c1oZ0qvXJ7QgbOwUDjV6puW8U81M7DrIyly+bRwqcGYMzwwbSBim/wP6aQDOb1lrMC+yJ2TLVN1xVG3ZK/EgGNJ5iGHH18Nlb1eh45qA+dKIGedGRvR7h7cpp8ZIZxdSrByAOU817V+trO3JlqAIws8nRzDdyTQrvi5MeCYkfMLNk45DXjABOd2QyLk9sm442oQCiei9M5iVvKKQgdpyGDAIywG8NstbOtmAI1IxspJKiH5OrtIpe4UYSusFD1BlXgSG/jbvgUHLM6q1Wu5DP9Gnlgm3k8dRv3itsRfAUgOT52H/KYQHxlxhp+WNRo548xQvN4oU2nLhZxhJKbc89FMH8Cs9alosyCBvqrb3FxhZT4SSTsC0Ls82rGubQ9sA1WQhSOOtKrM3neayvij9nJXju3Tg+SR582UkWB7AJOPQs7AxEkpzPs8loaJ9kvaHpnWPQMkZCoIl14TBhY42zSLv4utyyI4g1b7E6Z2v8qYORu6oewUksDFGPQ8OyD/iE9xqSlHPYwNQBxiGjshyG74YB+WayCFV7nyIGz3MYQN06LCaeyBx6zQXVnug50kMv35gSk/5WCrbpo8GDi+mw9movuB4XbivUgf1vYndZ1UJ1g4cjbMwfnnl5TXpVEcNkWVjbmLbEWEeIGCa8L1y
 VoobxBxU
 6mRwDbAMoSM+ZlreEfE9sIbwGiK21wD0w+93wzEJ8sHNYtdsLLV4BCq8t4Xu9Jb0zZTrdrsapYkxWW+FFTgJRSk7q2wPq0+PYkDILTNzTtksDOLaAVWpkDE+cPJ9Hn2ldWZPE1kI1V2fSasSmwu76Nc4M9l7pVkt952KcJNXexuEZToMGGThQJ1skZkr+H5Zfp7ySuYxaOHAPiQSITz3J69/7H4D4HTtu++bZlant+mQ7yngvloTfUIzxpTZfop6HNHPOjRjGtFpw6spihg4xVY+2V1wbEvZt6FrWEj8W2LDRm6XrA3W4kC4y2TWDeMYQevmsAKZ6clw6kGQfc0A6/zshdyRLeN5VSzcxI7bXTWRHKWLK9jfFMPjWMLgEfom9lxb1uXj/PxMu+wIiMpRTAKdYkMmJgcvrTRuy1YvrmlLEFng+KfyZVz1r3qU+RVX6uQpuVgVFd8y79qLsmw1erDSaBaTg2DZAEsgoYtl8icZO8cUuqA/U99njKLKMpSpzuHAgQ2DMV128Nfbp0ILIzhCVCxGLBlpf43RYLMl7msPyYulNtQaqsTytZun21PnyDDD0YV7GzCix6io4l2Ag5hc11A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reading /proc/kcore calls vread_iter(), which walks kernel page tables
via vmalloc_to_page() -> __vmalloc_to_page() without holding any lock.

Concurrent page table modifications, e.g. via set_memory(), can lead to
use-after-free races when page tables are collapsed / freed.

This was reported by Sashiko [1] on a patch series which enables large
vmalloc mappings for s390:

"
__set_memory() holds only init_mm.mmap_lock, while /proc/kcore reads
live vmalloc and module areas through read_kcore_iter() -> vread_iter()
-> aligned_vread_iter() -> vmalloc_to_page() without taking
init_mm.mmap_lock.  Live initialized areas such as BPF program packs
(alloc_new_pack()) call set_memory_rox() while visible to vread_iter().

CPU0 (set_memory_rox)              CPU1 (/proc/kcore)
__set_memory()                     read_kcore_iter() -> vread_iter()
  mmap_write_lock(&init_mm)          aligned_vread_iter()
  ...                                  __vmalloc_to_page()
  collapse_pmd_page()                    pmd = pmd_offset(pud, addr)
                                         ptep = pte_offset_kernel(pmd, addr)
    pmdp_replace_kernel(pmdp, ...)
    vmem_pte_free(pmd_deref(old))
                                         pte = ptep_get(ptep)
                                           <-- use-after-free
"

Address this by acquiring the mmap read lock of init_mm in vread_iter().
This pairs with the write lock held in the page table collapse paths (e.g.
cpa_collapse_large_pages()), similar to what x86 __text_poke() does via
poke_vmalloc_pages() when walking vmalloc pages.

[1] https://lore.kernel.org/all/sashiko-outbox-252751@kernel.org/

Fixes: 41d88484c71c ("x86/mm/pat: restore large ROX pages after fragmentation")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---

    v2:
      - Switch from mmap_write_lock() to mmap_read_lock().
      - Update Fixes tag.
      - Applies on top of mm-stable.

 mm/vmalloc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 24ec24580f13..f918a0dc3ec0 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4912,6 +4912,11 @@ long vread_iter(struct iov_iter *iter, const char *addr, size_t count)
 	if ((unsigned long) addr + count < count)
 		count = -(unsigned long) addr;
 
+	/*
+	 * Avoid use-after-free by concurrent kernel page table
+	 * modifications, e.g. page table collapsing.
+	 */
+	guard(mmap_read_lock)(&init_mm);
 	remains = count;
 
 	vn = find_vmap_area_exceed_addr_lock((unsigned long) addr, &va);

base-commit: 7e88edffe8d5810a4e2d64e6d46741918ce0ab80
-- 
2.53.0


