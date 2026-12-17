Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 270F1606A321
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URH1Z3Ld
Received: by kanga.kvack.org (Postfix)
	id CA95A6B05C2; Thu, 17 Dec 2026 00:48:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C81256B05C4; Thu, 17 Dec 2026 00:48:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B76DF6B05C5; Thu, 17 Dec 2026 00:48:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7713D6B05C2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:48:07 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 078AE1C23C1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:07 +0000 (UTC)
X-FDA: 85552394214.24.E1D23EB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 551472000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:05 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=URH1Z3Ld;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486485;
	b=0Mh9iDv+3/lkX/BXvgIks0lZOPQmPT5Y7N78pDT3AbrCFwMYA8IGUBzll38ofw1ErfKHK4
	1ScexcUj0HmWpzE9mApmLzr7OLA+s7flGCZ/AY3NWmCg+ETSYXpXIM27jJXjiKGCBJSeii
	TxaZ0bORkGaXj/JmrAdHxc2CF4hOBFc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486485;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SskrEHyIjj77ys+43ZsbseflKaDbL4Kq3vxwjJaFpfE=;
	b=qrySnFLixErAptibdKIGZtWwOdUL9z0L/lYcLeQ1zRk8c91ahW3YmEIIHphM3ub7OXl1RX
	dYF+LrBt0Y2OEkAhDATj47RADU14NOtnTaHka7/9+4ZRlMsE+3bYQ9F/Pzj3jz0DDT2jjA
	I9/j1rZTOyBWkf1X4Q4NhVwCStILF8E=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=URH1Z3Ld;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E248761DDB;
	Thu, 17 Dec 2026 05:48:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1809C1F01567;
	Thu, 17 Dec 2026 05:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486484;
	bh=SskrEHyIjj77ys+43ZsbseflKaDbL4Kq3vxwjJaFpfE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=URH1Z3LdvxHY1kDNdd1dt+LXSPjF5WrSmqcO0qvIEGBK2upKkMdvHYzvADn4ZpHP+
	 MIVStded0l2IAbW4G48EBuPcSHU8knkXVAofus5c3HsCZPxxq19RH/DAvquuVrItGt
	 TWBhZyt15e0nCJ9wCRF002UPLOjbl9SMv9pKaboKlfGVxnE1JMltTy5OuMRe9vxJH3
	 GUGhY/2eO5QcFtFEw1uYtvHA8D3ZIOrD72gcUyxourzwik2w6ke8mriAknyeMg+Au/
	 ++CFUco9NC5Ni/HF+uOI83iO9zzJYctjL3VhVgCRjXBhJdFOHah3/TZreeqXN1VvFY
	 AIOa3Bs6CV45Q==
Message-ID: <sashiko-outbox-274551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 25/37] dma-pool: Use CoCo shared allocation helpers
 for atomic pools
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
In-Reply-To: <20261216053807.127524-26-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-26-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:48:02 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 551472000A
X-Rspam-User:
X-Stat-Signature: u996iy91kd5qjnbfzun5htk9mhj9b4ff
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797486485-747809
X-HE-Meta: U2FsdGVkX19liLsBhVAgL4LftnXB+J0dC+uixuJ8RDvuONkhXGJoa7t3pSw/z6ZdTmc58Tg/rN3B4RRZrmcW3yHaihAHZylZVB5j0vkgShK2psjpM8JjZr+5iomVkOw/kHqM8Z3/rXDUMlPuoG3W1pVwvp6DzIa6frFjwEEgPbAYZRuEMzDRg1XY4vpbKx8zqDSp51R/0Rngb8l0cfoigN07ejihi8AAupuSE6SpNSK/WDFG7OvXFPsSHV0PjJ+pJAWCIApR45eKz75hY8PDmglg/s3QMkk3pUq8MgUdoD4fAYkRULFuO9PwuQ4GJb12/KmcYqqjg858jcig4U9BedALAirlDruBglbmBgGuwVk3ix5udy/uY0WD2IXspjcLhNthlGDVA00e3S/4nA0KqqoFjm7c0C5fdyIrz2frbg+ZoL7+Z6/lLkRe0W7HuND2qdZDU3gxzvk7J0NZaiJW9DpB3TvueTcY5unEfFIJGSh79MAvfGR5/mmWyC/uzpbuTM6kZmDSC2vLLToLi2j7cjH3y63CUQoACMt5WH/YR7nVu2EC3gnq1W4B/kFxxxAhnFUFZhQQaDyWuMcFlYbI42ZsbXLDCqM2FcQyZ7jyYwL5Jbp5lEzJ3xttt4jJa+j2LbfUjikZO14LcRrFKvLmab0+eUxcjV27av8u7W8Zp2vyBNZkrzMLfFGLu5Kt3WpI+VxwV8aIdvzHMNnxU1kMuIYsTdhvrgkxerdNJrVQzj+xfdCey6gG0XSG+KwfJG/f9B99dzo+blUkr7ad+H7CujsTQpLWwAuukk6RqtKA/ImMVUZO2XJE+0OaY4VHLdIUuEOH1QgqXkXsM2PtoxOAvTjOs3Y7FdLNyvUcfQDd+uTK4ykdSG3kgaj2PLGWxw8eYKxYEJrLNtRNDHr0cUtQiFF6AUb0T8rn5d2BNWIYd/Jqe+nPX027G4p7qobMG9veQuRECblfz33Y3H7NAE6
 oaHcD/sR
 oJ9Ee6f6ei5b0OxCoj6qju9JPkewIe1GzHQg1pq9a9RSjWGXXVXjg00x2LuAmUhlqlihy2xVIFQ4dLOIHMEVitN9l8K+NsicK8vUvKarb45I2csoIRLG/cAFS3o2yLoiVirdDWJ1lmIZQvKtmoD5jhR6rLiYD4S7Bj1MBSiSMeXWM4sc6qfhJZC1ZLEvI39VagHXwFwdPeOxqQ8QmqDv6Cyu+RjO0MfJf5c8NCqhXROqeqfJV5fxCuEQ94U2Gw6KWxaE8Wn8RWIia7nTwu4KDKexpa/Ztypddb9Opjg94GOolgJoWpuvhbhXl6M8Opb8cAJvbZciZJW9iOzSDDDYTBqyg44WOytLfUZrIianK+PWkMWgw5MdUPMVn0DraMoSsHi0xy4QQnFVvMTmog4sn41CpsSyn8q0jHamvkxthWwxq6vkkxoNNELU3X0eXGn4s7QJ6qEAgLOL82Mo5zxRaws9RflqSYLtlHPVXUTdsDr9sCHGnLJ0mt6kBplrtsuv3G4khsb2p+BamSCKHs8F/QzOKktMI+CmBzNa3IUzcUkdmrloxIRktD9bHvXl1ixiaSowDGqycwlktRM3N5xc9K2QBS8YLb1R1k79MYtcY6n2m59tQB21WBQAF9MVYleX9hIw/T75MjpLJtHbtDc//YSgGIED4KIDBgaKvPIDXeO/A5i7wz92l86G8eqauXU4Wjfs62P4SFkla1RWPaVTNBZqJj0zWertDwZxw+dtBPF6EB3sL4nOu9lXjE94Eul1Uk5ODlQcK6315Q1Z5TE7Bf0b7BD6huq9tE3SBMU/KIw5oD5oM2+SLkuN25Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dma-pool: atomic_pool_expand() cascades leaks on
  cc_make_shared() failure
- [Medium] dma-pool: redundant granule-rounded retries in
  atomic_pool_expand()
--

commit 06fd4509eeca05c7aa9c59eb01fcc011bc49674b
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

dma-pool: Use CoCo shared allocation helpers for atomic pools

This commit switches atomic DMA pool expansion to use dma_alloc_contiguous()
with __DMA_ATTR_ALLOC_CC_SHARED and alloc_cc_shared() for shared pools,
tracking the actual allocated size for remapping, pool registration, and
accounting.

> diff --git a/kernel/dma/pool.c b/kernel/dma/pool.c
> index 088149b991035..372183bde4451 100644
> --- a/kernel/dma/pool.c
> +++ b/kernel/dma/pool.c

[ ... ]

> @@ -82,46 +82,68 @@ static bool cma_in_zone(gfp_t gfp)
>  	return true;
>  }
> =20
> +static struct page *atomic_pool_alloc_single(struct dma_gen_pool *dma_po=
ol,
> +		unsigned int order, gfp_t gfp, bool *from_cma, size_t *alloc_size)
> +{
> +	size_t size =3D PAGE_SIZE << order;
> +	unsigned long attrs =3D 0;
> +	struct page *page;
> +	void *addr;
> +
> +	*from_cma =3D false;
> +
> +	if (dma_pool->cc_shared)
> +		attrs =3D __DMA_ATTR_ALLOC_CC_SHARED;
> +
> +	if (cma_in_zone(gfp)) {
> +		page =3D dma_alloc_contiguous(NULL, size, gfp, attrs, &size);
> +		if (page) {
> +			*from_cma =3D true;
> +			*alloc_size =3D size;
> +			return page;
> +		}
> +	}
> +
> +	if (dma_pool->cc_shared) {
> +		addr =3D alloc_cc_shared(gfp | __GFP_NOWARN, size);
> +		if (!addr)
> +			return NULL;
> +
> +		*alloc_size =3D cc_shared_alloc_size(addr);
> +		return virt_to_page(addr);
> +	}

[Severity: Medium]
Can this cascade into leaking multiple CMA and buddy blocks when
cc_make_shared() fails?

Both __dma_alloc_shared_contiguous() and alloc_cc_shared_node() leak
pages and return NULL on cc_make_shared() failure, making it look like
allocation failure.  A failed CMA conversion falls through to
alloc_cc_shared(), and atomic_pool_expand() retries both down to order 0.

That leaks up to 2 * (order + 1) blocks per expansion instead of one,
and __dma_alloc_from_pool() keeps re-scheduling atomic_pool_work while
gen_pool_avail(pool) < atomic_pool_size.  Distinguishing conversion
failure from allocation failure would let the loop stop after the first.

[ ... ]

>  	/* Cannot allocate larger than MAX_PAGE_ORDER */
>  	order =3D min(get_order(pool_size), MAX_PAGE_ORDER);
> =20
>  	do {
> -		pool_size =3D 1 << (PAGE_SHIFT + order);
> -		if (cma_in_zone(gfp))
> -			page =3D dma_alloc_from_contiguous(NULL, 1 << order,
> -							 order, 0, false);
> -		if (!page)
> -			page =3D alloc_pages(gfp | __GFP_NOWARN, order);
> +		page =3D atomic_pool_alloc_single(dma_pool, order, gfp, &from_cma,
> +						&pool_size);
>  	} while (!page && order-- > 0);

[Severity: Medium]
Should this loop stop at get_order(cc_shared_granule_size()) when
dma_pool->cc_shared is set?

When cc_shared_granule_size() exceeds PAGE_SIZE, cc_shared_round_size()
in both __dma_alloc_shared_contiguous() and alloc_cc_shared_node()
rounds smaller sizes back up to a full granule.  Every iteration below
the granule order then repeats the exact same failing allocation.

Under memory pressure, each extra retry re-runs CMA isolation under
cma->alloc_mutex and buddy direct reclaim on system_wq.  Clamping the
starting order and loop lower bound to get_order(cc_shared_granule_size())
for shared pools avoids these redundant retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D25

