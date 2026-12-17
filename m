Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5EE3B606A320
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3pDbojm
Received: by kanga.kvack.org (Postfix)
	id D6D196B05C4; Thu, 17 Dec 2026 00:48:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D445E6B05C6; Thu, 17 Dec 2026 00:48:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C81826B05C7; Thu, 17 Dec 2026 00:48:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 686346B05C4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:48:09 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id F122EA7818
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:08 +0000 (UTC)
X-FDA: 85552394256.17.0FA3F00
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 4DAC480005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:07 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A3pDbojm;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486487;
	b=wM4qdoQlMwLeg8+YQNLXD3tQKZ1jovw6b7Pth2E55qhwi7QdJLrVJpquz/8CpIqijw0RTQ
	gkvTCA8oCsKXxmg5JWArt9S4XvfP4w97YLfzWxqyW/HN+Tn5wQy31szOjQE9HyV8GJwNQS
	yXZldyscBIVI+Kt1ORWnbVFEQd5H8C8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486487;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PhOPVvNe74w3ywKW6M3A1qHRtygLbs426PlKXWohBa8=;
	b=Ndr9pzdpN+8OXwuZCzRT7yYRIVMNSOHIFRIFWBFbQBZ225bU/sH5a14U/qdvSBXpV+qqjq
	lcaMsFepoAHRy6xMoElqo/hlUrsBfgxq1sTw2Zw9LWjufWeXDzNWrjFkCGImrOfz8h5pfK
	dZj+rZmREYbrWdt3rVAVdStE7u04wcU=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A3pDbojm;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DD6FA61FAD;
	Thu, 17 Dec 2026 05:48:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 162FC1F01567;
	Thu, 17 Dec 2026 05:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486486;
	bh=PhOPVvNe74w3ywKW6M3A1qHRtygLbs426PlKXWohBa8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A3pDbojmX+F9BVMlTSDXp+QW0qB5LKCBwLrMB1Hsr9AFCyRTdM979djmA4b0IPNF1
	 KGPBnTM1ljZKDXi60WbhL9yRP54qdcLFVHjnMKfXmP473fAaYE8NTfU+DnV4XZWEHv
	 Fb38xUaH7TqPt7t4EeIslHwzDN8V4Ig3zZFXtV21VInLFkTnwnlYhi/oDsaiGMmy75
	 pY1WR2BlujnDzqDaOPDAnCXJtMQaGJq3brfWwVm5yb7azzJc+S4Rd+pmfDiGD4OSNz
	 ZnEydDccUNu4aDskNuavs8WV84RgPddolTUvOL6kc7ZEcHghbY1YW62Yt/fu9weKNP
	 zZxrmfpPk5MEQ==
Message-ID: <sashiko-outbox-274554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 28/37] dma-direct: Use CoCo shared allocation and
 release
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
In-Reply-To: <20261216053807.127524-29-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-29-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:48:04 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 4DAC480005
X-Rspamd-Server: rspam03
X-Stat-Signature: s9rb1i9jephh4abmyxbwardc3cyp4g9t
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797486487-939460
X-HE-Meta: U2FsdGVkX1/F0fc4MIgtmaT2NVCXskFPc0ooGFQGgdsZwCSqytV79DzJc3e65f4XqfGTVRTjoKQaDhO54DvNNH2gjKiY02QUupQMl+bGcZZ48tJ+S+r4tHoSJ/6lO0aOyj7khHOMRRFpu/5sVyKI1t0vbBkzUIsXzZe5wx1BEirjzdQ+uaWLra0QnSq+5bbtvrMMnJAGKAf/T0xmh4dqleIkrvTGuUmOlHaQ2PWSzWrUKNjm1aDHJ55lVDRvaYQh/zD+FB0lAd9JBWxqCKp1XOzKMWvASAhWFHZF94/sp7jH8qR/zLQrnTjCObYC7xeV8yxQQpq+EfYa18MzuTVloPlxe7H5Q2fWvafOGW4Dy7eVmAOqf+Eq/bmeBEer3I4w3HgH2pQy9YxWNWpFybBxpSBAtLHwcFD/85929HJNsqloUaF3Oj0xn1YsE5KYP273dJavYUSVCuupZbomWsakil43ReqAwPev05yBE1K6nxteR3G3UXkdJHwK52DsuwWJQ7yUFycKcq/TbyXTQ0c3crxJUfbj6UKlCdWJe3jppjfeYxMNUHWLia1qom9s9GKVPjVDfO12xPAYkAVMvZSJ0oRYn/nTr3a+5S2NFeMOYTy4W/4LxZWUrfNvDjv+wgXxKPp75AjyL64FzAYOnz5J4TEo0xwCRMiLXkNzn3X+Z8eh+3q0DLFBp1ICMqE5Hv7byVCfqBcrkDnA4vOZzXGUIBT18vdsKPujomrqzx+EkUWU35IevJDukZzxNOaV/awSjRXGc89MljhqF02PsyiLobhzEOI043gdLOHkIR6Lnjv+sjGd5xwllvxqfE2uDawu6jsI5gND+EGPj7QuB0/neY+zXCz+7JKYLBELEBaTV+2BQqVN+thiDrnsci0CE6Tq/jZYjrvHHOk0r1ECdJdj51FuaYXrpOTSDYnVPlUE5q+DsjchQjgkZzVB4h0I/WCjvAsQFay/qA+hE/WiOcd
 0RS+ApRS
 CibVlNUmaj8SY1+cCcVCxCIfIYxsGlq/OUFBJxgBaMYIK8rflRR6PguhJAGQFRi4uFMQUOVDc3Qa9vVZCXuO71sCCphuDCzAoYnCaGaaj6ZR6oTxRUBOcy/LAEiBU0KD5sdhrRLGbKSTd4yOGrr14iBnnYcdY7I6vEJFYraeiOxY1zqhudCuL+dZP1owtya60Y7mnU1GbxnUHZW0R775Yum2ePUk0mhsVXkhZ50BoojBlW6HS2/rkl0qeCh5gczITu8OLu9gU8rzq/AC+jldcClXa8nGYFUDilERMrWcy+GQMQgemjCWBgtTjthYSrPUw5VAMOUZyI/1XAUHbC3taADLndC2w5czQoO501RuO+dZ9tI3mcdiW7wUsumoBnxAb8lNhw4SRWrCe4wM5pP8TZGNSNb0q9oM8Q9bN+oCAgANh+YTrw8dn3JGJq+Z4sswmzo98c9W1IIDVlvw3MJdkXoOvp1fOA9frmB97qrNei2G3wNtM5DFG3r6Mym1aMxbHdfbOR7F1P0gdQUwCVt96T4dbjMORaBOosgL/CfBm+imPIo2SPJmJg1fy+Hb73QaFb2KhS7D6KN8+kwxlQ2EqRtVlM4Vr1HDTos3ALGEWTsbe5cwF+JsgSYsxCGtPgxgchklL42l414xMDy7A05/+rr/W1uxRo3L2HFNLiFkdjhL6Yqah+xABgR89zDkl0nEITMWUzsYjCkJcvS9FFngZGxRXnTIoYkyhesk/NbSN9KE21goAH9skLgSEQsVgd03wxBNUJt4RqW19msrIfDKN13b5lhV1BfCWOahIVyAArUC/EdJGAkM8HLxalQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dma-direct: speculative CoCo conversions in
  __dma_direct_alloc_pages()
- [Medium] dma-direct: power-of-two rounding waste in
  __dma_direct_alloc_pages()
--

commit d5fc37d4320c0b42953550b222362a93d77a5e4a
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

dma-direct: Use CoCo shared allocation and release

This commit switches dma-direct shared page allocations and frees to use
dma_alloc_contiguous() with __DMA_ATTR_ALLOC_CC_SHARED and
alloc_cc_shared_node() / free_cc_shared(), removing the explicit
set_memory_decrypted() and set_memory_encrypted() calls from direct.c.

> diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
> index 16c3144004ad5..eb8612fa5b1cd 100644
> --- a/kernel/dma/direct.c
> +++ b/kernel/dma/direct.c

[ ... ]

> @@ -132,18 +117,28 @@ static struct page *__dma_direct_alloc_pages(struct=
 device *dev, size_t size,
>  	WARN_ON_ONCE(!PAGE_ALIGNED(size));
> =20
>  	gfp |=3D dma_direct_optimal_gfp_mask(dev, &phys_limit);
> -	page =3D dma_alloc_contiguous(dev, size, gfp, 0, NULL);
> +	page =3D dma_alloc_contiguous(dev, size, gfp, attrs, NULL);
>  	if (page) {
>  		if (dma_coherent_ok(dev, page_to_phys(page), size) &&
>  		    (allow_highmem || !PageHighMem(page)))
>  			return page;
> =20
> -		__dma_direct_free_pages(dev, page, size, 0);
> +		__dma_direct_free_pages(dev, page, size, attrs);
>  	}

[Severity: Medium]
Can passing __DMA_ATTR_ALLOC_CC_SHARED to dma_alloc_contiguous() here (and
calling alloc_cc_shared_node() in the retry loop below) trigger wasted
private/shared conversions before dma_coherent_ok() validates the address?

__dma_alloc_contiguous() tries dma_contiguous_default_area even when gfp
has GFP_DMA32 or GFP_DMA set.  When default CMA sits above 4 GB on x86_64,
a 32-bit or mask-restricted device with force_dma_unencrypted() converts
the CMA block to shared, rejects it, and converts it right back to private.

Each discarded attempt still runs vm_unmap_aliases(), cross-CPU
cpa_flush() IPIs, direct-map splits, and hypervisor calls, turning a
single conversion into three or more.

> -	while ((va =3D alloc_pages_exact_nid(node, size, gfp)) &&
> -	       !dma_coherent_ok(dev, virt_to_phys(va), size)) {
> -		free_pages_exact(va, size);
> +	for (;;) {
> +		if (shared)
> +			va =3D alloc_cc_shared_node(node, gfp, size);
> +		else
> +			va =3D alloc_pages_exact_nid(node, size, gfp);

[Severity: Medium]
Does switching the shared buddy fallback to alloc_cc_shared_node() regress
commit 641a9b9cc697 ("dma-mapping: use exact allocation for DMA pages")
for non-power-of-two allocations?

alloc_cc_shared_node() allocates a compound block of PAGE_SIZE <<
get_order(size) without returning unused tail pages, and converts and
zeroes the full power-of-two range (with free_cc_shared() converting the
same range back).

For non-power-of-two allocations hitting the buddy fallback (such as with
CONFIG_DMA_CMA disabled), this wastes up to nearly 2x memory and
conversion work.  On x86, rounding a 33-page request to 64 pages also
crosses tlb_single_page_flush_ceiling into a full flush_tlb_all().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D28

