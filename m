Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2399606A327
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CGOEaTRx
Received: by kanga.kvack.org (Postfix)
	id DE7246B05BD; Wed,  2 Dec 2026 04:58:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D23036B05DA; Wed,  2 Dec 2026 04:58:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C37EC6B065D; Wed,  2 Dec 2026 04:58:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A8EB66B05BD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:58:49 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 416A51C1E46
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:58:49 +0000 (UTC)
X-FDA: 85498593978.10.B0EADE8
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	by imf09.hostedemail.com (Postfix) with ESMTP id B8D90140005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:58:46 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=CGOEaTRx;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf09.hostedemail.com: domain of borntraeger@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=borntraeger@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205526;
	b=zlt9DHZC5u6KsQNHWgF5eOn/b3papKpbF8aIA0Q5+wZ6ZPYQ8/PXdiK/Y9Yr3dKi69a4LT
	CLNS62tzetEFJS+gBB+O2z8qb69W7QsFUtR7ePWhXdWkd9nzUq/yurU9TheyVeGawooJjm
	9YWPDf5ZXFqz8Iry4CY2HUujIa4Q1FU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205526;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m5vR1RqqR9zYvN3oorqMowH0+ndnAj6qc5O6F5RSsv8=;
	b=kkKty65yO4IAwT5+hAFgfNx/e+GVnGWYq7UbWVyIpprdX99MDovfIA+saj2mbZJtUCNoWR
	u+fThP0CWLj3DQn5/RASOwV8rMNA0UJazlVIgnZnWALIoIc1hQrSGx84kqDhmH2iyaAQVr
	aktXceAK/Gr3kFC0GvLjYJQqT6EsVQM=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=CGOEaTRx;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf09.hostedemail.com: domain of borntraeger@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=borntraeger@linux.ibm.com
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B274Wtv4033940;
	Wed, 2 Dec 2026 09:57:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=m5vR1R
	qqR9zYvN3oorqMowH0+ndnAj6qc5O6F5RSsv8=; b=CGOEaTRxFuTTHv53Y6SaDx
	vkInu3abyHWapdO94fYHv4A6MNGZIQZDOokrGTP/F3Zf+TeDiIoRlrQsnHrCaahq
	TKxg/20UYnSAx0eEJhTuXlgdCo3B0KCqc0mY4Mqlpi6JstV5OmkG+IGT1japTTKS
	8V1TZdCzMfWuVD6XmHifn2uNS9si29GmBxlO6wWP24chs19i1GuUR46PtxEczwyI
	4K7hXQZCgbk54j4Oe9w7x92LBUo34MJSDZeCJByAK+L79J+00kM2QxhFleuuWA6H
	32sfXuMAPMRkCNYtqBoVf7hDaLVrMPvFmt0exLkJe4J+ob6snZMTsUbdO5VlqqPg
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp613q0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 09:57:53 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26nLcj1627002;
	Wed, 2 Dec 2026 09:57:53 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq3fjs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 09:57:51 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com [10.20.54.106])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B29vlun48562554
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 09:57:47 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 53FF82004D;
	Wed,  2 Dec 2026 09:57:47 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C6D5D2004B;
	Wed,  2 Dec 2026 09:57:46 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 09:57:46 +0000 (GMT)
Message-ID: <baf526ac-969c-48e3-a040-234b155d5e95@linux.ibm.com>
Date: Wed, 2 Dec 2026 10:57:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 04/23] s390/mm: Clear memory before making it shared
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
        linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
        Marc Zyngier <maz@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Robin Murphy <robin.murphy@arm.com>,
        Steven Price <steven.price@arm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Will Deacon <will@kernel.org>, "T.J. Mercier" <tjmercier@google.com>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Heiko Carstens
 <hca@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        Kiryl Shutsemau <kas@kernel.org>,
        Rick Edgecombe <rick.p.edgecombe@intel.com>,
        Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
        Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
        Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
        Dexuan Cui <decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>,
        Peter Zijlstra <peterz@infradead.org>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
        dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
        linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-media@vger.kernel.org, linux-mm@kvack.org,
        kvmarm@lists.linux.dev, patches@lists.linux.dev
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-5-aneesh.kumar@kernel.org>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261202095446.2029567-5-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: YBJSuSgaDCSmFTmhfZ4iCP9CxTmazNB2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfXxzylrlNhjkLs
 UMQ7HgzvO5bGzglNY1XoL2ilxQJOZMaZgjcWYQBsZiHUIT7g4w2U/fAYnkhXDVhfwBFg0C+MZHT
 DxOvPV+dMG9maW/Otygyx863PTjILKY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX5BJv21s6NCaJ
 k0NxttLksNGUiTDVv+72XUE40diYDlH0a1UdVofHHXGIQjpfALHk4fd30OMTZOj7J0l5m5RlJbd
 VOtYkmegcH7WlWmOtP71jhU4hjPYUJxzi8Hra34kHqJGhVVxlZBqQeFK1BqVaMgtLVhiW1xHP0d
 LGhb9MtGxKqM4KU9JCu8HiinMUH7lsK0EBeGfOLz0sgXAAtaGgzvbHMnBRSHh+GS6vpTMTLW4IF
 m2gkPbMUKsGxbndDwcI3p490l9Z/cptKXM75K0TZAdvlP1TGFFOv1+c3ExJEZZzRVo0D/fq/tc0
 Rm4XQSemZog4oOOV+hA5hsrSwjNT6HNvYgyDmCjQzt4ATOwKUhh4F1FJ0SGFvE+DYTnFbwDJdod
 vftojmStRDht9FV/Jj5fq4YeQegsPqxypo5rm2GmxpzaEasUFH4SF/H9rAt1w/jqlthlQKd4Ll6
 SzaB1Uw7E5wmCqi4Y9w==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0feba2 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=mvg2rPEB6maArrqreQsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: jazOeLRxS6Z3e32GEVu6ZP5SA8GllAj_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020038
X-Stat-Signature: 3q1o3una85jwfay5rakn4y7jfhsmpdwb
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: B8D90140005
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796205526-308813
X-HE-Meta: U2FsdGVkX1/+cvskKKTa4dPdq/u84kmUeA+NsmQBcFUO81/rQhewyVnjicPqcyabrzfGBe0edLg5bkhzm5KnFLW929N/iLF+B0rELB/Uq7R5dvdbwxQfgtvtp0sDmNVb5KbRU7+qJzZkPtNeHtdJrWRbYEEp/P/XuikDjC0BSYOgkuwMWl2rmRc4jGcWHtF86FZnSMav1RbgV+Q4zK+pwJPQp7iHPvXduMPMq39lu+7J/QhCSc/5F2c4rgXAe/6oCmVdZKtrtgkysp6ygOJwcdnloPNois412BgXdTjhIXjI58gB0Gdw3xGWQotgZdBSTvXnp9y9dP6u3HUPZFolZz4U3GEDoGMwVOQ6qx1YNA9Jjnce++sms1qqHIX+q3wAw9mqfpBw7g8S+ZeN56Exu2LwrNo6zziCBqaErg23h1Kcdomu0+PNskaV0lF4HFtABSsXWR1B+csGYrphgTrFvJmvouLSGl0pPAvCdQzB4759Ik6IW420y7Vp2kSKCHdxVM9tWfNwjm+UyYidZPusM8vZy5mGO1NOb08Mjna4EPJxeSb6ggWSj9Ic7yG1rpXLXAuvVImHX8Czf+kBrrxjMxqOz44bfAPGCoEQHxTtkR0gLg5vOpUxxcp264kI4OnxS5b/2SGaIWprBKEvPcF2Yht81gMTxfR6geiYcWiVlmZgYsvuymGwbwj2HgTqdgjvps40iKD50DwOUkf9wBkvMGnbUo/mH9fd3nq44JtAMog2gtTp1nImAhDZRJBkvS8/kzGv/kELD3t1bIXs+o6Uly12QYd5CGSmsBC7MW1PsfWQvAdum1iFqbtiCZOKFiJ6j0Ch5eEGwbgJym/FlChHkR5gWGmMbgKtmOxg5aSXl2bF0pj6Dm0HgrZ+rIa/upt39Ihso0o6R4qmrfu2bs0rdLO+OQfH8wfBjoeh/F3AK28fcAa1pmr9L7zczNXvVeSutqo5OZqrufklaW6oUi+
 9GDP0oI2
 qwmOk9A4ULa/SjkfSfy7lqst/jj9a6GVBxwbkn40UJIIoZc6nALDCgvhYPXwSc5alkOreJaUdBOuBe61oHPtZ0tKxuVPJbg0nopqxE3SLe7zNeX0XKheaGLzWS6p6JbgHxZdsvUEn2UpjKtR0dSLv9NNMqMIa4dqs+AaeNzniWf8J1YrlAxTtdevV8wKdy2e6Aki2JqzAFpeiw93vJXWCRWNlf6c6uv2yYdL1hv/BD6eTuqFbiVrDzyaL/88H839P2x847LjoEYM72aiMlexO3YE5Q8MhkSxN2D54xO4E6+ixVpyMvMs+8a0iZOtKYQ9PBV0NREtJLc1Wv0K/jjKzoU2U2iVZiWHmAP5OqMEaAP3vF52SrXVMAHGUP0lK9Iw7oXrBCQwQv/sENe7udmok93IrCtvxrLBQW3cuuQLMDj3rJ8IXxkgC2GUtE09oc236KhaciQLyMjv8ia4APLBHZOeKhT4C90WmGcKbo0XOVxIWv+oh/01p3Gfgu0ll1naiAfDAXhQ3mc11LotH3te+owWDODcksXmXZw1D+iZVlxtqYQRdChJjy8JaQLr4mnuGlzzjVqocnAcjBRnie+M/DYejAQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 02.12.26 um 10:54 schrieb Aneesh Kumar K.V (Arm):
> The comment in share() warns that sharing operates on whole pages and
> can expose unintended data to the hypervisor. Memory whose previous
> contents must remain private therefore needs to be cleared before
> uv_set_shared() makes it accessible to the host.
> 
> The common CoCo allocator masks __GFP_ZERO because a private-to-shared
> transition may modify memory contents, and currently clears the
> allocation after sharing. On s390, that ordering could expose previous
> contents before the clear.
> 
> Clear the range in set_memory_decrypted() before calling
> uv_set_shared(). This also establishes the zeroing guarantee that
> subsequent patches will use to remove redundant caller-side clears.
> 
> Cc: Alexander Gordeev <agordeev@linux.ibm.com>
> Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
> Cc: Heiko Carstens <hca@linux.ibm.com>
> Cc: Vasily Gorbik <gor@linux.ibm.com>
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>


> ---
>   arch/s390/mm/init.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/arch/s390/mm/init.c b/arch/s390/mm/init.c
> index be7e009e7b59..fdacd9380286 100644
> --- a/arch/s390/mm/init.c
> +++ b/arch/s390/mm/init.c
> @@ -129,6 +129,13 @@ int set_memory_encrypted(unsigned long vaddr, int numpages)
>   int set_memory_decrypted(unsigned long vaddr, int numpages)
>   {
>   	int i;
> +
> +	/*
> +	 * uv_set_shared() exposes existing contents to the host; see the data
> +	 * leakage warning in share() in asm/uv.h. Clear private data first.
> +	 */
> +	memset((void *)vaddr, 0, (size_t)numpages << PAGE_SHIFT);
> +
>   	/* make specified pages shared (swiotlb, dma_alloca) */
>   	for (i = 0; i < numpages; ++i) {
>   		uv_set_shared(virt_to_phys((void *)vaddr));


