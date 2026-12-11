Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C502606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mLr7vS+D
Received: by kanga.kvack.org (Postfix)
	id 1F1266B0702; Fri, 11 Dec 2026 08:11:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 17B156B0703; Fri, 11 Dec 2026 08:11:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 01B696B0704; Fri, 11 Dec 2026 08:11:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6EAC96B0702
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:11:28 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E396E1A09BC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:11:27 +0000 (UTC)
X-FDA: 85531738614.03.D8AA9E0
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	by imf12.hostedemail.com (Postfix) with ESMTP id 836F140016
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:11:25 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=mLr7vS+D;
	spf=pass (imf12.hostedemail.com: domain of agordeev@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=agordeev@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796994685;
	b=5jxkFHtrmtxF9KbLWnz8B1MT+ScZt5/RyFZHi2T15L5C+swUDME/kufCpJ6gBlCdUlbVKq
	u/JTamf9wyp3urkq5wvxhL8mizsi7r7J3hqMTBjF284jZWPwShDgcdORdwtqtBbAaC5fx7
	O6EYfEY4xGO8Le7GJn8eeq53dNyeVgI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796994685;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=B/gR5fLC+4FYJaGdil6CKho/NiQREbzuNL8MzNqgnIM=;
	b=CegPIc7Sm4n1kfZj85/hupA5yamGFsbljSHLwOLT8mGhZs27cZEeOh5bZ6ceR7XwIMXeVJ
	QqdV2vUkFU1gfpw9lig4go73ME9kQXcpMFcU3p4IPEYLveEPI7Yr184jd44xe8dRsNjCpp
	9rpWCrKPsHlJxZ90kLr7Xg+ifz/oros=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=mLr7vS+D;
	spf=pass (imf12.hostedemail.com: domain of agordeev@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=agordeev@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90CBv925658;
	Fri, 11 Dec 2026 13:11:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=B/gR5fLC+4FYJaGdil6CKho/NiQREb
	zuNL8MzNqgnIM=; b=mLr7vS+DL1kvQGH1MLOtwL1oO/9llvr1d9FfFBXZu73t0i
	vl0ZSzQESV5jJ48hxm1qmiuSR5t7/MUV8LlJMWMT5lqwMzr7w7cVwLz3QxTkSiNc
	KWGtkBss+6Ldr5wUsg+cRajPzIENwva90jk2XHrJAeFN884+pN+l6z+SraDWXehw
	aUpE3XiBWoL1iRtQoQrb6yzyKjSSL/ycFdLq+zl2jYaH7x5rwvUEW+NpMf/7VA+D
	KnzZAjgBgMH0G7iSkIu2tNr2bza9FDygjLWzeEaHshAwYdiBlyJTo2yYai1C2vnu
	/9IHzzOTVdTRtaVWhACnkjJJ065StbNg433oURFQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4f4k6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 13:11:07 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8nY7E147300;
	Fri, 11 Dec 2026 13:11:06 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxndvg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 13:11:06 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBDB5ME18678482
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 13:11:05 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 53B0658057;
	Fri, 11 Dec 2026 13:11:05 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8419C58062;
	Fri, 11 Dec 2026 13:10:59 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.68.17.117])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Fri, 11 Dec 2026 13:10:59 +0000 (GMT)
Date: Fri, 11 Dec 2026 14:10:57 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Zi Yan <ziy@nvidia.com>
Cc: David Hildenbrand <david@kernel.org>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
        Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
        Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
        Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
        Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
        Kyle Zeng <kylebot@openai.com>,
        Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
        linux-s390@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH v3 05/10] s390/mm: always clear _SEGMENT_ENTRY_READ in
 pmdp_invalidate()
Message-ID: <2f6b4d86-7ae8-49f4-92b8-350e8b5a144e-agordeev@linux.ibm.com>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
 <20261207-anon_vma_uaf_fix-v3-5-1f2bc85c5583@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-5-1f2bc85c5583@nvidia.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX/X0kIP4VkiX1
 GiSG6wBm9SRd6L7ReWrPfYtR9trBnAGFDCWdWeGmxRTTBSFawZzlIcodyWHGPckuu2UT7bAUa6N
 Jnm9UeYcgESAqE73R85SHudx9Z9itW9A4tVfnIfnAorbhSUAVb0bTw7ywpkYAwJGzyZWSeweS9B
 ZspbM8Ls7sH+o5496hmCsXbVlgKy+f4wmGrzAz0ATyxRlJDuwVWRVF2lHa6oikQiabQoXtHToyZ
 QC1/WJXVe/nz1eu3+v/Rw6xC3Lj0YZZZS1xEHd/tAWaC03JqTNG9WsCGfShizgaKUBQvce5/ITw
 na2lFITHAjzgw3M8C0HaJA9OTDaWkr5Wbc60bA7O53WbCvPgTOygcdvP2XH7e+l540ZDKe48++d
 Nq2oJijwy2/l1Pd4ZaD6uf291mQ4nLyhc1+U334aC0BD7ybPfMmp5HJCVzMvP9S22rG0urYSZqn
 p3i/ypkLDMn25RE2Acg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXyRQ/+rMYhSOA
 tYTo4Nm5DUQ6eLfNPN/IVkDU2PbHnPMs9WTphY4OSt64AkjLVFYfFxq9zfArrD1eCmbzDZhrH4O
 RaY8fWzZarBiL7nbqbDMIja8X3yoH+I=
X-Proofpoint-GUID: V-g1aAOWwOy21T5ihSA2AKgRAvO1QDb5
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1bf66b cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=Ikd4Dj_1AAAA:8 a=20KFwNOVAAAA:8 a=VwQbUJbxAAAA:8 a=lPEmKpTIdCjOw--0eMcA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: gzIukcAguuKqeoX4eIiVUqoJKfl7N33G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051
X-Stat-Signature: qrhm85yzrh3qw4ruc8inxd6d6j9daaiu
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 836F140016
X-Rspamd-Server: rspam01
X-HE-Tag: 1796994685-774609
X-HE-Meta: U2FsdGVkX19DI91gZdjTi8GYKyPkXdh6PGG5KcHBxPcUqhqoDbyg/d2bZIJtMR0M0FcVlIHhhXXIdAA3gCa8blO/Bk66rKU7kKpd/EC3tJjQNj58uQW8xeoCzsxhKq0R9jb0DEMMrvH9+7zEvLe5BeyLkOvmTdTBsZT4mPMOAz0jcKlyp3KJu1UfNZOswMBDOzn3GmIxA31YSJ7dcmN1aaj3IHVofOa1Mr8EXc7qawOZwV211EV3T3Fn28mmf+64rub6/lyvb/pteh00GmQWoHtprA/G3h+GQu337LE6B+VB0OIDRUUZUE3sRGKMP19lY9pt/8yKt5yRymAvurbiPF2FzX1TuJhlxtFcT/bHygZffDgHR1ilwvfC0BUEHngSdLpn0WzL4u3v9OB8qOTW6SowSKBXIyrei+HvMgJ1Jz+X9l/bx3KNiy1P31wdXIJMxDh3jVgawcyKLjpfrDQxVRRRXF71IXJkEqgfaACEhxgdGv4dSCWiZEg7Dk+EhK0g/e/Bo86Xa12VBzIBfI48lxbNT49rwXG4S7GO/WjQtER/WmXXPLciA3De1yXaAwPOhJpHi+NN7O/gi51oTjroIQk+RRwyrxxcBQkfVF8XVjgiWb9MvRYHf6EfTWABOkyQoOskU2dVzUUFnf1Bn1BSuXmP5hcbNqIdrpZFTZU1ZLlZc8fC8UlbpQPJ//6sBoZKof6+8KDMp5czp/8ClKmB365O4MJeBdqDAZkTqD/zwxS4nVwiUK5KGWmfkVMF2Ye7Uxw3I8MbZN6RDqVK4oNdGUOZomnFQEV6wwQff91WuAoYRzqGddTynWIloLjwH12uX7BZjpMq4rsEcOLz1SbcFgoB6i4C7AuN590+Os1mtnfhJ9vQp1NrxFSyvsSm5w7Gr0QfHacszRDKEdTYiRpPBUwtBeVqElUsmeJL5NlzRIOKN55TOhkVoYdGCEKhoOeyHJAv8NqcxBz5UO0o1Nr
 zuV4PRiq
 74D5vvA3yf8CELtnC4Jr0R2JMm/4ZewDAFBN1y1C/YLoKyKsa9/xsXcC/jBtltwXJT0QkMFz2rh5PWJoPoR4H5/HKEXdRTuPqLtYeYMfplhMhtVeXR6spF9+zYd7uql6ZfrsoomkxY4VyKo3WqBpuvyyPfdykjFzh3Deb7E4Pfv83psuqM1gpjJ9O9gygYOrfVSVcPTAyPynBuq56qWrx8lDxUHZ2MtTwtwogq6t3VnH3fgaYpNzuI0eoajiya2Wret7KJddbPPWikqb3zbm3RSw+Y2FQVSgoFzlft2jluUTWNjEeWMLPDiL7VmnOPVqxZyDaOEFcFUXFJWw+rGvmBvy9aL1BUYecHG+OhCqIQ5a9Roydvz1LIDPX2LzXuL2jymmavfa1R1TYZP2/OUqTLqRU4aBhCx4J1qPplNGxpTs3AgqK0mY6kw5Lr6LGm26ZM45lk8wUmh3FCtWdelHxmZPkZEZkHG9Lf8Y7Rp38G1AHCtpobbnVlYq0+gHGDaLPQDjvqgXJLbpkOyGHara08cnJ9JOGmqY3BgWSxuuym9NFhwPBg3aJopESe/1d++Nk+629H7RmI5bVQBqIo1eyddtfHrMs+/Vr7Sj1yOEicGme2TChRZApYfmgjxbZvPkDN7GaPTUHin6t7vWWgkIPeTPFZsRlZiCNsspOc89eJMfFT7E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 04:38:06PM -0500, Zi Yan wrote:
> pmdp_invalidate() sets _SEGMENT_ENTRY_INVALID, but that bit alone does
> not make the entry pmd_protnone(). Also clear the _SEGMENT_ENTRY_READ
> bit to achieve it, so that GUP-fast can no longer grab a reference on the
> folio mapped by the invalidated pmd.
> 
> Code can invalidate a PMD and then based on folio refcount decides
> whether it may drop the mapping. That relies on GUP-fast backing off
> from an invalidated PMD, as it does on x86, arm64, and powerpc.
> For example, lazyfree THP discard is about to use pmdp_invalidate() to
> prevent GUP-fast before dropping a lazyfree folio.
> 
> With CONFIG_PAGE_TABLE_CHECK, pmdp_invalidate() already clears
> _SEGMENT_ENTRY_READ, which makes the entry pmd_protnone(), so GUP-fast
> does not follow it. Do that unconditionally. As noted in commit
> 7b4dde5e40ad6 ("s390/pgtable: Add s390 support for page table check"),
> an invalidated PMD that is pmd_protnone() is fine for the remaining
> pmd_protnone() users, which run under the page table lock or are
> lockless walkers that should not follow it anyway.
> 
> To: Alexander Gordeev <agordeev@linux.ibm.com>
> To: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
> To: Heiko Carstens <hca@linux.ibm.com>
> To: Vasily Gorbik <gor@linux.ibm.com>
> Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
> Cc: Sven Schnelle <svens@linux.ibm.com>
> Cc: Jason Gunthorpe <jgg@nvidia.com>
> Cc: John Hubbard <jhubbard@nvidia.com>
> Cc: Peter Xu <peterx@redhat.com>
> Cc: linux-s390@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Reviewed-by: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
> Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> ---
>  arch/s390/include/asm/pgtable.h | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
> index 2d5c2ab06de98..fe1ba746203ab 100644
> --- a/arch/s390/include/asm/pgtable.h
> +++ b/arch/s390/include/asm/pgtable.h
> @@ -1781,10 +1781,14 @@ static inline pmd_t pmdp_invalidate(struct vm_area_struct *vma,
>  	pmd_t pmd = *pmdp;
>  
>  	VM_WARN_ON_ONCE(!pmd_present(pmd));
> +	/*
> +	 * _SEGMENT_ENTRY_INVALID alone also marks an old (not young) entry,
> +	 * which lockless walkers like GUP-fast may follow. Clear
> +	 * _SEGMENT_ENTRY_READ too, so the invalidated entry is pmd_protnone()
> +	 * and is not followed, and page table check does not count it.
> +	 */
>  	pmd = set_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_INVALID));
> -#ifdef CONFIG_PAGE_TABLE_CHECK
>  	pmd = clear_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_READ));
> -#endif
>  	page_table_check_pmd_set(vma->vm_mm, addr, pmdp, pmd);
>  	pmd = pmdp_xchg_direct(vma->vm_mm, addr, pmdp, pmd);
>  	return pmd;

As the whole series is not making it into 7.4, I pick this one for s390.

Applied, thank you!

