Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90910606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 11:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDEzUaBR
Received: by kanga.kvack.org (Postfix)
	id 8D2AB6B05B0; Tue, 22 Dec 2026 06:20:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 882D66B05B1; Tue, 22 Dec 2026 06:20:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 771C96B05B2; Tue, 22 Dec 2026 06:20:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 51F526B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:20:06 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3C831120281
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:20:04 +0000 (UTC)
X-FDA: 85571374728.15.91755B8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 7F9FF100011
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:20:02 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kDEzUaBR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797938402;
	b=j2r+Ak2VVRwX1zopQ1fYwqOxIHYULUshDmu+52x5bW/N6mG2zeJC1bREYk2H6lzghKXF3Q
	ZU2LNm66mD9K14+BrS2qsI3xrEx+DQlY1D7NSdUPnzxFRaij9zfu1nVEVv4O4Ciw8sLlsi
	edp7c/8iIjStM1ZNRJT4mpXRs9a8gOI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797938402;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WtzH+uxcNerC50zHRiqhJtyQlk9ufHiOreitzPfDAWc=;
	b=gaNSSBDmayX1g3cBZwxdH2GZj/eOTvRMj8csxfolXIjXYX9/4v1s7BLsmyxEzIy2G1I1TV
	DDLjiekU/jhW0RuahPidV/Un8JrPO5r8y8b0tB9XV06dKVHtRW/esaADudAUw+958flcOE
	a+LJDm3Xw+s5d1NNsbCmav4hpn2fiVs=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kDEzUaBR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A3E6842E2A;
	Tue, 22 Dec 2026 11:20:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E0591F000D9;
	Tue, 22 Dec 2026 11:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938401;
	bh=WtzH+uxcNerC50zHRiqhJtyQlk9ufHiOreitzPfDAWc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=kDEzUaBRjzPmEOZYFlAY3bS7SlSmRJ8QkwcU+pVAix0rBtZsSWnG0eW0BDYX4ZB82
	 7z/OnroeXhFfAm1rvqzxrsmAU4Yir6GS3qeBQBb/G/iYy2+9B548A7ZeV69DjswfBr
	 JXn1JUMjfLNhItNZUHWPpPhzL/DQdfyjQmaNWPDTRCTDA+YdGFUeuEsTO1t2pA0Co2
	 X9AJQD4+Iuj/etL4nNWfAFkhiNtBSGwqiNeqxxgjObt5HW7kPGtCAlIeqkn7id8iH+
	 hH8FAn2B/TIZ4fza91gtH4UBGbqYTcNdQn43EjrROSzMU0MisQzlVPwGMdZ+Wi0cFJ
	 UAF7iH/u+WNOQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, "Reshetova,
	Elena" <elena.reshetova@intel.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Alexey Kardashevskiy <aik@amd.com>
Cc: "Hansen, Dave" <dave.hansen@intel.com>,
	Borislav Petkov <bp@alien8.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>, "Edgecombe,
	Rick P" <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, "Cui,
	Dexuan" <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	"x86@kernel.org" <x86@kernel.org>,
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>,
	"kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <921fd4ef-4241-4fb3-965f-0ef70bac35e5@arm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
 <bb45d726-52d9-47c9-ac91-9083bd88bdfe@amd.com>
 <20261221151744.GD130723@nvidia.com>
 <IA0PR11MB83027546D22CB22D699D4710E758A@IA0PR11MB8302.namprd11.prod.outlook.com>
 <921fd4ef-4241-4fb3-965f-0ef70bac35e5@arm.com>
Date: Tue, 22 Dec 2026 16:49:45 +0530
Message-ID: <yq5awlp1k1f2.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 5kqgaijzftw83smq4iuyd8j5h4189ici
X-Rspamd-Queue-Id: 7F9FF100011
X-HE-Tag: 1797938402-850397
X-HE-Meta: U2FsdGVkX1+VLB4FzRCzWIA2zSMyfmwrzvehpflzKvBNMtbg/fm3fAgqA5/bZ+y/CaVg3SJtYFxe0coOE/pRn3JhMKsjbRQrkDzOXGuQLX5ySBA+URS3WJHkEq7hWIN+fYP8C317XT0YEXNi37QjKqVJTLS9QtuKY0UC8nJYf7dE4XeBaD4exkfhhq0pzHHxa543Ma1qjxgijiXfXnL7WDbEHfTfsxfdVwrUJN1jG4IfYw/5wDvCO5BQ4O+hWjKBwe9GkJf4aNdCHQK7gDei0/xOpfgdcw7ViAUHLJnitzB4JG5gA4RrnDjJ0Ex2ZIzmp+LWri8Rt5TLjYRtW1pZjVXv0srMiwtGW5bvFIY9zBeL5ahNJ3JuSy/OLSmlhmFFS9p9hpthvMqbDrS/Nc9bcKQtWrdsFpPVvFpOwIPgonOM7Abpg1MsOhKDgj1RLrG5nZDGkXFtaP0Umxl6+6Um65ActMM3RPyOKugSXBeVGgoR/wvyPtbc2bTxtcAaan6MhrTKii22wJ+Af6GEfKYyD+qSHIVEEdN8An3kej6OdHLfItKjCgweMVoL3/rGkKodkfyF1zdD3QQ4hWHpjEFxRsoENojx92eP7ye/z/HTI29FT4I1VyDV8CWjZfb2wVNzGh9c0eoDPLw55ap1iq/CgXIuw2wBBtOcooP8kyJKIicweM2PmcfSnBUySZKQZxha9mFVfqetRsDBC0vPS0w9zQxWsYvRVLCfZMA7Um0x4gWw/D5VjMhFIBbVYUjTSeOKz6PxREs2lqQzrAhbLEUWV7IEo6GFcNMEu0ZgTTx5ziD1gDT7MoQshPY59gu9hQqHT048bQEmBn2ukeu3UDAU1/M9HVT30OjnqkAjebaY7fy5mPJ0Ax/54GItHuELTBoV6MhNQpPF2kwZ1Mi9mc2SQ35z0g5Kz6thednwFQAUShKgYGJ5OLcRtpfQ+UUnLSqIl0nK2yRFd1TJUqeUu2I
 5YLFE0aF
 y7D8xN2LgxPnYsauVS9DpcNjAQeEHTKNFdrtEoZdO6g2mURTMZskMCT3jgZ4ZXR7ZPc97RiFh6UqGh12JNxGFInTFET+AaOPASCbDf21r1DEhz8hZLTVY7Y69R8Fz7oYpRkJ645SgMxy4KjOYJC+I5/H4y0JB6ohUAXCJJj9isob8206AY2i0jaXQzxlg1p9OaSu5QBC/1QydHE8/aRTwaFhGCutubCAg2eiiE/EQyLkcUB/h13aK2DfiPE9btjbd5yI8qOsFmrzDeNQFg2Gfpqujsif9aIvhRbWqeabs3OE7PSAX18ZzwG8d9ywF03poyepk/ZtNnDqwKbaup/gkwHFROwJvx6nC7VIRDf2rQ6qqLlKgvIH6jKM07VEpizhzTsI4lCgRjugYPXs1I6OCFUa2zExpogaTE3YCNRlxvFOIm07I5TP6VWC/YYCXKJYlOqXDy8GYF6ZjJVGbcacMBpb2xHCME+f8YwC/hPo5aFpiMHlko7B1KVV7PMSXYrTtAUUMYcEht/WjaizMP5ZCfb8cHOeqSrToNE4Z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Suzuki K Poulose <suzuki.poulose@arm.com> writes:

> On 22/12/2026 06:15, Reshetova, Elena wrote:
>>   
>>> On Mon, Dec 21, 2026 at 05:27:28PM +1100, Alexey Kardashevskiy wrote:
>>>> I'd add that there are two distinct cases for zeroing 1) hiding
>>>> secrets or 2) getting guaranteed zeroed memory. And 2) did not
>>>> really work but everyone knows to not trust __GFP_ZERO so we have
>>>> memset(0) right after conversions all over the place.
>>>
>>> What? That's not true at all. GFP_ZERO works in the kernel.
>>>
>>> When we have an proper allocator API For shared memory places will use
>>> it with GFP_ZERO and it better return 0'd memory back. We can hide any
>>> arch optimizations here about how many zeroings are required inside
>>> the allocation. For now we should zero during allocation and zero
>>> after set_memory_decrypted in common code. Does TDX require zeroing
>>> after set_memory_encrypted too? Or is it safe to read from that kind
>>> of memory?
>> 
>> On conversions from shared to private, TDX Module will zero the memory
>> during TDH.MEM.PAGE.AUG so that guest always gets a zero page when
>> it accepts it. So zeroying it not needed in this case.
>
> For reference, on CCA, when a page is converted back from Shared to
> Private, it is not guaranteed that the contents are zero. RMM spec
> calls it "UNKNOWN". It is certainly scrubbed, but not necessarily
> zero. So, a guest would need to do memset()
>

In the free path, shared-to-private conversion restores pages to private
memory before returning them to the buddy allocator. That path does not
require zeroed contents, so an explicit memset() is unnecessary there. A
subsequent allocation requesting __GFP_ZERO will zero the pages.

If a caller instead reuses the converted pages as private memory and
needs zeroed contents, it would need explicit zeroing. I don't think we
have a caller that relies on shared-to-private conversion providing
zeros.

-aneesh

