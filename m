Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91493606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 07:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bCAxIYRC
Received: by kanga.kvack.org (Postfix)
	id 9515E6B05B0; Mon, 21 Dec 2026 02:18:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 901DA6B05B2; Mon, 21 Dec 2026 02:18:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7CB3E6B05B3; Mon, 21 Dec 2026 02:18:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4B4C66B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:18:21 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 777611A13A9
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:18:20 +0000 (UTC)
X-FDA: 85567136760.09.2D23573
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	by imf21.hostedemail.com (Postfix) with ESMTP id E2B8F1C0010
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:18:17 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=bCAxIYRC;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf21.hostedemail.com: domain of borntraeger@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=borntraeger@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797837498;
	b=R0ChuHLJDS/7IM6BH1RMTNkQ/uzj2ZegTKe15wwhwuYTRIMQMfeLOaX0/TCYzGsa69p7CS
	de9idayLn2of9Dm22F+IUhpSa6qeIqit2zzGub4XCc7JnMh7OH+H8D42crogKHXtG+uknj
	SVR8AHFUHFv+jm43BJ1Zj268X56Milo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797837498;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AsHfB8/Nz4qu5CGUC+SWSGQbJpfnEV0ljzCYNmER9sc=;
	b=WYS/IT3bIzPQvDv4hwNEOz1Kcwg6ut498gMES95E1zpDamMHy0txzU/uzLjsdS/ANHZA9W
	bnlzAE5N4++R8NVQEIdDpeIRrESimj75kRHzlHNQfczaN+Gxa7zzYq1n8qd91YKUbq2IqT
	i3nxIVu5Q6InQ7RJfxT/8Z2nzBGqHH4=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=bCAxIYRC;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf21.hostedemail.com: domain of borntraeger@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=borntraeger@linux.ibm.com
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL50DxC508928;
	Mon, 21 Dec 2026 07:17:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=AsHfB8
	/Nz4qu5CGUC+SWSGQbJpfnEV0ljzCYNmER9sc=; b=bCAxIYRC3hDk+Wex2+dv2U
	p0hybo4rQrlnBYMjut7ZHGhsDLbFemaOt/uHpFs15CVWMxnj9cMVfomoraihc1xZ
	A2VuIFRrcU2aMwYx+FldKgOHm7STAwOsx6exvzuWwYasWQcZJntXK8bJR6FQDiwB
	GU7IEa5YR+CLBUCEPMvs/5q3Q5PCInfOv8tSPyP13Hmb13iH1zjnKPaBXbVFFYGL
	QUxvBVpJzKl+mgP6qr/seQ8sSV6C9SX7rDLXe9wqplc5NrcaPfKx3f3yBFoe6Qfo
	EtWlqEQuU4N0eTgLtXU+P2xhk2ZDMnQiZBfz++2Sb8P8evIgyS8a9G0+dtlbI/4g
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkusqg1n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:17:54 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aUBm1774443;
	Mon, 21 Dec 2026 07:17:53 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffun5e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:17:53 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL7Hq3I21365466
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 07:17:52 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 44CF958054;
	Mon, 21 Dec 2026 07:17:52 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CCD495805C;
	Mon, 21 Dec 2026 07:17:41 +0000 (GMT)
Received: from [9.111.40.169] (unknown [9.111.40.169])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 07:17:41 +0000 (GMT)
Message-ID: <786914c9-1d5c-499a-91c5-7f77aa97f958@linux.ibm.com>
Date: Mon, 21 Dec 2026 08:17:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 04/37] s390/mm: Clear memory before making it shared
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
        linux-coco@lists.linux.dev, Alexander Gordeev <agordeev@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>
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
        Sven Schnelle <svens@linux.ibm.com>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        Kiryl Shutsemau <kas@kernel.org>,
        Rick Edgecombe <rick.p.edgecombe@intel.com>,
        Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
        Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
        Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
        Dexuan Cui <decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>,
        Peter Zijlstra <peterz@infradead.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>, x86@kernel.org,
        dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
        linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-media@vger.kernel.org, linux-mm@kvack.org,
        kvmarm@lists.linux.dev, patches@lists.linux.dev
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-5-aneesh.kumar@kernel.org>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261216053807.127524-5-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX3rDygdsBX8Lf
 h3uSWhVeJ50EVpCXYsOq7boA5KtMIVFg7o/4Cf41pzBVZFuHVrHGAAn8QbXVA2UQDCjykz1X2/L
 NELTivOZrWugKH5y+RXzXr8STnTeshyK5cFIjJXFPBF+4FMWkjiNlWOnXxG/Exrdzt7rL7nF3xX
 uJgPN25+SsbE5iAloDaaKDuvIPZmrBfdMaWsOClUF4wlbpDGKgSYcwlAaibix6TXQdEpKuG3TkU
 HbxoVWihLp9tLLSJvIz9szcFYN5JSvxiZaAPY5/7lfjOvRh2oXoe+DWKbqNT5SBq2oVcF2cnFLS
 FTb2JDn/JLUbwvzk/Sz0+Qzo2aOfj424f1/+tBZZPMMhajU1SGueH+O+GCuaIQ2K02KLAyto1x1
 Yyd7mTXewKsoIEbLqze2E4pl607W2Nn0yJRo1rOEbhfqzXhgQxfIPeWMaWrxYDB96ye3kqCeckw
 4cLIhdDmvDPCvxnwkpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfXx5RQP9jKd1ti
 EkhHcLhTljlsYUqCzetAr8/C+YbdGAUH1EWOeE8QZl5YORjeIGy/YIZLB1eMGICWjLNMOdkEiVr
 hdVgYngmcFeHLIh7c5EQyz3li210GeE=
X-Authority-Analysis: v=2.4 cv=U6oHnuru c=1 sm=1 tr=0 ts=6b28d2a3 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=-MS5rGDHTTvJO9OTOZQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: iQdwN68UTl-dMj8fWcxLdw1BTyg5ifmd
X-Proofpoint-GUID: U3BXwdVUyLQSgca6TqiKEzVTyqYK1MYN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 8g5na57anf1xhas8ahx1chondwgdjrkj
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E2B8F1C0010
X-HE-Tag: 1797837497-639691
X-HE-Meta: U2FsdGVkX19ecVsnsbp+zcRAHUtrhA+U1S5/bk5Lunh+tf8hm0gIR67A20GouGnjAOFk16xaow6/xFfQ2Vv2C60S/5puKFJiIpBJEA1O0ml4SYVEn+9FIDwnrnKOJNxhEVp+rK3wsGZAroO5jFsGug7RThAgAGtNGUw2wDBGkwQ9hLCgVXIny6Cuaret0CwJ7QWLto8Oq0Gaa3GO1BLaTrtLsjxx9r3O1+Tnp59L/yKYmGEEqcnLnlKbiAG3fhPI1YKlwQ4UnC2pIRk3/CdlxuIrXRPO6vRGEogh+3ID2cv6spZrm7rfj0IaA0aoS7GvCVrlv87B6c2TjorQMIXY4HqiAg0ZlGe3WX6c0YZbxmf1CCSmEmb6tO370/dQP+iI1uoZQVAROlZLRZ9mQvgUEqVhE0TEgmPDs59aeFpRZ3XU2tJZeKK7P/LRFHoZiXT2dqyufSXbTNcAE3v/PDHcoIn++ArP+YJqZeLOcdi8TA7EcY5wFrCjTboBdw7YT9ZrxnGlcy3M+WhGqxKK6rcgPOUuK3uP/VVxjLh5C4SqYRxCHu/wOAmvO3Yru0KMQRrQ3Tq0shzf3dKwDjBBOEao29/ssCeLaCRqBAiDvKGzcAMBS+u4M84+I0V9uHgTq5AEHVoqgYQ6+MlrH5FETriMKaNKwjdHtq25rutXslf3M+SakTYBXTdN7hOxd659EUhJulwR3E9RdlBEaroHXpf+3GUBzLoaGKaDEjkMs+AY7xQs2bVsqHqceGLJ97X++IRWo4VPuS1/GliS8j264JwD0Y2347+dFdapf7r8D5Onj8RHI2kgLysCyvboJLQbUpCzpT0HEqlCI1OdOHjpHnCrsTJ7IAKMqTJSxkyz5m+iZZ+tNYy7eZ8Einl6Re5XWt4MYzGxJoATXEifLKTDYVqLrPLjP6J9UkBeY0xykKLEVpZF2pwKXjBN/l1yu/3a5y4PPosYkcUxvhmp7kcIRka
 fU0d9qZC
 CJB6xzYY5dbN2m/z0HEFTDkDVjJpdHgcMNhJSnf38e2o5bD+AUWECnCepz1TTVUk902fZsYLSdo53BbgLtejx8MQtFHVlzpuQcZ7dBC3xl5RPJwlQqakzu7A2MbhInv0VX0ZR/qGSU2l9I5IXfzxjUZqIrWjjQOtbkTucB+EwdBaJsISAx1POmpwuSGdJeGGPHYntYcJQ8AM7mbnvxoDeLQi9m3EKuH3h7zDH6D0h/q/RI8XAhmiCDSBPPTa4nszl4K9CtAP48s/FpMzFJpxO3CeNbBabacvRlpyNECrL7F0J3o62z5QlQc2zJsqCwPKIY18uFKUd9ohHFmFoDwJF//HCnv0ycUKKOjo6/Ga79Lm5nNDlfI2H6mTHM7x1GBCo5tFdRu1C/NDe+m09kLomv9iWoomz6PfO12zEF2UuBq9lm9DTtvTe91JcRtuEpnbFIJzEJQkKwhUYXUBZdZczBw/931OKbJc7EviayNOq91EfISnYcqRkAzG5Ee0qY1KEDhi0VrWpR8+4tcpNLJqsU/u8QKBK+S/UNn9i08lUP6CDg6GdXjjCSfH4EKKDddAWab01ENdxmuCaeWcSyLfPZ/e5JQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alexander, Heiko, Vasily,

can you take this via the s390 tree standalone?
Catalin is right that we should memset before sharing.
Can you add

Fixes: 64e1f0c531d1 ("s390/mm: force swiotlb for protected virtualization")
Cc: stable@vger.kernel.org

Am 16.12.26 um 06:37 schrieb Aneesh Kumar K.V (Arm):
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
> Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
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


