Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CAB4606A330
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Fx9V5lF5
Received: by kanga.kvack.org (Postfix)
	id 112B56B05DD; Thu, 10 Dec 2026 07:42:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0EB996B07F8; Thu, 10 Dec 2026 07:42:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 000746B0806; Thu, 10 Dec 2026 07:42:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B65846B07F8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:42:51 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E661F1206AD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:42:50 +0000 (UTC)
X-FDA: 85528037700.08.2FAC9CB
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf27.hostedemail.com (Postfix) with ESMTP id B2F4940009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:42:48 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=Fx9V5lF5;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf27.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796906568;
	b=SjzuEzE6EPTBvZrLvF23rMFvX0r31EESXpIkzSDXTPjmn6Cqo6Emtill3ZjDPII8nwpiye
	JWFtaQMyOIDyypHnjvbSAXpFE5s9bP/vArxmRnG1RhOHv5B+TXG6UQCGojCjatiArb+TtJ
	euKeb4+jzbigb7GIEjG4rNOKDUyWGlM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796906568;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JHjVMkswrin8B/SVEMiVhw7UHyL3pi+v5KoNZ7qbWqs=;
	b=Pf7bi0Cbg39ERxHTi27ZvOLZxKgZybETCaY7256erWqWoBsgO40EEIjGVrmJWyfoInyg4N
	N4kTp/v+8ABvz8BmskR2sWU3JceV+T38hlWyfyUcdvA+GzcQpKNGWhYPw10WxAAr4dMom2
	VzH4mJe7Fy86Jdnjs7Qe921FIcLP2ng=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=Fx9V5lF5;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf27.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LM8bs3495326;
	Thu, 10 Dec 2026 12:42:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=JHjVMkswrin8B/SVEMiVhw7UHyL3pi
	+v5KoNZ7qbWqs=; b=Fx9V5lF5rkrW0jTgc7f80Q6mbEIzbGLAEn8d8zFGaJCpz0
	x2oE8VLdEYImDfUBiHG5GM+CHX7YvboHTCQ1y5vQhtlR7iqojMosuldvqdZTUqIt
	y19d1jVmlzCaweX9P3kQSuHqFcUqGs2MQpM1BHETfKYakgpL3lQcReo7/OZl8LCn
	vJpj3UIL34FJlNOUUqj/goStfBIGqk8TeiHjwnHq/2+/Ro3A5VI+bAkNIYbPVLdB
	XWNuYij/GjgSpeFR9vhTInibmqo9slf8dMr1oI8zg8aGi+w0YMcgyPjy+4NHkF3i
	gWbf94enAdjC2/dSqjLg7Gd3Klf+eS27baL3Gh5g==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qnmm0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 12:42:34 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAC9Rum3523662;
	Thu, 10 Dec 2026 12:42:34 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxusv3q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 12:42:34 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BACgWBJ18154178
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 12:42:33 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 875E358061;
	Thu, 10 Dec 2026 12:42:32 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ECDEF5805A;
	Thu, 10 Dec 2026 12:42:28 +0000 (GMT)
Received: from osiris (unknown [9.68.31.201])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 12:42:28 +0000 (GMT)
Date: Thu, 10 Dec 2026 13:42:26 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
        Muchun Song <muchun.song@linux.dev>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Luiz Capitulino <luizcap@redhat.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
        kasan-dev@googlegroups.com, linux-mm@kvack.org,
        linux-s390@vger.kernel.org
Subject: Re: [PATCH v2 7/7] s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
Message-ID: <20261210124226.101196B24-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261210115613.2684136-8-hca@linux.ibm.com>
 <sashiko-outbox-261060@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-261060@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: j1qGKCmJtHwrCNPIcIXBTN8mIJHk_yL1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX+YFDBc1/J/Tl
 2UMebTG3yxGcTR5F0SCmJZbQPppMSk1VzMvDt8tHLm6A16vy4qV7JyJ+dAWdJP1hbk9WyTr8adJ
 kdAOGPa2GIvRyUA+abT5pZl/Eps4M+HV6rzaBKvURZyX4HZMQYiR8aeDueU7HT5WUqCtf3m1uMS
 7oaKL0f9//zTfBEl0vbzPd3Voi4/8uWlPvYM7TCvHpL9lPyJ37ZHiXfZYzEmghZY3GPp2h7rN14
 IpzDVuKJnx0q+UcphZbyueuzDhjps4zlaBIRf64AwjZhPkNK696bV8YjWR162Z9nhLCzqjbFGf5
 oIm68XYYKwzbbSkkeMPDHmUDw/c4zdTeMv6w1Q3w+nUh+kRl/sbZcGhPvmJpSnDhgplAHJf/Yh0
 xX+w/3c80HIpgqL0Yk3UtU8+Mvbh3lgoXhvmIrN45p5s6OGlWsctXEqh4bt1CPFPg75KWGyHI3I
 ROrITGv4bBM80cGFyCg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX9kDq3iJuREky
 z4JuvOlF60PJhKMX7Xu9mtAH61iP+AuqPVjOld9VRKtR1P04fSQrKvskYKjQWXNU+PJUZv3w57k
 gC3XvD89QNoLhjeKGWCO5i6kr2LxPss=
X-Proofpoint-GUID: j1qGKCmJtHwrCNPIcIXBTN8mIJHk_yL1
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1a9e3a cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=QpjGfEcHD4Vtl20kbVcA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100049
X-Stat-Signature: bqjud33xtn35u56ur11nd3jn6pm7qe68
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B2F4940009
X-HE-Tag: 1796906568-985360
X-HE-Meta: U2FsdGVkX18KYHGFel2ZrQXqwshc2izqJeifEmD/YOidrHKJGBT1IEY5tpKura5H1oST/3xwI9bKx2Dd7SEBsD/MeAjxfZmjyn+LKIzQOc5KHNXh5mDyZKgpHi5F6WBGkIRskP3NTYTWLPjVIlSl04j8OCEgPVPoFiH/fJiAIxK7W2ltg7o7Eyq6o3aMa9swtloTCkyoRbhom/aforMRPTf9D7FOMRzWC89BxCTYczyk/mlXW/8VOi0GbIaaIlDiyO3/ItTCUUp4D/HnNMNvUEu0+6Vp5PkpOzv4r4P5go6fGE3xJXcQ8+C3utm8JYJYpBFkIyzKJwKTPFuhs9A0WvwYLxtjVCqwTD/Gln9WfmH/J2wNv7PpoQD8hTh6GJdlVy2tjGwRI232zH1uC6PkeJcBaQl7Xco4oSRi2n+fCMksdasfod2iSZrVUuv6KflO4A+4Xyemz3FAYbpXCRO1zaIYlcA34mROmliUaHf0mWPOQhYU57o69wVTNzAeOZzOfq/tTIZKb1X7pPg7ceoMygwx2tylUxYUUMDij6ywXDQsYddmNQKseCE36Z2bvYKMRrg2xZyi+WXIg0hFuFBUtunfzWlQVz9iXvr8hwODilZXZ6EUpXjpDDSfQoErXZ7fUrZDIIVoa8oEF4q7DGCKyOFsnGRqdPdfEtw/vcPpDpCB4YYK0Gg4HV1x7Nb5sfAczN3Ugoqsw7ZvD/J6704Xz5vj+fpIWnT/+I9byBL6cqastY09PnhmOQVhFdKqvhTPsrabxxWH7ulZWvtD3AKVJT6sg1dF2MKqBAy2K+r4KOOsQNTq2KGADdSfaIAVfJYNk0ZL6v1Tm2fBRVfPCiBX+t5hnyyMCnJ1CCoEjNOA2Jumt9Qek6/ra7RhBaMKNfJa90c/MKereNnnKGM3aidYUnxisqLICu6DkDjPxawTfVz02gY6hVBsw7ypE9pcRLQv/dES1k1v9G6a+cclFQ7
 iIEyXdyM
 8SY64PbBqnZ5so9LDVBtRkROSt+tOZ6iroakN0NMP61PAWjR/mFM0bD5VBt+6HPdhN5q38Y5BHIm2BkFQjD617Be7iHPicxtEorGwmEZ7whp+pAEco5G9CANDGzwV0GsBxMXIjYXpugxLyrrno9XaT7S9f0ALJn1jyr9g9VAy1imIroYZjYKqKcIEykyxQHoLld1AXuheO9kZEqrI8mbC+A7rZZcbBEhtru3WDlGnMNK+qScAduv9rBytd85rmofavbKKtGKB4FhG6Z8Btz6ICsG4ZDwY4QDFSuZT8vRAsL3u7cAeeoE0hEbnx5rqq/w2pNJOOwZaHIMKVNagpJwjkrvkw75ZpHAyHE8SQbqStR6N+TaENY2N9PfDVrjyMk3anrKYg7i0aOAYy7ljC/UZEeprVVB0s9Hp/l/T9e5L1FZ7KlUjXn4wge1tZRwzaBICllfZvL60as+27SuXRQB2VzSnNfgJzUNQmbsqcmxqRYPhiIHan5mqLa6BFTnnotN+zR2eqxOsodYmsMAdg3n8VHEK1w3+4amkqvI/DRFpiI1AXrhG4OP1rRlzbQlFmpxWwbWEsyvPjCE3Sy9XU36d902ovsEm91yyH01n3XU7n5KBxHqJsqIrvSZX4w3GqW5w25hX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 12:36:50PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] s390/mm: redundant flush_tlb_kernel_range() calls in HVO
>   after crdte/cspg
> --
> 
> commit c91886297d70d1f258d3938885b0f8c74d74a0f5
> Author: Heiko Carstens <hca@linux.ibm.com>
> 
> s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
> 
> This commit re-enables ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP on s390 and
> implements vmemmap_update_pte() and vmemmap_update_pmd() using
> ptep_replace_kernel() and pmdp_replace_kernel().
...
> [Severity: Medium]
> Does this leave redundant flush_tlb_kernel_range() calls in generic HVO?

It does, but this is accepted in order to keep the code clean.

