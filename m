Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38A09606A336
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=W2+mtp6W
Received: by kanga.kvack.org (Postfix)
	id 5C9726B05BA; Fri,  4 Dec 2026 07:31:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A0816B05BB; Fri,  4 Dec 2026 07:31:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4902F6B05BC; Fri,  4 Dec 2026 07:31:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1C9DC6B05BA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:31:40 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 06D8E80394
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:31:39 +0000 (UTC)
X-FDA: 85506236718.02.06CFA61
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf21.hostedemail.com (Postfix) with ESMTP id 95DF61C000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:31:36 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=W2+mtp6W;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf21.hostedemail.com: domain of agordeev@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=agordeev@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796387496;
	b=hPVGSmdofi3/OBnXVRkBy0wBu2kARtL604v2YTn1kJH1ox7b66KjGLLa5Ujl3bujvaXIu0
	wDSA9cN2RPP0SFaVOw4GbW83lfA+Tl1s3d1DP+yi6q/LtKHJSbMWAUE3OooHtQZoSQAsY3
	9h6Mi+a04f/2NBC1uS/jAo+beDImzF8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796387496;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Py83fvlaykgSbj2+Xcd2EPEbxF6LHh4WeUt89xHDlrY=;
	b=wO3zlu/7GMvOEnIm7gO5W4TNHUsGq2fF+RyRAyx0+hU4dsJ9DIWDFzKvbHUh/XJRrY0avJ
	xpgfgIZ4VBtgH1Q1dBdfOcKuDTZG3NJGrQrENHbPMkKAMjhYlFIGYdGS2Io6H7LwNGescf
	l1z3wRFZ4SHq+4WG7aO/uTYxoWiwlSM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=W2+mtp6W;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf21.hostedemail.com: domain of agordeev@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=agordeev@linux.ibm.com
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYobr1973938;
	Fri, 4 Dec 2026 12:31:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=Py83fvlaykgSbj2+Xcd2EPEbxF6LHh
	4WeUt89xHDlrY=; b=W2+mtp6WCTK29/9v2yILFN3m+o62BWi+hRGpsCpFOftAkX
	pJVVZgZWpUi+cxoBZL9/fx1pXUf9Z72uDV3cbaSnn+gVgMJP6D9q2SCDg4PwRUE+
	sv9I9uneqGDZC8d71qiWxS6+P8bAPOBRoKloOI7gq0df4xBFSMOc3aq5rI5jd6Qm
	KNiF++xvGQry0aik/8mH//rbYIrIBFEM/baihOCQoyFeQf7dxwxjL8AdrH5t7koO
	lmzqFftv+JDkSH92/0SrWY4Qq5TjSJaybDXNsD4sdWMEDR0DF+sJI/iFaSQubC4N
	zXsGHr05HdRciMxk4eMbr8Tp3fkQAk2QlI36m/uw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghhg64-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:31:21 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJa3m3436444;
	Fri, 4 Dec 2026 12:31:20 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa5v66-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:31:20 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4CVFGL47710578
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:31:16 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DECA520043;
	Fri,  4 Dec 2026 12:31:15 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8B5F520040;
	Fri,  4 Dec 2026 12:31:15 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.68.17.117])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 12:31:15 +0000 (GMT)
Date: Fri, 4 Dec 2026 13:31:14 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Zi Yan <ziy@nvidia.com>
Cc: David Hildenbrand <david@kernel.org>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
        Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
        Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
        Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
        Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
        Kyle Zeng <kylebot@openai.com>,
        Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
        linux-s390@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH v2 5/9] s390/mm: always clear _SEGMENT_ENTRY_READ in
 pmdp_invalidate()
Message-ID: <b62a9090-a334-46ef-9c85-ca461fe98535-agordeev@linux.ibm.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-5-3d4c746e8839@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-5-3d4c746e8839@nvidia.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: vTWOGHJNVyib4U3sIGlNLgnjcyNX8s3-
X-Proofpoint-GUID: 9vCKGi9k2IfNPtVFqTX6tVvBjdzwtg-z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX7vYhRNWuRz2f
 Gai0rESYpNuJeYPf1GdscuPMEqxSnG1qrZe19AhTgjZlvxDv9CtxTwXMe1NQwa9JBOm6QDXC4mx
 h+EGbtrtkR1hBLSqeEyxToJwjzp5Qz+AempLTF7wWNWr25laPN07dYtRceOhGtccXtKLyq8gZMq
 Dj+fRK4J6ZrAwduS5sojQYUWHlumbL5ajtIcpVo8ureyqOffuYDbVID3EEXmVg+CQmUHgGE3GUp
 9cUGIEgoUfGPd1a1XMJMDGp/gMbzS5kTucWpbjZL7tMzahkESaVvLo2RRu10mzVRmNj94b2Shgy
 ecBHWt4L0sEB/7fb6lfQ5+PzUGP7kIE6oaiED3GWXfKWHsU3A5nQVsQ2lhzTIDbFtAKFIxYELtv
 /sDPLJoCNwomudSeuvVyH0g3BR1saYXEHmAyIjDafaNaDPKgrupfF91UzQgiBWna5xI1bhU+jW6
 wHLZRCZl/PEQPDtZrHg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfXxJNNaglx7Eci
 QhKsKvGhZs8+LhjUOEgMYg6Aps4iqJf/X9p8cbEBeFPanpTWhyTRzrHirohqUzVDIhtxgsOaV8C
 hR2gHuRTFmMcLSEZKV3QB1YQ84Q1VDM=
X-Authority-Analysis: v=2.4 cv=Uc7E26SN c=1 sm=1 tr=0 ts=6b12b299 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=Ikd4Dj_1AAAA:8 a=20KFwNOVAAAA:8 a=VwQbUJbxAAAA:8 a=lPEmKpTIdCjOw--0eMcA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 phishscore=0 malwarescore=0 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040048
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 95DF61C000B
X-Stat-Signature: 9o8wefdew9sbjb3ne4wae3y99wbjk876
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796387496-316922
X-HE-Meta: U2FsdGVkX1/zMhs2NsmFSw0XcTYOqbCh38mt6Zn8SRTiYZuUPGZUbroa9FzOVRnZqdSnwdaA97OYBWjRyjymtOrjYFgUpSF4ofpSF9n7+hCXPh/XgKRzd7G+f0xwNGssvxqKcxLnMTovzDPk8o2X6zN3BCRo58AldgNvQNOf2w6euPkaUmozvaQjNrNzXLzDS53wIbPlMD8Y/hxOen2x4CMSB+79i8nFuFYeYuKmTg5IEVihx6PXS7mBtM1Cz+tX0/NI6vt3OqArpjuJjleHenJxddfD8x6yhOTReF8wNePshHisdk7k26xXq25HIUCl/ya9HnhJmndXWtqF/+aFhIjGgfRuZ4eZC4HAjtj2omzDjhz26P+koyeucrfNJHT8ORbhemwXIpJvRc5Nv3fMxAVJZ5+E/CxqgtnLixmGSyCnr5lrKv3LhNgVrTTYPRbB7GyA8KdrdOiagXqOVPKxGaVazFn6L1Vxr+GZFSvWpdHtp3kKeMt7rRWs6Dd6R5cNU0jG37WiOAqMp1mdK9tRZo/eQA+opCEgFcT4AKNn/dJ5UperkDmJiK2mzLTxCvkCelc3TmVZYslynVHnn4s2YPPBHeNzB0430FG95qIWF6i3qQvZKtTVFWlfNP0yhLeWPko4VeQh50VKT5Sim44WcOnjsr5jQ7P3K6X34PDbphaq2WNGiPTaSqLXUBPE1ol+CZpRPKgDUO6yeA2o4ZW60gMpTnp1oKPUUO/v9ZpyUNpx9mY+FJTHt2DOsxKUuBZbwkgC7yu/RZmXsTxaAvCqv9VttU3hQBSLFHlKcXT33Oi7u7AjLweyerlURmWaMiYRKJOVbs9dOL8NwDn6bVCaFKJgbtv6gWTh8D39FO6gWtKPmtadYNZV3MCHGPyfOrLbGaezEx2Xhgri9bUCSXjSQ8A4jsg0GIX6kN2e1r26z+UBSJLLVLcWGxAxx3aItqIe62Ee75Q++UNS58J7U+N
 o99pPY7o
 vfkH7YXFbLA+PMFxLTK5BZalleADEVcVydHekHKd+RkA6xIlRzmxyUPlej03F8tYdswoofzc5THe3+PeaWrs2lW4lUg6nL4FNmeptXUTspBcvqi1d5hNse38qPsXjP7xPRMcPA/+fJdfexow0f/x68f/nWd1gycAoguKrrWPiHa1Wh/5Vk3p6+mQql4Dqp0xdHWXsN5VCgkqBiKCeTr9jP2CFTa9XzWVoX/vqV8xCd/bxGIhV/V2qe94UZTD1EzhBpnL+hODkZgqPuM755CpJ3ZSEc8AsdgEuPGg8tetI/aWt7tdvwOCGA1Ayc0dguAXyxf316+4fjz92EfiQJbpw0XBkoYbITkZXkRjosSZsD/sMLmp4GzkYRIBHNXWz777CVGzAuaIheNA64N5Xk7DXVep5p/uyTvFsMOF1xk2IibF6UtinaqAfsuAQavWffQkNwETVISduszM8Mvq8jlxss4NSzRxty85Wer5pfnKetow+4FFzSBIzOySgo6hyHDY0ndr5MEhA2FJr0lkS97OMu+TnSXgMVmsZ51F1cVBt8cbCNEmYxtJMiABX45/8QsMm3cwCAX4FNbsj0a4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 11:17:53PM -0500, Zi Yan wrote:
> pmdp_invalidate() sets _SEGMENT_ENTRY_INVALID, but that bit alone does
> not make the entry pmd_protnone(). Also clear the _SEGMENT_ENTRY_READ
> bit to achieve it, so that GUP-fast can no longer grab a reference on the
> folio mapped by the invalidated pmd.
> 
> Code can invalidate a PMD and then based on folio refcount decides
> whether it may drop the mapping. That relies on GUP-fast backing off
> from an invalidated PMD, as it does on x86, arm64, and powerpc.
> For example, lazyfree THP discard is about to use pmdp_invalidate() to
> prevent GUP-fast before dropping a lazyfree folio.
> 
> With CONFIG_PAGE_TABLE_CHECK, pmdp_invalidate() already clears
> _SEGMENT_ENTRY_READ, which makes the entry pmd_protnone(), so GUP-fast
> does not follow it. Do that unconditionally. As noted in commit
> 7b4dde5e40ad6 ("s390/pgtable: Add s390 support for page table check"),
> an invalidated PMD that is pmd_protnone() is fine for the remaining
> pmd_protnone() users, which run under the page table lock or are
> lockless walkers that should not follow it anyway.
> 
> To: Alexander Gordeev <agordeev@linux.ibm.com>
> To: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
> To: Heiko Carstens <hca@linux.ibm.com>
> To: Vasily Gorbik <gor@linux.ibm.com>
> Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
> Cc: Sven Schnelle <svens@linux.ibm.com>
> Cc: Jason Gunthorpe <jgg@nvidia.com>
> Cc: John Hubbard <jhubbard@nvidia.com>
> Cc: Peter Xu <peterx@redhat.com>
> Cc: linux-s390@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Reviewed-by: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> ---
>  arch/s390/include/asm/pgtable.h | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
> index 2d5c2ab06de98..fe1ba746203ab 100644
> --- a/arch/s390/include/asm/pgtable.h
> +++ b/arch/s390/include/asm/pgtable.h
> @@ -1781,10 +1781,14 @@ static inline pmd_t pmdp_invalidate(struct vm_area_struct *vma,
>  	pmd_t pmd = *pmdp;
>  
>  	VM_WARN_ON_ONCE(!pmd_present(pmd));
> +	/*
> +	 * _SEGMENT_ENTRY_INVALID alone also marks an old (not young) entry,
> +	 * which lockless walkers like GUP-fast may follow. Clear
> +	 * _SEGMENT_ENTRY_READ too, so the invalidated entry is pmd_protnone()
> +	 * and is not followed, and page table check does not count it.
> +	 */
>  	pmd = set_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_INVALID));
> -#ifdef CONFIG_PAGE_TABLE_CHECK
>  	pmd = clear_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_READ));
> -#endif
>  	page_table_check_pmd_set(vma->vm_mm, addr, pmdp, pmd);
>  	pmd = pmdp_xchg_direct(vma->vm_mm, addr, pmdp, pmd);
>  	return pmd;

Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>

