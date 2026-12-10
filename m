Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25585606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 07:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Uedq3V44
Received: by kanga.kvack.org (Postfix)
	id 340786B0727; Thu, 10 Dec 2026 02:32:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F0C66B0729; Thu, 10 Dec 2026 02:32:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2074C6B072A; Thu, 10 Dec 2026 02:32:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B31736B0727
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:32:19 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 40115C068E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:32:19 +0000 (UTC)
X-FDA: 85527255198.20.4D10DF8
Received: from mta0.migadu.com (out-245.mta0.migadu.com [91.218.175.245])
	by imf17.hostedemail.com (Postfix) with ESMTP id 9DA884000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:32:15 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Uedq3V44;
	spf=pass (imf17.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.245 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796887937;
	b=Xqi64YcEfOL1Ff1RdcYb1wW0VkCKd7VOORAoGAtLy22NlsoxbXo/ln8NYBMJURRk5EMnFT
	yq5aDPJ+DKwRNDHaDnRuYWgnFXbpVx5ZrZowHgvjQhr1zG4rVdyJ1rv5BsC24YGToNx9oj
	kds9pevj3c744D8o/cJxpAgZVgPtqG4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796887937;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KDt/O/mo5A9EdyDJ6geVR7xydD/6SYv7Ft3Ns2i66z0=;
	b=H1J/xJ7goID6fQAa88g9GDnEwPdDDdJHGn8YgJ2DEHOw1vTLfBaH6ZYZpGPD9Qv5c7x1Rk
	muSHpGPagxgfsoqp1EhznWPaYVPL8fb3HVGRFaDabt085lGAwQ4zB9wuuWi9LQ6fRW9Y/G
	DakshmaYa/TqaRoxg2nUvv7aV4qqHaM=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Uedq3V44;
	spf=pass (imf17.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.245 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ib/N7LckOAHo0k8gqfJqeJW02jgV1sPwCXKFYVSxDbQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796887932; v=1; x=1797492732;
 b=Uedq3V44EN2yu6kiup+TePhHh3hWxGOnsayIo6KtblyByjmk+zHo2dF182eZ5H+YqijdRClG
 7TT0bbximhy7UxNzbsPFukswf7Zref/mmVXrau8oAVZXXI1Bh46LgXL7tj25E2UqxV8Nv9wBo5C
 qRA4JCwH0T4ncBM4dQjWBvsw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4405a680add7f6ca;
	Thu, 10 Dec 2026 07:32:12 +0000
X-Mizu-Trace-ID: 4405a680add7f6ca
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
Date: Thu, 10 Dec 2026 15:31:57 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org,
 linuxppc-dev@lists.ozlabs.org,
 Chris Down <chris@chrisdown.name>,
 Alison Schofield <alison.schofield@intel.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <C75436E2-021E-460B-972E-695CA44236E0@linux.dev>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
To: Andrew Morton <akpm@linux-foundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9DA884000B
X-Rspam-User:
X-Stat-Signature: q7k7gumqpdihjsudiyknqknsmtf46fq7
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796887935-424191
X-HE-Meta: U2FsdGVkX191WzPW5W4QvMZwntI6+f3XtMZpg+BXtnwvXzFIK5wKkugzccByTslpPtL2wjCPZSWvorXc1TWjd+zWBPHeDHVhTaYg5NLGJ/avLqr+CcQBDSPgVpT8ewDDSVYbSv+c2D9azdQTe6ytcOlP7jmgG25oNZI0LpnerSi0V/FdP/ejTynZZ71sONVLvskTtN7rXvCwgQvaSYjHmozXldA/kj1/E5ApCyjG16dXoA2akqhodo9Brksez33uDOFhSRRYEecqxLn9vE++YaeHAMq5NxR/7BZTUhNyIpiaTyAiZdGvGAGiw+Wf1Vx/paF1DGgLkG0YGVkuaTjwqomYP7S4aq76mzS+HruthJPXudJloKy6GrmT/MxEuVIyOGR89ftceTXWZ7g7ykyEf86DcnZQfD26ZukLkctjBfLZOtEbFJnEq9xr83sfv0hCxNXbvoi3kv+RXd8ylAHmqUOn9uksL//0MfSvtGi2Ua3ylG4Pr/sMk5yALAZRt4w5XPThrEzqhdYLCa/r0SK57xQ20PCWmx+DxAa8YCwFxCEgAzf0Yr4PlHJJqUOG4ylreUfMVGAgowV0dQ9CRTrDe8XgHBVoGcy8+OfJkhLc04QnAA3QoPP5Lwa1bNi1kBZsV8zlpl3Slii4vUFiHPOYB808XJ87M8ZTXlky1gIkKFoPSmEdD5o8s07NCKqlzUjeZpRTEv8aWxO8ZXfPOol5pLehVFmeGDQ2VnefwAN9Zd5Mn5cknmZ6hCP5dcp+gpv6lM7imauxA0Ym35Ogrt9WGM8bi8570vnlxSFS36uyyCoDOs0OWeYOpHNrmJCauYgPrJUWiMyhU6xKkHPbnhEv0hQR+n4GmTNELlVl0kW43uEWV09yYr5EdAi5AQSnHlTBqCnjsvx3epRAX8hwkn7FGVadn8yTszGRLFfhqqt4bbj5CW7RsVQTUEsZCK5wdOfHiT68fseKQDkf8gviIVB
 qEWjg5qZ
 LaykWZUkl5QDorpGCQnfZyGak9/MZfS9RAaPF1/fsEtkWJQuMc61of1hBKiTlRCh8covfoAcSC6uNwXHGY28r9vr+b1q96haMhj26Urb+zwGXpBpchK/sujn23tPPM3RQmjCsyTee2N8NAAJCFr7l1aJ87IO4zRxqmno0D7XcYJfTc+MPPfRblSHdPf5cLooNZY61ixF0e6xfVt/wKrV/nt9eiB2H2J9TbntjvtX40ViMzKabAeQyd0qQAVOC04wmRvWUK+p7EJD/NT9rTsF+hMNakOCquIyUJ5VbkrxVMBrCU6BbQ4Tg8BiXVlHDLiKmfkrLTg+K5neGiIbjhkjIjhQrdrOe/mD3yyj6Z7hqd+sCe7YFU0r3/FPoDxMl6mnEAgUfTiEooYmz6Gi3pDm8HL3Pos+STpC1d+sJExRPSo1h3o4DN8XrrwEtp3oa+lY3gEvtFHfsITsvUN/Qo7B00Pf1k1plbVXDeCQyo0Axizo5Un8RwwkgrkYHG2gtqQK1UPrKAZAQoi/64ievCGMMc9BM3S5ZUZfU0Bzf9FkzHPjOgb5nK5GkJ+O0BE8D3yyJqiumC8yiCUjaE8AywQPT4j8iqSgKmjyhwcS5v+IDdKC6aoKsvOJ4f269VlrTbIEqlXBDk7U7Rrccuwsq1K+1ztzhBeY0ZrZv14+m3GI49DzY9xjcdD39qP2V5U2m5E0tNCTbgeB2TceJAlU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 13:55, Andrew Morton <akpm@linux-foundation.org> =
wrote:
>=20
> On Sat,  5 Dec 2026 11:26:20 +0800 Muchun Song =
<songmuchun@bytedance.com> wrote:
>=20
>> PowerPC radix currently uses a private HVO vmemmap population path =
because
>> the generic path lacks several properties it requires. This =
duplicates the
>> generic sparse-vmemmap page-table walk even though the HVO layout =
itself
>> does not require architecture-specific handling.
>>=20
>> First, PowerPC uses the regular page-table allocators for runtime =
vmemmap
>> tables, while the generic path uses vmemmap_alloc_block() for =
intermediate
>> tables, bypassing the normal page-table constructor and destructor
>> lifecycle.
>>=20
>> Second, with 64 KiB base pages, multiple sparsemem sections can share =
one
>> vmemmap PTE. The generic HVO path rejects an existing PTE even when =
it maps
>> the expected shared tail page.
>>=20
>> Third, a PMD-sized vmemmap mapping can also span multiple sections. =
An
>> HVO-capable section can therefore encounter an ordinary mapping =
created
>> for a neighboring section. The generic path rejects it instead of =
reusing
>> it and disabling HVO for the current section.
>>=20
>> Fourth, the HVO path maps the vmemmap with PTEs, and PowerPC needs a
>> ptesync once they are set. Its radix__vmemmap_pte_populate() issued =
one
>> for every PTE, while the generic vmemmap_pte_populate() did not. The
>> generic path now calls flush_cache_vmap() after population, which is =
a
>> ptesync on PowerPC, so the per-PTE ptesync can be removed.
>>=20
>> This series removes these restrictions. Patches 1 and 2 address the =
first
>> issue, patch 3 the second, patch 4 the third, and patch 5 the fourth.
>=20
> Tested, thanks.  tl;dr: I tried hard but couldn't break it.

Thanks for your test.

>=20
> : Tested on x86_64 under KVM and emulated powerpc64le (radix, 64K and
> : 4K), base against base+series.  The [6/7] problem reproduces on the
> : base: a 1G-aligned device DAX namespace under an existing vmemmap =
PMD
> : gives the mm_init.c:600 warning, and in one layout O_DIRECT I/O on =
the
> : device fails with ENOMEM.  The NULL deref oops didn't show.  With =
the
> : series that is all gone.
> :=20
> : Failing 10 of the 11 changed error paths unwound cleanly, populate =
and
> : remove serialize on mem_hotplug_lock, and mode changes and 1G =
hugetlb
> : boot pages are fine under KASAN, lockdep and DEBUG_VM.  No timing
> : difference in bind/unbind, hugetlb free/alloc or namespace creation.
>=20
>> Patch 6 is a standalone fix posted earlier but not yet merged:
>>=20
>>  =
https://lore.kernel.org/all/20261030115326.1005755-1-songmuchun@bytedance.=
com/
>=20
> Someone merge that patch!
>=20
> I kept on hitting oopses so I added your "dax/pmem: fix unaligned
> compound devmap initialization" which fixed them up.  That patch is in
> libnvdimm-for-next, presumably as a next-merge-window thing.
>=20
>=20
> Fault-injecting allocations triggered a WARN splat which Claude fixed
> like this:
>=20
>=20
> From: Andrew Morton <akpm@linux-foundation.org>
> Subject: powerpc/mm/radix: map only the requested vmemmap range with =
base pages
> Date: Wed, 09 Dec 2026 20:37:14 -0800
>=20
> On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
> failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
> vmemmap allocation fail, and kept failing after the fsdax namespace =
was
> destroyed:
>=20
>  WARNING: mm/sparse-vmemmap.c:268 at =
vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470
>=20
> If the PMD_SIZE allocation for a vmemmap block fails,
> radix__vmemmap_populate() falls back to base pages, starting from the
> PMD-aligned address rather than start.  That maps vmemmap pages =
outside
> the requested range.  A later hotplug overlapping that PMD finds PTEs
> already present and hits the WARN.  The device DAX namespace then =
fails to
> probe.  Skip addresses below start in the base page loop.
>=20
> The rounding came with f5164797284d, before "mm: Generalize HVO =
vmemmap
> population", which makes the left-over entries fatal.
>=20
> Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start =
alignment")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Donet Tom <donettom@linux.ibm.com>
> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
> Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
> Cc: Muchun Song <muchun.song@linux.dev>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

THanks.=

