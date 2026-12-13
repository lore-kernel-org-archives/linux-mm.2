Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0558E606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 17:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dPq3+rxp
Received: by kanga.kvack.org (Postfix)
	id 235AF6B00EF; Sun, 13 Dec 2026 12:45:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E73A6B05B1; Sun, 13 Dec 2026 12:45:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D68B6B05B2; Sun, 13 Dec 2026 12:45:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 937106B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 12:45:30 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 17B0540161
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:45:30 +0000 (UTC)
X-FDA: 85539686820.17.DAFC811
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	by imf28.hostedemail.com (Postfix) with ESMTP id BE3A7C0017
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:45:27 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=dPq3+rxp;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf28.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797183928;
	b=h+no68O8LBgLYJ2SrKos6ybhyFQX2uxHw2VkUgeLxG0p2wLriJavmyI7Td9aK2/7KRV09F
	I9gOts4L+2eIjVQMRaj1nqYIO9FOPq01RJE7pBWv4Bll0ooChhBrV76FmEWQalDPHF4OL7
	Z4B0xENSZmbnn2sP16PywQljcjimVe8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797183928;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6GgE+LB4m6bZq30roixk4F3jgwiqDza70DvpkWZnxjk=;
	b=PAgirNdPP8PdultJBqrKvJhjuGnHAfBq/AUpIsRV5pyYeYDZs82XgdlqANoUPpLfiEaqLm
	t+OKl6n/60hHR3IVQW3wiyDuO0yO1Emslwl8ZSoLVnAamgKejT6z/IK927ueeCnYaxqXvH
	LYr5dd6FRe4a7E212RoUNHKNtl+Xrtk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=dPq3+rxp;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf28.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDGmLs23263706;
	Sun, 13 Dec 2026 17:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=6GgE+LB4m6bZq30roixk4F3jgwiqDz
	a70DvpkWZnxjk=; b=dPq3+rxpntTRxn3u0FKcl/pkq4Nw1iHf6pv4ZKClkba9bV
	/iVDnWsybvmv63lcai7UcNcT2WriIukmLsPD1mlpn5xInl2IeSGAC6d57SIkC5Z4
	TMf8QjyPBjdkjeSETX0sJGtdrHQxZCgKm6HGq7RfLCJoTmylw6MlWOMAe4tR59ie
	47WMHaUlsKlZ4/4hJq/P2J53+8JUw2Zynhp/2OTnLD1m24kx7+IFpDqzIPKlelA5
	UqIX/He3Uk2hMP/AhuWCqGsmyReRGFTtoiRQoCrEMCP8hunhTWjS6DsAtqj5fw/L
	JQmuhL/yk74Oq4BoMwKa24lFUek8kNHJDHhwIxmQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfvwrvn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 17:45:12 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDFDs0f116914;
	Sun, 13 Dec 2026 17:45:11 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjj4d2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 17:45:11 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BDHjAVF25559632
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 13 Dec 2026 17:45:10 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 396055805D;
	Sun, 13 Dec 2026 17:45:10 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AC15758054;
	Sun, 13 Dec 2026 17:45:06 +0000 (GMT)
Received: from osiris (unknown [9.87.154.80])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Sun, 13 Dec 2026 17:45:06 +0000 (GMT)
Date: Sun, 13 Dec 2026 18:45:04 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Muchun Song <muchun.song@linux.dev>
Cc: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>,
        Andrew Morton <akpm@linux-foundation.org>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
        kasan-dev@googlegroups.com, linux-mm@kvack.org,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/7] mm/hugetlb_vmemmap: Add page table update hooks
 and re-enable HVO on s390
Message-ID: <20261213174504.10198Ac4-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
 <1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
 <20261211193500.17564Bed-hca@linux.ibm.com>
 <DEB8C450-19B6-46A3-846D-4B38A9B44C91@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DEB8C450-19B6-46A3-846D-4B38A9B44C91@linux.dev>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1ed9a8 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=JZ_KryRM19yHjymyrDQA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: d0Vd6T_iHsI7TbYUAMmBNdhW3vdMUhdQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA2OCBTYWx0ZWRfX/AixWoTxutfR
 /XnbEDFOCFjIG9YSE/IT1MbnDmbNtzElFlKbLfzJwwEd0YSM3Qw6y75jvS8ftYdNLmTv0gfFon9
 AypBkK1Ryjwuc7J1j6Vq0hfozakUcoA=
X-Proofpoint-GUID: d0Vd6T_iHsI7TbYUAMmBNdhW3vdMUhdQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA2OCBTYWx0ZWRfX2HTr63M6lWwz
 3QEsCHItM60ZmgwuHqDvgSYBNftCEICck1Z/B3j1weaViocjamh5wGk9N8yJiO0alV/S/8weVQ5
 dHKgFu/OQDiEa/BMc9o7VjiBJpyL6JdsFcy8xD6EaghzJb9kj0tFn20Sd5nf0Zh7aYnDuEJWu5n
 suESQIlL6wyrHKKPdQtPDFszZaQdFHXzKOz3mJJfj1csTzBeAovypysr2D3EV8jXxGZ2PcAG58U
 rfmr8wTgGC9tEAI8NyX4Yuks5iHE6Gjh8V8zIPNyGsm49hHUhi6TV709fQercHdA1cl/jBc66e2
 S3yzVfOQ/HC53mQE7r2sriCzdVS11r74Er97LqEm070imGDgjfN3KuEkGk+EjJh3FagRTizfTlk
 sPz+u/M8sLXrwwtMK10pNTJAkyS74xBUOE/JGp2bLJPIp/UJpG6ybbmOaw4KBfyssTLSQ+9NBM1
 tLC3dDbzb0/UFMkPNfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130068
X-Stat-Signature: 5c6rnznzy7qmmidgrt6t51gbm8b7oa8i
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: BE3A7C0017
X-HE-Tag: 1797183927-347159
X-HE-Meta: U2FsdGVkX1/+EpSX7j7lWVxnJgjIWAWJVtNaMowpwlOIqI6nNoEEZcx50W7aoJAVU9trI1KHtkBDCnRfU5nCprtAftdFxlqpz0gBnOhhqN+1f/UHuPrku7C/SfXpMZkM3HJZuQMeZQquBtGSNGOC3WFGAddemJQHS47arUk+jtX8ouHWcDJIbo3QvazUQaOE6QRAPECdvNQIAqDDF/KV0PcUcU/RyaSopVJpYSMzfqLYfHeXxp//8IYsvvllKl0iG43UAbI+oGGOvaif9S9b3lGDMI/YRodohWZzBDlIwaWNQrFXGqpgTJ/f3YTgvZmZbKZkQDYwoGrZHU0HTbDl7rCrOie2julB0oPe5hBRMCXWvwleyW/pDx9xbLrX06abcxi6WzQBfvr4z5pUnq6KQWDKniawOw0bcx8tsZIcDwUuDlrAmZoOApJSosgEUOLDWtl884Jxpgmgfx3PV5XpOMEOzhRy1dRA69yuHuWaAdIcQgLi4cDxOvnBTg35QfVOtrW0ZEB92YpZjdoBkjIaeJwTaHbqS6j6xliKdLvN5+1AmcXe78n7DFx78bVN94Eub1IXmHhQRhMM2vj/fVPHzPUsfpFL/kJYCgQEZFdo1Dx2oofCh8ldiONDvi7Y1GZYiwhfAJbxNC68pHGBLRJyDJJeNjhnBzjdbW+kpSH1OGq2SisqDBw7+UUuu1R+QYZFJsaPzLQUwhyEJbVkOTz/37VKBUWWwpVUtxgnpfVfd7/3yq0cCdCm+W77ejg2AE9jAK6wiQBypO+9LPliHoYdn6M8icjvDVjHyWkEKdlq/PG8xwR2Bp/JLY53rRDIArfZpQpvdnuakoi6Ids8oL6YwJ5ExA6/axwSOVFsgy6Ki7CX0izQcmVuuyqCmF1U2uhhzNRy1lg+tj2D5xBIOdM7UHBJTYTeHcR9n5f1xB/+j5ppyHYhWNrycgO7FnGepdctHs2qJi0q6cZkxvdwF4o
 KrLdYAns
 rdcdqO8zFfAsgOlIJmeQejU0cFkR7NWCRj5HbWclA2az0T9x2TBB9s17hfux34cSf7lHhHobb//eSDf4sgiDRXgrWzihOGJqFm3e1D/8vmaUJXjah/Lsb1tBGPqfMrRIcQMY5tM/wpkffHu32n04OrG5VLSNiEycoB6y+7s4C82lk7UIODyhKRDzt5K8krO9ESOnFuxMjyi5ZSxxy1cMnp1TB3+Nai43suWX5MAwRYhVza4nHv20wBCOLJYH612z9BJeAN5PrQGBsQQoIuLi37uMoeyKUdxUKiLZ4u0JhSjFBM7OI5jtT1Bd2j7D6sZxR9aI6Sq7odumj5J6Jkw209WFaVbkgFiUVqSyf8b9+AovO+rTvhiXnsRQp7kz7CyhBSyn4FUOnk7cYnDLFJhNgs1EyoQOhWubJ+E/LLDN10mndhowYzrzsZqfLh3Z4SlD1U6UrVyNTKfB38RCN9PMrLc26caMiJV0goEqTnKpwI68p2lIKGynnJr6ak2RdWCUb6Dxtaht52+3fJc4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 09:09:40AM +0800, Muchun Song wrote:
> > On Dec 12, 2026, at 03:35, Heiko Carstens <hca@linux.ibm.com> wrote:
> > 
> > On Fri, Dec 11, 2026 at 01:39:32PM +0800, Muchun Song wrote:
> >>> On Dec 11, 2026, at 11:58, Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev> wrote:
> >>>> Tested with 1M and 2G hugetlb pages, including boot-time cases, using
> >>>> mm selftests. Everything seems to work as expected.
> >>>> /sys/kernel/debug/kernel_page_tables also shows the expected 4k vmemmap
> >>>> mappings.
> >>> 
> >>> I performed similar tests:
> >>> 
> >>> - 1M run-time all mm selftests (HVO enabled & disabled)
> >>> - 2 GiB boot-time (Muchun's command-line) only ran hugetlb-mmap for this
> >> 
> >> Thanks for your testing.
> >> 
> >>> 
> >>> All passed now, with the exception that I'm getting this new WARNING
> >>> even when HVO is disabled. It doesn't happen on mm-new w/o this series.
> >> 
> >> The warning comes from patch 4 ("s390/vmemmap: Use the generic vmemmap
> >> population").
> > 
> > ...
> > 
> >> It is unrelated to HVO, which is why it also shows up with HVO
> >> disabled.

Yes, I was curious why I haven't seen any warning, but that is completely
unrelated to the HVO series. I just didn't had enough config options enabled
to see this - otherwise we would have seen the (original) warning a long time
ago.

> >> 
> >> Minimal fix is to restore the check in vmemmap_populate():
> >> 
> >> int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
> >>                               struct vmem_altmap *altmap)
> >> {
> >> +       /* The vmemmap area ends below the absolute lowcore. */
> >> +       if (WARN_ON_ONCE(end > __abs_lowcore))
> >> +               return -EINVAL;
> >> +
> >> 
> >> This keeps populate and free in sync and restores the previous
> >> behavior (the out-of-range chunk is rejected at memremap time).
> >> 
> >> Please note that this will still trigger a warning, now at memremap
> >> time instead of memunmap time.

Andrew picked the series already up, and I don't want to cause more curn. So I
guess this can be addressed later, since "this should never happen", besides
that it does :) But that's a bug that needs to be fixed anyway.

> The diff below makes request_free_mem_region() and mhp_range_allowed()
> avoid or reject ranges above ident_map_size, so vmemmap_populate() and
> vmemmap_free() never see an out-of-range range.  It matches other
> architectures: riscv defines it as the vmemmap-covered range ("Needed
> to limit get_free_mem_region()"), and arm64/loongarch/x86 define it to
> their actual direct map limit.
> 
> I haven't tested it, but I think this should fix the issue. I don't have
> an S390 machine to test on.
> 
> diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
> index 56da819a79e6..b497d06351b1 100644
> --- a/arch/s390/include/asm/page.h
> +++ b/arch/s390/include/asm/page.h
> @@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
>  #endif
>  #define ident_map_size         vm_layout.identity_size
> 
> +/*
> + * The identity mapping and the vmemmap only cover ident_map_size.  This is
> + * the maximum physical address for which the kernel can create struct pages.
> + */
> +#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)

That seems to be incorrect. It should be max_mappable instead of
ident_map_size. max_mappable is at least 512GB, even if there is less
physical memory (ident_map_size) present.

Only if there is more than 512GB potential physical memory the two are
identical.

