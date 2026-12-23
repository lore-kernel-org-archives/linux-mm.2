Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 623E0606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 10:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOCA77Vs
Received: by kanga.kvack.org (Postfix)
	id 48FCC6B00EF; Wed, 23 Dec 2026 05:16:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43FE96B05B0; Wed, 23 Dec 2026 05:16:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 32FBE6B05B2; Wed, 23 Dec 2026 05:16:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BD7E86B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 05:16:12 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3CFA812197D
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:16:12 +0000 (UTC)
X-FDA: 85574842584.26.FDF6675
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 611B6140013
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:16:10 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lOCA77Vs;
	spf=pass (imf26.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798020970;
	b=CgqjCx5fVcNouYnzhGmnSzHFJ+zHRlKCvpG8s2yfQ1SzhEH3z1grNfmPHPBGG6nKEh1IjC
	HskQfWEsGaJTYIuU0m2WVvPF7zTvhl0p1vAgqBjARyFq3+vF1nacecyqmQoojTFZnjU0Uf
	7fjuXLVyM7vCgYJBrCnouyNs/PaWdxE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798020970;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0XsB/UPfXH7cH0QCxqYAI5X0XJox5pQ/lBasemNDqas=;
	b=nZ6AJTWezfRyWhXPLitdoZT1Jh1Us18RWfJ0Ft8mVGm58u04zX5rzzC0nz/E/6ExVu7Wzk
	wRFIm75MdPH8XFBxqMkzVPB/fp34EuTMvO746JxYkpE0A343anzMPYq7vUcvtQQfPfO4aa
	5V2Om0NaWr7WwZ3YkslvJLibvwY06Ys=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lOCA77Vs;
	spf=pass (imf26.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8B22E4220D;
	Wed, 23 Dec 2026 10:16:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 179DF1F000D9;
	Wed, 23 Dec 2026 10:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020969;
	bh=0XsB/UPfXH7cH0QCxqYAI5X0XJox5pQ/lBasemNDqas=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=lOCA77Vs8CsNZx9ZHq1JD82rUKiEf5cnPZOuWe9w1etVDVWA6MReGtcWBtYUve5Wd
	 RnwEa8DByt4znQk2Yg3siW/nOdAwv6FNYwBQ2mjAXxYlOZubS6yxCykGJuwRD0nTcV
	 sBMWShV8R/OpJ7LWn7GbimzNzUzM+W7Smk0xS0FGd4RR5D9H+GuWFXzV2wZAH/X5UA
	 7G/ZhvHDUi0DwFStakJKFKh/He1T7HFnbXZ/cL6fgK2m9CDe8IAQU6FvVZelOsjYQz
	 DjP6QQsG2YQLTcYGApMOrDGYlP6MxKw9HTujLAU2LwXmIcxddOEueiV1lWcK4aeL5l
	 r0eThy9KjkeFQ==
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
Subject: Re: [PATCH v12 14/37] drivers: hv: Allocate shared VMBus chunks
 with alloc_cc_shared_node
In-Reply-To: <sashiko-outbox-274540@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-15-aneesh.kumar@kernel.org>
 <sashiko-outbox-274540@kernel.org>
Date: Wed, 23 Dec 2026 15:45:55 +0530
Message-ID: <yq5a33rol2uc.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 611B6140013
X-Stat-Signature: oghck1e8w8zcnuqwatnaqa6h7d8cmr6n
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798020970-725900
X-HE-Meta: U2FsdGVkX19bNAePvp8O5dCSgvG5SrrZZer65UIjLxYlNP/FRRCNNHbYhWq8+J8Lx1GDDs9VO9xkkYtuvD5tRvrplANHxB0CtMQO3paf9APpvwutTLQE5HCLJohp3ny8bUcCl0bN8v9T1w5nMS5GA5S3xZGj+rLSb4AzdFtL2MrBgqOSDofO1RWB6pRHRGhLFBKbilgzYC1iIY60+PC3KIcItB0TU3HE8QyFAcdvmkxOJ/FOsjDT0C+JO0gZHK58hucWpgu16xgdEBFjRJuIYrsybwv/l3B6qVXjGaR3jJUUTKZ/oMLH22v+EiqvkaNJml2lVzFn0oi/MeXfUmJ7+96jeOFCD1eQBG1nv5RFeKhBIb7eIwy0ZX58/UEWdOjD7cWhvepp3+NwBMilTdSe40VzTrla/8656pDh/ZOnm7sbvjzuV9dPDWj0XPPwrGexKxv1iWC1ZHcV49AE/9Knr62htTc2ep3Xh5oJqre7JnMtkv/DkvF6ULLoesXKX94WIuuLBhtyQnzGMytJvGFCitz/qYaWWdyQxEx/oCTWhTg/voptM7PTLXF4D2iO/B7vMzvMBoXOzvtIFuPnivsMg4BBvPnBqp88iEWrhVQuuQlfapRPI79orJEisHeR/aAcIav41rmHUs3EECk7YNai2iAva633zeSvPaAPPtIxw0w02Ht61VF6anUu3q3C0eO2LhRy1/Q03xqlt8ts3QfwChsj5n3UgE41YV4/nWqppKXTNmWtrMZ10NJSE/YirKu6N4xCh1t8IaLN9Unv4gxSB/yWIlIPp/gpt/Rmf9UCE9LKhlRpvkvNXsOY9a4YVWr+NGAXQeZXgY2Npmg5e7LJCvUiFK9LaRowBsb9R2Yhv0/h85fUZpIfDVuyLXN8XiVQ2YbtOAWhX3/rtTCpuEB9sWiZLmVocBbMYNY6CpvGDRBCpqn1dnuKj6+/brzSjgO8BCrpL3h6ey6R6VVnsQr
 r7LhMlzn
 VT3Bx3Poq/vLd8EYTBcjNTZ12Z56GnqCoON2jY5sMkCbTaxsdLPs59iQuj3qaTwvhtZOskABBmggK2VJlq/mUPBtzc3u38CWOoO6HIBo9OYLuxTrhaZVzoDpkcoCccehMfL2JZ2PcQ3Z/T6lVVMTpaeJ7ELbjvVAybtyWLpjFZ3rAByBmX/GZ7+esOsM6HJdCq8VowUXuM2GxRMBMO/c2LvJ2GxMKp+BgpdRWTSJ5Dad3ZwusChWhq3lkKQ37axDL99ioWTUNoOJNJb/KmjZkvonQHXKqETgtUEITYYkhAJb0Rir5CcQtaRa8Ayt99wGziK89PAB8xrtxqpDYSYpEACNKPyHfqDV4RcGPzz6l+T6bi7LMKAfvJx1/eNR8D0r8VxXQi6Z98x9ukrWZ+NIL82aYxNyQ9U3ueQBEeWMVoy1TNECMERIEuuzaJm0pGkOk/JgPdvcF1yheTL2bRDDL6FrW9gOO1sXy4JCs5Zq48biqyC5vgTGp8XQ/y+MCYWxPuFTI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:

 [ ... 80 lines skipped ... ] 

>
>> +		page = virt_to_page(chunk);
>>  		chunks[chunk_cnt++] = page;
>>  
>>  		for (i = 0; i < (1U << order); i++)
>
> [Severity: Medium]
> Does vmbus_alloc_buffer() handle cc_shared_granule_size() larger than
> PAGE_SIZE properly?
>
> alloc_cc_shared_node() rounds len up to cc_shared_granule_size(), so its
> minimum order is granule_order = get_order(cc_shared_granule_size()).  If
> fragmentation drops order to 0, __GFP_NORETRY | __GFP_NOWARN is cleared on
> a multi-page granule and order stays latched at 0 for all remaining pages.
>
> Each remaining page then allocates, zeroes, and transitions a full granule
> just to map one page (16x memory and transition amplification on a 64 KiB
> granule for a netvsc receive buffer), and the inflated chunk_cnt multiplies
> free_cc_shared() transitions on teardown as well.
>
> Even without fragmentation, non-granule-aligned tails like the 255-page
> netvsc transmit buffer split across every set bit in remaining and allocate
> a separate granule for each piece.  During fallback, decrementing order from
> granule_order - 1 to 1 also repeats the same rounded-up allocation.
>
> Flooring the minimum order at granule_order (dropping __GFP_NORETRY |
> __GFP_NOWARN there) and consuming min(remaining,
> cc_shared_alloc_size(chunk) >> PAGE_SHIFT) pages per chunk would fix this.
>

How about the change below? It uses the actual allocation size without
requiring VMBus to know the CoCo sharing granule. The allocator sets
__GFP_COMP internally, so page_size() reports the full chunk capacity.

I have also updated alloc_cc_shared_node() to return ERR_PTR(ret) on
transition failure, while retaining NULL for allocation failure. The
loop now aborts on IS_ERR(chunk) instead of falling back to a smaller
order after a transition failure.


modified    drivers/hv/channel.c
@@ -696,6 +696,7 @@ void *vmbus_alloc_buffer(struct vmbus_channel *channel,
 		goto err;
 
 	while (remaining) {
+		unsigned long nr_chunk_pages;
 		struct page *page;
 		void *chunk;
 		gfp_t gfp;
@@ -725,10 +726,11 @@ void *vmbus_alloc_buffer(struct vmbus_channel *channel,
 		page = virt_to_page(chunk);
 		chunks[chunk_cnt++] = page;
 
-		for (i = 0; i < (1U << order); i++)
+		nr_chunk_pages = min(remaining, page_size(page) >> PAGE_SHIFT);
+		for (i = 0; i < nr_chunk_pages; i++)
 			pages[page_idx++] = page + i;
 
-		remaining -= 1U << order;
+		remaining -= nr_chunk_pages;
 	}
 
 	addr = vmap(pages, nr_pages, VM_MAP, pgprot_decrypted(PAGE_KERNEL));


