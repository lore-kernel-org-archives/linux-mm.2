Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 470E4606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOaQjjx2
Received: by kanga.kvack.org (Postfix)
	id 543E46B05CA; Mon,  7 Dec 2026 10:58:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 51ADF6B05F8; Mon,  7 Dec 2026 10:58:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 409FD6B05F9; Mon,  7 Dec 2026 10:58:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 16DD26B05F8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:58:39 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 842E8120A2D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:58:38 +0000 (UTC)
X-FDA: 85517644716.07.3FC7DBA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id EE32E80011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:58:36 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QOaQjjx2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796659117;
	b=qnfWwXBPTNeLCfhXDIDojFUSY3cI4nDvGQ7qOOD3YOcLU5+Q/pO2rIrP+GoBztblCHry4t
	MxjGdrq9mxaydyDAk8gSFN2UzQq960Dyaxpy/mikd5Wjf8EQLjmevuRfRyCiwHzLw97OBv
	bcj1E35S3YIJ9he0Lyqc+4gJgeDKbj8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796659117;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7g3OxjcNhjD1vkQOWuHSioqXfXEOBWGHVtC4AhJ1pY8=;
	b=CZlSdo8xSDuloIi87Vx84TxtmeoxZLOLvjF74bdpREcfUV35z/Ij1bL/zkmIOJg+E735Vt
	bdOgqTytCK4F8Dx5ZgQBGpW8fzoAWLaTFPele3uZeReT9BhN51XHllALrTb6+o79mRtCxG
	IYcQNU5qM1Sv3siVl6OKz8NszL2bn9Y=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QOaQjjx2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 76DC56022C;
	Mon,  7 Dec 2026 15:58:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395621F00936;
	Mon,  7 Dec 2026 15:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659116;
	bh=7g3OxjcNhjD1vkQOWuHSioqXfXEOBWGHVtC4AhJ1pY8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=QOaQjjx2KsBbTY2Mg0OvE6xJ5CWKPWCMqWsXP6udGfmSdrtyN+WbcMPq9dtDmEFOP
	 Yredx/t0+GoahKOzG87kmSMc83BbfhKmqyWMrJ+dgNjdkyemY4hPJDEfT0ABe4vHcP
	 NA5vi07JDu5PVj9rXINX7MSf6Xex+BswTx6U4oMOrPu+QWLEohr2w1vMJrBQg2BkxO
	 gxH4xl/9QtNggcyr30tijYmhXmj5roBjMadfKo82lU/k6jQQ/fK0/Sg6d9GJGQOT5Z
	 SUJGUQeUfxfHRfi66dvLdw/AWM0OtyRnaopcOcvQ9VuM+vQMlXFSuLncO+1bJiptYX
	 IQOt+hmCc/tqA==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
In-Reply-To: <20261207133015.GL1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <20261203153644.GA1074888@ziepe.ca> <yq5aa4mhterq.fsf@kernel.org>
 <20261207133015.GL1074888@ziepe.ca>
Date: Mon, 07 Dec 2026 21:28:19 +0530
Message-ID: <yq5a7bhlt750.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: cpre4tb9xf8othqusaad65b14nn9hquf
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EE32E80011
X-Rspamd-Server: rspam07
X-HE-Tag: 1796659116-793976
X-HE-Meta: U2FsdGVkX189s13hnGerw88C7oPkh6E+SoRpU0QTmoKQ/0NNK680g4yvI2MStkBe+pOlcP9aGTD5R2gm7F32kd/ybfyM+pgde6zgTcgmsSG7kht+WaKPVMCOgKH5X9jRUT6FEwugZAX0dfvxUEabAIR0nRnnbG5vTGIryQCuxm6Qjp5ctkZik1T6WcdHThkhz7k+gUuKGHH0x3rli+0ARR8i4Imjyjr/xynI8eHKWNSX92YZUqHjAARJWo6y7N016GmGAKKQ6soMGt3IdNiMiFO4h+fxyZGH7M6dmXWE4A/y+OtSerlFB3/LmWbjWPxfpNSjaWRo2hAG+hEWIeKjPHcN8zBqLKV03cJMqpVDWdokODWd4cV74Z9cFesAK2+qEjVNABS+p5B7mzNRh03MSfcVfyvlGW07enJLSJsStB6l3akYdzl7AAVHHOWF/FNEojhCuyNUP4Pbav81NhIhg8V3cOLk9q5HvaPUVdYueM0aADWIWXBZv79BVtLGDmqT1okyh2j8CHvtDTAFEEU3lMICGyZ//4jc7hdf+2VLc8WmoKQKazfUW8/3z8XloxODbOs3qfKExhWhXdn3RlZ/JtbhOt/xZlX7miURlgn+xnfNJRbpHR4jSWvT8jUS3rEFP1A0Smp/cBFrjlO4+vQwYye/TN3sbEsgvVaLWUdIat+3Y+KZp6CAp197ru3R2w7iY7PXjCbxmmPZaRI758/+Tpfvy8hh0PSgQxZ7j2hULVCYT5ggXfdppwu57qjdt+heqI8dfAY4qlZn3DT4Y8U94BoWkGr3R4qS53/emMjNODX1UV8cPzpsf5fftYlxCaUsxpU8TGDJ3eb7cedPll33gXCWHLIaAzhp/5zbzrY6K9q1Gi0DpO+T4N39jgTtWa0Fm6ANVOUmBaOexoStxlfMQBFDslDtfGgbRqxLHiuuJH3TA72HnhELO3SbyhxM6GeRpUlDikQQmKsSn+2HsuK
 UPl9rL6y
 srlCnfiFFID1UmlzdO2AUnMHSiNAPra5PvT0IB9wLla/+d6SayL73AqiIOUdrGrvG49muh8MEJqkl02FA5BlbH5ROJEycYd7+LsTaAUgupMxbei/KePXzGRk30PRQiSba2G3oj4JEeVSP8erW28ayUQjFPKTwEqgtXhhasgV4dbf5c1z+P+KYfbI2yP+E09RN+WuTxxAnodcn+R3pS2HrK1Z3ccaLcbyhMDW9BgbPsECX0Ol46gVmSvUEGjb97+o/NKVKcLyhc8Mss/l7a2pb3vFahirjQ/pPI7KmATHLFjVWHJLwigU4pmqM1O2IzCu3gWwcD0BpaNukvNPIXGh4B3jEd0F/7GLmwivTLE1rW8Cgjs3cIxsU6hfG3Q31r45I0Ob3aNjvzRIWwdU2yxhXBW9I3pC0EMzPoJxbZTqlVvn+IBLkcsQaVSDNZcZ/0tZzBIQh1Pu8XJAgc+abkC+kTj48BV4bHFVp7ZiM1o4T0j/1fgxjpzEd8vUXLQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jason Gunthorpe <jgg@ziepe.ca> writes:

> On Mon, Dec 07, 2026 at 06:43:29PM +0530, Aneesh Kumar K.V wrote:
>> > This helper is quite close to what __dma_direct_alloc_pages() does, so
>> > perhaps there is some room for further sharing in this twisty maze of
>> > allocator paths we have :\
>> 
>> I can make that switch for the atomic pools. Backing memory successfully
>> added to a pool is never released, so we only need to remember whether
>> it came from CMA or alloc_cc_shared() locally, for pool expansion failure
>> cleanup.
>> 
>> For dma_direct_alloc(), the allocations are freed later. On release, CMA
>> backing needs its size rounded to the sharing granule, restored to
>> private state, and released to CMA. Buddy backing from alloc_cc_shared()
>> needs free_cc_shared(), which restores and releases the entire
>> allocation.
>> 
>> Even if we open-code free_cc_shared(), the backing sizes can differ. CMA
>> rounds to the sharing granule, while alloc_cc_shared() rounds further to
>> a power-of-two number of pages for the compound allocation.
>
> Just like the normal allocator this should all be hidden inside CMA's
> API and not leak out.
>
> Since the CMA free takes a size it should also be able to compute the
> matching rounding that the alloc did.
>
>> To use the same size when making either allocation private, we would
>> also need to round CMA allocations to that power-of-two size. Otherwise,
>> we still need to distinguish CMA from buddy backing before freeing it.
>
> ? We already have dedicated free paths from CMA, you need just to
> trigger a CC free in all these case.
>

The current allocation path tries CMA:

	page = dma_alloc_contiguous(dev, size, gfp);

and falls back to:

	va = alloc_pages_exact_nid(node, size, gfp);

For shared memory, both use the same granule-rounded size. The free
path can therefore make the memory private before identifying the
backing:

	dma_set_encrypted(dev, lm_addr, size);

	if (cma_release(dev->cma_area, page, count))
		return;

	free_pages_exact(page_address(page), size);

If we replace the buddy fallback with alloc_cc_shared(), the shared
free path would conceptually become:

	cma = find_cma_area_for_page(dev, page);
	if (cma) {
		if (cc_shared_round_size(size, &size))
			return;

		if (cc_make_private(page_address(page), size))
			return;

		cma_release(cma, page, size >> PAGE_SHIFT);
	} else {
		free_cc_shared(page_address(page));
	}

Here, find_cma_area_for_page() determines whether the memory was
allocated from a CMA area, allowing us to compute the correct size for
cc_make_private() before calling cma_release().

The distinction I was trying to explain is that the current code
identifies CMA backing by trying cma_release() after making the memory
private. With the shared allocator, we need to identify the backing
before that transition: CMA uses the granule-rounded size, while
free_cc_shared() restores and frees the entire compound allocation.

-aneesh

