Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCBCB606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnbenrRD
Received: by kanga.kvack.org (Postfix)
	id E7F066B05CA; Thu, 17 Dec 2026 00:48:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E56B86B05CC; Thu, 17 Dec 2026 00:48:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D92E96B05CD; Thu, 17 Dec 2026 00:48:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A043C6B05CA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:48:16 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2C054A01F2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:16 +0000 (UTC)
X-FDA: 85552394592.23.46223AF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 6497518000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:14 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KnbenrRD;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486494;
	b=tP2yivqQH0xU+2XyBQjqJkpHTGT07FKE6d1B1kXkm+LV5MKsjcOzRUXy6PbJRpbue4czfZ
	zD23oUSfbgJc2VKxxS1i84D1HCTGb2ZOmLEEP4uqbFtJC2f2ti5Rakrk0Cft31l46hUgXa
	zeVSUmrEb6kptx/ZfxNETXKL3RlXCiA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486494;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kXSmm7y1FRV9kxWIamVNM15qjEkDYYqLx/ctresl+1M=;
	b=HMM5PKl38W/eB4HHMwv0NeBdhnn7cHDtnyQ1E790BFaRJ+R5PWPJ5hQOzgnzv4jUO0Bjwr
	x0ejvwGcdQgpjgysxSCgqpR8aDryMKidflCPsxDoaMz6IMu4NbC8QfMnS+LOzdPzGKliKW
	zzoC8R7kl6qFQGUq4g6HqqpfJ7JD2Oc=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KnbenrRD;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A339440360;
	Thu, 17 Dec 2026 05:48:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5651F01565;
	Thu, 17 Dec 2026 05:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486493;
	bh=kXSmm7y1FRV9kxWIamVNM15qjEkDYYqLx/ctresl+1M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KnbenrRDWuuC4dy2FclrJTBT/5+q/tfQIACFXKCBgcVlQ2KmPCoCxmOY7CncDa4uD
	 kB7pUqu2hnBQ8PS+kevSxDsSDLFe6qa4uVW1kMxxlOFY5NC/Fa7KcNYGtKQWQ6Lj2E
	 trro5l/sgAmk4egMe1qqKBN1lQEuFzDP4K8fAsyNduLix7jIKd+uLQDo36Aa0EiyNA
	 3DQi98Y6N5EcDixfJ8dktetqjfTyvYig0J1ggHQ3V2me3mzqGJc9cMIwTfHpr3TtUU
	 jaTzwEfOjIlmLV6kpIlw+jgGNQUDL+9oaJ6yY8QMvA5EP54O2oyR0jjT/xmdWgjFyK
	 hytCBC9tWoe8g==
Message-ID: <sashiko-outbox-274559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 33/37] swiotlb: Avoid redundant clearing of shared
 pools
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
In-Reply-To: <20261216053807.127524-34-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-34-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:48:10 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 6497518000E
X-Stat-Signature: rd36931syk115b7ibhbpb6hags1wa556
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797486494-57025
X-HE-Meta: U2FsdGVkX1/ZnOX8vUzC9xBFH7qOpH30vyrpM+o2EtAbtfGtde0vDBM1ppaHnlPbbsGpBpJRWADiqqBZuSs+Xmp1rPg4jYyfm01omGvg3sKtSEjquIXsATNnOlDBZNl4cCh3/gi19JoNc4z0Dzj0ibdasOA6AzS6nNKfo8CeDd+/99Ui9Fin0DxMGHt7odV/+rygwpM2ASu6l4+FWw1GreBnUIPMUkvmZErOXIvFTorT95YllX8j55GozA5mo6qpa1kdLInm8ECedtIeQjaA0VbKpiEUBrBDqOU6zrrdmiadzo8vcQ3v/y/jfnDiGZkbWqlxNKwpt/+GEHjIDngoVpOWDxhbOdcmKyH1QWX81BIGAU3Geu0VEW5MNNza1Rc5WljxOGp8l76IIhFWkNo3k3bJcw85kuzSw7ITb7RHNVv7rzSfTeBvkGhFYitUj2WHPRmWneEKAnUd406EzAJWxJepoKJuZEkgML2uAF17X9bO+gjg1wOpkaNQ1WWRZ3GrmMT2Ha18vo3pWY6/eiiDmgbMnL30JolkF1fiD2EZdKDfwTjk1+HsWazyK4Y77sjhgXoD12jW/E52g6Xxebp1GogXa4rls3zlMVZ5EKghZr5JzzeF/vd0gfs8CzJQXj3HSmQxXZ7lOQ/DFGd3nr2Ik1sv/1W7M5AGyLMi0dr1PQXSHNSBL4RqRzyQvmXF0FgNBgh4dvQY5oM1srWk89j1gznA8z2Mr9rHMi268nlHqJHauEROc0ZrcgezFUC4SjBwkc5u19lBajZr+eRbbsYA7+9+DKaZtixOIdxArL5WOwczGqgOEEiuFL/4oVSDDriLGVFfmmcjIE+zED80CHLM8xl8hSM6LNYeKDEAZUZp80SxEdykihF6Fa6z1LLTfMsbuZBqeajEDraiPnagtWRbvzx3Ob3twh7bhmrQkL3uT6ltiAB3IsPiLD0Y2iFFmJkDvFJFQYp6iPj22WE6UPZ
 O5Y2ySob
 wZ94N/liLqgw+neb4kq9+hq5WZv5KghC6dpbHWozBrhU7wvKtxOFGwVwmiih9SSxigBglU2bkBb+9KxQrd18ufbECwyA5yoqDMjoe1y8PAMln/btJc+Gd022rOxP8i1CWbrc+V8vbgYrOZCDEac23erxGcOsCDvO8h0zc7PsaAcLffTRPSsQ8ilGnZXsKDEmAOiQR43JQLJPTXGeS6+34eNA9SqKVi9aH3jWY4hnCy7IBQJvAnfvm68MB8BCdp4n+bdonqvokk2Ay8XlJJOXbyFQ82abguGK6avst8svZ0Qt6w44+hZrQTRwWtZoakGYIjJTsZEy58ObBx6ne0CnjKObOrbQ6qbTDrQB6dTl4mFohpwYPnTYNX2dSQWAqjD0v6FzjA87h3Tiz5Yp3mxxCX7zAdFxxgACGOX63n/9Q+y1W7PNUYt/Hedow/Y9vn43tjlSPtwu39lyJObT02kmTe0KMCisxOU6fOy86aKF78qXoIbLuJUmHoDvqWps+mza3Y7SIrmBuRWHBhq89weX9dtr5Z03gnCOXOXFfqo1BhK6H0EJotd4WsTxbFx+ETujkfFygJ8SXrXvT47TAKV28rrGHaEtpcHlp/2Etr0WV5SwLxeQqF6xYAoLGLLGcywv/FDm0qtS61BSbu+T1IE2bPq5sfCspm5QLyUK3qwPgN2BGxdV7hXPAYCFBYfW+nPk0jcUNd+bTVAND7Yqyqk3C6p1ECPU/hX3j4jDleN0aWS9fzbNm0sg9PyyRGuWerJpsip1gsvfXwqqCXXtSl6cRJFYGksnBrTe43tv6tEAERXmGVkKg+Yii//HDBg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] swiotlb: swiotlb_memblock_alloc() still eagerly zeroes early
  shared pools
--

commit 7b61c31e61e595a33d9e0a1d696237e7f0f61e71
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

swiotlb: Avoid redundant clearing of shared pools

This commit passes the pool's shared state to swiotlb_init_io_tlb_pool()
so that shared pools skip the redundant memset() during initialization.

> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
> index 87902ae26a40e..18ed9652aeb12 100644
> --- a/kernel/dma/swiotlb.c
> +++ b/kernel/dma/swiotlb.c
[ ... ]
> @@ -526,7 +529,8 @@ void __init swiotlb_init_remap(bool addressing_limit,=
 unsigned int flags,
>  		return;
>  	}
> =20
> -	swiotlb_init_io_tlb_pool(mem, __pa(tlb), tlb, nslabs, false, nareas);
> +	swiotlb_init_io_tlb_pool(mem, __pa(tlb), tlb, nslabs, false, nareas,
> +				 cc_platform_has(CC_ATTR_MEM_ENCRYPT));

[Severity: Medium]
Does swiotlb_memblock_alloc() still eagerly zero early shared pools before
this call?

Earlier in swiotlb_init_remap(), swiotlb_memblock_alloc() allocates the
bounce buffer with memblock_alloc() or memblock_alloc_low().  Both call
memblock_alloc_try_nid(), which unconditionally zeroes the entire buffer.

When swiotlb_update_mem_attributes() later calls cc_make_shared(), the
full buffer (up to 1 GiB on confidential computing guests) is zeroed a
second time during boot.

Using memblock_alloc_raw() or memblock_alloc_try_nid_raw() in
swiotlb_memblock_alloc() would defer clearing of early shared pools until
cc_make_shared(), while private pools remain cleared by
swiotlb_init_io_tlb_pool().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D33

