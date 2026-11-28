Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 714FD606A323
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 16:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKWFooM/
Received: by kanga.kvack.org (Postfix)
	id 344516B05B2; Sat, 28 Nov 2026 11:40:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F4CF6B05B3; Sat, 28 Nov 2026 11:40:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E3986B05B4; Sat, 28 Nov 2026 11:40:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 91E4B6B05B2
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 11:40:02 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 91777A838A
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 16:40:00 +0000 (UTC)
X-FDA: 85485089760.30.E1A5BF0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id E517780009
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 16:39:58 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nKWFooM/";
	spf=pass (imf02.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795883999;
	b=KP8hEvF2OXeWr3KVoiOM7i96XcEfIGTBR8pXG0dunWZtuzh+Vs2SlLsc19TywivXP5OiVG
	RNlDndhYqS8QLK80Q6MPqY4FHwLLfVckpqRuAzVFMAkV7reYOh5ZMI5zZuJp4YNFrqMkFV
	+v84nt92IhphA70sMQTotzdOR+9l3zg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795883999;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xmj5oVcG3ZMhpzMx9V8DGIeVZkPO3QyI7dk0nE0g6aE=;
	b=fvX10qv1SpznT0h383cGFA3ENTfMD+JTL5CmGFFtf6wTpy4TAQCIVebJCFRokIEvJ0cFmB
	RIBnhhKuSCqDdkc+KP2kIA8F7DcfmjSBXBkR3Ezz0utm4Vjiy4NDF7vOMDW0LJiHOk0hG6
	DXRXLE2gR3N3hAN2pnP50SRQJoB/VJQ=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nKWFooM/";
	spf=pass (imf02.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CC1E542336;
	Sat, 28 Nov 2026 16:39:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02CBB1F00897;
	Sat, 28 Nov 2026 16:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795883997;
	bh=Xmj5oVcG3ZMhpzMx9V8DGIeVZkPO3QyI7dk0nE0g6aE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=nKWFooM/99UZc3nMM8dhy5+pchlXWnzblw1BIM6mYzA6LTHOSU1sM6pPviNuuKekm
	 vePaUIaCuvueIrLnTbqh/J2MJIcNTNBrLs9cJYrksU+kvs4gQjhSturwzYa+PRYUq2
	 DHlaQAG652HC86XLbpu8HyPnfJofUYY9RiolyqAAZ/MIxYtEZpqx3ZrO+UrD4g1DUd
	 YG3NPHT0j/s1Jrp1TsaRllREXrcilKBhiixEJmB2a56KiYGCua7ZBpD3EJN5NSx8MC
	 5IBTRkRoo4l3SJtgZGTZ91399ktjQOeTGKJsFHvU1K7WnXhIQ7ZpfTAY5uWu27O8Ge
	 LQn10Y2qr+zug==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Christian K?nig <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Will Deacon <will@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Brian Starkey <Brian.Starkey@arm.com>,
	John Stultz <jstultz@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Radu Rendec <radu@rendec.net>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	"K . Y . Srinivasan" <kys@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Long Li <longli@microsoft.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v10 04/13] irqchip/gic-v3-its: Allocate shared tables
 using CoCo shared memory allocator
In-Reply-To: <awhVoDXluqpncgcd@arm.com>
References: <20261116091137.94252-1-aneesh.kumar@kernel.org>
 <20261116091137.94252-5-aneesh.kumar@kernel.org>
 <awQd81MwZqi55gf8@arm.com> <yq5aa4mybbmv.fsf@kernel.org>
 <20261124134621.GI9566@ziepe.ca> <awhVoDXluqpncgcd@arm.com>
Date: Sat, 28 Nov 2026 22:09:33 +0530
Message-ID: <yq5ao6b83o6y.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspam-User:
X-Rspamd-Queue-Id: E517780009
X-Stat-Signature: 1fxhr8u93jtza4s5an44a9a936hxxrhm
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795883998-796029
X-HE-Meta: U2FsdGVkX193oynqWoBWQ8BkB2fzN17Ha+IxxGyaIT0OtNDekuuGDsY0rGozMpgrrnZcNLZPEJUDXzAe2b0ihmClQ1ZIpxItb/DUmkt3ZkjFtL5TrJV7dPk5kvNaEQmuaiM7WOTGsip9s/sS+bwC07Yr+nayQjsPPm1JIS7VZbT95X1IfpxPSMgrDelm8Zgh4BQ05lO6TWo0fKpiC6hIthnWbNf4Biy+RT4m+cN13gpL2DfP+Cr5wGLApaEYDoh0BLfsXYKpqpQOUbRUmBRz/ROTI8J5L3uyM74XA5py42SBGT6LQ/POXvwOGbIj5dYgvCF/0qvz2ExkhxNcELNMUdFk/jRbZKQ94X+/DQ7HTCRLyewUZYFx3JFmJtRK1DIt2UrLNa0ZS97+WRm7+zIWOcC08h5/hNKUIYx94+juzjUcNf62qx8GUFCgaJQPk9JTPHSGmBXmEraQ73ZO4V7NxEBQobHDE2fLVKQVdiUVnKH1zAULMHYSwFn1bKNBOHmkjc4rFyIpyKlPaJf38bGT4mlIbrE+LSw4JGB8bp3OZZ395Vbd0puLO4KBSh0v5PLvrHTTfMuRf+veFwu2OaXWb5QG7MzN0u5fdKaC13BNiiVZhFCYz62o0j0CKl0rH1taToubYonL3BPaDcTobVSQ+HQbgEfYGLPtJqS35pbGMjOBj1q0MMbVJxrPABuaBkm2NnSr80lltrgYGFH5yU/MVsYF0YTL6y2fbu2r4d3xRyUc8gN+1PRFyPJRqSO1P5Md/XlNvnY7aPmesl1JZ+OQlH2s29cADBbgb+jqng0859yBkcudIXF5JrzDTdQsG8OxGFBv1KqHdzibHCknwaHQESlO1bGp174GV8VCKSUId89AMBE5cPCrZmNJr2Nxhwo4l43grcdReQ+sMvKYR31urqILWVNLPnuPEJNNz9oXBwsUpZnbNYYWOw8yL43CihBdwCMaBzP9LVrthFCttsv
 WZBHJ0x2
 6PDzyD/AJWRkzCmPKnmu+zEDMt4ljkNtaqZikDxPGKDgf7M7rGYvYQva0guLL9lX1LrAghGYMC/JIF0po3jKaqkpCH/6UsivlEsDSYBV0id82o8eEMVN2sYCJIv9xRh9RjXWP07jqaTPKZCXnwm/61qZFGwqODhQRIrJPjSja2DqWk6L7qZincDlSug8HO/Nsaj2Z88cUHdM+O9Cpk2sy6ig1Et4U3yoFB8wJ2B1lgMC35gUKwIXFyd5ejAv71JFl4REtk9c0LRWEzcA1GbYBZh40H8+90eKToMT1JUQ428w1hogQzBoe5CN78qTMKgqwD2rIMoh0rILirV3b6d/C8X/EwSMRXZn7OLvy8Xnffh/tThW8pB/Niv2qmVGDx5i+YsQELBp+M/SeW6tASKB2sPmzY4fs6Oz//vm/9TQxGKAdLrN4/MYJA406ma+l02QdPM6GImZC1IvjCsNpkP60wgVbw6EOYFiDeVmN19/jSklx0VxdmXSsAH3gCKrrdyHvDSxDHoJ46hxmh9HiYMmxDl8RGIMaLmrKZRvkg7umaq4/kh/prY0Fqmr1b+X8TXmIfRUL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Catalin Marinas <catalin.marinas@arm.com> writes:

> On Tue, Nov 24, 2026 at 09:46:21AM -0400, Jason Gunthorpe wrote:
>> On Tue, Nov 24, 2026 at 07:00:00PM +0530, Aneesh Kumar K.V wrote:
>> 
>> > Taking Jason's feedback into account, we could have the allocator
>> > request compound pages and recover the actual allocation order with
>> > compound_order(). That would avoid passing an order to free:
>> > 
>> > void *alloc_cc_shared_node(int nid, gfp_t gfp, unsigned int order);
>> > void *alloc_cc_shared(gfp_t gfp, unsigned int order);
>> > void free_cc_shared(void *addr);
>> 
>> It probably shouldn't be order here, that is hard to use. Just size_t
>> len
>> 
>> And round up internally
>
> Minor point in favour of keeping the '_pages' naming and order is that
> it makes it more obvious what alignment is returned for code that needs
> it like the ITS. Otherwise we can just document it, I don't have a
> strong opinion either way (only that it's simpler than what was proposed
> earlier).
>

Thanks. I'll keep the byte-based interface for now and document the
returned alignment:

void *alloc_cc_shared_node(int nid, gfp_t gfp, size_t len);
void *alloc_cc_shared(gfp_t gfp, size_t len);
void free_cc_shared(void *addr);

This leaves room for a kmalloc-style shared buffer cache in the future,
where allocations could come from already-shared backing memory. Callers
would request a byte count without needing to know the underlying
allocation order.

For now, the implementation will round up the size internally, allocate
compound pages, and share the entire allocation. Will add this to the
kernel doc?

 * Allocate a physically contiguous block of at least @len bytes, rounded
 * up to the sharing granule and then to a power-of-two number of pages.
 * The physical base address is aligned to the full allocation size.
 * The entire allocation is shared and zeroed.

-aneesh

