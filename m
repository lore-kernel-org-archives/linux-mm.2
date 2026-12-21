Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B49D7606F644
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 18:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czaf0B1D
Received: by kanga.kvack.org (Postfix)
	id C8A076B05B4; Mon, 21 Dec 2026 13:22:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C3A0A6B05B5; Mon, 21 Dec 2026 13:22:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B02296B05B6; Mon, 21 Dec 2026 13:22:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 861CD6B05B4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 13:22:09 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 185A7A98A2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:22:09 +0000 (UTC)
X-FDA: 85568809578.08.BF3A9DA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 3DCE91A001A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:22:07 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=czaf0B1D;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797877327;
	b=128JeVwI6lbv8TS9ktcpSXGW58N86rnpm5oq7PL8N9pBgcvDHhSdb1I+zggcXywNsiMaEh
	j2ctNdv6qPkWkMxsgtwAhtxhTvOFP6eG1BAkmeMfFcQeqY70S+ofN0nkOPKNER7L9h9GFz
	hTZ0aQj2OzqQPvAvZER/pm836GQ4E6s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797877327;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nyrCtSCH+Fwm7jzpoa37/V0eqmDHe1hhTuNV2Cv/o9I=;
	b=7GSAQKiEaRV9lNen+RGY88Itle4mqCnHRWte58WTy7106a2PXS8MCVdRZw8RWQA72NTooG
	g6BXnUj+YrNxbB75+vCZjUX1lbI0iS/7r31BxBytFgHrHdx3NBtTsZE9rMbiki7XbstH6g
	TKD6fzVjRpvUnVy5OUtyfF9oRJx9x/8=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=czaf0B1D;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 740E643BF9;
	Mon, 21 Dec 2026 18:22:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAC2A1F000D9;
	Mon, 21 Dec 2026 18:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877326;
	bh=nyrCtSCH+Fwm7jzpoa37/V0eqmDHe1hhTuNV2Cv/o9I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=czaf0B1DI/9Vb/IywXge8vaoK3UcWrWBksS5wuBKlpSaoAIldAGmj9uo02rdTQkLl
	 gCzON3RcIQTeIP1fi/xgQaNpXIXl/pmFlREVBuTlWXBKPOGpPGjJvL9Hkmg3Li9x38
	 uegaBBuNOhBeEvuQwTvepA9cOa2Te3FlVtaXxKYjiHAA66Ql2HJ+u6jmJPlTexq87Z
	 DvthhYfLg2Y+Xi+b66Izj5dgeIyf/aOgLLzRRT4q5qbmcPLpJHOIua2Q4ynrdsOWZH
	 hmCEQCjixgKnn5Dt55xUfEtler+TUUqDIdH4LIYIDG9Ee4PnCgddGW4h+TeOUEUlOb
	 Q/Xdo6iEQ0UiA==
Message-ID: <4496d7d2-465a-4a50-9851-067be7d6e233@kernel.org>
Date: Mon, 21 Dec 2026 19:21:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] mm/gup, x86, riscv: Fix PROT_NONE and userfaultfd-wp
 handling on huge PUDs
To: pavee.zheng@gmail.com, Andrew Morton <akpm@linux-foundation.org>,
 Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
 <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>, "Kiryl Shutsemau (Meta)"
 <kas@kernel.org>, Guillaume Morin <guillaume@morinfr.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Martin Schwidefsky <schwidefsky@de.ibm.com>, Arnd Bergmann <arnd@arndb.de>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-s390@vger.kernel.org, linux-arch@vger.kernel.org
References: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: au3mfjhkjar69kffwbzbnt1rf7a34efa
X-Rspamd-Queue-Id: 3DCE91A001A
X-HE-Tag: 1797877327-434763
X-HE-Meta: U2FsdGVkX1+JOIw2KN470JwgObKCksrL6NeDOYUKFYe+YHF4EsDa7u2ix8W9L0Cbx1Qfl5xQJMZUUZF13EcCHwJhp1dHFMuTpYz9yxrOT+wF+IKSAJv0MLlCUzVxqaROtVUM+TvGztjeqQhIPNG+Hk4x3h8TIJ2k0iI/3Tixdlk22SWme7yMzUHCfkQQTeqWXwfXfR9T/oO/AF9KSxjeJDZP+WtECl/tiLo24QMs4IminVjuWkzg5q7X/IZtXiGi52kC3EkIHjEuaE7MIRgDXt59NutNpPHWUuhsnHJc49+z99QNAQzzJO1qDGpS5i9BShGtm23mKodljgPw991ECL5BGLtHd+TIEjc84B7nyQs5VwGFol8fQ+hek38iM0OX0h5M/A4av+f4ylr/6NLooSQiZh82LJtpB3GDKZSZkJkfHixy2GFm+KmrkunRk0OeJPDAP7LO4pD0oGyigoMdbfLvTHywGKS382B9Nz0YGpu7dsFfDhav7BThYejocjLoFeRPr3LDNbKIjc1o70FLUUQ/B93+1dnJwlbLYuJG+ulPc5TyfUrxQsUtNARgG9leDGv7+ZArQ2QAcYltG+0i1h8KF2wp/ABXzdfDQwdtQaq5ep9PIKjjxBLRUWUBhrNsRBmokWbeFPCRLtVLwX5VMTjL+AVF0qZVzVHC35MEe6TET6VL38VHITAs5rPq8A/ixFhZ1syn/qMvdddAWj3qYZBroRRnJqT+Iib8PHdnm11sve/49N8sQCjTrahD1yvSPfEIb1aA/8JeMo2q06blqqO8ZG6VG312q/q0VCFUtPvSavI2evjDX4xkbp9lkpNAxDEfPe6tTa+wyr75UDKnbPVHHYJIwGGJoQQc3uRN4CVcCG3VqbvnaAVAeBFuMamaaW1XY+/BwfTZMu/Jz4gbdV+l+Cm7hkpfc0VxHs7hlJ35YL2jk7e00/7+jRoIUotEubtt5+/Y+igE3KHkUwm
 FU4lQ8zt
 8uUQ2vthSVD1OTH1nmBF+tUre+y3cts5tyrsqhQG0xIrxE1I5Vw5yuWjTFx7qpMkQYdPNO4e8dve7x5rZfbERwb6+8KQUkfRjxZtPpyzQFcrnlekOdDD36bMa47ojqNjX2A3JjSed8OoJraK8MAoQU0VbZjH7vNCg9FA4smiIavYCjvP+fLFTvjT9ohau2oXNJOj3dFF5Ee+IcsX0Z2P9ttRasbcb/T9jNbmTtOeqHcxZoywZljKzOQyRNKAqxqrt0zfcd++e+Ai7oDn6dukmXbbvYYC97SxJMq/Hfx/+A7XbFXHmT3kjdAQeVkB8egqTZlNxVxRuwSZ26MEji57pLdHzUW06xisXWynt0lHL762vDHVWOfeknLeX1Cl/+IyLkGFbDzG+AxAkVDkS+wnW/vKEBcJkl431njQtofXFv7wgwK4bAfwm92ywaMgNYmepqEyJ68gFGpllVhQcAUzjGY2Yh9axx8TdtZflUmL/vsQYm6tJzrMsv8SzBdBOeqM4C3MN1NC/YG/sSyatT5WApENGtociiWqAi4mIFGYTc8N2tPnN1GVPQsLWM0Gj/S35SznTD3PPondK19CnF83K+1PyJrizW9ihvf8xqXte6xZJFXALhvrszmV6eHUpV/fPMp2t
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 11:43, Pavee Zheng via B4 Relay wrote:
> This 5-patch series fixes missing PROT_NONE and userfaultfd-wp checks on
> huge PUD lookup paths in GUP/HMM, fixes x86 and riscv pud_present() to
> treat PROT_NONE PUD leaves as present per the generic pgtable contract,
> and adds a boot-time debug_vm_pgtable check for huge PUD protnone
> helpers.

Is any of that urgent?

If not [1]

applies and it shall be ignored.

[1] https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org


-- 
Cheers,

David

