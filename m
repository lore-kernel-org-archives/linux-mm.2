Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18565606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=U6ZFHZ8X
Received: by kanga.kvack.org (Postfix)
	id 299546B05BD; Mon,  7 Dec 2026 14:16:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2717A6B05C0; Mon,  7 Dec 2026 14:16:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 187526B05C1; Mon,  7 Dec 2026 14:16:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DE1FD6B05BD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:16:24 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7C28D1C457E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:16:24 +0000 (UTC)
X-FDA: 85518143088.06.953835D
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf14.hostedemail.com (Postfix) with ESMTP id 2053210000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:16:21 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=U6ZFHZ8X;
	spf=pass (imf14.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796670982;
	b=QtW8JTT6ikz2UhCHk2czjs7IEs3qEm9Apx9rGdIuZ5zlut/PJjk+6w0GOlsVeZf2TwM/7a
	3lr7pa8PIhJqJxZZPU0O5vrEdzTobYa+k7HAOSUPVAdsacu2lJVLfn0Th59BDTu9pjSXiv
	HrQ80K2igou8s/JXeWHNzrHImzULF9k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796670982;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gTjYJz/LY9RI/KDxf9pyV1vPwV7zC0gamb9bnLclD7Q=;
	b=OjqT1WVmBZMz4Cjnqprr371qdKwSPxOHTABXExcJCEuO0OKvDiv9OwfloWnPHIbTIJ/rRe
	Vn9wHzqqK5pDshAK48EFMsSQMgiibx4xM0L6fyWurVg+vQqHvLVUQBY/tX1KGwxgwFRuRq
	bw4gMh9/U++Ado7fE0vKza88pEbv77o=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=U6ZFHZ8X;
	spf=pass (imf14.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUv2l1381739;
	Mon, 7 Dec 2026 19:16:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=gTjYJz/LY9RI/KDxf9pyV1vPwV7zC0
	gamb9bnLclD7Q=; b=U6ZFHZ8XJvXPG5aoWXr6sSrTkP5UY4QxBS9p/1WMr5vebg
	YWFuQ5UvxqDOJ8A6BFHTbA/GLBQq+LTxj159H0nAFVbk2KBUTmExOUqwQFrFxv6/
	nnn13D5+5fiwh1JqfIhO50MEfa/w3EXITxxrYEr+sA9sdRnB0cmOs5cxOx87zQtQ
	XMCni0Viut8Oj2iUFw0XYeN70ipZ9YCKh7h/rGv9rijmSxacFSpZDTf+XqV+wV1x
	oRZ6waT6EONenQFFIxa3Rr948otDG8Ygx6ivzRKYKc/f3odXqgrhC0OeUu1s3g7c
	Ac5JwH2HfmtsXNSYQNKNUyl0F72WZU4/ZX54KfYg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7fjkf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 19:16:13 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JDg8S1649542;
	Mon, 7 Dec 2026 19:16:13 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gxr0v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 19:16:13 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7JGBHf20579026
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 19:16:11 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6282D5805A;
	Mon,  7 Dec 2026 19:16:11 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8E91758056;
	Mon,  7 Dec 2026 19:16:09 +0000 (GMT)
Received: from osiris (unknown [9.111.68.44])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 19:16:09 +0000 (GMT)
Date: Mon, 7 Dec 2026 20:16:07 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Andrey Ryabinin <ryabinin.a.a@gmail.com>,
        Muhammad Usama Anjum <usama.anjum@arm.com>, linux-s390@vger.kernel.org,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org,
        kasan-dev@googlegroups.com
Subject: Re: [PATCH v8 11/15] s390: Distinguish hardware and software PTEs
Message-ID: <20261207191607.40922Dde-hca@linux.ibm.com>
References: <cover.1791365932.git.agordeev@linux.ibm.com>
 <c22ed0a2d9ff0f4fff69a17332a377c460d993dc.1791365932.git.agordeev@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c22ed0a2d9ff0f4fff69a17332a377c460d993dc.1791365932.git.agordeev@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfX+xrttb/iDeP0
 7p9RD13IhN9Bntiqs+t4Nb1W0SCkulFNSvBWnsmuPX9ddLYD1/GPWb0iJs6OSLIDvQahuU6mfbY
 fLFwhfEz8VVuQn6YLk+za2cFQOmiPLQ/dDNYe8aczvnQEMfPZjCXef0DMcnK/p8lhedHIw2byO4
 aRVFBlPnrDGFVRO9boM3+aL4OV2Mw3tm0zMZA3WO+FfhVd6kl3wGAGJ4SPcu/X/StTQX/hIWqyG
 +RI7w1bYHBl8sBEtJFWI1pHii6CYh563dpuRakEk3PVbZPYYk5xu5IAlBoMyR6crJO5QmKbJJJE
 3mpsxhFdTsOuz1d/B6DuGXsIOi+3KaEiH9nC3t7dRMbi6VFuf+zPLWI92biLeJqDERFW6592NYX
 WdOLcFVnRtrYREyRC9RjXkxWL3Sbr6q6w7/vjJzA1zYAGPI81GKmFGGGuqEwgeuPb5nxhlNQw1c
 oOnyM/IFjLVY+tfxmMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfX5JUmysFcE/sS
 4PaKCWDCY7EJ17asT/UxcxkqHdBEe/I0a1ot2KRO+HRSAkG19bF74yIWaphRooeBJvNG82er0i/
 jAJzuKt/MOSWRPGXkxP5vD1on+UOcOY=
X-Proofpoint-GUID: uNDEdPr3Of7IcP04ulVnW5yZfR0qMgMH
X-Proofpoint-ORIG-GUID: 2ydca_LE9_d4fd8Fqhn7fHJP81-Sapmf
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1705fe cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=hb9I6o-M548R8r6-sdEA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1011 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070065
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2053210000C
X-Rspam-User:
X-Stat-Signature: b5rut8hwwrcpbfrttgjh1r3ndoudangr
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796670981-807890
X-HE-Meta: U2FsdGVkX1+Ei0Yx25foT9vxEuhsK7uIaWBk3+NUIA8bFe9ros3wyEbWNbivAs+twZk729HBZiwcveF0H/px+lBrtt+/DXX+bwAGBJXAUTrHYf08pSiVdknihFFEUCqmi4e6TjXqR9JIhKsELBTT5vqCZK8byQZaCps8L+d2C8onblH3qfIa4qd2mo8RzhM4W75FSZBwMVEr/WvO/3eeyFyZUYPx+xbaQQP5O+OLOHxcEi3i4eo+IMJtPGu3FdWYL4Y70r3OrA6Sq3vNxhF4SmD+P0mezdvgJVQqnlq746QPg/+JyL8cXXmLMHQ259OZoJSPFuY/A/s4J+NAnc9nQiI1nJpEQ0aKG513iGMjJ4Ls+Z8Wn0rfYQR9TyHCp+CyQBu+sMoQwMMQ5SR7o+LtxvR4C2dd9f5HbWuoA6R2vzxOfVFOCPqJ+i/4+PKOWLHmC/iHzcsFYkp5ImQQ9RYE1NmyiU3xQZAO3bJcUg1I/9kANF/ZhIhwcU9x11ZxIfouHoG2rdW+2zEwfMiXeFSA9Z+cY7dZ10njHxdS7Mh2hJHQLb13/EgiBncG9wz1BzGlCB1SBI+qEad92cQnI7jQFPvHoIMNfoolB9YlAl5Vt218NI0k2c5zoMVs3p8IfBrDbUmOWHGQjaphiTF8Msw6/uURG774DlPX4VSGTlfviOT6wW7oBVvY1OWC5E170G9stqkRbyoYh3YarVJ1Nn24Y0mySVWCibOULJ3j9fGadsSs0+r62p6xWgDH4gAHUYHbiIX0Wf73Iy1n7ZqXOeKIdqv2M+JVjtOiYEiF2dNN1PW7JQUROECk2PBajXu29pt47QZEFMVZjCHLVfRfV7vicQuqGTgKUGMl4alxB0Vtp0Bj3ybQrXmXkcFzQa6ZHwx94xSOMRewQvfYAN3PHwcesrkXX9UDrmEzXZOkZS2hGqz+4gTZdERnwdH65JkTqQLs6tCLmUXIsRFAsF0WDal
 LZeYLSPr
 5HNBGddT1T7iw9UeTkNmduG+jt+xAhJbfvL/eo32q6sbHjmWo6vO+sQIQ8lMOKZ2T6BmaISFBkQuzQ7IASLJjrU1nq2ViYwZ9P52XJj8GpzMR9F6Z1RWLcXlIymnVcSls3Mj0I+wrOFQ7tcsExUB2nB4Do9NdiXAj+6W+lMnLcGLu0Uu+nSMDXHCR2ds42lSJE8WHZ/0BDJFId23y+5PX54RjWhHArCGBO2we4IHshKwT9HLaB0Q7k551HKLgbVBXISpaSfeQtb00tOsWcFLjbt7oq9yzqldbayQPTSeqS2m79whAW3yfBg7CxToATXeJZ79iD/XDOKQy8j1C1s+R6A3vwGu5bjlnfE7J8sx6x0/jFId4svdUsiHk/kc08Zav0/lVeiP9TSCd1XZ8TOzSTgT82KSRdN/G34RU0KFsvWEx19InTuORCEYmB5Xrcr/337i2tmIg406BwPYSoX68SGr1wPAyxXpEDlby/8ScryXppBB3vQuSFBUC/hJM3WH62UQgiWWlKPCWwtuQVpvZEWNPredluHkdCHOdOBXIAim65md5QzPf5GJsS7GEuGLsE/RpRG2OYix2JT2Qzi9l5mxr2D9xDM/IMdjpxOjXrKQdS+e51If0lo7iWjwMAqMrUFoQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Oct 07, 2026 at 01:41:54PM +0200, Alexander Gordeev wrote:
> This is s390 version of ARM64 commit XXXXXXXXXXXX ("arm64:
> distinguish HW PTE pointers from SW PTE value pointers").
> 
> It distinguishes hardware and software PTEs, introduces hw_pte_t
> type for hardware PTEs, while software PTEs still use pte_t type
> and enables ARCH_HAS_HW_PTE_T configuration for s390.
> 
> Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
> ---
>  arch/s390/Kconfig                    |  1 +
>  arch/s390/boot/startup.c             |  2 +-
>  arch/s390/boot/vmem.c                | 17 ++++-----
>  arch/s390/include/asm/gmap_helpers.h |  2 +-
>  arch/s390/include/asm/hugetlb.h      | 18 +++++-----
>  arch/s390/include/asm/maccess.h      |  2 +-
>  arch/s390/include/asm/page.h         |  3 +-
>  arch/s390/include/asm/pgalloc.h      |  6 ++--
>  arch/s390/include/asm/pgtable.h      | 54 +++++++++++++++-------------
>  arch/s390/kernel/uv.c                |  4 +--
>  arch/s390/kvm/s390/pv.c              |  2 +-
>  arch/s390/mm/gmap_helpers.c          | 18 +++++-----
>  arch/s390/mm/hugetlbpage.c           | 20 +++++------
>  arch/s390/mm/maccess.c               |  2 +-
>  arch/s390/mm/pageattr.c              | 10 +++---
>  arch/s390/mm/pgtable.c               | 26 +++++++-------
>  arch/s390/mm/vmem.c                  | 26 +++++++-------
>  17 files changed, 112 insertions(+), 101 deletions(-)

...

> -static inline void set_pte(pte_t *ptep, pte_t pte)
> +static inline void set_pte(hw_pte_t *ptep, pte_t pte)
>  {
> +	hw_pte_t hwpte = (hw_pte_t) { (pte) };
> +
>  	if (pte_present(pte))
>  		pte = clear_pte_bit(pte, __pgprot(_PAGE_UNUSED));
> -	WRITE_ONCE(*ptep, pte);
> +	WRITE_ONCE(*ptep, hwpte);
>  }

This looks odd to me: with this we end up with a hw_pte_t on the stack
(and it is the only one tree-wide). Shouldn't this rather be something
like this:

static inline void set_pte(hw_pte_t *ptep, pte_t pte)
{
	if (pte_present(pte))
		pte = clear_pte_bit(pte, __pgprot(_PAGE_UNUSED));
	WRITE_ONCE(ptep->__pte, pte);
}

...which would avoid that? I guess this sort of layering violation
should be ok for the only primitive which actually does write to
hw_pte_t pointer.

