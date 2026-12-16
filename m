Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFDAD606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=I4NP1yvc
Received: by kanga.kvack.org (Postfix)
	id C956B6B05B3; Wed, 16 Dec 2026 10:14:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C46566B05B9; Wed, 16 Dec 2026 10:14:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B354E6B05BA; Wed, 16 Dec 2026 10:14:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 980676B05B3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:14:09 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1ED4580A6C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:14:09 +0000 (UTC)
X-FDA: 85550191818.14.0C967B7
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf03.hostedemail.com (Postfix) with ESMTP id AA41620017
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:14:06 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=I4NP1yvc;
	spf=pass (imf03.hostedemail.com: domain of agordeev@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=agordeev@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797434046;
	b=dfPlLduoFl6L2wrdGIFLEbjOsaixwlV+7lklE29DtMptaWSyHXdm+E2d+pYPeFaZCH1Gb2
	jMk9B+E5lhww5gSZAAuxiZTN4/x2OPcOl5HcASC+MlHoEhlSrdm0+QAXiAXYDnPx3ceOL2
	56o3V0Nz+DBXZEHj82upY/Cxvfe49HM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797434046;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xPp+tZdsezzB/VTb8Q0WgjHvoLEsvBgqN7XihSxMZo8=;
	b=BBdsSIST79LaSVBn1wu9c96X63f4xBkEc9JvUjDTb1zj4inrK1p9OWfmbW0CB0l5cRmi1v
	bCjqFpbtoEs0zcoAvxNsgdFKuP5XyZhv6RfhgPIAkabgv0FxXyCiO7BNrjkee3HkO9Yie5
	9Gy6Ahjeo8OmKOO2SkSBiKfYYNkVjgs=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=I4NP1yvc;
	spf=pass (imf03.hostedemail.com: domain of agordeev@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=agordeev@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGC0MBC2360757;
	Wed, 16 Dec 2026 15:13:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=xPp+tZdsezzB/VTb8Q0WgjHvoLEsvB
	gqN7XihSxMZo8=; b=I4NP1yvcYAiyidp51g67YbNCuR0ABzSiKdrtkHncma67zJ
	1MJx9KtoORLzblaHp6HBkIKJhXnFHHk2TAffMwDxcN0YMuGKlP2iGAFv2txV3qtI
	SXONQo+HAl/AXQ+AOlGUhK9k6/d3hUxiAqNu++HAtF4ROKu3KhJew3Ccj5v3FxnE
	EyK79ClNCg2QPRuj48aop28ezHx2IhjH4Wq9V06roB7APeDHvNNIzDOkE87z+t7G
	dkEIxLYREYV/2Iy2aN6Kl0RPxOb3RZZZcGOtDAvQi+6SwaZ0Aaf/zdPg0R2Yx+7/
	sGwS0zoiTBqXgooEwLaikRc6dWageT4pQ6uFUT0Q==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfwngc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 15:13:57 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBnaMK944160;
	Wed, 16 Dec 2026 15:13:56 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h6u5x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 15:13:56 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGFDtpE40567298
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 15:13:55 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1855858056;
	Wed, 16 Dec 2026 15:13:55 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8618E5803F;
	Wed, 16 Dec 2026 15:13:51 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.68.17.117])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed, 16 Dec 2026 15:13:51 +0000 (GMT)
Date: Wed, 16 Dec 2026 16:13:49 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Muhammad Usama Anjum <usama.anjum@arm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        Ryan Roberts <ryan.roberts@arm.com>, Will Deacon <will@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>,
        Anshuman Khandual <anshuman.khandual@arm.com>, Zi Yan <ziy@nvidia.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Samuel Holland <samuel.holland@sifive.com>,
        Peter Xu <peterx@redhat.com>, linux-mm@kvack.org,
        linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] mm: distinguish HW PTE pointers from SW PTE value
 pointers
Message-ID: <393da0d3-d6fd-4a52-a926-5b9a1e8bc5ce-agordeev@linux.ibm.com>
References: <20260922-pte0-v3-0-5670b8cb9059@arm.com>
 <avtAQCkvRr1xkxMF@arm.com>
 <959a843d-f579-4aa7-8299-c6e9c5d03812@arm.com>
 <awB57BlYzicAJzqr@arm.com>
 <a979ee95-5cbb-44f9-b6c2-b86a0a350abb@arm.com>
 <ayKlLfTTNqEuKocJ@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayKlLfTTNqEuKocJ@arm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: ZZM3LA9C_zQjyRyWbpxoh_8zeVX2EWI_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX4IBn92jULYci
 9t1uxrnwzmp4S5wSM6699uFP74I1fNWGhYbGkzpJo7+eWtYoMzUZHGI0XaW4IWyNZ2juW7g6+XN
 d9JEstNy5S5+icvpl0Zt/rr2/4BWpr8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfXyi/GwpdNedMm
 U97Twbougw1lh6NYIaoHEmQEKmySQQHRQM7SpPCoPv4caaqIn1NwbirmfvcnlCE0m06VYICiDfP
 CgkcoMldo3f0CRrDRp5F0yM2Co0ryTiKYHFIjWEQYEI5QwnOTPWGKxUs5R5Uu21BKN5u0j8TWC/
 QDh2d4WsJBF2tRFuqXw2KlSFCQ6H/eF5YkZ+kVmQOG5tYtFlmEtkFrsNISj4sZSaAacuiekklwV
 C9N+rzvNnIikDQEF10+5jtJpWH8a6nELsUKFwUYzWoOfqLB/clmA9rhoKvu/hPGoT2uXeVANgUx
 X9U9tRwRKSQkUYypie/zTSR/Pv3c/tn3Rw1SwKGa3oTygcl9rql/gGEp1jmtFgIJmyl726O6liI
 9zbwZe0OZTFkh5bUrVQkntXE14+jcODd2PTMBQHhVCIE+yNfO3L4xbDN8T8K49doCuZrINu0s6o
 B3kcrbgSd6//q/I0K1g==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b22aab5 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=RPAguUmqI05RnhZpHS0A:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: ZZM3LA9C_zQjyRyWbpxoh_8zeVX2EWI_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160059
X-Stat-Signature: uidhz13neo19ph1caum1omgd54sbmfop
X-Rspam-User:
X-Rspamd-Queue-Id: AA41620017
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797434046-657009
X-HE-Meta: U2FsdGVkX1+pYfrIWfZIuRs+nCAy7ohtHxI1S9tlUtc3/GiqJFPVEgy97WvwnpWmFdGoVSvz3ZAwyLvoal5M3aSM8wwa1JRBRNpjSJomKoMu5wRXpdwHJ0SdOv/cOH8qqV4gyktWjqC+2wA3YvXguCMDEmMNuKHsHxhsAp6WVwQXEfvEK29G+8jQHnPRNh1bcOnz7FPOq2fzFfhyEzmy50KJvGvzmUbhTERSIuC5i8FHQ/ulTaDhI+xDnLm75bmButBEgAOf1n2+YcLU9M5gO05CO7+bhItL1No5alVGnmagbsuyrfM4lI1nrG2hX+BK9/3UyhSBQI2Fh0uF1zPEg0CUYHci/prVkr/oSmqQGpsohp0rPjRhCPill1+pSNMSZ6v5i4n+Sv8CuWuHNbmw+KyxDmz0aE2AN4X24Knfq2LjJ0hkyIjBpBBo0uA1v2pyDoDxUp31s9hhZyxStP4gfpFgotKQlBJVrtW9EYliQO/7SI5BM8kYIQKQ+/DrUjpmyDk8go3s1IJbybZcCMeTJXvhBKiTN9CuOPVzppS4ffXhrHhu0rbh2A5OJwtb1ElU0aVpqvwgK+2qBwoWAZn63MkShLgBm8RNHZGKAyN8EVtkkv4c8nQOZriOws5AAr78Vb/nBlHDpfkN+ZMCDSDUEPinjvDcyCOn2ge7NjRabR7osL2Ir4AC5y40RB3ELRCnJZIohJg45oDQRkkysZFby8pzB8y3ELGpRVgi6TJcbUH5BK0yDjTYt7rW5UUypLBxDAQdpG3+uSqHv1ZNKnkMhOmXXo+Gy+Yi2uNBjg+0Ugur8mYorD3hpBoSZCZALwnzqt2wrkFEMEmKoe4RMREQ5ZIqph5Etx8nSq00n/zJcxu8lF5jo8haBnxn6oKy/luGTsAaSUUXLPpxgB0SMtT7LCpO9LaZUgkQx/szrwz0eGGqpT3Pd+0OhcC5dTzcfaeuR7IP4xJ+mQkbkLEuRJ+
 dwjalNb5
 4CZ03H5zJtZ9RubIPdG/Q4rrUNUJQjzso+660X4ohk0YT5OoyeOFOlkU0u8qYo4p+QMPiZZ+SH6otO4+B+4xe6/E30vh2NOMuTtfTCLJ749mz3wyLMD7fPqQan1HmJF2MCLXo6LOFgETCtiXvHJP0/a2BmDqZ0BaaE7BSoaLJojbKnvHDQfMu7SUFWRgRC9KYNvCUjZct6bDxCmQIOQgTRjWmi9M25xe0HjkxPjVdL80LoIT+n9urTCpFkwTaXFEqB2Qs6DaUTWMNqC27X1D6x7jjjDIycY2gROXBNNHCz9XsPmqRPPHE1HCYLv4+oygR9TmvwCch4jl227OQAc6coJjTokWD6Jg7YaGrW8ed+CGDljQffXmFvoeXt9LVakzjYt6fGyFMtnKHbDoYvmiSf5u+0CoqzVxwibQzKl4VYD8hAuvtV0feTxdzKgioCFmxnIYS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 02:50:21PM +0000, Catalin Marinas wrote:
> > > Anyway, that's not my code, so if the mm folk are happy, please go ahead
> > > with the generic series. I may wait enabling it on arm64 until the
> > > opaque pte type discussion is settled.
> > 
> > The arm64 is going to be the first user and then others would follow. Generic
> > side maintainers are happy with the current step by step approach but they
> > want the arch user first. We are in a deadlock right now.
> 
> I don't think we are. s390 seems to be going ahead with this and it
> doesn't depend on the arm64 patches.

Yes, we could be the first user.

Thanks!

> Catalin

