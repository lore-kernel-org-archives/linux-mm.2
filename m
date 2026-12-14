Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93382606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lzOaOG+e
Received: by kanga.kvack.org (Postfix)
	id B291B6B00EF; Mon, 14 Dec 2026 13:47:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD3866B05B1; Mon, 14 Dec 2026 13:47:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C1CE6B05B2; Mon, 14 Dec 2026 13:47:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 76CCE6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:47:34 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1511880328
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:47:34 +0000 (UTC)
X-FDA: 85543472028.03.E74DC3F
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf20.hostedemail.com (Postfix) with ESMTP id B56B11C001A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:47:31 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=lzOaOG+e;
	spf=pass (imf20.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797274051;
	b=KYew/6gBFX5PAjsEYOx/73p5vCL+XrzI0OkhWukbjW0iL5o3pF38KDZRLJmXPxDpONCcNC
	rk88MYJ3CRThR6nup1ZIb57HYPtNcskyBuHuYY8P+h8zy44mntTmXjQF6FX95L2vyLW8Cx
	5YpNl78MSXEIDZD763xz5CTY2yymVvs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797274051;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iTNrPdk+BGtd0XFZQ34tgHGY8iR51KmaX/gET7iHJKU=;
	b=LRPJogdoGvZHmro2yNFbE6c/+/1PPC+bJC0J6mpETKdRaHh+oFDyyZeT+Iq3zmh9rtqdvn
	rpFu+Jqkb2TBldCamSZa9DTdJlWcYdPAC6t3sVGlkGH7/cT/zAchrYb5DULFm0uglFdZJ3
	sPwqUDuGasCEQpPGdxdAopQk736Wv2w=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=lzOaOG+e;
	spf=pass (imf20.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGUJD8860117;
	Mon, 14 Dec 2026 18:33:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=iTNrPdk+BGtd0XFZQ34tgHGY8iR51K
	maX/gET7iHJKU=; b=lzOaOG+ewv1Ugau0NWtq0JjFD8gWsPRi3fHofJnuniGe2p
	ST1F6PFKpKemHwSlbhcUlZ9w2pY6Xgnc103GliCquww40A8yp2vUt6aJ/hKUFBey
	S5O+ia7PcQBVsBwL9H0R0pPXG5SYtafELPBJt2YBZXHpGd5gDwQz947/GXmRSojq
	3CjFvSjucJRJfRPfPpThfcG6QnICvsRv7lslk5wBoL0DKVKoaX9knydmIeJyvOy8
	F/HpVLds/5WDD+p4DwgPSmlLY5w3pcYjwK0JCr6E2hdLiKeVAko//t1Fnz7uLFQQ
	Wh/85v5AcLyMTVDjFIeYrwSEBDRygTAMxTT6jNVg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfjc1a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 18:33:35 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGJYoh2587903;
	Mon, 14 Dec 2026 18:33:35 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjp51a-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 18:33:35 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEIXXOp30409378
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 18:33:34 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DCF315805D;
	Mon, 14 Dec 2026 18:33:33 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1747758057;
	Mon, 14 Dec 2026 18:33:32 +0000 (GMT)
Received: from osiris (unknown [9.111.82.64])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 18:33:31 +0000 (GMT)
Date: Mon, 14 Dec 2026 19:33:29 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>,
        Uladzislau Rezki <urezki@gmail.com>, Mike Rapoport <rppt@kernel.org>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH] mm/vmalloc: Acquire init_mm write lock in vread_iter()
Message-ID: <20261214183329.13377B7a-hca@linux.ibm.com>
References: <20261207103311.3071224-1-hca@linux.ibm.com>
 <ax_YMWOA9qWFuaB2@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax_YMWOA9qWFuaB2@gremlin>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: zes99qj94JdwuGLdgur2CNniCKOymM_9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MyBTYWx0ZWRfX3wJlVyedZzlp
 DGo3OyNKWe9EAGEfFuxmBsQPyTj3bcf10GHyldcCRHq2Fz2I58J/pnOFaVwmPATtu/QYMN2tavq
 /aAeqUJHgGexSVHUMbVy+JXjgyYxpzE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MyBTYWx0ZWRfX9FDd2SCbhWOq
 ZDokxXoJ9lybPgHcJYf0bq2QGcMxHPEMYDNrIZzqscFIRlCjIzDXp69NictEXEDfyFLf9afhKsk
 N2QnHj9QaG7XDhGTQp3wR+Vt4MBp+6uv28178DdO6j8eiuBT3ZfAB4dWX7b6zy/thX5JfRzyfBh
 ZIRxiNpaudJSV0xrbMmvzsQ+VuYg9Ba4ZCSOGGJKUxDbWivcNCEOQeUBklDc7613TKb2y3NHbde
 yFsTTCrILJKD1AKoXpRB4uKdrNWqUVcMlNUgJiKQoRVs9iBQ9gjAIB7CB0FSn5w+hL5OAU+a5Am
 ZL+9LFcRVBL1atlaOeT0jMJzcydn3u8j6TjupiePTKqUsJdFxcDRs8B4z9KGAS96EAJl0TUGZOY
 u09s82I4A0D6gQsMb6/3t5Du0lgrKcs92Comw0DphEFO+O2NrsKZqmbckOotd8a4UBfXHZN9w5K
 +VBxjBEJ6PPPyuClVnA==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b203680 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=kfp7skU0hB_CW_0KSGQA:9
 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-GUID: tSTCXNiBPp2_H-TLkjGqLo26ATNdHhv_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140073
X-Rspam-User:
X-Rspamd-Queue-Id: B56B11C001A
X-Rspamd-Server: rspam03
X-Stat-Signature: 5kywpf93niuxeb8j5qwqwqrxpmdmf4hf
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797274051-973054
X-HE-Meta: U2FsdGVkX19v8rr5/3FezKHmBgPpJE7dcqyW6+Zs69ioy6R13ewR+hM0ZG4FChwhjZHPXd2qDM6ETfGBqHp9aBJrJIbBdoRBFa3ollrHIDiTRrujuHyxVB35xSgg5BKGGOq6ab/kS+CCIrFjP0fbQ6f+fZLubO0NL+Px2vK+0ejIR2pqaIylxboguuUB75ToKyZUlMjuaDUPtZtroQYDWxnqF7mvp4o/IzJ43q/JeKy9dPJR8vCHfBYXLSmTRY8tUz0HDNTPlf2ETyhuF/DViEOJSjpbn9F+Jvr2MlUaYqIQBmOlBDnWxzAhLgtIb48O20UI9wnUX8T2viaXTvt5hsgcQ3WzB4s4xgd9aCoN1RbvE8X9I3EHnXrnPo87cPI2J8N6t96KD4kK5PrKG1hzOrjyBeyMlEQd2HQbK9AqreY+RW29B2X1jDkVR+eozJlR/ohGznzeqXczdsbGF1/ZMgumF+ps6A5kjPbVgOY4+jB1VNJwvn5AKaH/Bxiw9AR5lnL+uFQv1QXjQDKNSEqvfRWtuiL8vwzVbM5dcHwVE8bNZnbSwALrmqf68wieSCt2K+ocpFoocb/64NDoy7UpBrYI6VwZ3i+xNGWWnDqTHrj85Tm27iH7tLR3cjT4h/YlbbSW0C1mLkgcN/dGmTMjerEcc3MXuVVU1HopGSf5D5F4iJvFs+vUKLDawZ/zfBXjkq3CUuWiJUEswFW8VYNp1jqVAldinlHRMlWjfhu8jo+wTi4JJ53eGqq4zbH1bZX6rWjlSjAyzsLvguFkcT//JAQz7sj+M30gx+wh8psE2J0PK3l6QPdpnpwYu7BeXxNKaZxjKu+2383KkEB/amNTihpDmHlodW1XGdN3LEwUv5uBas6+RbvbNHy3wGXozzIQtxdTI8vtVpVe35EhwsRXu9VZ5duQi5K1moHMTS8o8h+DJtl1fLjbLDtBzFLFdaHIRxzIBcxyh3Hb8O/sZpT
 cDjuhxYD
 CRrbL3IpeDuosp4RUJrXECkKecMC8wKOuE/ICTZMrGH7w+HfHpBrmHT7M+Kp4o6C/wPmUYWizprzHMkDgjeTqgiUnqIvYT35/61p3k4EEbkmxNG3NoIhu/anggzhG0iLMmWYgkfe1Ef3tSLL2bsUyzYdvEyDlMfyL0yEh9SI4A4tvKxzpCP4PtPspOggEyiH963ku1zaIguIO80pO+xfsFlv+BYl0pLgAb/zMEU7CTFjdX1Y38YvXOV4YhylRnQOQekG1igpIww1EHEbp3YZzWL50+U1kAQq1wPu/0b45ydf1ecgcySlVKqjBh+UVrXx+gHz1tFq1dHZGi1i27wlo9NU/C/rU+Wkivvn+2jrRSuZBf4nqfTGcKHR8MrylmKft/xVkA4tXhGZ8+9Fdf0593GG0G4smVsaHR1kdR0TjrogRtq4b55Lej6XuOMCXu8qIuCJUUKlOer72YWMS7c46SFd0y8tW7Xj0tJi1IpJ7AHiGbUqTydEgIgThonEZoDEM6Z8719h0GQ0y84c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:53:17AM +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Dec 07, 2026 at 11:33:11AM +0100, Heiko Carstens wrote:
> > Reading /proc/kcore calls vread_iter(), which walks kernel page tables
> > via vmalloc_to_page() -> __vmalloc_to_page() without holding any lock.
> >
> > Concurrent page table modifications, e.g. via set_memory(), can lead to
> > use-after-free races when page tables are collapsed / freed.
...
> > Fixes: 26444eb71465 ("mm/vmalloc: acquire init_mm lock on huge vmap to avoid ptdump UAF")
> 
> What Mike said :) 41d88484c71c please.

Ok.

> > +	/*
> > +	 * Avoid use-after-free by concurrent kernel page table
> > +	 * modifications, e.g. page table collapsing.
> > +	 */
> > +	guard(mmap_write_lock)(&init_mm);
> 
> You don't need a write lock here, a read lock suffices.

I'll send a v2. Andrew also asked to change this to a read lock.

Mike, given the locking change, I won't add your Reviewed-by tag.

