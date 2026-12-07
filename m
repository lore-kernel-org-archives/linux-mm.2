Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 323D1606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tue938hK
Received: by kanga.kvack.org (Postfix)
	id 59D226B05B3; Mon,  7 Dec 2026 05:33:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 573926B05B4; Mon,  7 Dec 2026 05:33:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4885F6B05B5; Mon,  7 Dec 2026 05:33:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DF0C06B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:33:23 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 30F4DA866A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:33:23 +0000 (UTC)
X-FDA: 85516825086.26.0E00C8C
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf06.hostedemail.com (Postfix) with ESMTP id E831A180005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:33:20 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=tue938hK;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf06.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796639601;
	b=Hsf2x7++lJDI1OEL3qR9NLS4DjWbLCstrOT/PvarqXfO2WzYOhZoLRpn0BvYmKuvevf7Co
	Y4Oz8tF+PHciLOYMMYZu4unr5u5Aa47LufVqH8VHZe+4NlpQQtrlRmtA/EhUrym/FxuBrj
	fYRrmHfp8ssHjyuQ8GVJqmnkRGw8hGo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796639601;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=5Olan4v3nimhSjAS7Q4KgrvqAjbihVMsxCt7esAbbRk=;
	b=eaPewpZKaKd9EsybmgXGM83YlQq0vx5IoGt9sxY/CeyoSzGETHdGGe8OkfzaT3+UlkYMwu
	p9Ao2vTJWY/D2+8GjiMPbbZt8JISwdVdZlU2Lt5iTmZQz7Q6LtwjY47TQkGJoPvvJpPstF
	OIF/sJncb2kHapxUFZhJ23MGtdDKqoA=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=tue938hK;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf06.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AULXE1898668;
	Mon, 7 Dec 2026 10:33:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=5Olan4v3nimhSjAS7Q4KgrvqAjbihVMsxCt7esAbb
	Rk=; b=tue938hKQe+o8PdiljUu2OdtHOindv30mYDoPvouE+jVkFndlp2Lz6dPI
	E6QFj2EGk75ZBox38WnVzPt7VtrNGRkXvQyZ9nTCnqPcTcpUTb3F+3TyaMYmRx3+
	WchusCojcbPRccdjfcKNJlbK0nlXjYuBQS4UGoOEXBCf4ymSyKg9hykn8Pt13L/H
	rDwdQNtFId9PSbcyNCZJ25FmpoMwgUM94p865d1wZFtijOVPuiMARpUbspYiaK14
	PqdyzMI+x34/g1Qnj0R9rjn8/ruo4EqR05kaM4lqtBFeMZ5hpl/pBAw3wjqf0zaT
	eCOCddB1U94lhq52YAGmLH7A2aZAA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c89ee-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:33:15 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nRl02150037;
	Mon, 7 Dec 2026 10:33:15 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxmdty-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:33:15 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7AXEiX6226556
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:33:14 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5208858062;
	Mon,  7 Dec 2026 10:33:14 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 85DC558052;
	Mon,  7 Dec 2026 10:33:12 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:33:12 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        Uladzislau Rezki <urezki@gmail.com>, Mike Rapoport <rppt@kernel.org>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH] mm/vmalloc: Acquire init_mm write lock in vread_iter()
Date: Mon,  7 Dec 2026 11:33:11 +0100
Message-ID: <20261207103311.3071224-1-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b168b6c cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=839VB1pthDUE9vMImDQA:9
X-Proofpoint-ORIG-GUID: ZoifXJz8lYMzL0DlbbrF1TfGEv3DjTGi
X-Proofpoint-GUID: 0b6CEzLfBicLVHqsp1tOozksdlCfarkc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXxlco5hK6ekL2
 jtVtLnmmivZvESKTlzeW6K23ToNad77qgDZPX1GIq5s8b+1C87QokPO3XuQ8FqCFDOkOmdzGlq/
 Y0PsEfjiT+BlJBYImdJG4PhZchQGz9M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX2yZRSD1QIjId
 Ahw74XJgpb+2Hzvy6/zPkK3ZvbxxvavY3syMJSHXJYqaSJdaXjoeOii12e0PShUG7fOPbeY7G/o
 VCIoTO9d+PxIE2sHFpaqlpevQ0n+9HsotqHW7I4h0n3kh83fKQgoG4h9ZbUInKmAeB19nNFoIdG
 VtKfZZAu4Ji0AGUQZ3e669wZBh6a1VYgy1DMiCTxoWWbyuyptItj7a06aCAx0AmyHrVip3BSqwS
 FnlXAbfEQd8oXzUIr5tH3e1hGa9/kj3K27L41Av2m3mw6M6zHLViuF8okwqQWcpqIOZcXac3dG6
 0uJXrdlah7dEF/4mpW7aCPUIfg8Y412+VvYit7U1P+QmkrGjallIlmdMWS68V899lHtfze5BVFc
 bPO54L8SxrlMrudDkb7P/xCCWcsNw9TiE1Pp4fdz9+kf9QcqeK3eRmkVlzQNEjgPGg4IGqIa2bo
 +laB83IVtf/v1HSGVaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070031
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: nxdfxmkcpyuhk57rz59ecuqryyprne3u
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E831A180005
X-HE-Tag: 1796639600-594087
X-HE-Meta: U2FsdGVkX1+9BrRxf6VhDSx15rn1HD6D9Xt2Ui4SIjnEhWFIAUzAd89iKYFt7cNxSSsdp8r67t3aT9Tq/IYfvnqwFvImIxAxcoy+nISW0fApyNPbghAqktht1W4mxZV+X3lVOu7dQ+XZpdYX9J2dno6kXcUc/i0nk4o5KlEjcVOSeVwW3H3FOncmp7mRe8NnJfLNTY/w0H0bQMm2pfImzpusQeBQ2FZNXgkraeIYfSGvwTpObom5+hfsQtSOCDPxRbzao32fiP8fhtpNFfTv0lCQ6ZbX+TApdOlcgiK3EInZja14lw3Q/dqiWDHOn4vgVOQtamA91rZK+5WcBHQtN0o698HcmzcEMmlvf2POChwyFTPUhFWfbojCtKTT7iNXRZTtVJW5oLagiRH2q5X5dJzQE7MmerytkehuQATMxqv2HglRm3Si6F/w2FbnaNfjEhakeLb+HVRg70v8IiH6R//xmdGmGXfW5KqnLNfjoirSsgbAHo5OGwLs94Hi9CQaZmnFMWYUAhXcklRGwUL9BFnGRIarbFeHU4FBUhvzT/meGI5xa73FOpKdTCB0mlj5nM7tar6OMo7EKiwhTLZLt+ixHwQm3SYd7zuyOCsv5Y0Dpb8KwW7/O4yMEtlwA4l7tOZx7xUJuVWckI2rkSG5EIkxTNLVm5g09/0DHLXpycNfDoCElpnK7YfZuzcA2bxclSiO5wN+WD7lrub/+pHY0C3V9qy057TCdBCCKbShCVEyIrHJh4U4LyAWYvpRH+0+syw73qmTsHvxONfwhuUPdOOsDOkI/zBZEp9fU8oQaoq5MtIxJIx4lkG0Qb9tbJZnrtw1j+Gq3xAMDgzg3lkLdyGXXh8a/CJBsTq4JVZVkN3jVdC2JmJkJ0nlGiePn59s1arWNN8XjU5GH689Do4tlNRlJJyVgOnvbcJWX5DU8Ww95MUnMg9MubtFMnPPJIwM90CSj7y6DGv7706vxFa
 BOlI+t8g
 w1VItcSM8nERIC0CBexYPHTIW/6XJ0203YDE7w0UZbaSYNli/MSTl12XZyx2TaD60X0FK8HfwO8dQcAPrPIMQaUMMfCGakbPL4nWjprkhAQ64nEXl4ZH9/bd/g5Gc7b1YQZAq5z4PlNaRLsK2p+baw0KT1WLKCxt99St2pzGgEzbPpvF9iInlUpnzBZXQXrKNY4bpc39XfZl/hJWPeLUefDg261gFZdF25jh/8KjKhXXsQlUdAhZJosME67OPc4qgdZi9eEutO5Gm82PQBOBwrUTsd+28vJoyNHJKrMnglaMEK6b99MrOrOcUI7/HRsX+D8Piraom2PhyttCk3JmmrPhif6kvTziTcsqa3R2u8+VctCB6ffOsoMoFjUQpg3M54IRl9yZKuCvdnkEab2s52j+bd1YFsHqibIsmmJ3nRj6K+eG5UiPGV7kfwjgLP9b4kMMSwL1yD/CykFIRhqlP2zyOg2WJ5oQHl6CNgYV5gbNG0eiiFmOEVIShezeI1w4Po22dI8kpnVGex7x6qV/sN5RWtfoabAPdnd9AN+7AftNzBm0OTEJetpQtuhNG+MGe+tcfWkIPG0XUPzEXrIF2mBzOYA==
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

Address this by acquiring a write mm_lock of init_mm in vread_iter().
This is similar to a recent fix in mm/ptdump [2].

The "Fixes" commit introduced acquiring init_mm lock on huge vmap.
Therefore select that commit to make it more complete.

[1] https://lore.kernel.org/all/sashiko-outbox-252751@kernel.org/
[2] commit 27c32e553834 ("mm/ptdump: always stabilise against page table freeing using init_mm")

Fixes: 26444eb71465 ("mm/vmalloc: acquire init_mm lock on huge vmap to avoid ptdump UAF")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---

Based on linux-next 20261204.
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9

 mm/vmalloc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index aeb1cd4a5385..873ca016bd79 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4917,7 +4917,12 @@ long vread_iter(struct iov_iter *iter, const char *addr, size_t count)
 	if ((unsigned long) addr + count < count)
 		count = -(unsigned long) addr;
 
+	/*
+	 * Avoid use-after-free by concurrent kernel page table
+	 * modifications, e.g. page table collapsing.
+	 */
+	guard(mmap_write_lock)(&init_mm);
 	remains = count;
 
 	vn = find_vmap_area_exceed_addr_lock((unsigned long) addr, &va);

-- 
2.53.0


