Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A643606A320
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrivkK6W
Received: by kanga.kvack.org (Postfix)
	id 15F936B05CE; Thu, 17 Dec 2026 00:48:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 137016B05D0; Thu, 17 Dec 2026 00:48:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 074066B05D1; Thu, 17 Dec 2026 00:48:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DBC6A6B05CE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:48:20 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 66F04C01FC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:20 +0000 (UTC)
X-FDA: 85552394760.27.16CCDC2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id B67C520005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:18 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UrivkK6W;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486498;
	b=USmn1+70vELEsvIWkIxnG+qY51FE12yK+s+fTuCDjZnyQCQe9EnQmT5PYafWB1OSe7Ir1I
	p63YI5h4Y6BdFvatNDmqGRWK3oU4B6mcqjbV6E4W+0h8qVuarjmeJEb/XDZrLMWlxfTYed
	2ZyeiLu9g372sweHROyPaUBkiWMDn4Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486498;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fqlXIrnR3JuPcGMPYLbQpGhZe1yEAWepcc+SIbSA4C4=;
	b=Am7x2BS89sBJDMArZmsWcws44xdyWQHKZ6zwuwRMH4U18yDraX1XbK2BV27rTv21XvmYl1
	iVwjLmFhBxSjz4q6iacU+QISMRctK7cBqTDLGN1a4wW0fMbUmLLK/wGz4yvhjKpmq8xfEy
	FMgwk3VVW+gJ+Nbwv3xmvGObJpuEhhc=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UrivkK6W;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0D57440991;
	Thu, 17 Dec 2026 05:48:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F5921F01564;
	Thu, 17 Dec 2026 05:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486497;
	bh=fqlXIrnR3JuPcGMPYLbQpGhZe1yEAWepcc+SIbSA4C4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UrivkK6WXiBmRMUf77BAaDOLDFrVuAH+YGnf/VTUezcIkDq2LD2Yo3CI16KCx8dWN
	 VP/SVNrAkJWVTcI98eFL8RufeUgRetShxwkS1UIl7rGctzc9L0Da9q+banu72A1Ny4
	 JAKzJnqKwOAqEqh0HZ/xixs5nbQ+HeeMwV3lt3NRQcE91jBp3/GEsRpRSijQIguuDc
	 LwYjnwUfZEDsqP9Uc8gk89k6Iyxqgs0CA7FAlCAmzI44Yecxbn7IqmKAm764skNcCk
	 MAxuhz96SyZlPue2W1A0i2jderEG0Yezx1wUO898tdG1LxUvknmda6TTsALtPPjrqO
	 9F4EM+z60CqcQ==
Message-ID: <sashiko-outbox-274563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 37/37] swiotlb: Make rounded early pool capacity
 allocatable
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
In-Reply-To: <20261216053807.127524-38-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-38-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:48:15 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 4txyw17tsmmrsr58zz8nsuqbiqj1138q
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B67C520005
X-HE-Tag: 1797486498-599033
X-HE-Meta: U2FsdGVkX1+b4SIgvI3ZYC19X3P5ZqlEPOSBma0BYja54LOvvsekWy/NH0uLyEdGgejt7VQdUTLRfRDEjW8ThDjU8O0NhrKg3M1l9oMnwh1LRffRS5mUKpRa5z6fq9VaY1QAgGV7nhTMhaH/I0u4iGNgvMQx0Y/KyazctkQfEIq2B7mCj5DkWVjx6rMne9PVpHe3Vw3xvG6rCVprtmP2+dASHWstDhBhxgoQrrmaPpo7LuURKUvA7HaJ3YQON/tZ7MK21Zh5a5MjJG1QSvH/rTa1P+ruwKQXF+dKNETHh1r42n/AYQm8X6M//wLQLkfkt+XXAmLkjnuhbj03e8s21fQa2X8WdTEy0HKfehgX3qDqACP/lu/xTihw9pvLJD0REgOgA5AFpAdOPF7ZRqAEHaI698DlNtqK3ShOQq89uXYb04+zHvENUVcn7BkTlekjiwWSFwnRnand8ODoym+Y8PBOEI/aTRCBn8LgXQODyN7vvYwJzRnBbzuF4yyjN6dWEBxxMD9hylYkBzD978W52pKrap8gApg0CbGR/ESsrH5uUWIuz7WFy1NfiWcd3168ByDTyck9+Hf/vZ39DugwjuYmDZ0jBEGrur481fxImN6p9/V5TGfPBCxt0bhjPjdUgeFWGH/As5CKyXx3vzhf/MgxzxpjvPEM1j4V6zXg5bRzzRHmUdmL3S/irn1n0FBuJ8JtL4p2bcDXyupBg/BrPhBkvJ9/QKxgcxrgbs3JSiWS4X3ItW58BAjhzRcFaVgFi4pHglpSzW8LbiZ7edSBakJvDbb1cM6jkK1OviS8dJ+jUuz1CA4j5+wQyj+SMdXY95iBnd5t/7tqfEaj4QuX4vZIM/WSNrWsnMQYwwGaT3gwas5eSNsNAw3sy9gtt59fhmgB7iThrWZKri/p41zVS3EdA5TxX+SEY8b/Ad2nJVh3lMB2i532plIlHsWNJT95TWEc9Dt18Uayt+PVTAC
 RI8rps9T
 umiyWgNism9eVzwzEx8vGr6t+oznErrrKSiQ6MwzRZqmRf7tlQfagBiIpger/B8+G++482wcTuFO0HbEhv1gYyD76clccX/vc98jHwKwXgTUA12jll+xg1xBf8MHMUPsYCLyqAnciMCssSItnyBRMa+cnWJg3jlXuRDMJT29wVqOX6axj32kmPwsAXY+MCf2zO/48C/HnzyN7AK94peVqjOTO9mDfpcwo36r5l3BPLjKWxcTkYoa4nlZkbOe5NfzlIfYfUdvmxAlGt1GQljhF97nOecca7cngMt/4d6YGTNBc2UJgg1kAPHhd/zRdnfT+ZmtJRzCB1WAxNKrY+MZXDdjR5L2qduD+KS0XFB/2Sx8OhkV3UOFriY80Sj8aRmOf62Xe5WjHE7QE6yjeFwYia3VnE5cYvOsJMnjqk8IWi2vUAibI1TMrGEnrA+as+M6MsjK8I0Fn/M+P6WHO/Rr35UkmrlJeFl8sSmfZWJwoUKVFgZVtWjK8v3gJOuE8uy1m+xe5GAC1mZUBvTqDV/lOmWADJwYExuVNw/+vdh8gAGU+hC59FCPdELU/QUrjvWW3FqI65M5kaUsEYM7KqiChdW8zzjtJVwwIvJWgupDT/y6WWP83giAOfxSX3fYI78otT6MznST4Zv0fPJE1L7SP0a6xnZtDW4+WaCjUhy+hqnUJ6eULDnxYFNSeTg6z2fLv+BBET0lzut6FMl99SCdp0SjNMVxrl0KAXmM9SnMW/HS99Sci8/K/QvxmMDWT8idKdisqTQwKj80B57g+9LCmjfjQeuN3bsA2g0HgFXkSYJ1aTmnnLNZDaXRVfg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] swiotlb: unchecked overflow in swiotlb_align_nslabs() causes
  div-by-zero
--

commit f524b62bf8a78a4441e1ba25d1d644f0a7bfe4db
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

swiotlb: Make rounded early pool capacity allocatable

This commit returns the granule-aligned slab count from
swiotlb_memblock_alloc() and uses it for the remap callback, pool
metadata, area count, and subsequent pool transitions and teardown.

> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
> index 9df16ac47c44c..32908a559bcfc 100644
> --- a/kernel/dma/swiotlb.c
> +++ b/kernel/dma/swiotlb.c
> @@ -329,6 +329,15 @@ static inline unsigned long nr_slots(u64 val)
>  	return DIV_ROUND_UP(val, IO_TLB_SIZE);
>  }
> =20
> +static unsigned long swiotlb_align_nslabs(unsigned long nslabs)
> +{
> +	unsigned long bytes =3D nslabs << IO_TLB_SHIFT;
> +
> +	bytes =3D ALIGN(bytes, cc_shared_granule_size());
> +
> +	return bytes >> IO_TLB_SHIFT;
> +}

[Severity: Medium]
Can swiotlb_align_nslabs() overflow and wrap to 0, leading to a
divide-by-zero panic during early boot?

Neither the left shift nor ALIGN() checks for overflow.  On 32-bit
kernels, passing swiotlb=3D2097024 on the command line causes
swiotlb_adjust_nareas() to round default_nslabs up to 0x200000
(1UL << 21), which wraps bytes and the returned slab count to 0.

swiotlb_memblock_alloc() then passes 0 to memblock_alloc() or
memblock_alloc_low(), which returns a non-NULL pointer because
memblock_add_range() succeeds immediately when size is 0.

swiotlb_init_remap() propagates alloc_nslabs =3D 0 into nslabs and gets
nareas =3D 0 from limit_nareas().  swiotlb_init_io_tlb_pool() then
triggers a divide-by-zero in nslabs / mem->nareas.

Checking for overflow (or rejecting aligned_nslabs =3D=3D 0 in
swiotlb_memblock_alloc()) would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D37

