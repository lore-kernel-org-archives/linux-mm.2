Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C51AC606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiQrur7T
Received: by kanga.kvack.org (Postfix)
	id CF4446B00EF; Thu,  3 Dec 2026 09:30:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCB9C6B05B2; Thu,  3 Dec 2026 09:30:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C08B66B05D8; Thu,  3 Dec 2026 09:30:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9D77A6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:30:46 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3B0D31A06E0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:30:46 +0000 (UTC)
X-FDA: 85502908092.28.168D990
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 6870A2000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:30:44 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NiQrur7T;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796308244;
	b=jQ10/Tt8NrP7/b0Cp6NzkRqJY0EMi8Z+Gj5hjwlqU1gLQ7IM9HVy0Gnso3BHtOB2feEOcl
	0ZstAHcxB5yVSvz299IL0TdJ6iNuBrHf+PZBLzmjcNOA9yBbrzuALDX7q8O2F0yGkztGBr
	wR2R7uU8tYGLP9jQvsxqs02WaD/TUcY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796308244;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZHdPH/f1VPGjr5HPHUURofmaMuqWOo/jXPcBpK0KInQ=;
	b=plkHfyi5ODqtalww8yx0v50KtB2lPKpPJp66rOVJT2Ui/LNnlUjcPAxcJLyiayJkdotVKE
	imPls2QIqU93ANZFDHARfk0T2CCJLkuHB+40KXzC1glfGO6cLmtfRcTkfEc9lUWQQWm6/J
	pNZK7y3qDeCE/DFFBt57rwe4EVofkD4=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NiQrur7T;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8C7EB44988;
	Thu,  3 Dec 2026 14:30:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC6621F00893;
	Thu,  3 Dec 2026 14:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308243;
	bh=ZHdPH/f1VPGjr5HPHUURofmaMuqWOo/jXPcBpK0KInQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NiQrur7ThAApmq+vySzZX3s2Wlc0jaSeT27ToY8sug1nS4bx0ihy9294bkFkEPkgy
	 CmrqlhFwFmcvBb64eFrUGIXvUCZSnHzytf23FwPUFYDWsoJetzVQBT9r485+hVuKtl
	 8Saay1kuPhlNfbVag0tgF0q2LigX96NVq5f9HTtenvrGPgkBXb3cwyZ2oH+C25TiYu
	 JVYdPgBhjKvXY1jqe8BWwdpfFfD2q2oFn0xU/aVAmQZ2lai3qoer4M6j7pHWnL1cze
	 Cc1EkyZG9nxtPAwma1ACbPeen8crbEiiVEsDJD86EWPpF1t4LxLHkgNMR1wxNxIaSq
	 aPrepM1P2DhDw==
Date: Thu, 3 Dec 2026 16:30:28 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: linux-mm@kvack.org, Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Borislav Petkov <bp@alien8.de>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Hildenbrand <david@kernel.org>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Russell King <linux@armlinux.org.uk>,
	Suren Baghdasaryan <surenb@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <axF9BESVLl_aMnLm@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203104925.77590A0b-hca@linux.ibm.com>
X-Stat-Signature: 1p6hi4m6cf8sg567ctbjg61gk4j16e56
X-Rspamd-Queue-Id: 6870A2000E
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796308244-720058
X-HE-Meta: U2FsdGVkX1++1HaAciebYRCByeMxhdGdLkTDoZEWBlCXyqKmTuRgIxHRTCQ/RsFj7uG2MuW8ar6XHuc4tF77cXaiGdeMYe88AFgTqvZ7VAD/CHeHGUscvua/eO+k0mmmbK2nIRlyWFtBbtcMH/JBVpasb+rAFfPuNrGCVnjrEWrvlw66+P24C1pPaQ6T53EI0Vuq3YlEsoy/f30RIvV8q1qKhm3pwYY7eDD8mww2EQwwSSFXOdRgbLs0EP5u7Nw8SOIRZFtMc7XIwvdXCD2pwd6fHff6tPcriSi87SqW/2EU3MmgELRqMrTimfizpuziWzOxOtjqYKlE0OVub+W1gVQgQ9LXRbaPvz5PPNpIis4Qw8+U58jj9yvCEcZ/ifuvCvzjMoGPv2tPhOdcMYvkV+ba9aFK/K9pfMJMVU11cBOxayjOfi8DovwQ8fu4n8yyHYLyq49V4Ymr/IbdVtG4TWDteR/3qN/22C0KMRFuGyl22sn1qsjBNVIQZpBb3Hr5g8J6TEmCzL0Xs8viFTeuYm4BLVxGyQwxtdaz/Q6Nq1wjrbGZaK27MjQoJkYOXDnWIrB6XfQEjrSGjLXq+nWD8avxRaLQ4zSjHX8JRlmfDcd4SQOpilTjVc00CfV1mNBlSVhFrvhV0QzZTksRkWy0JDP0CLpwDz9M1WuL45IXWpfkZ8j1M0vHEfgmORfFT64x04PCn9ZJp67WarbqHRZvD9HZ0VadkyGJqvgK4eRt0yohrddaBsq1BnTNM2yTgjJJgYO7VtYu4uAWXgRUaZxwNO/OzvjQWTlMoZvVwl8oGYS0wnPcnrI9RifJKMPxgpEFu4cW3HHPKOwn2JAnOCWpldkLeUGpceOKo43IPHc9QHscr0MVY6YDCSmerG2c235nJFogjs2/AVRpV/Qlq65ITuRYll9Xg//IJhc6faE5M0MfahJvHE3nqBd8ZK7Hc0iSMj8cimG48Zz3KJiX/PI
 qonA1JzO
 nRo9zz103FdKNtch4ZOMIS/R0HYPqQmvqlKT7wuQZDOgLKqRjpjlboxiAsUXcoXYhZkLig65JIupRKN+MptuJJK+e7y+ceUb+XwBhZTgWtB4tWqIEfokHpPgodWuX2wXBFNfQBXnZiRNYTQQEm88WX6hRfmZZfAnyOtxAx54+xE5ICdf1LV+YcjHnhaQzzfHJQ3wI9HHIjZWO/74gWjF6YHuB5ULccKquokvTaOuYT+pncvZLthBl7mVs+KOCL7xxXHIzKNBYGTpbSYrF91RSU+8x/r56BhpsuMR4rJu/Vx/1gH717a6NzweOzmm2m6WwQhufHD5idbb0AFy/zBDpVEg1IA5qaWxCpbbZCwkgr8ls3nw/D+Z9roug7+IoPY5kYimoZLFNkTrPNE9bpJIe7lZp2MIO6kMnx7A+w953cjXGERTwx1Qypyn4FX8cnou8vE+ww2ZZQu9bISmJwtSYdkQddMd7XY7thRPTh6G00F5lRZXq7cVIkQKPwuuos86xAYZddhBH/XVhf2MwE41EicNONHQzpNu4drmsJdUrM1CVRJ2Sj6ufD4rDivO5OqWFuZvjlVXMkSbw+2SedWXruhFdSg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 11:49:25AM +0100, Heiko Carstens wrote:
> On Thu, Nov 26, 2026 at 01:14:59PM +0200, Mike Rapoport (Microsoft) wrote:
> > set_memory_rwnx() has no users since commit 33bd8d153c33 ("s390: Keep
> > inittext section writable").
> > 
> > Remove it.
> > 
> > Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> > ---
> >  arch/s390/include/asm/set_memory.h | 1 -
> >  1 file changed, 1 deletion(-)
> 
> I'd rather keep it, since it would be useful for execmem_force_rw(), which
> is doing set_memory_nx() + set_memory_rw(), which could be replaced with
> set_memory_rwnx().
> 
> set_memory*() calls are quite expensive on s390 (I guess that's true for all
> architectures). Collapsing calls doesn't seem to be the worst idea.

I agree that it makes sense. riscv also has set_memory_rwnx() and it can be
added on x86 and maybe others as well.

Since the rework is going to be slow, I can take it from here and post
a more general patch that updates other architectures too.
 
> Something like the below maybe?
> 
> diff --git a/arch/s390/include/asm/set_memory.h b/arch/s390/include/asm/set_memory.h
> index b453dd2d6a8e..580d81324e82 100644
> --- a/arch/s390/include/asm/set_memory.h
> +++ b/arch/s390/include/asm/set_memory.h
> @@ -23,6 +23,7 @@ enum {
>  int __set_memory(unsigned long addr, unsigned long numpages, unsigned long flags);
>  
>  #define set_memory_rox set_memory_rox
> +#define set_memory_rwnx set_memory_rwnx
>  
>  /*
>   * Generate two variants of each set_memory() function:
> diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
> index 27c32fbabfec..0bbdb63a406d 100644
> --- a/include/linux/set_memory.h
> +++ b/include/linux/set_memory.h
> @@ -100,6 +100,30 @@ static inline int set_memory_rox(unsigned long addr, int numpages)
>  }
>  #endif
>  
> +#ifndef set_memory_rwnx
> +/**
> + * set_memory_rwnx - make a kernel mapping writable and non-executable
> + * @addr: page aligned start of the kernel virtual address range
> + * @numpages: number of pages in the range
> + *
> + * The mapping is made non-executable before it is made writable so that it is
> + * never writable and executable at the same time. A failure may leave the range
> + * non-executable but not writable.

Heh, it is never writable and executable at the same time indeed, but a
failure in the middle of set_memory_nx() just leaves the old permissions :/

> + *
> + * Flushes the TLB for the range.
> + *
> + * Return: 0 on success, negative error code on failure.
> + */
> +static inline int set_memory_rwnx(unsigned long addr, int numpages)
> +{
> +	int ret = set_memory_nx(addr, numpages);
> +
> +	if (ret)
> +		return ret;
> +	return set_memory_rw(addr, numpages);
> +}
> +#endif
> +
>  #ifndef CONFIG_ARCH_HAS_SET_DIRECT_MAP
>  /**
>   * set_direct_map_invalid_noflush - remove pages from the direct map
> diff --git a/mm/execmem.c b/mm/execmem.c
> index 349cadd87486..16d795097878 100644
> --- a/mm/execmem.c
> +++ b/mm/execmem.c
> @@ -118,13 +118,8 @@ static int execmem_force_rw(void *ptr, size_t size)
>  {
>  	unsigned int nr = PAGE_ALIGN(size) >> PAGE_SHIFT;
>  	unsigned long addr = (unsigned long)ptr;
> -	int ret;
>  
> -	ret = set_memory_nx(addr, nr);
> -	if (ret)
> -		return ret;
> -
> -	return set_memory_rw(addr, nr);
> +	return set_memory_rwnx(addr, nr);

And this is lovely :)

>  }
>  
>  int execmem_restore_rox(void *ptr, size_t size)

-- 
Sincerely yours,
Mike.

