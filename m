Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 096E6606A331
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 06:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9bKXhpL
Received: by kanga.kvack.org (Postfix)
	id 0A86B6B05B2; Wed, 16 Dec 2026 01:15:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 080406B05B5; Wed, 16 Dec 2026 01:15:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED7E06B05B6; Wed, 16 Dec 2026 01:15:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B87FA6B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 01:15:06 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 028881602B6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:15:05 +0000 (UTC)
X-FDA: 85548833412.09.926C9CD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 57A5F4000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:15:04 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c9bKXhpL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797401704;
	b=3nZz3HC9GPdzhQYEJJjn7C0ixeBHQ8zhzmArPn84c/piaUbJWp9AzSz4C9dBVXB502msEg
	S32r0uiHJgjaeDa5YIwUdsgo/36D3g9NHnCKpWyF42OVmuKn+ckhME00CfcMBOsc764icd
	6dNzRMBdpJnBwCPEPg+1AzdC1JtYsV0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797401704;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QHvNclXhRrAxe1cBF+mKtjSax583M9K+w6VlJDK7DAU=;
	b=GLAfT0TrKjlQ0zCycEvE+ct/KbkUusYVurQ2cjXX526+HdDahSDcXSX4FrfJ1KuMHNelps
	YT50XONSUmxJhdBv/0E5WiDaccDd84L2g7jStW8YSfZC1hRJaHFzIL1TU/ASmepO4FOVK8
	HJMrE07wsoEZcW2hYoO1lJi+KAe3Yng=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c9bKXhpL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 87BEA44F5B;
	Wed, 16 Dec 2026 06:15:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1EB81F00936;
	Wed, 16 Dec 2026 06:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797401703;
	bh=QHvNclXhRrAxe1cBF+mKtjSax583M9K+w6VlJDK7DAU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=c9bKXhpLSBdI8DFRqvWOjdyBCpyPj9nCbzgzFuIlelncgFAWrbfuZPKruPFUSN1Jr
	 ro9lEBPOBdKev3+R9SQCu4+6j7mejp6DWDfUjYaKMB5cpEgXaF9wSYu1IMuiFUbCbc
	 WqRo0hU3BzPoZUjbSYhJPjLdvPCutgom9lli7AJmUEaeMSQjeowiCRTL/DpTcMeJR3
	 TNV1zZbausKogpRCG3wmAB1VblYWKojWGmrgaUBUv3zL81lossNr6f28xN3hkxPNkX
	 Z6ZplhIVRW0WeHZhdkr/gbo0AByqmx4kauAXuDR+wxPdQEc7QD7wD9Y1uI0U5fK1Vq
	 In5afHjeN1l6A==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Alexey Kardashevskiy <aik@amd.com>, linux-coco@lists.linux.dev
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
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 16/23] dma-pool: Align shared atomic pools to the
 CoCo sharing granule
In-Reply-To: <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-17-aneesh.kumar@kernel.org>
 <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
Date: Wed, 16 Dec 2026 11:44:44 +0530
Message-ID: <yq5ao6alkazv.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: t1csis9pc1s8ctmzi7qcdn4eie1ojgn6
X-Rspamd-Queue-Id: 57A5F4000E
X-HE-Tag: 1797401704-884081
X-HE-Meta: U2FsdGVkX18qVS1b1MZKBcfpwMwUfKxDJt2QODNDhVBKbfqiRKIu0xuCnktoo2Zzq1/7YDCqBe0ABed/Kr/AjT0sYOiRnFVakbm3HPue9Ez/K9qkgz27lDOyQMPb4Fc0c1DqNVRcUJuYLjxcUMCCOVdiOpVu2KJLbATxSFcQVjgUSlkvtRBhd8jAT56/l4rPpf3sWVBrgMvECGoubecld6tzbsfj7aTi/2G/6v+G5JxKLUemZWPJgsMr67d6xMXn/yS3rIz5jUn+BUDlA9N1A2uQCnZVg0qXaEKRjykjlyDUi8rMHWMxgDqqvqrt+f6cn705eOoiaE8xaJDpj37e+JFlZXZzWXl6Mvko6/4oHWD0zyvFjNAFOeHSEdRsvBt3ORdgzMytrdJQBwsYo2uYuspxmRGBFbNo15iU5VUhSARg8lWjWmiUQP+QFcGZgzOOqKGW0K616qMr2h3K1w07nBrme40Ip61R7JhrsTkUbVcQW8iMRgJ8Gdaj1LgEl6bedMlJaBsh8f54Z6s408ucoEGElScByexwUq6gqxOTMTr4Jznzt/7B9FOZFZaEtUHTh34sO7AErjeX6Bt+SJ74cUc/cng+iSp4bpzu+A4zO7JbGKWlu/gRUdJmUqtop0PtVH2Rl7472YoHxn3901NcFy9Bs3wWE9tjc5DICWFKdDZgyZpx3YEBCg0ynvPolIQb0rFda4ocKXh6BZB3RJhoyNhVP11MuZyUAiDaM+JzQUHwOzHStpHc8D2akALuSqu+TdhleCDkcf/zvGXS9lTBcm1Fn2sTZXqhv8u0ABL7vczvSXKmHIwToBUtHJ3XKfthC683HN7LYBhdUbAnat+ws7eNrItWGpt9icGHLh+3HXGFckmwX+RkxyYTFNwu5PzNJ303UcRIizw3FyN274Hja1IGLIPyOHVnkCcpFPAjZOAZcduMh9726Mk+3hKw7pGitZ3RV+edDEAbDS2MrlI
 lygRDzDn
 C9uG79M5Q+N3pszyasN2KxWYzkxD0ME5VlEFyXhEI8dsWIeg+QIoCdrmtUR30ZkJQMNb4DKzndkQST8q+J9tipAvAzQk1QF3DRt+EkekYX59fI5m7semIlLPCyRVA6m5lZzxegWLLtPNdcQPILsyYx/6wgciv6LOR6naYidP8wZR31Yrc209xlBaFwmsqbiJyBBbxCfVD69gCNRtyJQcbWRtdS2rgZ1mUS5qiBVmX6t5cAyTZslPcwWr5W9tAEe9Ds4DCz5h5+bBlAZ9RxbWkOJmI4ya0cN+DHFjJ6syKhk9m7Rcueerb65nPNoaldl4PZhW3SNoX7gWdyo2LiA9oQa0tsINz8zi1J/zyoKi4XkedAQtjSmOrGLgn9jCccIqlq3NRjsHTARxMXdI3UlaipgGyA0KentChXMrci4pqxNSaGtJPON55ZqURXY/5q0DI79a/cXAmX8yeTq8DZLl9LTMcO998rgMwUOtPIO3diuVBm4s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alexey Kardashevskiy <aik@amd.com> writes:

> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:

 [ ... 59 lines skipped ... ] 

>> @@ -92,6 +95,21 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>>   	int ret = -ENOMEM;
>>   	pgprot_t prot __maybe_unused;
>>   
>> +	if (dma_pool->cc_shared) {
>> +		int err;
>> +
>> +		err = cc_shared_round_size(pool_size, &shared_size);
>> +		if (err)
>> +			return err;
>> +
>> +		pool_size = shared_size;
>> +		min_order = get_order(cc_shared_granule_size());
>> +		if (min_order > MAX_PAGE_ORDER)
>> +			return -E2BIG;
>> +
>> +		attrs = __DMA_ATTR_ALLOC_CC_SHARED;
>
>
> am I correct to assume I can ditch https://lore.kernel.org/r/20260916115159.1938195-10-aik@amd.com now?
>


It is not clear to me why that change was needed before. We should
already be marking things correctly. This patch passes attrs to
dma_alloc_from_contiguous().

>
>> +	}
>> +
>>   	/* Cannot allocate larger than MAX_PAGE_ORDER */
>>   	order = min(get_order(pool_size), MAX_PAGE_ORDER);
>>   
>> @@ -99,10 +117,10 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>>   		pool_size = 1 << (PAGE_SHIFT + order);
>>   		if (cma_in_zone(gfp))
>>   			page = dma_alloc_from_contiguous(NULL, 1 << order,
>> -							 order, 0, false);
>> +							 order, attrs, false);
>>   		if (!page)
>>   			page = alloc_pages(gfp | __GFP_NOWARN, order);
>> -	} while (!page && order-- > 0);
>> +	} while (!page && order-- > min_order);
>>   	if (!page)
>>   		goto out;
>>   
>> @@ -111,8 +129,7 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>>   	 * shrink so no re-encryption occurs in dma_direct_free().
>>   	 */
>>   	if (dma_pool->cc_shared) {
>> -		ret = set_memory_decrypted((unsigned long)page_to_virt(page),
>> -					   1 << order);
>> +		ret = cc_make_shared(page_to_virt(page), pool_size);
>
>
> cc_make_shared() is "if (!cc_validate_transition()
> set_memory_decrypted()" and all the checks in cc_validate_transition()
> seem useless as just above cc_shared_round_size/cc_shared_granule_size
> were called, and then memory allocated (so page is valid) and so on...
>

The sequence here is
__dma_alloc_shared_contiguous()
	cc_shared_round_size(size, &size)
	page = __dma_alloc_contiguous(dev, size, gfp, attrs);
	cc_make_shared(addr, size)


I wanted to avoid using set_memory_decrypted() directly here and keep
the calls within the cc_shared namespace. If the additional validation
is a concern, I can add __cc_make_shared() that skips it. I guess the
overhead is small enough to continue using cc_make_shared() for consistency
and simplicity?

-aneesh

