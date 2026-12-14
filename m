Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5A59606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=l096m+mD
Received: by kanga.kvack.org (Postfix)
	id 6CCA56B00EF; Mon, 14 Dec 2026 11:05:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 67D296B05B2; Mon, 14 Dec 2026 11:05:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5934C6B05BA; Mon, 14 Dec 2026 11:05:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D1B1D6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:05:04 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 72D55A8D4E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:05:04 +0000 (UTC)
X-FDA: 85543062528.22.721E8F1
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf23.hostedemail.com (Postfix) with ESMTP id 157C514000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:05:01 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=l096m+mD;
	spf=pass (imf23.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797264302;
	b=ekM1BYgA4Bo7MP+qa9AVzgHSK1TuDRV5TEOkCXCOtbD781v+6/EjN8omsiTPEAYoO79m4T
	gqa6/zv8Ppb4i5A22NK+cS+9ym1HQfWxC5RIJwH53pZZ1I9NuCRwbvXiJn+DStWxHz9woa
	P+6mwEUtYd5InFjytZ92E9IGyoZsuO8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797264302;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=unZ0AqTjE6bWiH5PCwyqKV8nGyLfBso+gnEmz5Uck4w=;
	b=FfJ9Pjjyg3AQzAF2FNeifMwSgxd+hkkRBXxLKdAlLYu9CUqCAodQioYLAURDzLc7AmkFSA
	ph2vjnJDR4lOqJ1wwcTC9OY+uxtrAFR6XmYUAQVnTtz72wBf7m67hoEPIIYt5Rn5stgqr1
	l8xPFiWKFa+62XhPgJ0TaESwK5Rl2+0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=l096m+mD;
	spf=pass (imf23.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEE0EI51782146;
	Mon, 14 Dec 2026 16:04:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=unZ0AqTjE6bWiH5PCwyqKV8nGyLfBs
	o+gnEmz5Uck4w=; b=l096m+mDSKVmj6tA+amHRGfJQ6zn161ALT8dxyQLK7QsqS
	JwR2Gh4u2qf+BYmuqjlJ6t+EG2RShJMGpixkcs8cKZAFYNUiujLr1D/r8Vkbm16Z
	DfouQpYxbqxqOcwxnkpqOZST3vPEh6CQmaszT/nkWTpKfTO0ljN7IroX3OKN3phy
	l3f4htftFs53U19K4J7LLHPb0xtAV7pr5MKqWGoQgLEqM5CiuFDD526ovz1gkaIN
	P9cMQwgLcjr+RcO3P5zzi+z/J7+0EIGKBM4PFgzO5DGQ4tz42+Q3zoXlUoqzN/i5
	iW9qcsh5qJXb+Yfcw0fYkt3n0krd/aWiuxMP3i/w==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjb9pw1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 16:04:48 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDnJsY976187;
	Mon, 14 Dec 2026 16:04:48 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ydat5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 16:04:48 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEG4kdH4194978
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 16:04:47 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6002C58056;
	Mon, 14 Dec 2026 16:04:46 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1AE2058063;
	Mon, 14 Dec 2026 16:04:44 +0000 (GMT)
Received: from osiris (unknown [9.111.82.64])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 16:04:43 +0000 (GMT)
Date: Mon, 14 Dec 2026 17:04:41 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Muchun Song <muchun.song@linux.dev>
Cc: Muchun Song <songmuchun@bytedance.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>, linux-s390@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-mm@kvack.org,
        Luiz Capitulino <luiz.capitulino@linux.dev>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        stable@vger.kernel.org
Subject: Re: [PATCH] s390/mm: fix vmemmap for memory above ident_map_size
Message-ID: <20261214160441.13377A02-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261213033405.3936029-1-songmuchun@bytedance.com>
 <20261213174714.10198B51-hca@linux.ibm.com>
 <23864DA4-A3E5-4AD0-88EE-2A424EB28341@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <23864DA4-A3E5-4AD0-88EE-2A424EB28341@linux.dev>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: txzWkemwYwULhlPAFwOq08QX05BX_iga
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b2013a0 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=dUeycqnbWBjLxPCKCkMA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MyBTYWx0ZWRfX3bZ3KcmUGZaO
 kg2HcKb0JovDpxGZl74Id9Aeanzy7M4lvvmxeKtqqXMhmSXX32dLpuVjLkImhuwiHMZlPtLrNDT
 LBs6SHZjpATyWsmU9MjFyMU3vgycEf7ioBd0tyImJLTsZJUHsB2lrcgsKAYYP8ANYCXzB5ZVnUd
 5SDkz2HyRQEhLHOnVP8TfT+tPH7MgjNcQMRnsiOzMfJ95vk6X+82lsGmaw8ojcCa5jx9w1V/zhZ
 1ei6ZJvJBOW739SZzGlKtlienqEEM6FKVwbzGlJPK2zevzaHmw4oxBjrDgnVUesxUvgyAMCNoS5
 hzWgm6rn3m6Y7pvwDqrckcAh3usfKXqCBDyO0cpx5Cs9gJ8FCMKNCaevoCHhT1MxWyuq309hdfQ
 uH54E4ihgDjUd2sWgRZjGrDwpJg4Exnm51KyoM1sQq2qpeo2HsjSOX2gBR+m9JyNpRWK7cddFCw
 /TO8JOHAsP2X5DEmOMA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MyBTYWx0ZWRfX5EgG6j33l9ky
 Ch72sWkMF/xRMFoHJiuNdK8VXH3y2405nnSPD3Ha8Lc/W4lUUaRxEA5mzluO+Opyd7B5kJ8LTA5
 G4F2gw/uFK4GPdGk09n5PRV+lMrEQf0=
X-Proofpoint-GUID: txzWkemwYwULhlPAFwOq08QX05BX_iga
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140063
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 157C514000F
X-Stat-Signature: abaz5oqu4rgqsptphrze7hycpoapiqku
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797264301-102204
X-HE-Meta: U2FsdGVkX1/nYrUdEVvfSLMs21PSn4lMJWy186y/+DcZJ/2Xl6gNtHqgV/qx4ll0LqDMq4dN0IsoSaCjNyXnNoHJWVSYkOw6O1sijdnfGYUjpX8siNlgaL62KxcU/c/p6FNFbzI/nnve0PoS3g0Nzs8xnUlVfnfSZVuz4k4JSGVmRSqLJXWZgFqZxV6y2SYQtM40lM7ZHUKeM4nDBhGLAcEqrw6hjQuCiMp5GgW5j9NluJ7PbGL3P736jaMNSeunX+NFJGt614791ofnnkzIZohQySJfuoJDDzQz7mhWoMu56ymJUp2fk5ba6/8Uj0Qs9siUtWmmbj8D2HxLc1Ek+u675MHQn1TcUj0qx2fZB4x0el2yp+qtcL3UyOXZkeNb5tS1Nt1sXwvDsKnEHJpl90eLgEkCKvVsCOhauVP0FmxAeb65AizNgTNn1lbdqOGvcov7mHo9apr8arybCwOLqpHSQw8nyNq12ha1fDPihDTV347sN1bbBre4pYvxH2PFjrwaiZP3H2+7TsREaHbz6xjJAGtDDPQP/0IHRX8SI/2zBOxUg4b4kS2hiqPPRxWV1Gn6mk1iAe60Uj8tB+sXEuLmxENCv2+0zC8hIGVoTn9siHKHjO4rgeMVRbWSSqBquNEAi590OaglNVD88JgA2ulRLZsvZsxsrkCeVRYoPSo/5zpyNRXErkJOoL6PGmwLxWrTmuihXfxSdLaxoJdsRqdG8WhCJdx0pKmOoQbGZH9BscDakv/0+XHCwzsR2+ZZUwk75CZUIAYwMbO1owQDmHjwQP+9fszv883iZdJ2TFAfXYLrhkqrKQSSzjeY5YtpTlPGgJhc4VDs8e62QwNzIlDp9cTxg1lfwpmSa2vZHswXcKqc0L76bkLEnmreSZyaGnyHHvFoIqd/b/4q1ngEa9aYHqCSK79OpsH8K193l1J4Di/uQsswa9qRT2uEzwEmFfh8TMqyWdioc24NRWe
 nrjgpfIX
 pTQkCWhkH8+UF7sHrMBUsQE5uyzqXdwHWl+0fxLDKF/HH5vX8U65mBW+86WG+hI9mAy/B256hO9ZORrdGzOsjvrXvIwE/T9KCt1xwL0Fq13QcERcPkVUdrmgw3l/i9eENNHRazHZNqBQapA1zpSFW2aanChr9weTSyzIMaiZ9twdh2wnLX/N/SmwSY3FkZTmBFx+X44WSrlNINtdaFZMaHVKaUVu27+E9bX9WTJAgVh0Qj/RDQwTIcckhHK9f34K56wrke6TGiUYUfj3OPeAEk5AofK88NxcVIbDMcGQJadxNaE8YtNjRQBV3VscB4aSVxi5+UtHltmf6/gFBfsQU1zgZlp7M+os0cx3+G8TZLg26Q6vT9c9IxhuQMLbGfR0GZFZW6hVdwM2rMHSd73Fe8X8PMxDCD9wrCIPbuZfj7AhGYLxOBIb2CN0F0Pm3zIIW+/31ozo24+RX5kwi0IoUnNnpXpHeY7P0U6kaJb9m6jHhMCuj7TqjihoiG1Mwk09rmLctFwM0p/Y2+CWOvXt9Ln00BxV3w+3U6XUUv0KMQeGlRZSvE18I7J2PGVbOB6IiKfeTevn8M0x2b5c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 04:33:08PM +0800, Muchun Song wrote:
> >> diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
> >> index 56da819a79e6..32a13d6d4358 100644
> >> --- a/arch/s390/include/asm/page.h
> >> +++ b/arch/s390/include/asm/page.h
> >> @@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
> >> #endif
> >> #define ident_map_size vm_layout.identity_size
> >> 
> >> +/*
> >> + * The identity mapping and the vmemmap only cover ident_map_size.  This is
> >> + * the maximum physical address for which the kernel can create struct pages.
> >> + */
> >> +#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)
> >> +
> > 
> > Ah, just replied to the other thread. But I think this should be
> > max_mappable instead. Guess Alexander can adjust this.
> 
> I honestly don't know much about the S390 at all, so I'm going to leave this issue
> with you. Does that work for you?

Perfectly fine, nobody expects to fix s390 breakage from you. That's up to us.
Thanks a lot for your help!

