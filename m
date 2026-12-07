Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7739B606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=VgNtHNSv
Received: by kanga.kvack.org (Postfix)
	id 3CE186B05B3; Mon,  7 Dec 2026 08:30:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 357406B05B4; Mon,  7 Dec 2026 08:30:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 21FC16B05B5; Mon,  7 Dec 2026 08:30:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E1E366B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:30:20 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5946D1408CD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:30:20 +0000 (UTC)
X-FDA: 85517271000.09.6343A35
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	by imf22.hostedemail.com (Postfix) with ESMTP id 5DDFFC0014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:30:18 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=VgNtHNSv;
	spf=pass (imf22.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.219.48 as permitted sender) smtp.mailfrom=jgg@ziepe.ca;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796650218;
	b=yownyT+JL3/uWW2bU5YZI0W2vTEaDhHfvvVlC/40nNSflLq8mEoQbM8yBU6qw9hzCvDYhG
	9DjRvquJ3Nl51zZQ5rdNwWhvNA21QrYOrl7DfCksu5s+2x/+vpBLJtybupe/Cjav/4HPhy
	mY5VAM0140Kz5TA7d5Md7h4ot6RYbFo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796650218;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=;
	b=ARsWFhLQdD7dnVT3qf4OEBMoyRcigQn5LFLQBaEMTN7Kd81Hp4zc3O0wVw6KjzocPXUV02
	BdhhoY3egY3sR1I0LauRdGxaj9kUzleYI8Av6RVVD01DZh5g1hLZNTGt+TgFWugMr0SYam
	qsNQV7NjKWzFGg1IgKS3GE5jxqWswcg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=VgNtHNSv;
	spf=pass (imf22.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.219.48 as permitted sender) smtp.mailfrom=jgg@ziepe.ca;
	dmarc=none
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92123971d1bso31603596d6.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 05:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796650217; x=1797255017; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=;
        b=VgNtHNSvVcFXgcNEljGLSMYIPcZbw1X8lenkc8RP11wSevUQF5F663lOkxNbpV0mqw
         qV+4PbWvO9RMmQV5BfwjjudcHxCJBD97HYG7REQZn/fOURWTTDJklEOXxxe5F5UWKY4H
         R0IummYS6kC9IJTC8blwOva8hwjdSeiKmhsDGysoEtB4KiZD2x0Z6hFoq0s4abfYc0ro
         0qB+7NFrzm/pb6nrBFLiu3RXgDAyhQuJCvt5ibjh8Jfbi1wPCDrsidANas0HIZjS6nTn
         pWZy5xaS4Omcr79yha606mWRYvJHMZOLho8UBW/0Qt34rfefLiVZ2Br4B3Xb1389eDfH
         8oiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650217; x=1797255017;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=;
        b=HnZDgB83h2vI697McjC6v9ZIpNti8fkTI/8ksDE6023e754nrXILuiktxu+1sFG2UH
         M2lOiOdyVvlVgyxjC6EsgJpPhh248Yfn6g0g5ZdAskR/Pc24YTGmfIeWF035qp+PxSCU
         tEMOy47Zu9WsOiZlXAcHdQ2SJzhEYdMOU+mSZ/rcTBWhwpJb0Xs560l+T8RoufRrDcKp
         3GGV94NdMa9bWqQ3mk94oCoGyQu2MybKRoAdi5Lt3QwHQJkqw+equv5WGdoTDXodcgrf
         WAdFohJm6D5ZjsKO7VyrRvQNm5ftNCtzmcF94zLbq2CEilTPnKJgbahqWDBm0GyniWYA
         xEZg==
X-Forwarded-Encrypted: i=1; AL+hErH6+pj07Be/XyizzaRAJvNDAyt9ii7dkpdsve6cPs1hByBtM9imZhVE/LIsIPw22HP9rMBjBSSvMw==@kvack.org
X-Gm-Message-State: AB4q+uFzFFCYRd5CWCBtZ7x4LrCRJS9VOSwlj8gO64/4l9CZihl1iM7w
	Ywhe1iYw15iC1i/FJgllksOex2dwyBNADHpnmPbxtk1sqbReLYceiu+ZhekI1Wrrhvg=
X-Gm-Gg: AZFdTZdWDjt5sDZ1nLgqKu1wjOJj74wCLevOqGc0ARJYg8w0dJh5JqonT5QahhSIpeL
	PQLF0LV9NoPzBpPZENk21mFtlT+8mseE1HqbIpdV7JgmQUiWyebcGFJr3k/W46lhw1Cgb2I3KUy
	cUAr04wSvCOyZUAnhae6RAEbzWgyfqhdeakIqS96i1Yn9fLe8ByfrBjP0t8ktFESKsR1/+G8aEO
	Yd5EMwmIay+rOAhYIZATjocLHarfuclIqd49z1PtqMJBA2XkzXHqag71HyFDEITJZ/lyFi5qdUM
	UZFALGwwfP8kMlgRhpoMenyD3WMn1MZ/tUNIQDomd7Hm/i/cK32jZsdIB0Ym6lVjF8a8GgXgWV5
	O+6GKIhk3SlCBH+wdSBP4xQcaBcoKzcee8/7cSGRl/KBCq4/th8IpvPtMaddOJKAAyL7G/FcPM1
	saZS/rzv+5sFFLYnNdK4gXLa7vfop/R4ATzUoFdto6IRYTQKj49vg4ZqsH7a6iOjnhOThfvxRX+
	XRaw8xpgIWYCD9Ysjzv9TnDT/kKCttJg3cAVcNLnnt3wRYEULLjklCiS6znX25AVxwUKkdl76EH
	eynm5zXmhUwAAes4u0gk67QwVI92s4teLTaMrDGuf+UTvpc6XJpYMJbUCZvmX3ICi76KORiiFK6
	WCGsNoT3n
X-Received: by 2002:a05:6214:2507:b0:921:2e36:b781 with SMTP id 6a1803df08f44-921e244fc90mr159079856d6.16.1796650217258;
        Mon, 07 Dec 2026 05:30:17 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b8282sm90185036d6.45.2026.12.07.05.30.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:30:16 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaYnH-0000000HYyF-3VCd;
	Mon, 07 Dec 2026 09:30:15 -0400
Date: Mon, 7 Dec 2026 09:30:15 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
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
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
Message-ID: <20261207133015.GL1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <20261203153644.GA1074888@ziepe.ca>
 <yq5aa4mhterq.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5aa4mhterq.fsf@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5DDFFC0014
X-Rspam-User:
X-Stat-Signature: 8g8hx6fu5e1qc85qt6qs3x44qghg3rde
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796650218-51379
X-HE-Meta: U2FsdGVkX19ckjuCeUTm4rkc8harpRG4j3Hc0b4FzKZh6zKx7+Poz2f3RJih981Ok6plXVSW44nPJ/Dxu5wDO8hbK4omrdhpvq0JVRoKcTwfiAPVX8HvIUp6goRkW1Z4o8htckk5yz2rk1nlOdohJztURx9AP1sfSbqnqxV2CTJ8Hy/Yi6r5gKKxVmOPIOV8A9xbv0LPoP94gkTCGmTqHqY/VrQqmwvxqejUrk+S8nEc5OFgAWRcfCW7ePxnyISPZctty4hSbDjah+grsPoanx5/gXOhPKaqhX5Pp0GD3fhQSrhnbOzeawE3dBHgJN4tEhv0bC68plOWpL3Sqir6oDD7rkJsqF+tJtNCwaWOiXa4TX8nB7ZBRp5rSdRaMm2rZgfiJ6tr2yv72fYATxzHWgDFxKogrPZxbDs1eV7/m5JXKKHGcMhQKACz1YStO5eKs+sl/RFHCs+4RKh8iX3y58ZgpZzCBR/e0RMIggXdbXCVMwp6xN3B/vo8y0uvLDeKnNzOl8hdRw8r/4b505Ba3mun9AOOT2K8KS6DZTJw4NFqzdswc0iwSZrpXmDjMqZofLvqfoxFhS0kftzAd4wWSEQu9MoBC9VzhKZ2zNJxcN52M4wVjN0qaVRAW/LF+BrK4VTQShD10WaEC41bYsKJQAE9MmjmwUS2hjjtbq7hbc3LMMogqdo42J8kyut4H4VPPuak2S23NMUKZf0pIIX6tXlzt152M8OpEuYwTTlYHZ70kHQ1CzFFgUjTPTY5nrihTiaSEM5cLADZYKyRHMtC82LKWlUdvxS98lf3bzWgv/Izks8HSWxV2MY/SNlEgVz033d2S+ysxnXeRgncA3IRA4HCKWDQf1HWbd4dZq2X4sb6T1lMxiIndrOKXCKFt7v+nMwXi1ogjt9Glp4tcZELMIZoNc9Ri6aq5vrkMcN+qlaAxC6Ja30dFRVidTRvcPLuyEgJN0tSgc8YXYuFRQh
 Ao9uFDG7
 206CnHsYClAwlpJp7HPutv+c1c8smsvVPmlm557jG9ktujdNBgA/LYLFXuKOdeJ0uAzU1XWsYJA2EOiK9GSnZj406mxTt7n1i7iNiTm84K7Z3X8UPhUHHJLWLeAQe4v9dXTN0qI8hqwRNtZEwZA9GOL6+abXSgeOO3CFCuy+DHLzFpM5P+Kop/uFZMuBB0UEqJW9CqfK0P7uOlaXM8Pa7ZdyO/+E/Lzo8xhDvtw+v3rb7JSvJncQVjotEH5+zWjjF+hynvBQsiZTCgTYj/rZjYricsVLbodY7FawRnMIJzK19ZujG+kV0DVO40w9faoTb/87J5n0OAABZ2jJoldLfcCOhnCfM26rA7ZDYMFmm/sRe45DQb99W26IcexnyfiCWCF3hWSAXWLwSZvXC7drPNrNWP/zNpJtYEWxf6h+ECqtw9eepZpDZ7QLeit1dQuVOnV9QXMbCJQCSrWGLE38aiDmWFw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 06:43:29PM +0530, Aneesh Kumar K.V wrote:
> > This helper is quite close to what __dma_direct_alloc_pages() does, so
> > perhaps there is some room for further sharing in this twisty maze of
> > allocator paths we have :\
> 
> I can make that switch for the atomic pools. Backing memory successfully
> added to a pool is never released, so we only need to remember whether
> it came from CMA or alloc_cc_shared() locally, for pool expansion failure
> cleanup.
> 
> For dma_direct_alloc(), the allocations are freed later. On release, CMA
> backing needs its size rounded to the sharing granule, restored to
> private state, and released to CMA. Buddy backing from alloc_cc_shared()
> needs free_cc_shared(), which restores and releases the entire
> allocation.
> 
> Even if we open-code free_cc_shared(), the backing sizes can differ. CMA
> rounds to the sharing granule, while alloc_cc_shared() rounds further to
> a power-of-two number of pages for the compound allocation.

Just like the normal allocator this should all be hidden inside CMA's
API and not leak out.

Since the CMA free takes a size it should also be able to compute the
matching rounding that the alloc did.

> To use the same size when making either allocation private, we would
> also need to round CMA allocations to that power-of-two size. Otherwise,
> we still need to distinguish CMA from buddy backing before freeing it.

? We already have dedicated free paths from CMA, you need just to
trigger a CC free in all these case.

Jason

