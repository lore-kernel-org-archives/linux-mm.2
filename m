Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56727606A334
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 22:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qsgq4uqF
Received: by kanga.kvack.org (Postfix)
	id D60E06B05B3; Sat, 19 Dec 2026 17:13:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D114E6B05B5; Sat, 19 Dec 2026 17:13:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD8B46B05B6; Sat, 19 Dec 2026 17:13:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8C2B86B05B3
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 17:13:54 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AB03BA8ED1
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 22:13:53 +0000 (UTC)
X-FDA: 85562135946.24.FCA2E78
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf04.hostedemail.com (Postfix) with ESMTP id 855ED40008
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 22:13:51 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=qsgq4uqF;
	spf=pass (imf04.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797718432;
	b=wpx7pqa94bSdNOrpx2nvsYvwwud0S+U9mVG9VKwEVT86v/0SJy4XtsxEQJFQw1hn9hgZZR
	MYxfD6Rfuhm+rQZVa34F6qynfKv0BTdVQbaJsJ1xP0fWySpTqw+C3MZ5O0hqCWbEHozJDr
	Ds6xcIyhvTA0tVTJeQiu7ijyQZw/j/s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797718432;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YWjUjEAUx+Ncxed0xSZb0ff6FAHnbwXmU49yG/ccSh8=;
	b=bDxjcvECJwWn4PUzXcgq8AzTlEkQ0bZ7y/c9KvRqXxr1yBdQ2rnAtnuVz0cmxH8vnXVAXe
	dqri+ixg5pghfXw1OqT3TJIvpwGnBk9tJWDfACdU3/afOUKADgIc1W4Zbvbff2u0Xfu6qx
	XB+8yDFYrTdkeBas10VVxKSfvpBj+q4=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=qsgq4uqF;
	spf=pass (imf04.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8EB061576;
	Sat, 19 Dec 2026 14:13:47 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D43933F628;
	Sat, 19 Dec 2026 14:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797718430; bh=WU62X4UvawajGEZGwnadQKTJ0xv1vzlqZXP7yEOyM18=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=qsgq4uqFjuTNPL8M/dTzqKotGHclq9IcOT9RDP2vI+f3e5oiWcwvnDaFMb2lvU3z8
	 0Ezjoy82bV3nvB+jv1/CsaLYgvS9k/6UmW1Pb9P1Zj+BLllu514kGjvvybpVn/nG47
	 G2TsIR6QVXpeRAPRyEZc5zCZs49SyjBVp8u8tjF0=
Date: Sat, 19 Dec 2026 22:13:42 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: sashiko-reviews@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian K?nig <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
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
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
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
Message-ID: <aycBlne1Bdze42UM@arm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-21-aneesh.kumar@kernel.org>
 <sashiko-outbox-274546@kernel.org>
 <ayVpxvxMt-yKoMfZ@arm.com>
 <yq5apkuxiw3s.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5apkuxiw3s.fsf@kernel.org>
X-Stat-Signature: ygzgek5orox886h1odty3ggz9mjfdsqd
X-Rspam-User:
X-Rspamd-Queue-Id: 855ED40008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797718431-966747
X-HE-Meta: U2FsdGVkX19jO22MfQMZS8q1iZ/myql2dI6+uVWQxyhxwejGaXRmG1MBNmECBXM6JNFSCyFQPStMwj9clKmLSZnR7mcZzMQ9EGxAQ9kaCY4NYrMzZIK+GUKrSBgP2aiLzTVXjFEJ5l5854k3A4x12yuDWHvszw/3MSPUXmCV5T1DlRtch9YkCJmAtvMs0sjWr/m7odJawOQONDV30JH2BAyh4Ttq39Uc6pO6gORy6iFAv4Y78S3mK9EeIernAw3kI3avKR5uTvvAjJezwKp8vD+6AmYiPlXSRbKSvtuBxgflmQaCpzm05nO8sVb8eqGh0HKkYHNMINyMoq7A+eebusAh/r+J4P7XhxGvpQEePl5LFcB/ISMcyA254+gjSP9bygAx4jp2jS1eSbvsjEVHRI6SoHPRKj1vxtbXnBSwSCxEB+s3d0VaKXm1KuPiNpW9CcXbJ30wHU7Ts1CCOAB82q0XrAhf2mgPtNcb/EJzJdaw+35BlGCUNNsIjRKGvExivV9cr4jNJJW5AE1AzazV5ZycanDPB9jfx01bnvBLTr2OibTRoQv04OV3Y6vYaOKwPv3t4H10O6PkVz//Rmpwz3AZ2r8APZISNCWHbHS9DJBO9BNsgwWjqmqK3ctWhFAkS4aroCC7/I4DS9fpkQjU28M5fFVqMp8OccCiu+TJNKPjH8V1yKn2XZBPTzC7TtKUQvC/TXGPm0kb/GO9RiqiSx34bdKDt/2iRNnJzzL6+xs79mSyuyI59idRtH4iD/kYHp1fYhOTZtw41ohmu3Pa/Z6Lujdr0Bhu+TWwiS5xuzKKDAF8zoG3kdJQTBxRqyoTMqFFWWvU7DhPHbEVTXi0JebQsOBGNpdhqKUSbk9lqTwHnrht5X6zjznij44a4z8FTUPjX/x2kZ++4+B+TNjIQ+SsH4Q6rrdubO0x6cn9YWNV7ZID8kUNkCOcAIxcGU5qKtEfd5QVNoErTFArO8X
 wgb/0Ce1
 MZOpKGYn1vQPrbwXJlkSoFhsyuHPetKMMwsTl3MnuVP3R8hBoeO1WhmY/Cu1+NSPy5wQZY4BIz32NZYnfW4Li8mnfzFArsZPze33RGWGG92GT/5kRYze5WRB4xb5E8aC1d7/WUwlVSIUx+QgeFjmtPdJqfW7EVVpo7mjvCF2xbQHul7pe7jiZFdlywZW0sC1AI1TB9XwpHA88sl09SP5sSEq57YtIJG/sXQsoNhTq81sHZKJcAUZDWEgooZzVtKEDjn4IgF58mQrJ5TUc3yjtPB6z6oCSygDC9sh3cNAN5lG0GAeXlyh+kaMY/f95wSJ88XpOoOvWGOptlH1JwxVlIipy8y9X0ihuycqLDMQA/yBtyLPxFj+FJMUrbMIjgqajMZ6nWJEEkdy+h0rlMk6lrWd5YX4J2hlnf+niwl73lajZo6XeOmd+cypPHBuIvHa/VaoooXzVmUpGW3sol2iVmRhHHiBUSXYfriOle3Y89suk3AKdBwmXWzhQB/lptpqPYrd+vOumOb4A3S3d5+QJSR0XU9ty7UsldPde
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 12:40:47PM +0530, Aneesh Kumar K.V wrote:
> Catalin Marinas <catalin.marinas@arm.com> writes:
> 
> > On Thu, Dec 17, 2026 at 05:47:56AM +0000, sashiko-bot@kernel.org wrote:
> >> > +static void *its_alloc_node(int node, gfp_t gfp, unsigned int order)
> >> >  {
> >> > -	struct page *page;
> >> > -	int ret = 0;
> >> > -
> >> >  	if (node == NUMA_NO_NODE)
> >> >  		node = numa_mem_id();
> >> >  
> >> > -	page = alloc_pages_node(node, gfp | gfp_flags_quirk, order);
> >> > -
> >> > -	if (!page)
> >> > -		return NULL;
> >> > -
> >> > -	ret = set_memory_decrypted((unsigned long)page_address(page),
> >> > -				   1 << order);
> >> > -	/*
> >> > -	 * If set_memory_decrypted() fails then we don't know what state the
> >> > -	 * page is in, so we can't free it. Instead we leak it.
> >> > -	 * set_memory_decrypted() will already have WARNed.
> >> > -	 */
> >> > -	if (ret)
> >> > -		return NULL;
> >> > -
> >> > -	return page;
> >> > -}
> >> > -
> >> > -static struct page *its_alloc_pages(gfp_t gfp, unsigned int order)
> >> > -{
> >> > -	return its_alloc_pages_node(NUMA_NO_NODE, gfp, order);
> >> > +	return alloc_cc_shared_node(node, gfp | gfp_flags_quirk,
> >> > +				    PAGE_SIZE << order);
> >> >  }
> >> 
> >> [Severity: High]
> >> Can its_alloc_node() be called from atomic context here?
> >> 
> >> alloc_cc_shared_node() unconditionally calls might_sleep(), but
> >> allocate_vpe_l1_table() invokes its_alloc(GFP_ATOMIC | __GFP_ZERO, ...)
> >> from the CPUHP_AP_IRQ_GIC_STARTING callback with interrupts disabled:
> >> 
> >>   gic_starting_cpu() -> its_cpu_init() -> its_cpu_init_lpis() ->
> >>     allocate_vpe_l1_table()
> >
> > Sashiko has a valid point here. In patch 2, adding might_sleep(), was
> > the intention to make the API sleepable even without memory encryption?
> > That means allocate_vpe_l1_table() can't use it. If not, you can move
> > the might_sleep() to cc_make_shared/private(). I don't think we can get
> > to set_memory_*() on the VPE L1 allocation path.
> 
> Yes, the intention was to require sleepable context for
> alloc_cc_shared() even without memory encryption. I would prefer to keep
> that rule so callers don't need to determine whether a particular
> configuration or conversion path might sleep.
> 
> The unconditional might_sleep() can warn in atomic context even when
> that invocation doesn't actually sleep, including on bare metal.

I'm fine with this.

> For this specific VPE L1 allocation, there was an earlier discussion
> where Marc suggested moving ITS probing out of the non-sleepable CPU
> hotplug path and probing the ITSs as devices, allowing the tables to use
> normal DMA allocations [1].
> 
> Steven's reply[2] also indicates that we can revert this specific
> allocation to alloc_pages(GFP_ATOMIC | __GFP_ZERO, ...). Current Realm
> guests don't expose RVPEID, so they exit before reaching this
> allocation.
> 
> I can include that simpler revert in this series and keep the shared
> allocator restricted to sleepable context?

Yes, we can go for alloc_pages() directly for VPE L1. It's not an actual
revert since I think only one line needs changing. You could add a
Fixes: tag if you want but no cc stable since it only matters with this
new series.

-- 
Catalin

