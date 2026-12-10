Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73049606A339
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=T1n+tUDl
Received: by kanga.kvack.org (Postfix)
	id 807276B0809; Thu, 10 Dec 2026 07:35:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B6C16B080B; Thu, 10 Dec 2026 07:35:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CED46B080C; Thu, 10 Dec 2026 07:35:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E35646B0809
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:35:37 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8ACE41406C3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:35:37 +0000 (UTC)
X-FDA: 85528019514.02.F1B9E42
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	by imf10.hostedemail.com (Postfix) with ESMTP id 1B3BCC0010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:35:34 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=T1n+tUDl;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf10.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796906135;
	b=i9g20eKJYyE3QlsCT+dV8wd5ZG/0OHSitdO2p31iz/FbQh67o3e2tSLWVoL0b2JqW0p/jm
	Umhu6M0TKZ6OadU2jiY/+Cbv3pLWQEwaRzICaAj+kyC8qKram+AZJZUNe70rBGgp+3LQpC
	attAe+FD2H8cn3GiPIuwMadFjlTIKw4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796906135;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zzHji6U+3GqnKG6zyomIB3CgrN5JW+8C7qiXfWXGlzg=;
	b=X2Yt/7OttX/EOothV0rVMG/a8QmwqUYWjERuFv3kGuXKR1+K2gPRKwutYmS/Mj1Nt02nMM
	4nIY+Hl7h89dCCJC/IK33L9+/vDd1B4KNVVW8k4UPUe/3giRbbrF07EUQlH5valyBSi//2
	arktW+eiFqcenaE1f28LoB3vX1Q2GQQ=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=T1n+tUDl;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf10.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9NLNPp1844539;
	Thu, 10 Dec 2026 12:34:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=zzHji6U+3GqnKG6zyomIB3CgrN5JW+
	8C7qiXfWXGlzg=; b=T1n+tUDl4uJuv5l0BoH7t8R+zxtbt4SlUxvJgkWCrxVB8I
	9LdWLWg9OEaIEZrUUoLNHo++tAExCVvRmEn8G56QlPvHsTdoS3y23CFEz5434AJT
	6TsCZJ2tNcr3Ek6vkUc+OME8ArvaDLDaABUbwn/YXn9hUPBG5/J0MotWDeqOhMau
	o1RWQYfpyyow7XHlghlXcbOSUQ4pBINfhHdZ5cUcVZGPNTi+ZR6tlMAgB2e71+/J
	j8ynib8t2d4gnhQvCmc9h6uHowPIhSx5M5eCIqvbR/dDM0KjvLWG+KUgF/kvkFFf
	UKExv5wY8cTqRQn/+w3YS+5hEzTWwjjQKmqWa38w==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r159t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 12:34:58 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAC2OIS656057;
	Thu, 10 Dec 2026 12:34:58 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84q31m-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 12:34:58 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BACYuBf5112582
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 12:34:56 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 331055805E;
	Thu, 10 Dec 2026 12:34:56 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EE17A58052;
	Thu, 10 Dec 2026 12:34:52 +0000 (GMT)
Received: from osiris (unknown [9.68.31.201])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 12:34:52 +0000 (GMT)
Date: Thu, 10 Dec 2026 13:34:50 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Muchun Song <muchun.song@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Luiz Capitulino <luizcap@redhat.com>,
        "Liam R . Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
        linux-s390@vger.kernel.org
Subject: Re: [PATCH 3/3] s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
Message-ID: <20261210123450.101196A45-hca@linux.ibm.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261208133219.1559914-4-hca@linux.ibm.com>
 <sashiko-outbox-257885@kernel.org>
 <FDFB8B59-A65B-43F4-872F-3E8958F0C5CF@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <FDFB8B59-A65B-43F4-872F-3E8958F0C5CF@linux.dev>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: N54Lz0dsM3qFm07HKsQiecQ3ObmcW6hx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX9+YRdc/MmRom
 SknKXKgAVYYDd2C62bb4qunVHgHqyvz0LI2So55gbg9Nb5P2poiV0m+tpy3NTh/vXhziZF8UJnE
 w1Q6SYByh1ORAOCoQkg6l0vRsyUJIqUv53hfqDv79AggJ3SJOVY1D9L/Ois+SIvrHarvuVOyh/d
 lazyCRuszBzMFc++Id1f0Hf8nLR88foWwT1aeNfKObKDv5pP4SBZrDqrgA4shSGTyLr+odGslRf
 SGYXs8GUQpOkrovT2zFEYRAkxqTIPOIXPQr86yCZo4XZYNIIUxJLGAGPUrVqwNmL0CbPfU7xQnk
 Vx+zQYrVTY2j/JeT5ycB+MEaWIJUFqaFFapATwSykrqdmc0xAQl4uosz5/X2qi7hW2FQ/OtAeg/
 61HFrQiTxmhKSa5HnV/hbiM5s1JgDQHHFu1JmosHaUJFs7otayX2eWTnTOdMFsnsq2vp3bje29M
 JVxkMtgX4J2lFCB2Mnw==
X-Proofpoint-ORIG-GUID: N54Lz0dsM3qFm07HKsQiecQ3ObmcW6hx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX2jAW1x8hDWzu
 2HesZ3kk5fRA1H3KtHqQmX++U8vRG1EzjXvt0EwZmvkNDws7VDJPbP/mdRVlMr7Ls7U5ks+GoG2
 8DxYepFH6KUudK5q0QtmRddOQ5SzelY=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1a9c72 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=cyt0fFKWK1w9gjXltucA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1B3BCC0010
X-Stat-Signature: 5mxo8npg1bjs47fs3eu1c5s9ui6q97ue
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796906134-896480
X-HE-Meta: U2FsdGVkX1/wcResxCshdZnOpOD+78ZvP8JOGHPEKlRT5rpdX4NpSumtR+6ByQTs/Fc0XSosrZt6pkdgS4y50R65FjnmiBo7PhAkx4KDftcEGnri8koHh0z9rYs60LcBh4CUbghCdvwzlSYEvHRx0KgN9X38FbdgH8RAbyaueyZe1hla7JE/knkjAUhPga9tgssm7JhGRPuqOOiiVN11ctl1JvDWktOQrpisRx1g82FWB1h1TKteDqmcmFMEIMkwTVAMXGHc7pBTbRB1FkDqXOxUniBgSOn4g8gh5yCTNpS6NDSMsb+I6IHb1DtwG5FRVlBgVM88R+Ms22ZTXnv+5KoZclxgTWP+NCpt6ybFSgGyBVTHSlDNvaKo9RTj/HOPmsCxbKr3cmOuVEmWEPf1NZq1731zAAE6OWafrbr1dN3ZEpVVk+/YRxRm9PDEuKVupVBLLGKxU0PELyE0QLy9JLKf6+n0rRXmnztRdwGerAmLRc+LyqVYZkx5pFFgzxN4C1HfbnXHFFt2r2+/1pmmH3O9an+WY1akop4MuaeKjb0+BqpoJLbe4aAYNapH67P7DVKmOgrltacFdvdwxTGPCHzWgJcqiSmA8d5eZ35DDBO1j6QtCrv+NYXA3xmk7e8A7P/9q0eJnucrt0Ly2cFTA3PVY5uerKyZT9bSv3jKXKyKV6LbAyPo5Uwl7NkZO6TRvlreWdwIKt6A7UTF1VdeQxi7+TCHiWnA/yP3pVpwi4emJXHqML41nEwPRsgQk0bUILtbwS8zptuINnkw9Fljsm1S06LwKhgbzrkDdEz8NRBAQPUUkqjdGOlVnR2SmeptkfJG/+gwEDFDM+hWrNwLaRtgqJTF2NjWd+VzN3iNkBebCoUsEr5z6TvKWG1NbdSUhyDZp0j2ODcaFnzahob+cT5oc3bxelxSEKfU/3ldRkom6DS0PCNO8/5A/d9yvf9aNmj1CWSkZhEnQxQR1ll
 F5ZeW0TK
 3quvRESthO0cz159HOshNAMjCRWEa+1UU+7HcFOtna3bTY6QD5uWxFKYM/I9NWUuYu3XnPcKJOGg4zBBqMNpnBpnGd38H9yRuyaqEvOfQHaZcD4UhgGVfZjrsQXIOjSusHAZFCzNEO1q31u162BmwUeKAytJUGeJdfAeY5FXJp2fMPPRMC4awEPb6TfOmqk3t7WJYwA0vzIK56JTAjFppFRLpdZb9xOjgwv6x1RdolXdOe53OCQZ5eivG4EzqrMv6sdjdQ5h2y/bQtjyd+3Jlrt/svqAwM3tdvUTNTtf6lcLUoSaQ1cihEbVkQrPrpvVZ//bbJOJzx9G2YIgO3p8G0GOmp9JVJnYnKuA+B/0rr5najdl9gG2laVB9WH+fRp6MlBleocot0RU2nSJIrAl1TmA3kEM7V14d9FVHesZFf647Mf5dDL5KbPFZo/Gl+NhTRmtO3qOm8PseYsyp7rbgPHxFjWUxKVEzGpRQFnFcy17QUCwphRYrzc1+GdqlPauOTugUk65XmWtoAhXSWdeagvVzA5vp0a+gadH9Ao3YFtaYTJzKB9nE9It2x2yHwo/T/BzY2BUDh1kiG/aqZL2RD56uHPmuP52PbftAtycDKR7ML/IrYf83/yhJd2zhse69IR/p
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 11:53:05AM +0800, Muchun Song wrote:
> > On Dec 9, 2026, at 10:27, sashiko-bot@kernel.org wrote:
> >> +#define arch_vmemmap_replace_pmd arch_vmemmap_replace_pmd
> >> +static inline void arch_vmemmap_replace_pmd(struct mm_struct *mm, unsigned long addr,
> >> +					   pmd_t *pmdp, pte_t *ptep)
> >> +{
> >> + 	pmd_t pmd = __pmd(_SEGMENT_ENTRY | __pa(ptep));
> >> +
> >> + 	pmdp_replace_kernel(pmdp, pmd, addr);
> >> +}
> >> +
> >> #endif /* _S390_PAGE_H */
> > 
> > [Severity: Medium]
> > Do the generic HVO paths trigger redundant global kernel TLB flushes
> > after arch_vmemmap_replace_pmd() and arch_vmemmap_replace_pte()?
> 
> I think we should run some performance tests. If the impact turns out to
> be minor, I'd rather leave the code as is to keep it clean, unless there's
> a significant performance hit.

FWIW: I was aware of this before sending v1, but decided to accept the
extra tlb flush to avoid adding even more ifdef'ery to common code.

