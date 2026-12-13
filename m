Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AD34606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 06:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYKxaAGB
Received: by kanga.kvack.org (Postfix)
	id 705C66B00EF; Sun, 13 Dec 2026 01:03:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B79C6B05B1; Sun, 13 Dec 2026 01:03:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 580816B05B2; Sun, 13 Dec 2026 01:03:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E71816B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:03:47 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 747CE120D3F
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:03:47 +0000 (UTC)
X-FDA: 85537918494.01.811C405
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id D2957A000B
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:03:45 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JYKxaAGB;
	spf=pass (imf15.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797141826;
	b=4NQ+3ra5yKET23g8QSMhLYfTOVeZPWuVWVeXLVngxEnAK3nXGfYpHVLnFw5An/ZxmaOkhW
	vCSeOt4IF8ahtlB4bFD75raZ/SRbqvvp9myBkvWHwyj/0qgn5ZeOuJ4bk9hqixuPPdgVyl
	d7G89RkPGSvuKIgg1rFPQ2KUhJ4oJPQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797141826;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rAvwSMfU59v0UskX4PSwUfvMdZIGlYHIYT+9Gfhogsk=;
	b=RgHJ+0xFr4lR7jI10J9stRkYctYBoudglt8SLk5+ipGqgP8/jGYRmNlLgdybGv9+lwDp7F
	ECEYoBYDMrWgEDR1nyCh968g6rl762cIt3tZhHZheVgLub4MUPjclVFBnV2gDTbYEFw0aF
	vHe0J39ewUii9kaFOufHwbXRi53AdTA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JYKxaAGB;
	spf=pass (imf15.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D92E040E26;
	Sun, 13 Dec 2026 06:03:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EB341F00936;
	Sun, 13 Dec 2026 06:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797141824;
	bh=rAvwSMfU59v0UskX4PSwUfvMdZIGlYHIYT+9Gfhogsk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=JYKxaAGBWn9q5hVesmAtG+P9mydKdfpkE1HU0XPmp6tWwi1m+HQHhSlB5FGShMdXj
	 mMEimcnmsURFHnYKYkmSWPRaEnHA8e1AHxR8IOvKYxszvuVNsNPq6GaYdIkS4pT1+F
	 ybw9NuyE1YBvSi0hWMG8nozZpb2aBrSRuOinCREFv5MiBHF09W+4QcUBpFMPkTS1nG
	 9rV5jd9uEiCbKfEvaVFtR9mJyhCnxAtTVOA+AML5La3HiWqR1clqKmhF/AViW6+TY7
	 wuqFYXLA9/43T7qkT+QiTdpqneuX830qym4tKzFG8D6NxvcQKFJVKWYMfGoFg7KjEn
	 VbPhI8BkYdATQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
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
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
Date: Sun, 13 Dec 2026 11:33:28 +0530
Message-ID: <yq5acxr5ra33.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D2957A000B
X-Rspam-User:
X-Stat-Signature: b1yfhfzq73h5wgmo6aickbbf9eex5hgj
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797141825-768935
X-HE-Meta: U2FsdGVkX1/bvUXpHljiiXEBKE9SSQeYUTAuWhb3wo2mH9v1lZrbzfp5NSmxNx5mflpx5xzAhC9vkRZsDS4Lms+HKBAW49n4hJnXuX7b7beFHnbHWQZIpNp21yqE0K2CVWdSIeRrCjK1LPKs4C7Z7r+PoDrb5uOOYwEwYQru3mGm3aZHv9Jc9+WxLBz1qQpKZSpOn+O4RMtPycbNnxrna5MeyYXPLxE08cPAj3c+f4mhWH2nHZ/b7RiF2St2Lj7+rg65yf3+oeAS9syaL5Jh59NI14DPlV2+dxIwnfjrJIBtvX4OymFtYtRepJiLqZxvhGLeuSrg0mgQs/ObNY2awvrQ+eVJqtFgUBf2cSv+E/4hR715jk8GeypKXjA89/foa7m6ec7JWn1xYiU8oGwBfGA1B2aGbATr6KXojLb48Kggka/pMsrLa3rP2752jMdEu1ipNv1j6l0OMZrcF2n2FqrFK3oNVfoh11owfh7S1ho8KBRS3+DWD06aCjyULvthwdGXjuMMCoj41dTYyU8gUEtYQWAjpqRi5fg8SSTuegMSzeHawWgPj02rFX277eCMHsy7Bv5XhKxyXYo+J3+5yxHqwEiiB2vdwq3Jbb/J+9rjB5wuO8cIdcwMdy7EheKJhB3Z9bdL+xRwGxtxE29+qgFlugZd4DH7PAQtfq5wJ9MTk99y5PvQwB1CUWYlV9iKHsLZQ929lTlxCqI1tZYNhuhYNvmDiZ3LD0v5/MhqRvWS/67KqLL4Rf2TXJk+W0+3633Sk2WabfpKkFwOx5J1/ySnMCLAz1GmYZ45igUpqVryPXoGdYXX0j/tWi1xcA/PRkz800cLEf3wlzXP13gxcbplO3m3DI/9iC95yKQIA5J+NyiVZQ9VRwhcQmEqVUiY0Cn37tIytzkRR7nexNcVYAZg2nIfNhsaovqtSl4XrvZADC7woUUXYM7qJEMHOChmmZHorVrfkesrQNcCG2M
 SlsgCv7B
 LdU8HVG+ElvHvacS/olAD1dcxZdIhCANJI2ft1PXb8zJ4Z/CZBKyXwBc/M5iPDhHMjfGql2jiFkjKDfcP0UUbueeTLCPEsqeFg1OBCa0y9YLOAGnNAq2mHTue2YpI8jVQ9lH22gexrf8sl0/Mcq6fBFYCrej0BjlNsqorLptsZ8Xm3s+L/WrRYLVxa90of2/G9AIT4G7DfdfvH8pudQlhRhwV7sg/hSGPYSTrhfRGgjs3bdpafdKJSCjK6NxqREPXe2bv3hjv6/1PD+7Uy4cNxF7E1Fwj0EqV7ctbQqO1x7sO6dSsHSEFLxOc39mldwwg7X0HTFRcBsXUyP/wvvQ1S9PWOGf83VE5IjYqgGhuKnSiUlnbug0WPRBsnQRDSsyZP5wkgt2AOIgtkWrVb9/WGOq1qPGptE3/4IqIdFswI0YOT4zfs/URB6mOJfSFdHtRbSspvZiuK/FNyaj8DflyTcrY89PhW+NmB5JXkz8p0IrT/EdYSubzNSFePyBAflUmNDDykKI3kwjC9Y+RH2IBGf1IaG983jk5G95y3IWzysW9GI8FaS6nzwewp4BJZejlpkHpn0l9C3nYsoNsVktpIkhbnj5xhYVRRnEm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Borislav Petkov <bp@alien8.de> writes:

> On Wed, Dec 09, 2026 at 12:58:32PM +0530, Aneesh Kumar K.V wrote:
>> For x86, clearing after __set_memory_enc_dec() succeeds ensures that the
>> final shared mapping contains zeros.
>
> Sounds to me like something you decided. And you're changing the behavior of
> an interface which might not need to zero the memory. Instead of adding the
> *choice* for callers of that interface to make and not touch existing users.
>
> Or better yet do explicit clearing calls where it is absolutely needed.
>
> So no, not what you're doing now.
>

We discussed this previously. The zeroing is an intentional API contract
change based on that discussion.

I initially tried making zeroing caller-selectable with CC_SHARED_ZERO,
passing the flag through cc_make_shared() to set_memory_decrypted() [1]:

set_memory_decrypted((unsigned long)addr, size >> PAGE_SHIFT, flags);

The followup discussion suggsted always zeroing in the backend as the
simpler approach, with a separate API for content-preserving sharing if
needed. No in-tree caller requiring preservation was identified in that
discussion [2][3]. We can add a separate API to cover that requirement
when a caller needs it [4].

You would also notice that, by the end of the series, we have very few
code paths calling set_memory_decrypted() directly, as we move
allocation callers to the higher-level alloc_cc_shared() API, which
zeroes memory by default.

Having an agreed contract at the API level lets us remove redundant
clears. Otherwise, callers needing zeroed shared memory can end up
doing:

alloc_pages(... | __GFP_ZERO, ...);
set_memory_decrypted(...);
memset(...);

[1] https://lore.kernel.org/all/yq5aa4p82sqt.fsf@kernel.org/
[2] https://lore.kernel.org/all/arOspFxWZ1DjgcAr@arm.com/
[3] https://lore.kernel.org/all/20261116140259.GL2532299@ziepe.ca/
[4] https://lore.kernel.org/all/CA+EHjTywWTaKLtM6OPF_0ETv29-m8JsHdvF3BeW9Xa=h713eEg@mail.gmail.com/


-aneesh



