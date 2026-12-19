Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0ED6D606A32D
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 07:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPaGI4SF
Received: by kanga.kvack.org (Postfix)
	id C74FC6B05B9; Sat, 19 Dec 2026 02:11:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4BF66B05BA; Sat, 19 Dec 2026 02:11:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B620B6B05BC; Sat, 19 Dec 2026 02:11:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9248A6B05B9
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 02:11:08 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id ED850140BDF
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 07:11:05 +0000 (UTC)
X-FDA: 85559860890.16.FDDA486
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 4E7EA1C0009
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 07:11:04 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gPaGI4SF;
	spf=pass (imf18.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797664264;
	b=as3ES1+eXhErveUGxvWPyB8mwGgZpffNQFLG5KCmN3jTKRuun7VQUzoUIK9rF7VDsn1XGF
	vgfv+I7Ji4Wfg6Kqa6qEIViy6OawLa7hhmsqLjCvBEEShDPJHNTgTtJryYUm6za4dnr9jo
	4B2DfL8Dqdp5N/8El21t1DrrO7hCIzM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797664264;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m4zKRGGvYsk5Jb3q8qnsBnwTLKtPReMtdC5uDZoapQk=;
	b=tYQDU0C8vfnXARjNBQdsWuA+yn9nAYEub6B0vZOPMvLhCLWB/64sgdU6hzMplEZS3LPgIG
	ffD5dvgl1/MdIvHEn/MKVFP1Px+btAKj0xyfNmEyUWp0YehYtby3rHtlXMAr9d1shLnll/
	LOn+rVCbgOodwe7HglvmGJw6kip0sd0=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gPaGI4SF;
	spf=pass (imf18.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2C20C605C8;
	Sat, 19 Dec 2026 07:11:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C531F000D9;
	Sat, 19 Dec 2026 07:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797664262;
	bh=m4zKRGGvYsk5Jb3q8qnsBnwTLKtPReMtdC5uDZoapQk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=gPaGI4SFhJX8+VbqOPMLkLQ2ZoU2OHAWNJz0RbuZSdAexiLiplpG8DtkDILKIX6lj
	 ZGfFY6FUiq+C1csyxkfGCXFcxl3qxjdtO/FAsj3x+ePmt3UwtcaaIkzlr+QfQc02mA
	 VLE+tNeI8SCwVpF7w1zMYBS0TsEfHFmKrgZada/kD5X6BVpPUh8RUG7rrbXYM3ZK7E
	 6Alqpz2Wh3In5+5MEvkGkRl6oTvMCUnpwA2PNAIFtaiohQP0HsT3BaPiMegIhxD3t3
	 RyHxOzi3b0R8yeq9hk2j0J939cJif5jelRZ7QN2wJclZOafGlKRyE4nYAXoAfpI4Kq
	 EmiwMkKpuNF9w==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Christian K?nig <christian.koenig@amd.com>,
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
In-Reply-To: <ayVpxvxMt-yKoMfZ@arm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-21-aneesh.kumar@kernel.org>
 <sashiko-outbox-274546@kernel.org> <ayVpxvxMt-yKoMfZ@arm.com>
Date: Sat, 19 Dec 2026 12:40:47 +0530
Message-ID: <yq5apkuxiw3s.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4E7EA1C0009
X-Stat-Signature: ubh8gyyg4nq6e5gkcwo9x4yj8ybwmmo1
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797664264-578322
X-HE-Meta: U2FsdGVkX1//X12oLUF6TDOVKn2aJR4N6yZe+ZWqQmtpwSM6Qe+JVMvCMs6MzezaNMtNNcMieuVzGTQSWEFmCvxviL2hyFVRk6fhBVHmKGOksdvFw7V5/TMjtzY2bcLwNqQZfHvWdssOl0ZWOo+F4C0FBJHdyyCpHVAxEVnFls9JSliieD4Y1ZUuojlTbJ59ZnwpsSkHAdKyZ5YfeaI7pzE7yKMrHlbF1W2a6ww2byB3NmQ5ZIHEJ5IDdooxN8bEK/QVWhpmir9Se9cAm3f6LFYcA96562yGWR/b9gzkc+gzQGpDMP9Rp7+88Do020s3ur5Yvefg60g080o8wga08C3OIHuXT+/ikpz/YxK1IyxHuRSHg1CjIRuZCYN21cZPbgq3ThmjtXz3JCoSAOESBYM4b+qpSbBBAds8WfsLH1yhJ8jywx/HkwRwo0oonyK65HAbrMz+BLc4JnRDVpAFsKJ6fx/Yp0Qd7HTCmqrtbVXFKUwAvS49TTgMC/TmKvn87VO6/QacDYurE8gHdiZKm4RuXnZfOD6zXIa1s0DX+BCfRSnSJ25E0BStdzMgCbTULy56SmtCm7HE3UT8CN7WkLgN4zPSQ/QjTTIbfNuo77kx0J/qKC99Z5Yq3GbgOBOCDfF4QDeYonMybB84JcCgexqOf3xUBAZ8hYxmLhz/pVSTNjawQ5AKBpEk42s2AXHrUAroqeu99090C91LQUbkJeD89BcGxz/2B4JWBz8lWWpwgomaGcdSrWeeIq2imR+kJFcEftMe0LioefvoCTvln7r5GknFUriTG8O1yFZRc427f14VUawHw9ah73hzMF27ll+4uLp6pP9/xtRxDKpcuqLicMNsG7blka2OH283+VHfTUHcbyna0l1D3BsHCotRPvzy1H04KXx0Dltj35+zOGMpGJduCaBKYm7WvnQ1kmN6deGRE2s7yMm9qd10EuBwLm9Rs/nxtlt7k7o7QEc
 EOFjf6VU
 Z4NyVyu/jfNxNN2ncChHS0XR4ceM2zUE4Fb/CKTWFN6GavUJFkchHoFGyR8ukBo+EoiiNlNU4qYDaE7cFsafgunf33INUag0mG8u4LDCrCz6DqGWePoAcD7eyPgWNNMc9eDIbso8p2Oqb7yqrAfS6mPEChDW93H69QwU70xKfQAQiXV/zJabUL9gbTg9L+VkxPSyFwPbh2xXzqUBi2M+SlrbdEUJjp+k0eLTQjhnlbPsAaqrXft8ZZSPg+hyEgIn+rcOZkkaoARXFfDTEW599x+nREG1MTki+OMDVWPZ742elpCCSirGuPcYu2LnaUs6IdaA6WX3c1UiDuOd4Rj7OZGUQeuCGia+A9r5bbuu4Y4clOygUYIKVUzQx6NsUnIVa8e8NeQ8ZqscQwo8V8jlyhDTlqJ9CCErW8MMNRxpzTI0NrohO3AQzpeI+C0iDZFl3sKLiKsgxkpfc2f6xG0QJEPVI1YiBpK+toWO8BRsIXF6ZFOKMgMnavnlc49ag4jnucpoWxu0ahATuekc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Catalin Marinas <catalin.marinas@arm.com> writes:

> On Thu, Dec 17, 2026 at 05:47:56AM +0000, sashiko-bot@kernel.org wrote:
>> > +static void *its_alloc_node(int node, gfp_t gfp, unsigned int order)
>> >  {
>> > -	struct page *page;
>> > -	int ret = 0;
>> > -
>> >  	if (node == NUMA_NO_NODE)
>> >  		node = numa_mem_id();
>> >  
>> > -	page = alloc_pages_node(node, gfp | gfp_flags_quirk, order);
>> > -
>> > -	if (!page)
>> > -		return NULL;
>> > -
>> > -	ret = set_memory_decrypted((unsigned long)page_address(page),
>> > -				   1 << order);
>> > -	/*
>> > -	 * If set_memory_decrypted() fails then we don't know what state the
>> > -	 * page is in, so we can't free it. Instead we leak it.
>> > -	 * set_memory_decrypted() will already have WARNed.
>> > -	 */
>> > -	if (ret)
>> > -		return NULL;
>> > -
>> > -	return page;
>> > -}
>> > -
>> > -static struct page *its_alloc_pages(gfp_t gfp, unsigned int order)
>> > -{
>> > -	return its_alloc_pages_node(NUMA_NO_NODE, gfp, order);
>> > +	return alloc_cc_shared_node(node, gfp | gfp_flags_quirk,
>> > +				    PAGE_SIZE << order);
>> >  }
>> 
>> [Severity: High]
>> Can its_alloc_node() be called from atomic context here?
>> 
>> alloc_cc_shared_node() unconditionally calls might_sleep(), but
>> allocate_vpe_l1_table() invokes its_alloc(GFP_ATOMIC | __GFP_ZERO, ...)
>> from the CPUHP_AP_IRQ_GIC_STARTING callback with interrupts disabled:
>> 
>>   gic_starting_cpu() -> its_cpu_init() -> its_cpu_init_lpis() ->
>>     allocate_vpe_l1_table()
>
> Sashiko has a valid point here. In patch 2, adding might_sleep(), was
> the intention to make the API sleepable even without memory encryption?
> That means allocate_vpe_l1_table() can't use it. If not, you can move
> the might_sleep() to cc_make_shared/private(). I don't think we can get
> to set_memory_*() on the VPE L1 allocation path.
>

Yes, the intention was to require sleepable context for
alloc_cc_shared() even without memory encryption. I would prefer to keep
that rule so callers don't need to determine whether a particular
configuration or conversion path might sleep.

The unconditional might_sleep() can warn in atomic context even when
that invocation doesn't actually sleep, including on bare metal.

For this specific VPE L1 allocation, there was an earlier discussion
where Marc suggested moving ITS probing out of the non-sleepable CPU
hotplug path and probing the ITSs as devices, allowing the tables to use
normal DMA allocations [1].

Steven's reply[2] also indicates that we can revert this specific
allocation to alloc_pages(GFP_ATOMIC | __GFP_ZERO, ...). Current Realm
guests don't expose RVPEID, so they exit before reaching this
allocation.

I can include that simpler revert in this series and keep the shared
allocator restricted to sleepable context?

[1] https://lore.kernel.org/all/87ld6x8zb7.wl-maz@kernel.org/
[2] https://lore.kernel.org/all/f2e47b68-1aee-4d17-8b63-e67075e7a42e@arm.com/

-aneesh

