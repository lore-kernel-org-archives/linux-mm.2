Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF3DA606A339
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 10:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V768TZZa
Received: by kanga.kvack.org (Postfix)
	id 817776B05B2; Wed, 23 Dec 2026 05:18:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C7D06B05B3; Wed, 23 Dec 2026 05:18:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E1456B05B4; Wed, 23 Dec 2026 05:18:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 545C86B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 05:18:43 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8F3811406E5
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:18:40 +0000 (UTC)
X-FDA: 85574848800.06.96BC2EE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id E5B1E4000A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:18:38 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V768TZZa;
	spf=pass (imf01.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798021119;
	b=EKrOpPgEYLMJ/bjckZUs/aLZy+GGqTZuFkI/rlRmPeWqG7R5PVhDRyYAYENd9+M9Ym2npe
	O8okgQWwJWq9OHWbutVNNsBjBOaX4oAIqVyhmHD9IbpjMAKLerfD1sdSunD62pl+7PJJmx
	GJssJStgZi8SQ1NcVrKMdJSCGvU2KQE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798021119;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d8EI993Za5rXkM/U8Buq8LeZRUTSpYXy1Y20J9JABFY=;
	b=v0lzbTRRQywojPtWoxPzskrPOnZ2cLkiqHLj+kKs4UXcUQBLZRmORgz2ZZXnzNiL0Af6h4
	4IH2xr3fzeQIdvmP1/n3IDioKglFLxVAaZf7qaye1LS3ZtfUwSy+bTdCGZrBqbn9jJMor1
	LRJ8pYqp6CV3Kkcta07/CNci8UW0IqM=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V768TZZa;
	spf=pass (imf01.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F622605DD;
	Wed, 23 Dec 2026 10:18:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D06521F000D9;
	Wed, 23 Dec 2026 10:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021117;
	bh=d8EI993Za5rXkM/U8Buq8LeZRUTSpYXy1Y20J9JABFY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=V768TZZavxgoJnvt+jye/oRD8QoNWohY2ezOFtdAxGFbn9SqyBQ5wp95YIRJQzlkM
	 JPGYJQWwg9SD2AYMkpoNYGk8SmnyuyYqpeFXUKcjPRZSv/Rmx2HkaymU4BK+nYj3xY
	 uc7Z82qJAiu/iSyGAWB3G/rg1/4FcA8i5sn15Nyrb8I30tRWVxtUPzy/3esbzzmCMA
	 1Bev9ZdLnQVH7B3xxBvUdUlqIYPOmD+pMw3+9g4+ksf0ClWN4OvGPU+LO7Z4H48Bdv
	 +4QwRe/XFEvDvDIdJDpbbo5PJEqrhMlsKHHr+dPxNh8nJA/rmEQUBVGu7V8nKHJ2jE
	 pD5R208UKiYXw==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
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
	dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
	media-ci@linuxtv.org
Subject: Re: [PATCH v12 21/37] dma-contiguous: Prepare allocation and free
 interfaces for shared memory
In-Reply-To: <sashiko-outbox-274547@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-22-aneesh.kumar@kernel.org>
 <sashiko-outbox-274547@kernel.org>
Date: Wed, 23 Dec 2026 15:48:22 +0530
Message-ID: <yq5azetwjo5t.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: ayjuj1f5re3ikmcaaexbx46xksht7d3s
X-Rspam-User:
X-Rspamd-Queue-Id: E5B1E4000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798021118-884628
X-HE-Meta: U2FsdGVkX18AYbDjY5rmpCsB0vCjORUa1JO3CLpy3yJYm/FK2qri9QG5yIwMSn3uNdglTX7lS53/wOZH+wKoZ1K92Y03bT8YSn/0KKSedzzmMZidyDHvo1pBQu7++7v1PrvnZsn/BQ1httDJN+NBR14PdV2V5JbZhieWY6EvpCRoukx+NH1InoKxu7CDxBmAPnSE67LB2lS4/jlK71Kdz1sU/Q7ZhjuayxLXpW2zQ3ZSBlUlH5UQfusLUxG1u9HOpAXkenCxZHKJ74MFSdudYy44nvgqoj8otVXFcCu1+H7dlSCS9rbePA7PRZGQGayIZWwsvJFCbts9gaKpdakT3zEXVukn5FUTd/JjD0Zwb4dcotqLmqD+R7VyNIgNN9W5unDZ9/TSWE6L0T9y7pBT41MA+2VWImOOqogNk+53yFiKRXoaMv9ET2mUFAlPkiyTYcf8vDBgWfcDI52OLMKMttVmIAWe266I491avo39bICfwUUQHZHW3XLCRT2D8MSAPHa10N333g8if5tQyrbF/d4BtMavl85Y7YF9kGt8Id5TqWzdkYxPj2uF8nAiADSe6LztUHki+tfDuaAHpgdPQEUvNYXSUTEg+LeGrNdHgBxoil9W8Zx79QUAD/Obr6lW9uPy7YeJjM1yqG+wD4ZHB+q9qeGkyqDCx0LBlNBE7XifWaikJ7/2uLVGtf+nmCCwL1IiK2Vg4KbfglkYPDYljisgx5bPAaLxjsDwddYIOeMNtKNW9eWeTbBBvG5ao0+yR1OzBUvz2Tc1XFPJD4tDcZKWMlyIIX4/rg9wFFS6MHR4dY82Mn2GLQYvVukQc/kDsfQKguAsC6UvU+TePlRKHNbYEjcACiMJjFXbLRyEKfrfi1Yr4jRCdxMt2vc1Rbu5X8gw4b0e1Hhn0u9f3hNKT64Mmb7ylN/u1N8qVYPRro3EXaFjj5YoErGREd+qQEyck7KfwdT8PBA7nqovHeg
 dsdr0cQV
 qZ6qGSaewxtixc07JKBKaHylfw9TTvWMxjidch4FLekJdVtTlSa7cyZXcQNKrUqdwxLiNnexN6sswCGa9T/5uUQb5sO5ph/rB1Rkv0pmrf5SX/Q7Nu52T0H5LU7FAlYvgIvhwaUS6Aij0JbbulHMJtHV/s33u3zR6OhVFvWqGwqy6DkcQLPZjve+/rYm8dWURGjb/uRgq8PhD6qDsrTxqnXslNLBiRI5+QIE4oZbrdRSNUH5s9ys+Q74SWYnw13G/MKZcB6NalYVkNZs0dfJohTFtkvGqya9bHLAdb9bu3d7L558oIPbMMMNoJ2/AQmAQCvOx90tJL6kGusgAV4JQQVthV1Vl8SZFnOZ5W0jfe82SIYFKuwbwOonPTnZbZdcnPlNkV0x3acDf+q5ikCCByltbbcTWT3TErtaxCqJ/gtaFW/Dak1hz6T7mIPTggNxxAjhh5M9v/TwdeQI8zI/nIazojw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:

 [ ... 15 lines skipped ... ] 

>
>> diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
>> index 90937dc7c627d..70fb55392e65b 100644
>> --- a/kernel/dma/contiguous.c
>> +++ b/kernel/dma/contiguous.c
>> @@ -366,7 +367,7 @@ int __init dma_contiguous_reserve_area(phys_addr_t size, phys_addr_t base,
>>   * function.
>>   */
>>  struct page *dma_alloc_from_contiguous(struct device *dev, size_t count,
>> -				       unsigned int align, bool no_warn)
>> +		unsigned int align, unsigned long attrs, bool no_warn)
>>  {
>>  	if (align > CONFIG_CMA_ALIGNMENT)
>>  		align = CONFIG_CMA_ALIGNMENT;
>
> [Severity: Low]
> As reported by Jason Gunthorpe on v11 [1], does dma_alloc_from_contiguous()
> need the new attrs parameter at all?
>
> Later in this series, atomic pools in kernel/dma/pool.c move to
> dma_alloc_contiguous(), leaving no callers that pass a non-zero attrs to
> dma_alloc_from_contiguous().  The remaining call sites in
> arch/arm/mm/dma-mapping.c and kernel/kexec_file.c just pass 0.
>
> The follow-up patch also only enforces alignment and count for
> __DMA_ATTR_ALLOC_CC_SHARED here without converting pages to shared memory,
> and dma_release_from_contiguous() does not take attrs or convert them back.
> This contradicts the commit message and diverges from dma_alloc_contiguous().
>
> Dropping attrs from dma_alloc_from_contiguous() avoids the unused parameter,
> the API inconsistency, and the churn in unrelated callers.
>

I will drop the attrs argument in the next revision.

-aneesh

