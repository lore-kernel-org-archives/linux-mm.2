Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F093E606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 07:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=gB5GdmH/
Received: by kanga.kvack.org (Postfix)
	id 1D99C6B05B2; Wed, 16 Dec 2026 02:20:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 18B0F6B05B3; Wed, 16 Dec 2026 02:20:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0A0E36B05B4; Wed, 16 Dec 2026 02:20:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D4E566B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:20:50 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 728931208FA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:20:50 +0000 (UTC)
X-FDA: 85548999060.08.F5B67A1
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf21.hostedemail.com (Postfix) with ESMTP id 5B5601C0012
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:20:48 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b="gB5GdmH/";
	spf=pass (imf21.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de;
	dmarc=pass (policy=none) header.from=alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797405648;
	b=guHyHmaIZNdbo+HLs7+z4f6A88NNvx4cSj02JoDkJzjsSdKcaARiqrpgWYQZDpkwEfgDan
	K2dLueM3xVQePm+unCRgisuEA5RzaQ1klTX3nbmcAG8CzxzZw7dWvZpT67NXdxbBFfb5PK
	wORzbaIEmZKBUjrROgm3+K9qR1hQzrU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797405648;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=30UrNdjIyH4ngzngbhU/fzV0bQCyv9cgUubcUgdvfjg=;
	b=DM2D2P9Mwf5sPxOZLjtvjx+FoXkfYEYY+4EKaf7dtJ6BvUO+qW0Ew59uu8WVKB63tVyPIw
	xbzcHVPpFigi+f2kZm4wpBVHgu3hqAkb2g2RMR+UWhbwAnUCO//ODq+EBwwCkP8r2PPZ5K
	WN2SoxqOVx3JsGJGGveS7WrwSjSMQeQ=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b="gB5GdmH/";
	spf=pass (imf21.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de;
	dmarc=pass (policy=none) header.from=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 5B2CD40E021D;
	Wed, 16 Dec 2026 07:20:45 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id ISBVouOnCGW0; Wed, 16 Dec 2026 07:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797405641; bh=30UrNdjIyH4ngzngbhU/fzV0bQCyv9cgUubcUgdvfjg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=gB5GdmH/h604Rc/8HG1XwPZg/iKqujTHZra3O+l86ezfDPf/+0iNMwLOrlplaB4SR
	 YtbR70IsNVowk/pS5LS2vns1xvnauMtNp8yyHFI/DvfsI/ibGl9Y9qq2jIMC4K1SD6
	 aINGulnmTPXIgMHACynQc9tzWXzw+bNmG1yqUEC+cQ8qjAAspz4TcaIyjKSyJa2y5H
	 bOR4RmjLGncXwO3KiWSk8aBXN4qWoCZzLJxojEiELILx1mcRVlNE2MlZ8QyfugCh44
	 8ulCImpQCBjhQDpMcoh5/oAIPN7eE1spgzXbGITxWB4Se/OhR6Vw40vLR+MSxcaSAe
	 fy+q/MWujYywdGIMcKNpGXQ7yRFIUSiuj7wLViypS/fLmGvYUtmxlJM32cHeHGfZbF
	 AYDt/YUE1ck9y+S/0TeqNozuuJ4JSLU7EMfJlkGVjxvQTasj/kFMWpnv/TwEugS/Uj
	 AvlrNd2Kq5ThlueSIWYEbqzzhVgyucYHn0dd9sAY2qhFWwOgwVkGsO+0CwHHspX/fJ
	 pBR+1pEL8dpxwUTW6xYRVB8+9PDfZyv3hYLUIK3SvaO8Z025CDCYuEGiWYb8pcAbvx
	 gk/Ax9no6xHFjcpjQR+LImk+xqFSukfvAf4cw66ckCRjTAAloQn3FAhsFgTA2gZDiX
	 8erNPIpvqz9/4d16lNRAJWHY=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 5A5B940E01B4;
	Wed, 16 Dec 2026 07:19:58 +0000 (UTC)
Date: Tue, 15 Dec 2026 23:19:55 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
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
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216053807.127524-10-aneesh.kumar@kernel.org>
X-Stat-Signature: 9pou63cgoypt6xqwp5r87cffdjxdst15
X-Rspam-User:
X-Rspamd-Queue-Id: 5B5601C0012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797405648-881803
X-HE-Meta: U2FsdGVkX183zzITVxpLsM7iupUVdTtVO9xAkh6P+osfMKliTd5nhm+kCRU7HVwRIgFxPTZ61qIqcznSk/37EHu0mxl4Gh4uG9TofP8P8NZ01FWmB8KjFfKP//ePgRqBHbkXXSVqgCTS8T71bX2aKtir6MZv7t5Qo37pyC7+jrApSwANvVW8GyA6/njdu1Lng2IWuwrf/F7TkuwGACr11Ad9dTyVwxMkEyezZgOxkqUyEBK5EiYzZlUmHRtHjsxq9W4WSqVnwnvD/j2UZS22aU9JCdR/sRq1aBN+2gWSjCYz1ZdmejGDzJ0uycN84soXkBclnOPJcPjj34qzftdZlRV8qwdRAhk5OzVidAuo2mrxtKsTyzbjEIX5DJui8wI8StQAt3ZMgh/oBjtZxjTahncwYflTmhUgIKYrlIORsNe3EN0mx4MoJWHRXrtc4ygDocq9Xe3kYqpM2Ir5FNJeUanAITpXnZBY0y3eRJWwcGq1Ibgk94LXyryO53xlb42Ami7i898a0lMklwACLtD0LboyYR10IocNzeGOpT4GAe+HwaXihbSzEiFOglpTotK+WPB/C9WZD1w7aC4B19gSN0WW97banOGUIt6C+wQjmS8NxaE0ceEwp3jMDgoN4BzC8UmNnrqOj5flqmu7uEpEy10Y6e21pArlj+qU3Y3Z7c0M5exINoyNZTYM75W/5kIzKYv3VCH/7tlUNlj882RwHBZGRt8IVF9U8wAdvJWLrzdoXlsZ8jjjWuAC8XRKx4eHw9WNojjeJgDvCNo3MC/vFbExYAW1WNmn3l6dUBjplWu46eWNFa5fbnK/JdjQDjX/g3qjsX0HfY4b9m8cSnNPjOX7CqH8Vi0vQ7toFb5t3VG7h8LUr1/vrC9VbOGvwutuJw7Nd40E3WTLJtcwn9+Pvk3UBdlQHHGG1YFUW45GDT04gUROITghXK1G0GCt26Ji7eDM1gRr5fgRf8VtnfT
 NXRTsgXo
 9cZIsb+2iyH8SZ2K46XwdA83AN+4KtdpssxHwKACzS/UbJjIczUuz3jkZDXyvn2HYqNfTMLZLlrG1y2M4XHw2ST88CBkamjNSutuGPkxb4fGWRYDM45EU7c00tH9bYYPJn2nvAPs0j+k9po45i1DxWm5xSxkWgJJK+CtT/MP7bp17SB0iNte1wjHm98aFIvedyxzdcNS3hFDp0VbdFCICOgFhRJBjF1hYY8x3NWBIiXRmPbkA8JUnyDodUOvEHGgvNvbKPQbLaf5S1RYBxYVqlETHvp0FAwqvBkxAsegCtgCK24Ytngl4+cDjokUCXJaqZYCp3Hrf+SNgixm/NQRzL/JMiuE8k4MqsTpz5XKB93fkEo3ku/GafdnvJamNxw9kmzBhRqJ7c9oR93oDgHUAgZw0mFZIFR5poV4Ewbzm5XzSW1xyfnXyWnqYAkqrOSbcupFf8HJIUooJ68D06Hau1m8mf+/6V8TGTlpSC8Wf2pH5wozul8qn/TD9YgFSD8U1KcZUxQDHYQeovoZZUNkOYbMhgUPEyRHm9O5xKWl87b8rHiNvOijx7V4ER/DFOVKQ3bQFXqjyYbz/VBJcp0pTR62wAlaOTGT06rVRhWfx24dNLeAoVy21JvsEQA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:07:39AM +0530, Aneesh Kumar K.V (Arm) wrote:
> Clear the final mapping after __set_memory_enc_dec() succeeds.
> Conversion may change the contents, so zeroing must follow the
> successful transition. This applies to the common x86 wrapper, including
> when no encryption change is needed.
> 
> Cc: Dave Hansen <dave.hansen@linux.intel.com>
> Cc: Andy Lutomirski <luto@kernel.org>
> Cc: Peter Zijlstra <peterz@infradead.org>
> Cc: Thomas Gleixner <tglx@kernel.org>
> Cc: Ingo Molnar <mingo@redhat.com>
> Cc: Borislav Petkov <bp@alien8.de>
> Cc: x86@kernel.org
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>  arch/x86/mm/pat/set_memory.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
> index 2aea3c72dd75..17379586093e 100644
> --- a/arch/x86/mm/pat/set_memory.c
> +++ b/arch/x86/mm/pat/set_memory.c
> @@ -2545,7 +2545,17 @@ EXPORT_SYMBOL_GPL(set_memory_encrypted);
>  
>  int set_memory_decrypted(unsigned long addr, int numpages)
>  {
> -	return __set_memory_enc_dec(addr, numpages, false);
> +	int ret = __set_memory_enc_dec(addr, numpages, false);
> +
> +	/*
> +	 * Firmware may scrub pages with nonzero values during private-to-shared
> +	 * conversion.

Which firmware? Where?

>	 * Clear the final shared mapping after the transition so
> +	 * that callers receive zeroed memory.
> +	 */
> +	if (!ret)
> +		memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);

So I looked.

Lemme see if I understand it correctly:

"Zero memory at the point required by each arm64 sharing implementation."
- that sounds like some ARM requirement.

So you're adding alloc_cc_shared() and basically making it a rule that if some
sort of memory encryption is in use, then memory should always be zeroed.
I fail to find an explanation why, maybe there is one.

Oh and caller should be careful not to zero it twice.

Why twice? Because you're basically saying, oh well, set_memory_decrypted() is
a good place to unconditionally clear memory - the name is fitting </irony>
- so let's do it there. You're basically dancing around a bad choice
- something I've been trying to explain so many times already - by toggling
 the GFP flags.

Dunno, I would've done the straight-forward thing:

void *alloc_cc_shared_node(int nid, gfp_t gfp

...

	if (encrypted && cc_make_shared(addr, size)) {
		...
	}

	if (gfp &= __GFP_ZERO)
		memset()

That's it. Plain and simple. Clear the memory when the caller requests it.

No hijacking of existing interfaces, no adding of a _nozero() new ones.
Setting memory to decrypted did not really have anything to do with clearing
that memory.

But maybe I'm missing an aspect and this needs to be that unnecessarily
confusing for some reason.

Thx.	

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

