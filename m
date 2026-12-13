Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DB6E606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 22:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=PxPg2FZr
Received: by kanga.kvack.org (Postfix)
	id 0C6476B00EF; Sun, 13 Dec 2026 17:14:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 09F1E6B05B1; Sun, 13 Dec 2026 17:14:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED0186B05B4; Sun, 13 Dec 2026 17:14:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C413A6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:14:02 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 22794C01DF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:14:02 +0000 (UTC)
X-FDA: 85540363524.04.4114BD9
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf01.hostedemail.com (Postfix) with ESMTP id E799140007
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:13:59 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=PxPg2FZr;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf01.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797200040;
	b=xV7x6vZj4enHGb01JO6t6QYJRpDsq9yZ2s8K9MmkUKI8ggZrLBn6pWAzCrjB+27vt+kE7V
	fLv/zr3d51XR+mininvbhmdUOWkc5l4d8ANXeg9CEnjsYnywaGjlH0WKL8QjG2/1/rwIz4
	ZQ5WVd0W2bJP79GU9hbIlywrlV7DpHU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797200040;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N00vlW5nWrv2gINcT4MON8OhIXlbRa0UddfMZhV1z9I=;
	b=aM9oz9gWDEiB+tz2VEHhFUGtHHHjNjVDuS1kX887TezEGx8eR2cg+mdVFzCjI61TGZDThG
	18qVWjwrjQ+j56sRDpi453yLD8AnDpdJx8KjTKKfbaStReXQ2HcPtrvu2JpTZ+srsfVXfb
	mLd6EF9GEAWvsqy6OpNQI137Q6I/8Bw=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=PxPg2FZr;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf01.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 8BDD840E00DC;
	Sun, 13 Dec 2026 22:13:56 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id ZbE_w4MeUoOR; Sun, 13 Dec 2026 22:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797200033; bh=N00vlW5nWrv2gINcT4MON8OhIXlbRa0UddfMZhV1z9I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=PxPg2FZrfyutpcXk0e6+X4+rw9Sy/FWAn99iwgLIhRRTtsUVFpS2YQhH4pIBOzruc
	 qQcz5+Q5viB1weppKqlbxUj7j2go2lWW+7//arsLexIR9jSS4dNm/HOhwVGOUsCuYw
	 IJQBTIx9gPUBVDLPI98eYQ4xqeangtIdym2R6EfOgrT2LYSk46BEq1mWSwFhgHI2jK
	 DB4LO6sLizhSX89ooofYE7FRoICWF8JlWD5F7hm+wIRXouatBNf7oFiopn/pMv+/GB
	 nZc2ozdiEpcwktMI1jh7vRCGeoDS+JlGrPsuEGzCCPve9meaRNLrWLlXU94jGDjAmX
	 kVozzcA/v+ZoDmjl7G9evj8wLFnnYInxc1aKJRiXo2XZdWvnsn4fC0WpTh60ONA8tz
	 23/0wJcGHiBjKdVr3HOkaNQDQ8XdStclPv8tBf7ynFwswkK1ny9dpak/f6CJs6iiQ5
	 xXWD5jnWHhE3NLUp2FcqxX4oOqvecJgsvemdIRTPOc1dVCfq0M4/Y6KfHrnH114ETn
	 eyQE3pAdZe1zI0/DYHPg+DLaPhkkQHL2jcTqVbQUuC10zltbgdxZn78kAR+qPdhM1g
	 D2MvIKPwCNxH9Q54ZgN2dygtZF1peFLXGWFj5/3xnlqRjBFb7bxRvvOU+iP+1wW7Ky
	 RM2JZGwlscYpMHBdF9/o3zf4=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 345F140E00B8;
	Sun, 13 Dec 2026 22:13:10 +0000 (UTC)
Date: Sun, 13 Dec 2026 14:13:07 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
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
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261213221307.GKax8YczYovPlxZEIw@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
 <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
 <yq5azeu9e7jt.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <yq5azeu9e7jt.fsf@kernel.org>
X-Stat-Signature: 6id5q953hstky7wr4fw8mwstxy5yiupd
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E799140007
X-Rspamd-Server: rspam07
X-HE-Tag: 1797200039-888010
X-HE-Meta: U2FsdGVkX19NnHZEMktIBdIv1TODkxOCIDFVGpVXSjl2xdg2hxeBy7Pr9jYPi6ASnsoBR68n7GGB04f4+b9+wl3e2ZMiNHCRbzPj8c6Q+JuUXG3G+Tc/o5OAN3JFnG5KRDFLpQ7kPPw6kUUYkI/656C9W5WSoBwunBDg6EahlP1TnPaB+J/hDbOO3zlvUqRPVxHAnMWQkKmW3LjAxoQmjOD32x351pSaTTOHtrbkFEOIusaaqdNy0qsVDxH4H5VhUPAe3U5zryz+Le4czUWrglqh/feC+rPR4VzPpHw3ogv8OeP2q8JtnaIzNXWvLjC1Ie9qDl1teCufNEOy4CE9igfoa8gJ+PF/EIkIXIAAoKDWlu7beUtG+GXVIv/N14HrIHad5BLgDA7iBa6J6N0CvgJRQsqe8XyKrIYhEBdOHB5L0/cnGYKVexa6N2SadqObXyxPxnQn++meN5kQy0oLmbZCoIwAKfmb5g+qYfQofGb9+CpYwn/JmiyksMG6x/u2v6A/6qut1cSoH3JblEUZj1ch8CJn1bD+ncT55OkZZ/squIIKXIR/H8s87YlNRTjjUiEd7SGjw+oCP7iIETzV9Vn8y06f53PDVTeyqB7MLZSga5g/QPxDtvk8TrqcLf0ryCDKNSVncd+BvWGomewvwGE3tgBgtzkbG6tYncJ0LLCdYsvvHUPaWK8US5bECPoxSQlrI//4IPKrY5/kYwzl6+9UdAyYUky/ATdEsnrCflOGs6wKjeRCxMuUbelsmLVYgThmh+1IuFl/HNxtpbxK/NVhVNUxWPkak+V+SNcTk/eBP+qXiuY1J30TxZx8nrGOfCrWRv1nE7XzYLWQubDE+ZnAu+Cm5bLHhE9Z38bRocNnHvA4qvnq6vQpNS+sTnlRQnRuDGXQ1fA9OWinh5EmhGCc92un7fEAFodlpXR6UKPr402XdRxfQ6HJdFaV3PKVfhN7O7Ex2gNnN+FFjAu
 pibFbPHS
 9bzWzRBuRxCUvH/lnDJBFxG0eRepHpPrJfHvQyryEW+eC7tyMWNQ2sqpJ9aFsHIggxw2jteSRV2RHQYEqXmucjxw+Bow0lstnGJ1UAftrEemMdG1AvMPPs82sgFeZYP5IO4J8qDLUxrYb0CrKC+RU96k8tF3HaqruhD7MQjUupzoBISSS4pUnnJnesLZGqNh0/p6ACH34p61Y4mxRJQmdwl5Ij6QKHwHAGvIHpjN9r4nx66naESLH3LVRv5nqD++0UTx7j8WWMffn2+mbm/h7HMiV5Kh3osI5YLnSqMkyWzcNY+llyr6K0jkjlsylK5GA3C9iOMh6rDCsmFA8ZZ2TioyVw2b16eT3C2G/tIV2wu5Wb3xNqXnn+9y0QhOAhp6a4DQcncuW5+ehWfCPFRJg0ShbGZpPefrQMe8yCwJcuE7fMGMPgI3IcYdSjIIrQQQxWLngwjJK7oJq4dgHrLF/UdV4SfMxg2A0MAfdYVkpzGHbpCYXAryBOxcMIJmsj1IbadTkLrsdT7dlrjo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 05:06:38PM +0530, Aneesh Kumar K.V wrote:
> The VGA mapping use case on x86 is handled by adding
> set_memory_decrypted_nonzero(). All other callers expect zero-filled
> memory, which can result in the memory being cleared multiple times.

Found one who doesn't: arch/x86/coco/sev/core.c: alloc_shared_pages().

Oh, another one:

kimage_alloc_pages
|-> arch_kexec_post_alloc_pages
    |-> set_memory_decrypted

now here it does:

                if (gfp_mask & __GFP_ZERO)
                        for (i = 0; i < count; i++)
                                clear_highpage(pages + i);

*only* *if* __GFP_ZERO is set.

So unconditional memory clearing is a non-starter.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

