Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 119B9606A339
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 10:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSdmrv4k
Received: by kanga.kvack.org (Postfix)
	id D61B46B05B0; Wed, 23 Dec 2026 05:30:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D12576B05B3; Wed, 23 Dec 2026 05:30:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD9C16B05B4; Wed, 23 Dec 2026 05:30:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 45E4E6B05B0
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 05:30:11 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 763E0121941
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:30:10 +0000 (UTC)
X-FDA: 85574877780.29.BDFAB0E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id C8D1D40013
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:30:08 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WSdmrv4k;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798021809;
	b=nvCOsWQtroFr6E+egPeiGNQ94PO+xtVqDfXbHKSPaBLX54pJAfgEIjFUyMBaVTCCD/GWzp
	QAAfCIg839vMOUGxSqrzdGP6UL5T70ey8dBwCCDwCEsWqMUlqve5hl2RRqeBxJpJkrBpnC
	tl53UWsYl6NnbVsZm8prYpIAWj8RUAA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798021809;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C7y/zd1aNBjIZGRDn/E6DvuELCr18stT9+fKStqHTuc=;
	b=Quo9ukJ3RodOPMnnDi3k1p2JZTQEpcacRDFColhq7hug4xUWqXMtUPwcxbhNj44sNxbdDD
	ixgMgeXo3O1DXYWZus+XUIEh1E5YK6hsjPWmrjJUCacn7+iURPwAWtEB/3gc//vzxCcfCh
	oq8NtN/L0T7nCcW8OCuU/oaCe1eukLU=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WSdmrv4k;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8E27B417B3;
	Wed, 23 Dec 2026 10:30:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF2901F000DA;
	Wed, 23 Dec 2026 10:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021807;
	bh=C7y/zd1aNBjIZGRDn/E6DvuELCr18stT9+fKStqHTuc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=WSdmrv4kqWvY5NB7ws4GouTZ7+Opvjrhw3xSPin6WWbnco9EB6zUHEH08a/qxhOBk
	 jmrcK92x2DVZv7BhenA1kKZllnzYELwvczubP9jS7u/0HFk2Kr4cymXIAcp2wxC6u8
	 +GgdLRYWqKz2Q+fvUgPYK5B63WnZVrTPPlMCsd2uROLufrExE8TR54gTfPzgZTqEs5
	 xjxu/PetgTNR5M98Ci23DMFh6tv9xrmXVzEPEamubBSL1Jre63TGxPJtBCgXUzQ4P4
	 Kyj2HO7nTAQ+L0V2/UbUY4AQcwBYVxrW3qN1k4y6sRbxHGapSjX18ARwqbMAxV83tW
	 mzFWbPgM/jSCQ==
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
Subject: Re: [PATCH v12 29/37] swiotlb: Use the shared allocator for dynamic
 pools
In-Reply-To: <sashiko-outbox-274555@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-30-aneesh.kumar@kernel.org>
 <sashiko-outbox-274555@kernel.org>
Date: Wed, 23 Dec 2026 15:59:53 +0530
Message-ID: <yq5awlp0jnmm.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: f7koiyoi8e6yt4r81g3qctg39p8at91o
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C8D1D40013
X-Rspamd-Server: rspam07
X-HE-Tag: 1798021808-945348
X-HE-Meta: U2FsdGVkX1991JyZSEl2Jdf26JwKUkTB55o4TuJQQ+oF9FZnVlY2/Pr4C6Hy+oSh4EWpKkZEVIOA34God/Qrt90RNnK4gv+h3qExKqelUpvf94+wTNALfxDFisW0zcv7dVUf7K4Wy5DSZ1Cg9ggbixyNMVqW+xGc4xNJnMsRWx51Glkyh+6Bei/LdtfrIXzjzSGzDKLEOBbTnRq6yfwXbPgOUWQsueOkybS64JmgbmmAMDcoyaFofOVARxIBzoSMzh5H8CqvEuOVRbZlglYFQTGqbkyOB8yiicPGAxmnsDVV1Cc5P+cRXyzmfNW2z2OwqZ/x4g8HNTATmGFS2I32T8Z4aZRw/waBTdXVjE4cDY1NlXFPTeisM1m91UuLNVWVKZAWmxEbPN5qoBMLSgc0K3epksTu408MZpubmkn4qYRRzQfSU1XlMFKGOEt3yB2HNHHn15pCF7cMWMy4dAkkjJDrIyb5hHWfXhEZ3P7RfPWOHWrtBHXg3zHITWywHFgu5ugOpcXhwkGWEd7pmuuq4LuzsdqxuV33xwfFsQp8g1xyBOF/c41/MW0GnxssOMHb9CjKLGri7HEMj8BFeBicRrxJSAvzhbaRgzDAV2x3BCupupinb+P0QC6nZcjjE3CYJS1mL43LqkUH8zWgCtUIuY3OElxQV0Rcru0gTnBri+Hyazv0+qAgAJbWZn20LMMVeHErToemx5kzSfuhFGH1EJKWDEPY9ahn3zWeRqKP3cVIfbTc1KEmOiy+S5EI2QuqoCDxsQbbR/GlBAxMbrt2igRQo5uNVdQ7PEj3qM44m0VbFwGTyo5KBySm0ae2loWZ3A4dPAGK78nMfdvQTW6vgrgly1/D4yoVSDgdR6YxAzIBYUi2RLI79li6CpMzzW7QXI6GXJ+du8jneQbsLZN1+ZFmJVu1CptZ8hSBIIR+xGllOS5ng+mGGcgpwvAqJfIk+oyxEiF8cWKS5Knrhle
 vr5C78Y2
 ikdbSM6RHgfMf21DijB7TI76MI2j37POtOA1/U0t9sNdJksaCPQsbyU4U+j8KKTl/+NvunsZamTvQnAwL80Xbz9RJCEUfi0g6AZKU5/JFQFTYtPknhwChktoOUTEzrfOux/EojoLBfrwrAEoW+CtWtwC0leV6fRAmhYkTx/OiAdxy5ZD8bQ1ReRVttF7wkh50ylj6OXHJsG3ACx+vk6ULWw00ivrm+pgydf7q8XFKz3/lDybwjsonnExbqs4h3/l7gmIfU6mlIo1xkpmJ6k3j6Z/gJUkfIDGh9B+DxafdL+5XnZJ1DXPYH8IndYElyLI6DfC9gS5ZNew27MwdXcx7nHTPDAFjwAcaq53IqpARfegyI/RtYeNxnzCeBGhlGCf8qV0Bsa0qH+K6z+yv30ZMZ2CrK6uwzRATQuyJEc2Dk5Evm6dLIxSODSUO8sIW+1Zqq2W9nFkIWyxiN+jbkZGCZ3amxw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:

 [ ... 89 lines skipped ... ] 

>> @@ -865,7 +883,7 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct device *dev,
>>  
>>  	tlb_size = nslabs << IO_TLB_SHIFT;
>>  	while (!(tlb = swiotlb_alloc_tlb(dev, mem, tlb_size,
>> -					 phys_limit, gfp, &tlb_vaddr))) {
>> +					 phys_limit, gfp, &tlb_vaddr, &tlb_size))) {
>>  		if (nslabs <= minslabs)
>>  			goto error_tlb;
>>  		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
>> @@ -873,6 +891,8 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct device *dev,
>>  		tlb_size = nslabs << IO_TLB_SHIFT;
>>  	}
>>  
>> +	nslabs = tlb_size >> IO_TLB_SHIFT;
>
> [Severity: Medium]
> Can expanding nslabs to the full allocation size cause mem->total_used to
> underflow when a transient pool is unmapped?
>
> For non-cc_shared transient pools requested by swiotlb_find_slots(),
> alloc_dma_pages() rounds *alloc_size up to PAGE_SIZE << order, making
> pool->nslabs larger than nr_slots(alloc_size) whenever the bounce buffer is
> not a power-of-two multiple of PAGE_SIZE (for example, a 2 KiB mapping on
> 4 KiB pages yields pool->nslabs of 2 instead of 1).
>
> swiotlb_search_pool_area() only adds the requested nslots to
> mem->total_used via inc_used_and_hiwater(), and the extra slabs in a
> transient pool are never allocated.  On unmap, swiotlb_del_transient()
> calls dec_used(dev->dma_io_tlb_mem, pool->nslabs), subtracting the inflated
> pool->nslabs.
>
> Once mem->total_used drops below zero, inc_used_and_hiwater_real() assigns
> the negative count to unsigned long new_used, wrapping near ULONG_MAX and
> permanently corrupting mem->used_hiwater and io_tlb_used in debugfs.
> Keeping the requested nslabs for transient pools, or decrementing by
> pool->areas[0].used in swiotlb_del_transient(), would avoid the underflow.
>

Updated as 

modified    kernel/dma/swiotlb.c
@@ -1778,7 +1778,8 @@ static bool swiotlb_del_transient(struct device *dev, phys_addr_t tlb_addr,
 	if (!pool->transient)
 		return false;
 
-	dec_used(dev->dma_io_tlb_mem, pool->nslabs);
+	/* A transient pool has only one area. */
+	dec_used(dev->dma_io_tlb_mem, pool->areas[0].used);
 	swiotlb_del_pool(dev, pool);
 	dec_transient_used(dev->dma_io_tlb_mem, pool->nslabs);
 	return true;


