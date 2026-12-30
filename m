Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C05A606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 15:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=b91MHHAs
Received: by kanga.kvack.org (Postfix)
	id 700006B05B2; Wed, 30 Dec 2026 10:52:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D8676B05B6; Wed, 30 Dec 2026 10:52:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5EECE6B05B7; Wed, 30 Dec 2026 10:52:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3A7836B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:52:24 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AD32140147
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:52:23 +0000 (UTC)
X-FDA: 85601091366.21.E38627D
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf16.hostedemail.com (Postfix) with ESMTP id 9BAA9180002
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:52:21 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=b91MHHAs;
	spf=pass (imf16.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798645942;
	b=0pJuNUYq/Dc3wST6/Vi0O218EGt2vl7LMw46jCHDXO+BN7iHc4x1F8zi50JVikKN9hgy4f
	0/x3eKgL3+QiHGghPQCW512BjxUfb1V4U6Ll5LdIRx/97Vo/9vH/yjGE0t0c2CzSnjfNcv
	GMuOWTMbnZd4Lzf+1oMgNkWVq3QajVM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798645942;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/BxAscgpkjKDwnuz5zrLQ2CdUsU/aAsR9OUN1uEVjas=;
	b=RegvXFOoBYQkyMnefJXHm4EJj10joLWiDw3PIv0KBjbzm6CRvLwT6CrnMTaaH0lvYYBDmj
	OiLB93hNaRYmSdZq2x+El0lo8x9emHCThQzMMGs8L8gxTkaz6oh8vIXJcdNT+PzvYKvQ/K
	fLLpe8pJu+0L75vKV4unRPta16v4ZFQ=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=b91MHHAs;
	spf=pass (imf16.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8EF55497;
	Wed, 30 Dec 2026 07:52:16 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6800E3F673;
	Wed, 30 Dec 2026 07:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798645939; bh=avCp38z1ypgZ/r4TQ1DrePHOXzs+KQRllaVqmbZYesE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=b91MHHAsuAGZcq/Wmmswe8Gr4jW9Q8UYod50R4YL4Ob0W6/WZjQbAe33d29cB/+sR
	 nv1gbWy6t8uAefKqg6sNGuTFOQDZoB6lTYFRt2WyPcZsTE7N0PYyxqeFfG4toYINdK
	 Yqo5Fi/ZCCKTz4sT9fzmr06xtHSicwosTnWCGLb4=
Date: Wed, 30 Dec 2026 15:52:12 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Linu Cherian <linu.cherian@arm.com>
Cc: Will Deacon <will@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	David Hildenbrand <david@kernel.org>, Dev Jain <dev.jain@arm.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH 1/2] mm: Clarify size/leaf level assumptions for
 flush_tlb_page
Message-ID: <azUorM4zp9D7Sefb@arm.com>
References: <20261222044404.275475-1-linu.cherian@arm.com>
 <20261222044404.275475-2-linu.cherian@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222044404.275475-2-linu.cherian@arm.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9BAA9180002
X-Rspam-User:
X-Stat-Signature: fpctrraita5w73zu69z56hoj6w1rfsog
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798645941-469465
X-HE-Meta: U2FsdGVkX19IQOkRBpzQsJtxxfBc/Ldo0cuu4SAO3emTo2E0qqOEf0Uh6k3v5RVVi6sryXoXmpLqjqHwn2k4Lxn/Az9g7abaOg5QJJnp7qKK9VpRzpCbhaT/oRFJviBYti00kZgK1CxYcOjkSxwH6RyZ7OebvV2AMaYyiwqbDOBICYZFnT+BPYxPh44RlfCdMVBjOoTOowcTZq5VkLtIu3y6rRCYm+07k51VuL5Ueh1P+YXX+Dvqq1g7rAZ5wVFeuWgiYh6j0pzTI2TeBMSmBva2GMTqfI3XhmdvZUBLprCJBokYjx9H/hN2zO+78vdad2CiKDYxmJmVQgSqor3yxlhxaEVFKv78JK/Zt8qWfaVjcbujxTVdfK7JH1uap9ee1xsCT+9+Imojz12O9bSrXm8QN4Toz8rRiXipkg81/Zc0+lpcKZ9FHjKN5qjixU1DYMFJ/6QNjX4awe3WH1bP8/zvRZOhuQiIQFdRQfuwKlIFgpSfOdQog+jd/Mwa+LAuKV8MCb5Rm4g1/dtlrH6aBaj+lkOhtxsRdIakESqVuZ91qo72jsdi7lekbYlisNcxE25oRCYjWhFndGWxaVKlftNrZg4ewrlVnSJGjXsG+TlA6yDtIM1g3D82oKXwWJzVnRxJmp1hGcWF9C73lP/msnqw+cqF4DaSNAfDMaBkKN0RzfLIaegty8tZOFkjw8M6UTGyRY0xg0gHfr6d137LX3bOuAFPMp8g/U0cI7rYfyPJFVgzEtqc1UpAl7juHfWLWVuy6Ln5a2SSaWRPBxR0MyZG/Al5rioKbfjAuumpU7O70b6j2bq2N+xamVN7I/+13jNNEZhzJGpcD7fMVY2SER4YIjI4NR3BYjmXsm5WnGMqSUxHtShUQN4e2Yr+0TvPLJ8hUQKdcDI829X2rT6hPaDN8eu4VvdEKssTz/GyLcs+17ruI765sjQH2Os6Jc0FxJMM9EUjojczahck3CN
 HKqEc908
 lh/sHrkXDKVuRScErsTerd8neLmowprLaRWZDF6BtIuqC5TvIrgbcNLdcSMDP3YFofdL5gYgqLaAaQdzXVUjAg1XcVTTizW6DTdFC1LQf+pDw/FLHcdKQpT0aqtnbjaoTUiEO2VucPQB3m8T/Wwvvs67z6x37EM4jF9ErDQ5nZFUFKFoub52kyG2cWsgs6mR1nyR3o/HpDHnT99k94733D7RFff6CQ8AVD5LRBrHjq2tOxwAIwaoB/Kpqh9sTwd/5ZdfYKrzDYZrpSq7kPuOvk+N5YmDhVnwfLn/iJcfhoFq3MSuo3qdUqu1RghR0vSJ96LnMv59XL1FYMXmJMwJ5La7UJY2RRxOZ7F8EJWkcpUXMWxBsUclg3LLYZPMKp1DJRBYkDNf1UkIRTqubDcFzoCIORtE4uuS81YX74EiGH5GegSBspiJH+gH/jLZ2UOzNVMLQZZjjUl6+oRh6Edd+Xj6ewUjX9+m/XrlLTPbxrexwZAs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 10:14:03AM +0530, Linu Cherian wrote:
> The existing wording describes a PAGE_SIZE-sized translation,
> although the cached translation covering the requested page may
> be larger.
> 
> Clarify that the flush_tlb_page API name does not imply
> size or page table leaf level of the cached translation
> on the TLB.
> 
> Signed-off-by: Linu Cherian <linu.cherian@arm.com>

I would add a bit more information here on which cases flush_tlb_page()
needs to go beyond PAGE_SIZE. Otherwise I'm fine with the patch.

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>

(a bit more below)

> diff --git a/Documentation/core-api/cachetlb.rst b/Documentation/core-api/cachetlb.rst
> index 889fc84ccd1b..835f596e1da0 100644
> --- a/Documentation/core-api/cachetlb.rst
> +++ b/Documentation/core-api/cachetlb.rst
> @@ -72,13 +72,16 @@ changes occur:
>  
>  4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
>  
> -	This time we need to remove the PAGE_SIZE sized translation
> -	from the TLB.  The 'vma' is the backing structure used by
> +	This time we need to remove the cached translation from the
> +	TLB covering [start, start + PAGE_SIZE - 1] where start is the
> +	page aligned 'addr'. The 'vma' is the backing structure used by
>  	Linux to keep track of mmap'd regions for a process, the
>  	address space is available via vma->vm_mm.  Also, one may
>  	test (vma->vm_flags & VM_EXEC) to see if this region is
>  	executable (and thus could be in the 'instruction TLB' in
> -	split-tlb type setups).
> +	split-tlb type setups). Implementations should not make assumptions
> +	about the size or page table leaf level of the cached translation
> +	that covers the requested range.

I passed it by Claude and it spotted an SVA conflict.

With 7ee96fdb091f ("iommu/arm-smmu-v3: Change how the tlbi describes the
invalidation") in 7.5, the SMMUv3 SVA notifier infers
PTE-only from the one-page range. arm_smmu_compute_range_ttl() then
returns 3. A range-capable SMMU emits TTL=3/Leaf=0 which is not
required to invalidate a stale level-2 PMD block in its IOTLB.

Of course, it's not a bug introduced by your patch but given the CoW/zap
case and the cachetlb.txt clarification, we should fix the SMMU code as
well to invalidate all leaf levels.

(adding Jason)

-- 
Catalin

