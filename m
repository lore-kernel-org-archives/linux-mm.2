Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8690A606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 17:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rMSg0RUs
Received: by kanga.kvack.org (Postfix)
	id A01DC6B05B2; Sun, 13 Dec 2026 12:47:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B96A6B05B3; Sun, 13 Dec 2026 12:47:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A2A26B05B4; Sun, 13 Dec 2026 12:47:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 64D826B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 12:47:35 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F03CB1A012E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:47:34 +0000 (UTC)
X-FDA: 85539692028.24.B4645EE
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf05.hostedemail.com (Postfix) with ESMTP id A833310000A
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:47:32 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=rMSg0RUs;
	spf=pass (imf05.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797184052;
	b=RTc4Yk6yp2Z2bEWrJwgf0UiMTqwxaAflfdOxcelIOgLJI6HRSHcqT6brhWCnMNWZ6YXGLy
	3EbEHdgOuoBJW+D8PCo4OiGSWqqArW9hsWhqGNw2y/7vWtZpIgmka4lCZismV33G0cKf5V
	m/8rOKx3qLW9Lpt8ZfBN1kIXNfJlc04=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797184052;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5MafzTMYRbV+Y5O1a6PVoRTms4H3p33D4tNAiZ66VHw=;
	b=1RElykvXEj8PQJc6GeQQypazw9mVIhLlOBqH7QfRnyIBcf1+OTQZ1HAAEeZxJAiZ7NnSeO
	1g7Om7rOCX+kBgjBvNw26Ds0A1M74/6ckulUzHFAaoI1Jz5hABjCIBTc9X6qwopHtLFO9t
	qyIQLf7WE5tQHo6pLwqiezFpCQY7PG8=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=rMSg0RUs;
	spf=pass (imf05.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDAjZ1A2570629;
	Sun, 13 Dec 2026 17:47:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=5MafzTMYRbV+Y5O1a6PVoRTms4H3p3
	3D4tNAiZ66VHw=; b=rMSg0RUsnxqqVFK41XgUbo4JB2tA2jGql6acVNSYkHW4AA
	k8WKfdnGM78/usXrUzpBh9fZ/UaXsv9ya+BB74G5myVQIiOpGt7mXq67ST1ACcKK
	h339PexzRQ0XeNF4JpEZKoDx2CAVYFD2OigEXMWUOzpmH4gc1SypuCy70m8C2KAP
	joLFb1LG6g9ybJjzIxk2CFAw8WmD/dnzyqjJYXC4um/wfZHGQRnxxxh/dvaNWsk0
	Gm88marip+OMhFCENRZ9duVTeyYz3VO5XZ9IsDXmV2YFCk4nvretRdO3iar85ZD9
	ELqUACK2z5AHf7TUlXZjLw7IBXR/x8hnuW4BeKfA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjb5dqn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 17:47:21 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDH3CdJ3004815;
	Sun, 13 Dec 2026 17:47:20 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9y9vkh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 17:47:20 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BDHlJIt9372194
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 13 Dec 2026 17:47:19 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6646E5805A;
	Sun, 13 Dec 2026 17:47:19 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B82AC5805C;
	Sun, 13 Dec 2026 17:47:16 +0000 (GMT)
Received: from osiris (unknown [9.87.154.80])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Sun, 13 Dec 2026 17:47:16 +0000 (GMT)
Date: Sun, 13 Dec 2026 18:47:14 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>, linux-s390@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-mm@kvack.org,
        Luiz Capitulino <luiz.capitulino@linux.dev>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        stable@vger.kernel.org, muchun.song@linux.dev
Subject: Re: [PATCH] s390/mm: fix vmemmap for memory above ident_map_size
Message-ID: <20261213174714.10198B51-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261213033405.3936029-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213033405.3936029-1-songmuchun@bytedance.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: q8-aMlHLzoR8Ht7rHWY5oGDmNm-vHKBu
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b1eda29 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=968KyxNXAAAA:8 a=fPAfGLMX9kPZK12MvWIA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA2OCBTYWx0ZWRfX8oRO1klB4bJ2
 1SOkC+Gs4LZiljJPjjlbRT5qg7Sx0G/mWPKj1ljP8h9iHOnPFIhy3M8ZEpLO7Y4gywCgAbzynd2
 2xxR+dvHB4miq91OEjI83p2Q9PzTOzhPKwbALn67/573tcQkFwGPSyBQ6UAw3uvMPdmwFujJpg6
 1n1xXFA1NevRnFz/cC7ePX4WB3BQBGpRKmQhSHRnlrAJ5RPi+1/+gOkfWvsYRDstjMuT/UeSuI0
 OjNYfoKkX1+GGNA7jkm+yI/YedRB+ULRYoJ2H0u+n3INmpANwCnussVfOxrSJ/eyLkTaurpeNrL
 uCyfV/D7U7P7ZPhtg9+fS209sdiEZSKX2U/67BnwzNKeiZExjOZJUgUrVv+rMv/KBytYbBl+G2D
 FwfAoIB5gEofsLhPs6EXcQ0vQEluvjQ1yrm/+S43GphGjLdtXzCCy8/uLm603Df40FUzaYI1uuW
 XKvlV8984yNeLl02fCQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA2OCBTYWx0ZWRfX5SjGuhTdgjRS
 VtS8NQ65x2V3f5taqDSK9yK1CKSw+bgW82Qk2unncGeKjqmQDIeYUdSBaMGIJU+qGhRTwBgw8bL
 T3S2cW7ksKkm3HzS4hSsE24WQhmzCuc=
X-Proofpoint-GUID: q8-aMlHLzoR8Ht7rHWY5oGDmNm-vHKBu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130068
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A833310000A
X-Rspam-User:
X-Stat-Signature: 46hoa9n6qya1iufgysi3y35eof4q8t7p
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797184052-757444
X-HE-Meta: U2FsdGVkX19eEtA3MoIimb8FeJvtXuJZp0b7E/ZNr1NcLXqVTS7OiDlc2ZdzJXGSYQHSNQBgtZpJCELGKqKe2gbiVQ55hwFK4mW9ThynWewSNIZ9OZ0LvrqGeFhgZIr+N+1gCxAoFEuSw6Jl8pJ8BilSZ0iK9ymoLjgtAzbHUmcqkbNcQFTc5m8bIljlPYXSv3ZHUom9xoIN2pLJ6gO4MRLYdjQWhQbhVkT3QrKQUX/IqLK4KoTqpxwIG0nyyWKnIlicegoDZITamRF/zzvykEsOAtoS4X33VNBWzJfORDQJ0H451EbRAvTRegCavhn2BHdC/uUoP6BhvydOWE/flNNu2vdhsgEmhOyMVuUp5tcMxyJEDtwtk9KP1g0oV+Nyr0fuCkZ2X1ydegXG+8ta/OxI36CtArtaJNzVmaE/G+MVu09V7xjS5ZVtLFcvDynlzPtkKtr39hR/IHH2LKJs3uscg5z/peuqBeCDJqRk+OKZwUuZeDaGn2fyGAX+ZfLf0uQyq491kJGc24bTeaCL61IbiYiKfnxUr0dvuCOrCnSzFj9XkGtyCAPzEJ0afrHsEO2u6/VnrrKP4Sp4A98G0C3H9sjKQcEXL0SQKzT19dALPD4n4EEP1A7g3vBb4RvucKkIzO0JRbp4Nkhly7kIVf/yN9WKEbtzjPah6f6KmcYC1pDgWFnUIce9kjWQdVJECsV7ol+8Pwa2Qi1N8HVUIf3LRE7m+QK/7d6mP7JAbeC82RsTgyNARiO/B4E6vQGqIaE2SqwqBX8DxgtRmrRlwgn9g1h8ebc/bdRfR+qB//+dqQozcsM61+ISqQEETNLl8T4kj9VhxPVeNM2KewhkeXEwrgwLQQdUmNJqRc/nuV1kdvG7LJBg8RyTaFGkXjFpeW/MTAcsV2OVKxnlr7OsX55t8m7ynk2m5f8G8MeArZHmVe+UAn5+LD07wQoCap/B/ro/Vk7r//jKcD017l2
 rm/P96IJ
 4v9DHeUn2fkeyrysnzOfdC7l6L9f1aBeCa6iBRFhwK/iWICTogHg5/BMXTm63sJs/NjImBYlNkuMLlyItxegcKKkdw0G+WXW9KSepgmJ0xEQsbzdXIIFW07gs5ingFpLVDumjKVImgEDKRPCx3ZeLIduQx/Gc1pn/SvLQQ9bt3yxBVNBv3p8BJCUQOT7PUFP3d2meCBdGv0tgQNHgRV8ON8yBh4/s/wrMAIE6QXY5D5lx8SIEzbh56wx0foAmWh6aCaPpXWqN/WVMjBvvLH4b5+vVFXxX+CE+hEyZnhW5pq0e6t9rGcBfABuXL5PdUBn4iBmIsSBVUwOyATMNDNRZ1+ecLkSFAkfb7x6Ca4yJ/j6caD0eLz8QV35mnnDvyvuir7kLB7SumYOzh5oqUI362yocFb2a60fMuqPe187IPTPj+lijwWlTC4vsZlh5KBh7y4R65FLNpwsnuKWwvoYwJ4MA2b0hFT2eXklmFrQaxzodnm0icHFU959PZalYbDjs9bl62RRBImtHGgTArAus/v8K27wwrI6jN89P+XgI68y2RwP9IACMfuNbOMPtTFQmzAS+wHYYyCe+QbTxQQqiNHTl6zQ4WRp1cubKVOyBGUOwMoXDiVN5n1hFbZeOCkpVcnBh71RmyeeWr8n6lCEq16sXJ82eG7BmUfH2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 11:34:05AM +0800, Muchun Song wrote:
> The identity mapping and the vmemmap only cover ident_map_size.  Since
> s390 does not define DIRECT_MAP_PHYSMEM_END, the generic fallback of
> (1ULL << MAX_PHYSMEM_BITS) - 1 is used instead.  That limit can exceed
> ident_map_size, so mhp_range_allowed() may accept and
> request_free_mem_region() may allocate physical ranges above it.
> vmemmap_populate() and vmemmap_free() then operate on vmemmap addresses
> outside the vmemmap area.
> 
> Define DIRECT_MAP_PHYSMEM_END as ident_map_size - 1, the highest
> physical address for which the kernel can create struct pages, so that
> the pluggable range stays within the area covered by the vmemmap.
> 
> Fixes: 4ef589dc9b10 ("mm/hmm/devmem: device memory hotplug using ZONE_DEVICE")
> Cc: <stable@vger.kernel.org> # afe789b7367a: kaslr: rename physmem_end and PHYSMEM_END to direct_map_physmem_end
> Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
>  arch/s390/include/asm/page.h | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
> index 56da819a79e6..32a13d6d4358 100644
> --- a/arch/s390/include/asm/page.h
> +++ b/arch/s390/include/asm/page.h
> @@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
>  #endif
>  #define ident_map_size		vm_layout.identity_size
>  
> +/*
> + * The identity mapping and the vmemmap only cover ident_map_size.  This is
> + * the maximum physical address for which the kernel can create struct pages.
> + */
> +#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)
> +

Ah, just replied to the other thread. But I think this should be
max_mappable instead. Guess Alexander can adjust this.

