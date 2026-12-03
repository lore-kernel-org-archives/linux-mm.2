Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6545606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CJfF8GaC
Received: by kanga.kvack.org (Postfix)
	id BAF316B05B2; Thu,  3 Dec 2026 06:14:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B5FD76B05B9; Thu,  3 Dec 2026 06:14:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FFDC6B05BA; Thu,  3 Dec 2026 06:14:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7541E6B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:14:38 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id F3656120653
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:14:37 +0000 (UTC)
X-FDA: 85502413794.26.E574790
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf13.hostedemail.com (Postfix) with ESMTP id AD0C320004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:14:35 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=CJfF8GaC;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf13.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796296475;
	b=gE8f+G/wfbjgdu7NJBkXs3hjB6Vvnfleadv6JVXlmFbrr8qp5n6ElZZf77oLcfoASB7EHw
	OpK+1mGmpm+lnwHiqZ9O8awR0E/ZeqPR0NoBoaVv15t1SQb/na6Q8jn9hGZH0DI7iGnlkz
	CZZldn6yZ2lyg5jVoToBv1Zl/VRFzK8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796296475;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3/cdQHoEWvFKZj6VbUZyGXTzhHRwmHyBdxS+QM9QeJU=;
	b=7TE8wwJceQ/VtbzrKv++gqS0L7KgF9/bKzKHkBJjUZ9/pN3EsU0nNFRoGDN2pSYkK45pfq
	tFHohOzssLsyW7HUqeQ4fO5V/CCPgLva8ba9KTLeHmX1ZdGEqEmb5M+RumiIOVAi2GwNMb
	3WGpj0ZyVvzy+3PQchmaDhXBjTxgB/8=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=CJfF8GaC;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf13.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AZ1xt1893785;
	Thu, 3 Dec 2026 11:14:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=3/cdQHoEWvFKZj6VbUZyGXTzhHRwmH
	yBdxS+QM9QeJU=; b=CJfF8GaCFs/P9cD/oT5bBwjn+za+ymOhQiZcwXadw9hKJ2
	pW8chJojApupenDQFOxsfjc5HyT74UrFXA9vYqpUn0J/WamyDJQzpeGdTHR9hsCt
	qLLsxcRIKqTMkO8IQKZqTZIWfjrM88VOh9Oc4N2kB49ldbLV9d5104vffYRTZFqs
	dYa2lqWrRTy7DjKNL/70Xjiy1LIfHQ99tM6e03dhTKL7dTE8mvQItbffI4lynTBC
	xG7ObrGVLogQQ3W5Y0RFf1jAiMKYqN9cd3mK61cdKbdR8mVsYU2HFWaFpZO3zV+X
	rSaoznZyIPrQZ4E+zI+Q8+14gr8hL/OsRLTACUQw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchxn0p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 11:14:02 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJSjv3845762;
	Thu, 3 Dec 2026 11:14:02 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajsdw8x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 11:14:01 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com [10.20.54.100])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3BDvoA8323580
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 11:13:57 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A02E320043;
	Thu,  3 Dec 2026 11:13:57 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 31A7820040;
	Thu,  3 Dec 2026 11:13:57 +0000 (GMT)
Received: from osiris (unknown [9.68.31.201])
	by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Thu,  3 Dec 2026 11:13:57 +0000 (GMT)
Date: Thu, 3 Dec 2026 12:13:54 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: linux-mm@kvack.org, Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Borislav Petkov <bp@alien8.de>,
        Brendan Jackman <brendan.jackman@linux.dev>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        David Hildenbrand <david@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
        Kevin Brodsky <kevin.brodsky@arm.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Lorenzo Stoakes <ljs@kernel.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
        Paul Walmsley <pjw@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
        Russell King <linux@armlinux.org.uk>,
        Suren Baghdasaryan <surenb@google.com>,
        Thomas Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
        Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
        linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 00/54] arch, mm: create a generic
 set_memory/change_page_attr core
Message-ID: <20261203111354.77590C3c-hca@linux.ibm.com>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfX9p5DtwnR3q9m
 07v9DoDAlVVVMd6y/iEtkSQYDGVyJAmGKItiMxeHsMYSHnIcTnUU9bzjXqvKzvgQ4Kfev/5ID6k
 ZUSaslzxtXNaAU2Hmwee6C1x/S1/5tmBPZCQ3tOstPcS7un345DgWlDJoLhkjCDMcWZMIrDMORV
 2oI9aVH41neejWAH9wBcbyfNSiEAyDFw79eifFA6HfQO7vHyzdzVKR3R46/eB/LDIh9+pUoZ1go
 zqiNStehK6/zo/bzMIgxCFpiXUyBHRROvKZxhgId8sTNKxyP4hKc/lOhIijR5JGfrSEMwkroA6+
 Nx7k1n9rvtTZqbhSTHbETJdvAhE0rm7m6Jnl2198CGCjb+xIjtulAbyV85HNhRVjEoxOwEd2lma
 aPjgt12hmFGhQe9orGcgzjMsfWUTprpDPmF7joPBS4dVE2ni11lyq1p36/6WvaLAAX5I5hlgo8f
 UD54QeyLUJQP7SsDDKw==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b114efb cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=gi9pKw_IaENn80Y67X0A:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: l3rOYz9QWP68eN7Kcg23TuKhmHyK5HOf
X-Proofpoint-GUID: 4svuNHnWjtfHs7eHj6udZl5FOSf9ILrQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfX0/C8h83HMCcY
 s0hXpJa1oNUy1Hqhkr4dehx4JF+tm+APy8JTGg/LBywS1oebMuAD4DN6xgBEuxJn6LYqe8H787d
 uXuii9H7yViAVcSgOkkYN37Sy8JZiXg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030044
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: AD0C320004
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 6kri48ej1d4fp3mjrw6s34qe7qsod7e9
X-Rspam-User:
X-HE-Tag: 1796296475-113927
X-HE-Meta: U2FsdGVkX1/8xhtXeAYlGE9L+BnbYPYsrWKIfU5Q3HICTyRd7EX0h9hMOZKjQUllM8mlseJYPyGz4FUA7SOfhtgwUbBr9MVwuws3wKW+EZulRhRZl+e/OBOHLSsDpcCbCJ0f3mmdFgh1wlcsvInQWO8x1ol03Pxu2XQZBO786T2MtdTJeeswFiu6XaR1/0EpFu4PGXzT3L3Ki/g78DwkYufTHxZ5EjYhj7RLYPtDXwdA/vof7H7DOhoLk6i+sLk2P6jbztyr3k7AUuS+vkVMvYlzzd12TSD9Sc/CiszvEms3eDPNW0kml/taMzNXt3xGxk7vPtDKb5h0+Q01I5YYu9jdpm3DR6b3Q/ZaQ3GJ7pXWump8HYP52kkwhRQIPYLVm7xn5DQjiyuAjyvR3KgzFVHinjYUEjhF8ZcPXWi6c9m3GmWCN48ckEBbljrqKrRRlhkj4ohpZqmNbYeFfNbLjCCZ9nldjfN+TcxQmSZ2ArSvU0/Pn2AxXpeSHsN8JIorcrX42+pCXqr2B2pSt3CRPn8ayIEHr7e2OCg9gi9yjqhDK94oyktilW8k4y9zuuPITP40SnfKHqt8nBH6RtTMjxudm9kL5GPq0gePZOw0L2mhpbVSgovYuCQ8aNCLa/PMb3ki0nba+1IhuRO5wS62beJkZN7K0idJTnt2OzSxN1UBNzhw4Pr2NN06UcJ38TC8Aq0a3VSWiRHwNZyKC2cRMfi9uS6kiVTQzK3XXTYhVRCtSmnPfjusfpxmAoKJn/+khSpIowrEIPtQbSgK/+FJ/gjz+CVs/otc9H3zLgWoARvKKJp4fCzxX10GWJdfDrMN1ONUDrxeL/h4IHZCMKW9RpgOEPihyKjXvHHqJqIDmlXGmWh/F4KQIuAxZpXKa6AquK1+wdCGwAbN4ZFCPS1u8g0RF7g2O9lWcwEcjsGkM6JKwU09nviBMeKlkZZdt+1GDyrkBwPSgVw+yXVB6iL
 8wm2sxMQ
 7VZzZwbMJaq9qMp1aYs2XFaWavJ0YqwbMsGxM2WXjAHK6WYUp8TBjR9n7Q3iz3Oa/QAIDY4B5kCzh3SXFKPFLDT/Mz3bW3lNMC8/bofQahPEFQEGi0z5cRQK+L7Oem7jipWUbEcW9e+eeJ2DSomxCV3ewx/UAW49x6M2s+WPFeRHKtsG2qbCOFlJEoqI2RfOjCnDljG2ZqgJanBWZSL8H49E2v7pfBKchShD555BFtfw3WRwxMIgH9aO/lJEgmLZZU57b9Wq1AnNaZ5diBeNuN+FPXoZ6/ebsl6Ipwve4dY52BL19G6uXdMQLCKiMkcna6IUEtC/jOOaKTOI2f2fkRw8CdBo71LRSuDCKzkCTxq876zh48wtewVO+zOsEGwWfPBIjo/pHXRXFUX7wvPxqjR+QuJSx0rmQYNAJwmrjFVCOMtB8RYUGAm/rCWLhwqUrsLal4GkE/U1j8Y3GGfiSuCTG+tVnQLwpUawUa+wF5aXFaog=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 01:14:13PM +0200, Mike Rapoport (Microsoft) wrote:
> With the generic CPA core in place it would be possible to:
> 
...
> - enable collapse of large mappings on arm64 with BBML3 and on s390 and let
>   them use EXECMEM_ROX_CACHE
...

I just sent a series, which (hopefully) adds all the missing bits and
pieces so s390 can use EXECMEM_ROX_CACHE, and enabled that too.

As I understand it you will start (more or less) from scratch?

In any case I would pick up the s390 related patches from your series:
3, 4, 5, and 45. Depending on your feedback with respect to
set_memory_rwnx() maybe 46 too.

