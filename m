Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 871DF606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceWBZ878
Received: by kanga.kvack.org (Postfix)
	id 83C976B05BF; Thu, 17 Dec 2026 00:48:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7ED096B05C0; Thu, 17 Dec 2026 00:48:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DCA46B05C1; Thu, 17 Dec 2026 00:48:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 355116B05BF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:48:02 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7F3BAC01FD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:01 +0000 (UTC)
X-FDA: 85552393962.13.82043AA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id CBAB9120012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:47:59 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ceWBZ878;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486480;
	b=N7v/9OkOm8Pa8NmCFdIa9sihzZqH5rFURTWZsHAbjU3X3BDfaODC2xi29Ex7uDoXk46erA
	ajwg2CHRDokB2Biy7JBvpgz5t3vXDMw5mmBLVSvnIgRD9GBNa9yNkEosgUmoe+Hc9vZVzF
	OXCK99zQkZVy1vS/UxWjwW6bHYO0So4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486480;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9ZOUJ/Q67kavfsjkhvWRQnOpOBnHfSBpT7qNZMX50u4=;
	b=J371jUTfSkp8o5uF4RtSQsqxL3vJqinESMuMlVplQjM71ZVtMYez459e7gfCHw7+WGmWBu
	xR6/AvzBEdkI0M/mIMHVgwtPWRy9okTy4S/7KNZNSBvQf4TGGS6Ua2xEoVdG0x5VQdBsMp
	mADBHZ2evqjZmRfVsmnW4EKBqZRD0ZE=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ceWBZ878;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1E52F40713;
	Thu, 17 Dec 2026 05:47:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66DD81F01568;
	Thu, 17 Dec 2026 05:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486479;
	bh=9ZOUJ/Q67kavfsjkhvWRQnOpOBnHfSBpT7qNZMX50u4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ceWBZ878MYJG9Pn9cBU+3Pi5CiYtbiIxGl0LlqXnoPfULlf5wM+nS/C0tEOOAo0un
	 8NKy0A2dWA50DloTMRXglEkbmqtTfvVnPLQVN2nKqlpNZk1lLxdBH9nQUFnA84mvnN
	 W6WJPMEOVI7r+i1/wVLxGOQ1827hovHrHI/mXZof+QuBxVWNuLZANQ2IERd6EfYH3x
	 qySyHkhHsnooNvWTx/hvuGFKc618pfhDlGrzHUaHzgHguI7x/2atcrtbndceNFHZJ/
	 0fI6Sxcipd9CDWYDvehp0642VB2se8Jt1RgvcEfise6retqwEsDvlfnHrmjeEdWGje
	 96782MqE67H8w==
Message-ID: <sashiko-outbox-274546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 20/37] irqchip/gic-v3-its: Allocate shared tables
 using CoCo shared memory allocator
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5lZXNoIEt1bWFyIEsuViAoQXJtKQ==?= <aneesh.kumar@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Catalin Marinas" <catalin.marinas@arm.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Joerg Roedel" <joro@8bytes.org>, "Marc Zyngier" <maz@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Robin Murphy" <robin.murphy@arm.com>, "Steven
 Price" <steven.price@arm.com>, "Sumit Semwal" <sumit.semwal@linaro.org>, "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Will Deacon" <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Rick Edgecombe" <rick.p.edgecombe@intel.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, "Wei Liu" <wei.liu@kernel.org>, "Dexuan
 Cui" <decui@microsoft.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, x86@kernel.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org, kvmarm@lists.linux.dev, "Oliver
 Upton" <oupton@kernel.org>, media-ci@linuxtv.org
In-Reply-To: <20261216053807.127524-21-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-21-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:47:56 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: jmfamcrs7s6u7inwjnnpyaiw8jwqw8me
X-Rspamd-Queue-Id: CBAB9120012
X-HE-Tag: 1797486479-643537
X-HE-Meta: U2FsdGVkX18+SVKDzCRWKYLoQPfHS1oug/jr9NQMpRAQbK9u89hY+1K/Oued6L+mG2cBnByU17L2oCQElpLvScNIqMMzVjOc49xn4+n4C7TVRCrGrEb8y+WzYL9GmTXJV/aGj0Wrus0xTmNjaw+pMk2o+4kkH6kF6nIj1xUDb5ivInQKTtob5aWwIWxHGmgQx5NsqCcTcjmErBTUaQGmwpvBf+lAMgAaYjtX2XyYMNIbvZ2mwx2+r3J5j6hrsVfPIG++masyxJey6ltXkF99CgcORl7Ir9zaKej15DgPEuqWq3G1NHH/7YaUfQXW1UzW+VdSi/yUOWQmel5kLiszZycx/8IMQHwLzuUSmaV0TzkC51+8b7+S2esnH/HIvODxqwC1eMwf8mSaTc6ivPm0FZNFxyNKHZakfDvg2IMYR+QKYHSyV7uXytYliBKI7EUsyX2PkG0+pmXPbScnM9E0qkja8PPIpC6lAaw21KtPn+JX2+csx/Sf1WlUrpGPssQOwGFGgMyNjZrQde71ffZABniPWoBYmGc4PpYmKdni53tqP2JwU76tyZhdSa0wGWVy98k6ZWqR2VS8L934kFeuAlx+Qbeak7wFP3RZWJXN5q6Q2trbfjNQIsRlBXlhactqurR1+myAO75typs7RNRpbIa2JjsOrzlL0s/4FNQBhFBv+FozXzCGNXLmTShjKw7xdtJ69c8Js0wBeff3MFOfrxL8xHXJey9/EubOVOBfrobeCsMLWhjjbcRJMPSKyh0zo9gJQQu1m//16ymkcCcnzyrQDNbknzdflfF4v2YskvJp2rCvvFt/NSWFsN9GVlKeHzQx5958brDz8lk+6Nj4ChFd5q2nxJNKyV/JhaHlKJ2HE2fk/OctzYrpz7s2tH2UE3PJraA0oyOKUeP21cTCKKkWaPBsC/aJlYAqbwajCdKRqfQq9rSl/m3Q3m+k1eYLMFZmdlk33mXNTrZJihf
 3Y9enUWL
 /8RSy/2vMcoHNzb5tKQSCGmiHtR0H1V/sdemfYVQiRWfVSHRBqsgJv7rC5bzWdUpJ2WZzTo/u5Q8JscKCxCieYom0VDTYI+1A7pco1n4d2anXMkR9FYpg4YcUuLNN0u8VRHvveYYA1If548MhU+UZf/E/bntmaAFuPCDXUwO8ufDUD8jIdFqQHKCcterCZ0YojZeOcGw7pW9fpMJFAp3rp+O3ij7Lyqmi7v1O3m/9tkZtBLWxtJfevQiDHq2vh+dOo+PLAtMVSwOachNT/5JQfCGQYOzdo2XcU71bPbXCFJuXpajs/BvztDFwPPvAErpJe5iTVOabL6bhXaylYFegxE8SUSHLuQDHleVozv403KKKKKz//6Fuk27GpCwqFlP36Ak0dboTV0ioYrTqChzS/dtJiiP8BnNHVvMi6oK42Gz2lzoF+KxaqXdiBbrwVOtlNjE6SmfP+kuJFWkvyc0OPhAvo5SFHvXnd457SBDHSTnNzJGtkLGNtCEyVXZxXwC/hzGOgNrRsqjEbqVOOOL8MuoHcF+vJ5OTHoDh7SG/2v+sFRrvdU1H4w8pClM2Eb+w/b9t3n6Fv13SIDeCU69IOMaWTJ1LOcla2lWlAeUr9lwHyUc7kJFFJN2B8ugFSfJIeWCI4cnI0P3sTtjS1XPXky8+9CfqqTgP38jcTAQOS5jQj0WBKtXBK2t6e/d2aK6toE9mHrfraONvxuGq+VvZsCJ+G6lCWRhV94zyJqvfv+XvSGcynSs/PkJQZFsVvtS+IaQEGeycPcZaGhLF619YDuMCFSdiroIjHoJ4P662yrZfbckZ5lBttGo0iw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] irqchip/gic-v3-its: sleepable alloc_cc_shared_node() called in
  atomic context
- [Medium] irqchip/gic-v3-its: LPI kexec reservation omits
  granule-rounded shared size
- [Low] irqchip/gic-v3-its: itt_alloc_pool() bypasses pool at PAGE_SIZE,
  not granule
--

commit 1012cf8981d70c8c8934fc6d7fba5fb64891d8ac
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

irqchip/gic-v3-its: Allocate shared tables using CoCo shared memory allocat=
or

This commit switches GICv3 ITS table and command queue allocations from
alloc_pages_node() and set_memory_decrypted() to alloc_cc_shared_node()
and free_cc_shared(), and adds the granule-rounded allocation size to
itt_pool.

> diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v=
3-its.c
> index ada5c30af41ea..cc64384109def 100644
> --- a/drivers/irqchip/irq-gic-v3-its.c
> +++ b/drivers/irqchip/irq-gic-v3-its.c

[ ... ]

> @@ -213,47 +212,18 @@ static DEFINE_IDA(its_vpeid_ida);
> =20
>  static gfp_t gfp_flags_quirk;
> =20
> -static struct page *its_alloc_pages_node(int node, gfp_t gfp,
> -					 unsigned int order)
> +static void *its_alloc_node(int node, gfp_t gfp, unsigned int order)
>  {
> -	struct page *page;
> -	int ret =3D 0;
> -
>  	if (node =3D=3D NUMA_NO_NODE)
>  		node =3D numa_mem_id();
> =20
> -	page =3D alloc_pages_node(node, gfp | gfp_flags_quirk, order);
> -
> -	if (!page)
> -		return NULL;
> -
> -	ret =3D set_memory_decrypted((unsigned long)page_address(page),
> -				   1 << order);
> -	/*
> -	 * If set_memory_decrypted() fails then we don't know what state the
> -	 * page is in, so we can't free it. Instead we leak it.
> -	 * set_memory_decrypted() will already have WARNed.
> -	 */
> -	if (ret)
> -		return NULL;
> -
> -	return page;
> -}
> -
> -static struct page *its_alloc_pages(gfp_t gfp, unsigned int order)
> -{
> -	return its_alloc_pages_node(NUMA_NO_NODE, gfp, order);
> +	return alloc_cc_shared_node(node, gfp | gfp_flags_quirk,
> +				    PAGE_SIZE << order);
>  }

[Severity: High]
Can its_alloc_node() be called from atomic context here?

alloc_cc_shared_node() unconditionally calls might_sleep(), but
allocate_vpe_l1_table() invokes its_alloc(GFP_ATOMIC | __GFP_ZERO, ...)
from the CPUHP_AP_IRQ_GIC_STARTING callback with interrupts disabled:

  gic_starting_cpu() -> its_cpu_init() -> its_cpu_init_lpis() ->
    allocate_vpe_l1_table()

On GICv4.1 systems where a secondary CPU cannot inherit a VPE L1 table,
this hits a sleeping-in-atomic-context splat under
CONFIG_DEBUG_ATOMIC_SLEEP even on non-CoCo hosts, and can sleep in
cc_make_shared() when CC_ATTR_MEM_ENCRYPT is active.

its_setup_lpi_prop_table() and allocate_lpi_tables() also pass GFP_NOWAIT
into alloc_cc_shared_node().

[ ... ]

> @@ -261,24 +231,27 @@ static struct gen_pool *itt_pool;
>  static void *itt_alloc_pool(int node, int size)
>  {
>  	unsigned long addr;
> -	struct page *page;
> +	void *table_base;
> =20
> -	if (size >=3D PAGE_SIZE) {
> -		page =3D its_alloc_pages_node(node, GFP_KERNEL | __GFP_ZERO, get_order=
(size));
> -
> -		return page ? page_address(page) : NULL;
> -	}
> +	if (size >=3D PAGE_SIZE)
> +		return its_alloc_node(node, GFP_KERNEL | __GFP_ZERO, get_order(size));
> =20
>  	do {
>  		addr =3D gen_pool_alloc(itt_pool, size);
>  		if (addr)
>  			break;
> =20
> -		page =3D its_alloc_pages_node(node, GFP_KERNEL | __GFP_ZERO, 0);
> -		if (!page)
> +		table_base =3D its_alloc_node(node, GFP_KERNEL | __GFP_ZERO, 0);
> +		if (!table_base)
>  			break;
> =20
> -		gen_pool_add(itt_pool, (unsigned long)page_address(page), PAGE_SIZE, n=
ode);
> +		/*
> +		 * Sharing-granule rounding may allocate more than PAGE_SIZE.
> +		 * Add the entire shared allocation to the pool so the extra
> +		 * space can be used for other ITTs.
> +		 */
> +		gen_pool_add(itt_pool, (unsigned long)table_base,
> +			     cc_shared_alloc_size(table_base), node);
>  	} while (!addr);
> =20
>  	return (void *)addr;
> @@ -290,7 +263,7 @@ static void itt_free_pool(void *addr, int size)
>  		return;
> =20
>  	if (size >=3D PAGE_SIZE) {
> -		its_free_pages(addr, get_order(size));
> +		free_cc_shared(addr);
>  		return;
>  	}

[Severity: Low]
Should itt_alloc_pool() and itt_free_pool() compare size against
cc_shared_granule_size() instead of PAGE_SIZE?

When the sharing granule is larger than PAGE_SIZE, any device with an ITT
size between PAGE_SIZE and cc_shared_granule_size() bypasses itt_pool and
takes a full-granule shared allocation and transition of its own instead
of suballocating from the shared chunks already in the pool.

[ ... ]

> @@ -2270,21 +2243,20 @@ static void gic_reset_prop_table(void *va)
> =20
>  static struct page *its_allocate_prop_table(gfp_t gfp_flags)
>  {
> -	struct page *prop_page;
> +	void *addr;
> =20
> -	prop_page =3D its_alloc_pages(gfp_flags,
> -				    get_order(LPI_PROPBASE_SZ));
> -	if (!prop_page)
> +	addr =3D its_alloc(gfp_flags, get_order(LPI_PROPBASE_SZ));
> +	if (!addr)
>  		return NULL;
> =20
> -	gic_reset_prop_table(page_address(prop_page));
> +	gic_reset_prop_table(addr);
> =20
> -	return prop_page;
> +	return virt_to_page(addr);
>  }

[Severity: Medium]
Should its_setup_lpi_prop_table() and its_cpu_memreserve_lpi() pass
cc_shared_alloc_size() to gic_reserve_range() instead of LPI_PROPBASE_SZ
and LPI_PENDBASE_SZ?

alloc_cc_shared_node() rounds up and shares a full sharing granule, which
can exceed the 64 KiB LPI table sizes.  Across kexec in an EFI CoCo guest,
the unreserved tail pages of those granules can be handed out as normal
private RAM while the granule remains shared with the untrusted host.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D20

