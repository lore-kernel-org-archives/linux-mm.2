Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 563F0606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MoDlJ7Wj
Received: by kanga.kvack.org (Postfix)
	id 6825B6B05B6; Wed,  2 Dec 2026 21:05:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 659A46B05B7; Wed,  2 Dec 2026 21:05:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 56FCB6B05B8; Wed,  2 Dec 2026 21:05:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2C4EC6B05B6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:05:10 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 53B23A058D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:05:09 +0000 (UTC)
X-FDA: 85501029138.21.5EE2FF8
Received: from mta0.migadu.com (out-62.mta0.migadu.com [91.218.175.62])
	by imf20.hostedemail.com (Postfix) with ESMTP id 3458E1C0007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:05:06 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=MoDlJ7Wj;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.62 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796263507;
	b=conL1KVCJkna2PRyeAz3XKfq9wvDfXHQe091JuzxEjjy455oHydoPGAWXYnhU9qyJYwRVF
	agqlVgVdIjtBrWjzQTz5EDPQUA3uEs0XJunWqUTy2tP4d0xECP0UwsJ5lqIs7UBXPfP6k7
	/4NiLzajhJ3raPOKs/cStUQKfmSovNc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796263507;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sh2wikkOeb6HJZ5wUYlAc6QnSm5tG3m+5WfPBzSg7og=;
	b=0ChFni0Di59J2KVWgxwzU464luzrGAj8k4jMlhHYBD0/0ffQ8CIoTfPnD9aET+9CeEFJIg
	2sOTgayWNJtw40si0qoatIMr3j/NgilT7a4V9ZCAhn6NK29rIBsIfXjELLCFdiyEowmxqj
	mX8yHSpDff7DslSXg2S+lQnTCZH3X6Y=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=MoDlJ7Wj;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.62 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=YHNAgkuSU/dys0mm4Wd5wlGSxxzMCS7EW6mjBsDfrcU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796263505; v=1; x=1796868305;
 b=MoDlJ7WjfVDqL1XXtOOmrbKdMdkiKmtpu3/wqh65FBZKKiLRIFlH4vUXr30YpqSCzHlnc2KR
 jc73+OKC66GEeHe1+pnfDYExR68eeOA9DlWFGRt88pC7vk6N0AE2CVlSGk7G8CB5c/C7oNqAXcj
 pHC+ItHDvR8k/drXZg2dhvxs=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 665c9c3e6cc103be;
	Thu, 03 Dec 2026 02:05:05 +0000
X-Mizu-Trace-ID: 665c9c3e6cc103be
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/7] mm/sparse-vmemmap: use page-table constructors for
 runtime tables
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261202133502.78002-1-lance.yang@linux.dev>
Date: Thu, 3 Dec 2026 10:04:50 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 akpm@linux-foundation.org,
 Mike Rapoport <rppt@kernel.org>,
 maddy@linux.ibm.com,
 David Hildenbrand <david@kernel.org>,
 mpe@ellerman.id.au,
 ritesh.list@gmail.com,
 aneesh.kumar@linux.ibm.com,
 pavrampu@linux.ibm.com,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org,
 linuxppc-dev@lists.ozlabs.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <2E3B3B9D-7906-4395-920E-136C3AFBADCF@linux.dev>
References: <20261201115651.3400202-2-songmuchun@bytedance.com>
 <20261202133502.78002-1-lance.yang@linux.dev>
To: Lance Yang <lance.yang@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: p3yrrfkq651os61rpw96ftjazrtti3fq
X-Rspamd-Queue-Id: 3458E1C0007
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796263506-507997
X-HE-Meta: U2FsdGVkX19JnRNAVVogcT5UeHCx1RBhQpb6pTSrgoTe4HBBsXKteZlH8JwD0XUmQzcMejhtjEnFfer9DI7QfslNuqR1nrAnm9mM6aD3ZQZFcG5Mf7inyQb4PtNdZVFEigtvvlVP+7i2ZPbRHdJiFtnx+6w81BrUaIMirYjg1GIX8LuzOCR89oNisb4gBJGkci/66x+glGkWPzFjziywIAJ3i8Fs79EFeE6NlFRYm0u0/e6KeV6MeMH4brA0TEWmNG2u7yg4rRLM+H/b8mHn8VVV+SkE/LlEpQdQbpRV7lRvr1dA9ke1LDNIHgdNuigLsjgrJtPOTkVnCvUhZUu/QyXZYI/YpOfFVtBXKD+5B1lv1hBcidUXNr4fM1SIM3wSJEb4rQBXXBgU0E35FxCwJP/RrSVVnPLdj4Emdy+H5mVW9p1i/uZJjjMn4bSkjjU7I2U6uTv+qpCPf2p7MMKFzNnJayjMlKnYUs18CKQxSv8vvlWQ1VsNapce+lhRpfMI3ILhe4eGmm2GcGMkiaPpgR2qK/c9fYk0EGglrrHalg5rZ1UQp75V3TBskUpHxt4t8Gwq1CRGKXNDzoqm6kCB3wanx4KcWzEa2Vuz2588lVVNeeCwxI6pkG9Pfp+sUrXN12RkpEAEasZUvBhs1Q9VZoch75IjFeZBJ8azSpoyoZM8HupvLWfAzbrfKWoYEKcAHmGUQEV1/BgVO65VqOsu56SUATx8I07WfZSnfpwQsf3iVMenvRIKfoVjEpNkz15IyQ6hPw/EeHkSTD7XyN+ec57XCagI6TMdydI4L7G40Uk+/V4UP7quaWk+xTYxQRh2fxcX1Ivyfms+9dmc2CttgrQyBUEnNV+Vjs9ItAeCysGImJmOZtbKny6Tg+kHw67aHV1HZBwTQ4XGOvIsVLdNGYIugEQaCtorW11RSlPjFILdbTnVC5Z9USy9PO3VDmvcNNQUep5UWvi6zjvAute
 JW67jKPZ
 M1xT+dL9IoxvHyHUddYtc80pGFnV/5ArxNbG9ItM22kSYLyjyPucoaA+ZkvZMY/bmQ3Pw3ptpBcv9tYxd0N8GDwhIUdJP573GDUh621nrqAdo7nmMThU7AZArD8Yaf9lag+PmB1bxryDDYJYk++2feSmV2Nvw86x1JiKy8461jqdx3K7zFuXw3r3t7DZ7n49MVT6AqXc1p/4V4n9kS8y+7q2PlsscdglnOgi/dNt6XucqQrylyHrgXQ4yLRutwvW4EQ8Rd/km4acLfmTnkK6JNWKoWg/TL9Qek/lst5xIgI9fQqECt2/Vs3nGWqMcRSkYYrY61NLGJ+9vZr6nxzUb8AHNsLZ2Fi3iMBHYawZlDMNAJQp90T16MxFFxDKZrMAa2bzP/X3cuE54WefT2CcmI0V6FcPJiINnrmzOesm1IINY48tqkEK8Z6Fvf2ILvQddyFxTTRnxgQ+2sOKuC+hjPbzNm++hfy8WgBl1Vt+218reO9KHob7yvGDhjm1jbWBSdJIYpnbKVl/Z0ou0uyCt04+oqsHiLFvW4cq3y9ABcEecgTXEiI+XT3SSrAM/LP3sQWk5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 2, 2026, at 21:35, Lance Yang <lance.yang@linux.dev> wrote:
>=20
>=20
> On Tue, Dec 01, 2026 at 07:56:45PM +0800, Muchun Song wrote:
>> Runtime page-table pages are expected to pass through matching
>> constructors and destructors. The generic sparse-vmemmap path instead
>> allocates intermediate tables with vmemmap_alloc_block(), leaving =
even
>> runtime tables constructor-free.
>>=20
>> This mixed lifecycle has already required NR_PAGETABLE teardown fixes =
on
>> x86-64, arm64, and RISC-V. Use the standard page-table allocators =
once
>> slab is available, while retaining memblock allocation for early =
tables.
>=20
> Nice cleanup!
>=20
>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>> ---
>> mm/sparse-vmemmap.c | 90 =
++++++++++++++++++++++++++++++---------------
>> 1 file changed, 60 insertions(+), 30 deletions(-)
>>=20
>> diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
>> index 51fa77982ca5..5224eb4d8cf0 100644
>> --- a/mm/sparse-vmemmap.c
>> +++ b/mm/sparse-vmemmap.c
>> @@ -150,17 +150,6 @@ int __meminit section_nr_vmemmap_pages(unsigned =
long pfn, unsigned long nr_pages
>> return 0;
>> }
>>=20
>> -static void * __meminit vmemmap_alloc_block_zero(unsigned long size, =
int node)
>> -{
>> - 	void *p =3D vmemmap_alloc_block(size, node);
>> -
>> - 	if (!p)
>> - 		return NULL;
>> - 	memset(p, 0, size);
>> -
>> - 	return p;
>> -}
>> -
>> #ifdef CONFIG_VMEMMAP_OPTIMIZATION
>> #define VMEMMAP_OPTIMIZATION_NR_ORDERS (MAX_FOLIO_ORDER - =
VMEMMAP_OPTIMIZATION_MIN_ORDER + 1)
>>=20
>> @@ -317,15 +306,32 @@ static pte_t * __meminit =
vmemmap_pte_populate(pmd_t *pmd, unsigned long addr, in
>> return pte;
>> }
>>=20
>> +static __ref void *vmemmap_pgtable_alloc(int node)
>> +{
>> + 	void *pgtable =3D memblock_alloc_try_nid_raw(PAGE_SIZE, =
PAGE_SIZE,
>> +    						=
__pa(MAX_DMA_ADDRESS),
>> +    						=
MEMBLOCK_ALLOC_NOLEAKTRACE,
>> +    						node);
>> + 	if (!pgtable)
>> + 		panic("Failed to allocate page table for vmemmap\n");
>> + 	memset(pgtable, 0, PAGE_SIZE);
>=20
> Can we use memblock_alloc_try_nid() here? It already zeroes the page,
> so memset() can go :D

Yeah, good point.

>=20
> Nothing else jumped out at me, so, feel free to add:
>=20
> Reviewed-by: Lance Yang <lance.yang@linux.dev>

Thanks.


