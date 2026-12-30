Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C167606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 17:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOUXLDVN
Received: by kanga.kvack.org (Postfix)
	id C42D46B05B2; Wed, 30 Dec 2026 12:07:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BF3E26B05B3; Wed, 30 Dec 2026 12:07:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABB5B6B05B4; Wed, 30 Dec 2026 12:07:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 80D726B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:07:22 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D28FB402CE
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:07:21 +0000 (UTC)
X-FDA: 85601280282.24.DDA1AB1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 3B0CA80003
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:07:20 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TOUXLDVN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798650440;
	b=2EAkVBao9hKaRXids3Scjti5mutUcaSvCA2w7w8mp9X5NLaYIj43atBHwfHTHY3Dw6g8F+
	+OUpsfvomioQqgEBkGL+MooskWeCsEvBdKXH3MX0xj9FHNIf63WMB0XqMLkSiM5STWewyN
	d2SdX1Mcn+u3Wlkyw4Dneak3N4+oM9w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798650440;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZcZvBja3ZmFUT+WfDQjYywUWM++hbfaP5RRvqJArSLM=;
	b=NsLvG+g7FoeWOP3cYjcZqQ/8wTOfGLroTx8iNVUKct9WDBkTZQ7QMX+NkorX13NtaY6A/p
	7FhyA6Wpd1KWIPBsxuTzC2P/0iU0s1fKNmJMTDO8obW5rTyp/tQq9hWLbPTJgw6SA0VWff
	r4nr+v9jnE+Yoyp+j4f/sApeNHRfFB8=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TOUXLDVN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9EBC160EFB;
	Wed, 30 Dec 2026 17:07:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD13B1F000C2;
	Wed, 30 Dec 2026 17:07:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798650439;
	bh=ZcZvBja3ZmFUT+WfDQjYywUWM++hbfaP5RRvqJArSLM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TOUXLDVNXCHmNwdJ1q2Wv+5eT8PZrttIk+iVDFVpgA9/Sg98UFt0IFnCwuJKgt/q+
	 BwQRF0nAB8LfZb4N7XBZ27VphP1hDLFnwDy65Q6CEdAeNwGRVcgHGSw1S/XVNV3IYy
	 13b/Zg53Skur7iE86k9ccSf55ykPSBy7DdeY0WYy4mA1kYH6Wj58KoyX43rRS3LeTK
	 fVANA52b4mXimQ9ovxm9QyZXCi7miyIRPtvrSePP5FwJ1eo85Hans+SiTUzdVbwhb+
	 TYJQC2OLcvVZ0+ApYzz2MU+B5POF2hUD9BQyTdeY1G1nOkdCIwrP/Tu8L1zaSqLZBJ
	 F8CamI2yhmF/Q==
Date: Wed, 30 Dec 2026 09:07:17 -0800
From: Harry Yoo <harry@kernel.org>
To: Kalesh Singh <kaleshsingh@google.com>
Cc: stable@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	android-mm@google.com, android-kernel-team@google.com, 
	Willy Huang <willyhuang@google.com>, Martin Liu <liumartin@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Mike Rapoport <rppt@kernel.org>, Will Deacon <will@kernel.org>, 
	Quentin Perret <qperret@google.com>, Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>
Subject: Re: [PATCH 6.18.y] mm/slub: tolerate faults when reading a stale
 free pointer
Message-ID: <azUobxKenaT19JeG@kernel.org>
References: <20261222083919.1847464-1-kaleshsingh@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222083919.1847464-1-kaleshsingh@google.com>
X-Stat-Signature: cnx7purt44entxikcbzo8qa4sizo67dw
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3B0CA80003
X-Rspamd-Server: rspam07
X-HE-Tag: 1798650440-195433
X-HE-Meta: U2FsdGVkX1/BVUCioXxZT7Wt5BT8mHvqk+hJq7pybOKHCvgwDqs3CT/EjZqZdC42V85qOPoYFBnEvWLs/Y/FhlakGYa4ke45r8qxnClPL/DZZsFNMJZSVPKgJUVDYRKY2yJgIGlUhcwkAqcf3xdq1/b8ONGsLbo+FYKzadcd2VHiMi0IKkPMZxCW71t3BukzpAUhURKWcvcq5nsgqcynH9OZgrrMsrmaKA44IPmJBowOqVucwsqfAK1kDpVpZ8RYYnnETSBtWDbNpNNpPDKlwpfcW2UNpGKD6Q8E45LAM80AXtFN3bXaXPTm6dMxJRqwJalIHiKNWadFPJt8kSbgHgLcUrK0vD/OMGVYtQx9S9gi0+A/cQDA/rZP3G/pknNDlCGWlQyeE7lyfgxZpUsAhk+Nf6etUIpJzwoTlhCIrVWtiQiBUPjJrucmJVMS1jB6Femr9KVhSSe/fHEpixHH0NmePaPmbCfro1P6OFTDUEMqpFROv93YmxriYoR2XwehPSbuDEl0V2dMOyWJl8XkuGp/4YeyrL1EZlds/12QBFR7vGCjT4pyIxt4oaf2urnLSa+fLmWWxfCNKPpT5rPa7NAM0U9sWQzagvulgsMX7IyX5YzAeBG2YgOeQdQto/SotNPSqPGukq5gcCHQEWTV7LoydBbO+31mSuhMfMfwc5B0KG1QWLL6GYmGHM1Flap02bBCangwk2aCB4ssy0LbNvhikgPhTmxF0CV0lrZgwZAjnSYINpEMXR8l2QmXmBMsZ3HuEC3ssQatPDvJSE6GO5eaTocDYbgotOl2ynqx4VRkzt6IXieNPBK0lehagxSeZeWeMO5w0CiMZ+Uks4N2HOcmRoss7D4nW7G6v9DpJfuyX3dpUFFpNSp4cCUCzzijzdDSu9NvC6DjDj2YjbMGCrmqgWW3UwylZfFQViTAcyz566WPd3J7ZZOd9jP5/tZxlS0DiizzLtArUSR4lUH
 x9pGRJ+G
 0eiTYC9HAi3U0ZqQU2w9W3K4RYUcZmyVV0kfVp65GHVhaQWAu8/oklBPIEJOkamaaAzPMkiNc9spcx0f/51mBtZT75I/1WHOogVRxMrAeAF+c9EaQEt0ae4L/Nxn/cLwGeuAhwX6PKg97uLYWzKx0s69kRsFYRZhcOBOUApXCWbD1jw14UUO+iZ7BdG5RtPuukd/vGvEl4BcC0TT2olnS+PQqZOfxXsPAG8S96CKKSNlALucdSniRdXEyWTVsnfn/smkmM/p9nimE6s63bwjaAFRdE1oPTonTcKgMlXS84b5NfQOffxO5y8gKPFfHhQwu2InGAadS2V9HW+wS6ofZonWqUJQ//9aOe/ctid0x8HH2oSKt4xrVG64iWyMLUUcK+S8UdZsEz82iTdhjRb5Mp6r9ZjmKTjlRE5+IcJiLupStCFZOhvvMQdYcyq286n3vDo9cubv30aGjnlB3mlI/4+kMx/8W+DF57icdUL6lLKu+D578kWOBX7DUeZ7UHa/otNPUebbcLKA6NvjxGuJwoSB5f5jR0nHD0ms1LJVIe6psbJ0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kalesh, Willy, and Martin.
Thanks for discovering and fixing the issue.

On Tue, Dec 22, 2026 at 08:39:19AM +0000, Kalesh Singh wrote:
> [ Stable-only: commit 17c38c88294d ("slab: remove cpu (partial) slabs
>   usage from allocation paths") removed this code in v7.0 and cannot be
>   backported on its own. ]

Agreed.

> The lockless allocation fastpath reads the free pointer of the first
> freelist object before the tid cmpxchg confirms that the freelist is
> unchanged. If the task is preempted right after loading that object,
> the object can be allocated, its slab freed and the page removed from
> the linear map, for example by an unprivileged memfd_secret() user. The
> read then faults and the kernel oopses. Only debug_pagealloc kernels
> use copy_from_kernel_nofault() for this read.

Makes sense to me.

> Always read the free pointer with __get_kernel_nofault() under
> pagefault_disable() and return NULL on a fault. A fault means the
> object has left the freelist and the tid has changed, so the cmpxchg
> fails and the NULL is never used.

Looks correct to me.

> A test module triggers the oops within 4000 iterations on arm64 and
> x86_64, and patched kernels survive 200000 iterations. In an arm64
> alloc/free microbenchmark the fix costs up to 4.5%.

Did it have any performance impact on x86 microbenchmark?

> Always calling
> copy_from_kernel_nofault() costs about 7.5%.

Maybe let's briefly explain why copy_from_kernel_nofault() is
unnecessasry and __get_kernel_nofault() under
pagefault_enabled()/disabled() is sufficient?

> Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")

It probably doesn't matter as even the oldest LTS has the commit, but
perhaps should be:

Fixes: 1393d9a18574 ("slub: Make CONFIG_DEBUG_PAGE_ALLOC work with new fastpath")

Because this made the wrong assumption that only DEBUG_PAGE_ALLOC could
unmap pages from the linear map.

> Reported-by: Willy Huang <willyhuang@google.com>
> Suggested-by: Martin Liu <liumartin@google.com>
> Cc: stable@vger.kernel.org
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Harry Yoo <harry@kernel.org>
> Cc: Suren Baghdasaryan <surenb@google.com>
> Cc: Mike Rapoport <rppt@kernel.org>
> Cc: Will Deacon <will@kernel.org>
> Cc: Quentin Perret <qperret@google.com>
> Cc: Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>
> Signed-off-by: Kalesh Singh <kaleshsingh@google.com>
> ---
> Android hits the same race when pKVM donates a just-freed slab page to
> a guest. Android's pKVM injects the stage-2 abort into the host and
> this read recovers. In upstream stable kernels pKVM BUG()s instead.
> 
> I used AI tools for parts of the analysis, the reproducer and the first
> draft of this patch, and reviewed and tested the result myself.
> 
>  mm/slub.c | 26 ++++++++++++++++++++------
>  1 file changed, 20 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index 6cf4be5f9a69..1d90f7e4c743 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -616,15 +616,29 @@ __no_kmsan_checks
>  static inline void *get_freepointer_safe(struct kmem_cache *s, void *object)
>  {
>  	unsigned long freepointer_addr;
> -	freeptr_t p;
> -
> -	if (!debug_pagealloc_enabled_static())
> -		return get_freepointer(s, object);
> +	freeptr_t fp;
>  
>  	object = kasan_reset_tag(object);
>  	freepointer_addr = (unsigned long)object + s->offset;
> -	copy_from_kernel_nofault(&p, (freeptr_t *)freepointer_addr, sizeof(p));
> -	return freelist_ptr_decode(s, p, freepointer_addr);
> +
> +	/*
> +	 * The lockless fastpath calls this before its tid cmpxchg confirms
> +	 * that the object is still at the head of the per-cpu freelist. If
> +	 * the task was preempted after loading the object, the object may
> +	 * have been allocated since, its slab freed and the page removed from
> +	 * the linear map, e.g. by debug_pagealloc or memfd_secret(). The read
> +	 * below then faults. That can only happen once the object has left
> +	 * the freelist, so the cmpxchg will fail and the value returned here
> +	 * is not used.
> +	 */

Maybe let's compress this a bit:

/*
 * The lockless fastpath may access a free pointer when the backing
 * memory is not a slab anymore. This is benign because the cmpxchg
 * failure prevents using the stale value. However, the page may be
 * removed from the linear map, e.g. by debug_pagealloc or
 * memfd_secret(). Tolerate page faults and return NULL on fault.
 */

> +	pagefault_disable();
> +	__get_kernel_nofault(&fp.v, (unsigned long *)freepointer_addr,
> +			     unsigned long, fault);
> +	pagefault_enable();
> +	return freelist_ptr_decode(s, fp, freepointer_addr);
> +fault:
> +	pagefault_enable();

I was not happy to add overhead on the fastpath, so I had tough time
trying to figure out how to avoid that.

A fancy trick like what load_unaligned_zeropad() does looked promising,
but then doing such a trick as a stable-only fix seemed to be too risky.

I am okay with the current approach.

> +	return NULL;
>  }
>  
>  static inline void set_freepointer(struct kmem_cache *s, void *object, void *fp)
> 
> base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
> -- 

-- 
Cheers,
Harry / Hyeonggon

