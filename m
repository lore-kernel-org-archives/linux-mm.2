Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E03F2606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 08:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouUIkTHY
Received: by kanga.kvack.org (Postfix)
	id 6B0376B00EF; Wed, 23 Dec 2026 03:16:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 661056B05B0; Wed, 23 Dec 2026 03:16:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 54F406B05B2; Wed, 23 Dec 2026 03:16:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2CCA26B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:16:03 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 12DF61A01AF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:16:02 +0000 (UTC)
X-FDA: 85574539764.23.7217581
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 6B6B81C0017
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:16:00 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ouUIkTHY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798013760;
	b=5QjWm/yic4HqiK6RJ6QwwZkDHsigWHt3yWydOWyia7Yf+qyuOduhHVbI6MCn/Z4wC3Dprk
	Lkrrv9GpaNVrg1nAvL48iFOEtKWz2eugka0G6ik2hVclwpLrP9z5oOkKpng3sgk2bCNHrZ
	Pxwyp9zYO1ZCzBMbMzLPfi/3qC+ripI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798013760;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/RT8KL7MOnhmlY2Stn/jWNCAMfqLGg4Mb2im9qtt/9A=;
	b=ZD2NiNvsC5eIn04zQ3jO4fWTcxZv4ECDkH5+KjQZ6RyhakDLAL61qnKk04qc8ej5U1yGDa
	N6TZ9N3XXY9UHWRjEOXuOayiVq/mGoaKLs9GPxKJ1VT1TKjTMSJo2PwE/BFeK5p/0lgvav
	tx6MrWi907G728gv+/3UFKo6XVY9dgc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ouUIkTHY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C496841356;
	Wed, 23 Dec 2026 08:15:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A5FB1F000D9;
	Wed, 23 Dec 2026 08:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013758;
	bh=/RT8KL7MOnhmlY2Stn/jWNCAMfqLGg4Mb2im9qtt/9A=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ouUIkTHY9ofdUR8B0dWXsX/ztagfjnvsXveWjiL12LtbcIzuhDXe/zuDE9RjM6SyD
	 UvEZMwiHEcdUaqQ4M5R8G2Y8PtojzU6MZ+T9+RWlsVcZFhQ8c1HSAwqqxu+08F1aln
	 NzvmKCNfFhMnAyoRRoxHWkZsQ9hY4xRMU2J41FXGw27vcO2YT5NYI9SLXVQdJiedrF
	 js4odVgO+K+pE/4FZ9BoZ8l4EIK1PxGE3Xl73wF95P2HBDZ9jaV8thE4pRmmMSRBKC
	 zyH0y3614iF8IGYpqC5mZC4va7DDJP8gpdUz1M7r4rZpuSQuX0mA0YP3mnXh64plfs
	 2+1YZTHiO1Mbw==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: sashiko-reviews@lists.linux.dev, Marc Zyngier <maz@kernel.org>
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
Subject: Re: [PATCH v12 20/37] irqchip/gic-v3-its: Allocate shared tables
 using CoCo shared memory allocator
In-Reply-To: <sashiko-outbox-274546@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-21-aneesh.kumar@kernel.org>
 <sashiko-outbox-274546@kernel.org>
Date: Wed, 23 Dec 2026 13:45:45 +0530
Message-ID: <yq5acxqsl8em.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 6o7wt6q6m7o1whi533u4ffbtuonggwe1
X-Rspamd-Queue-Id: 6B6B81C0017
X-HE-Tag: 1798013760-684740
X-HE-Meta: U2FsdGVkX19OxZp+1lFHXyxUqyVn3Nu8QolSBpzdxhPK2E3peweyYwcEZnqOURqoyRcHxOW6JK+wSDUtNyU/iW3dUkoeCq+kPjro4K9L/rnoiLhZagUFieo+jEoq41mSabdeRdYGFYa8DYlQUZ01sC7WWRRtN5/l4W/eUqHplE7ceJhd2soqEMnLCLWeE8mMQXxGX+ioZMeyGRPGpXCp2Cs2c4sQ8jW0pjkHQ5sIWOuoanClTEVQJT/ElXEp8SgDE29Nw0GDYPtTxyYhHsX9MvxeXVgN4VAs2peNHPCBhCBE0gozFRdOuEANuu4IGjjzUDFeyPGxkJLzkoTOmmukc24o6lz7k6moEad8/qSv3WLGZ0Hs4OpPybQRsPXqxcy7YavUHzvp2pDaL83c/kVaoX+NvkCPobGk72RYDCprVSagMNm8qAbssT5Gf4pwgg9XeaAYaokahIVlexgTJCkbCzrX8ZMhKvqE2YD4+rxhqSgddqYFM78JFbjFCiJI4b1qPBSb3T4Z/xSSPwPRyMS66AWnDMleDzyKvrgZMw7fi90dDGR1hBfZv3wx4Ous8PY1JASubVuRrOnZRykixJQK+lqh6+DcuKPx/kQJl0cxWiCYh4Iv1cPOuarlyil5k2lbVztn6ie3H3P2S9jk0hd383AWJlHzsosCwdiXxIFMXgIehGXbdxRd1n3pT6QYsZbdQGE8qQFEtYCG00nm4PwXh3JeclKeTa0ga5xuF/pyf5kTysFudKDKVK7iUkENpATfgKsUZEjMSqEx17q4zVEdv4CK9BzZBQeCwIpIa79KYDMcdIVlEq+b3OVxC4ksgEiltARVgvWlbRlLyIkZsdhYywa4qcpksr1BdUPzCGrfVB9VMtR+RJphwZWKaWioyTkj7jfSrHl5BUxoSSaL7GvRACAnfrWF7I/+FriQeB5x8i8NYotciQeLGVLegspWgTWUcI14AC7f1em2N2Pplgq
 qIg4hJLp
 wU1KJKzytFICZziMoXa8nkQ92qvk0Hh7/is+DtwReVVoJLB24OXTX1anFfBGUPs3LrVybJBCjlYcZoU32G1ImOpCZr9eZxYNFgqp6LY22hGGaX4du1wR1q602T46wEIgC/IjNMNfvmJHZLM76DVQYmYNTLtpLUwbv98H2cfDGzCzctjWFnT6F1bjOppMYcuOKMtgD4+EDxefhaEqma/VEvRlNOtehglFrlPiBb0ey4CmrxUa7tjBmrETU3SID/sVZW/h9a54du/L367Ud3UY1ia8TmNl+gl+Mtf1Pqg8CRUKIwGFN8tww1AIZzHQdsZpQpTNr8i3eEBKkogC4SDLLPl/zEGxPV4ogPwCHiHA2QVhkBhUypN/sSiM01gaBuqIUsOHOze2HSM53x975bDkWq/YH3749YsAq8euxcPniLCCx1utzEF1iMj8QS2sMUdt5WFlE+s8aMhG5lPfjG/LW2qPETw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:


 [ ... 142 lines skipped ... ] 

>
>> @@ -2270,21 +2243,20 @@ static void gic_reset_prop_table(void *va)
>>  
>>  static struct page *its_allocate_prop_table(gfp_t gfp_flags)
>>  {
>> -	struct page *prop_page;
>> +	void *addr;
>>  
>> -	prop_page = its_alloc_pages(gfp_flags,
>> -				    get_order(LPI_PROPBASE_SZ));
>> -	if (!prop_page)
>> +	addr = its_alloc(gfp_flags, get_order(LPI_PROPBASE_SZ));
>> +	if (!addr)
>>  		return NULL;
>>  
>> -	gic_reset_prop_table(page_address(prop_page));
>> +	gic_reset_prop_table(addr);
>>  
>> -	return prop_page;
>> +	return virt_to_page(addr);
>>  }
>
> [Severity: Medium]
> Should its_setup_lpi_prop_table() and its_cpu_memreserve_lpi() pass
> cc_shared_alloc_size() to gic_reserve_range() instead of LPI_PROPBASE_SZ
> and LPI_PENDBASE_SZ?
>
> alloc_cc_shared_node() rounds up and shares a full sharing granule, which
> can exceed the 64 KiB LPI table sizes.  Across kexec in an EFI CoCo guest,
> the unreserved tail pages of those granules can be handed out as normal
> private RAM while the granule remains shared with the untrusted host.
>

I can use page_size() here so the EFI reservation covers the full
backing allocation, including any rounding by the shared-memory
allocator.

Marc, would you prefer this as a separate patch, or folded into the
patch introducing shared allocations for these tables?


modified    drivers/irqchip/irq-gic-v3-its.c
@@ -2328,7 +2328,7 @@ static int __init its_setup_lpi_prop_table(void)
 		gic_rdists->prop_table_pa = page_to_phys(page);
 		gic_rdists->prop_table_va = page_address(page);
 		WARN_ON(gic_reserve_range(gic_rdists->prop_table_pa,
-					  LPI_PROPBASE_SZ));
+					 page_size(page)));
 	}
 
 	pr_info("GICv3: using LPI property table @%pa\n",
@@ -5471,7 +5471,8 @@ static int its_cpu_memreserve_lpi(unsigned int cpu)
 		gic_data_rdist()->pend_page = NULL;
 	} else {
 		phys_addr_t paddr = page_to_phys(pend_page);
-		WARN_ON(gic_reserve_range(paddr, LPI_PENDBASE_SZ));
+
+		WARN_ON(gic_reserve_range(paddr, page_size(pend_page)));
 	}
 
 out:


