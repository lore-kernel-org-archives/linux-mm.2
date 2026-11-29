Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29CD4606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 20:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OTr/lBRI
Received: by kanga.kvack.org (Postfix)
	id E3EDC6B05B0; Sun, 29 Nov 2026 15:05:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DEFDE6B05B2; Sun, 29 Nov 2026 15:05:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D06606B05B3; Sun, 29 Nov 2026 15:05:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A93916B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:05:03 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id ADE141604F7
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:05:01 +0000 (UTC)
X-FDA: 85489235202.13.877B5A1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id B5FD418000E
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:04:59 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b="OTr/lBRI";
	dmarc=none;
	spf=pass (imf06.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795982700;
	b=OZGuAMTz/CXPz6WFhzdAkgsjUBBpUBDPRamIUbScTEOOOUj3jISgtIjPMHK1pht1jFCIWn
	BcGeoDq3ao3YJ9b7N8WUZRwbHTpM/dybk4sBRb9iurtp0LEI5X6+ZkKcXcaHy0CTGC4cE1
	T5Frb/EYJY1gtOBtnt0Ny8R7DML+fm0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795982700;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MTrKmNfeyecw8NkSs5nJHxixrLE3I96V/Q0jGXyrUwg=;
	b=ZLWkCMEuKaDcprl1URHq+sMXOQ7CLAbXb0247DFqHZm4TDm6RIMvbJLxLFmLASoTZKY3bw
	M55tlWNthRYFcQqf2776+cIi7uyRlgh3Dptm317YgihCBra9RGU9O9Bd8vlumYdU8wxKKk
	6R7oFeFPAz/OXBiCT++/m/LioeVfUlM=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b="OTr/lBRI";
	dmarc=none;
	spf=pass (imf06.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 62CA6618A3;
	Sun, 29 Nov 2026 20:04:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 823841F000C1;
	Sun, 29 Nov 2026 20:04:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795982697;
	bh=MTrKmNfeyecw8NkSs5nJHxixrLE3I96V/Q0jGXyrUwg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OTr/lBRIrTxgUUUBEX6lYZjQmC+QzJJHuuHeHaA5KeAhiKjtNOSEza/Dq+VCY9eGQ
	 OqyR2KLEFVXnb8Dhd/bd3qe3DcY9Shig0mtHwyGjmDdknrvEJzF9fkrgkaM+83B5lp
	 4LBltyy5RR7ZA1EjWwv+sgTlPq6MKWQ2PcawM0Hw=
Date: Sun, 29 Nov 2026 12:04:57 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Egor Shalashnov <shalasheg@gmail.com>
Cc: linux-mm@kvack.org, dennis@kernel.org, tj@kernel.org, cl@gentwo.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] percpu_ref: replace the global switch lock with
 hashed locks
Message-Id: <20261129120457.eb0a31459b5f61f2c20d14a7@linux-foundation.org>
In-Reply-To: <c54762a0-ad7a-47ca-b260-29f44c4e1a33@gmail.com>
References: <c54762a0-ad7a-47ca-b260-29f44c4e1a33@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: B5FD418000E
X-Stat-Signature: hkh1hwyeq6i7yg8o8nbjbbab5hgk14fa
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795982699-945468
X-HE-Meta: U2FsdGVkX19XkTrNl725pdmuHIjOElImhS8gdsy4t4uEuiEHpVIsWAYj9V0LCV7saKoka2en9js5jsgvuf5n9sVXLcyl2iDXp6ViuejR7Z4mqjm4iZrZD9sAW/kB/ZNaI4JZ6jahAa4bY6YNT3mDYGIhwDnm7j+FaTvov0HuZMMAhN+Lt+NASmdSy85S8UTCpKKrVAT/jB+InLW9mqTvy3naPUv2cIhYG98oOXwYSsSpud+ekW8TX89zxH878sSwG5ut5Zh75NsG1ZYuxDoxmRiOntooH7aV8aZvCS8Ar23aLyDj118iwYcFwbPDuaDqjZ3/LrORfS4HQ/41kBpdID3k0v+1nI+IBSbcP0D7JNT200Dc9ODqsoQ7qgqYvneDkCRH+KUvpcmRYyDF9+ALEu37GA6//GXIu6t/OFCDzfSbyVJn+zRC4d/d9w7mqJiSDVZGBnTIVsiNqWmedCNybu+PwQ8kzNTvtLrgw6+RJEfE/WvjOnDB0sZmt2NoEVmPm0lxZg39S7jl4XsLbbRVil7Zji4KbwyTwAumCis1cVF4zzuWKmtfPozBe+hHdsI0uWaXZPHJYkU2YkwqOqdr2igs1mFW9BZ3SivdYxbaXiyvTO6CVs+rIyChReMUAh860VNjxQMsJWuqHeEe9b1OT+wTLEKukfVTs9RP77dQQybh0QiM2zlyFeZnOGgsNEkX5adhWxINAqnVOmdFQFkY4WDo8RNkfEb8LUOufKj5uxHaflmSKwdX2Qw62jXg+ByvXeFQe9gXxl0FnzJtSvP061Udo4Y2MCvvkPfCckeWN46ZPaLHLmbie1drhpGz1xAsCk1wz4k9lchsCe4fEE43CFVCa8OAHFP9XuqR1LcP45fjG4FRRM46ueWnkpfoYG0nVGfCMvOYXitESVN4EbOFALPIRZCiEMQMftVZggfiTar5o5U/S99Xak/5FejSbnCbG3kA37q8Ew7I3C4a6vh
 gAxW7DjD
 d0azmrbHvQsr6/UjepA1C8kPZz1cuujuOfB5IqZ0k24NCzt98z2y3KNrRKun9GfMKCbZcOFcXNLxK/r4dH6jbnYhco1qHKyKPVS2bIMKaa+GWKyZXa3PSSjGvQ+fhHoTUJANL0+K+nqN9EQfDYms941rlFdGCzCnvE5zpnhylioat5vyZHqY6fAhuj+L9GeIdxhnknoCfkrEgIRdo1RomTy2tw98hxhVwn2Etk2KckGAQ8zDFqXxsDBwIlJr1LyLm4gescxigyJKTiln6OybSCPnkhBH7RPWqCz278lkp6vpv8Zr196kjc9b6r84Ut2a6zRvBW11rMDxaNPOoVOWmYsfRFHbbmBDPn8peBvxJ23mApvGlBQM2vIm6QZkJsua5d4Jj24PmBDABt+VO26r1P6pntiO3Wrjwn9RqYphCCIWCu8mmhRheBSIxoP/+gXt4DCwVw0Ng4Che2lxRXPHS4CVMSFp611DK2FvXyiHtPaI/xguevM4UoIpTzw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 17:10:59 +0300 Egor Shalashnov <shalasheg@gmail.com> wrote:

> Currently, percpu_ref uses the global percpu_ref_switch_lock to
> protect the mode switching operation. When multiple percpu_ref
> perform mode switching at the same time, the lock may become a
> performance bottleneck.
> 
> This patch introduces a hashed array of 64 cacheline-separated
> spinlocks to fix this issue without introducing a separate
> spinlock for each percpu_ref.

Nice, thanks.

Please summarize the microbenchmark speedups in the changelog?

And briefly describe the real-world workload - tell readers "how come
Egor is the first person to report this".

It would be nice to summarize observed improvements in that workload,
but I wouldn't spend a lot of time over this - the patch will obviously
help a lot.

> --- a/lib/percpu-refcount.c
> +++ b/lib/percpu-refcount.c
> @@ -36,7 +39,26 @@
>  
>  #define PERCPU_COUNT_BIAS	(1LU << (BITS_PER_LONG - 1))
>  
> -static DEFINE_SPINLOCK(percpu_ref_switch_lock);
> +#define NR_LOCKS	64

Let's remember CONFIG_SMP=n.  I guess making this "1" on !SMP will
sufficiently take care of this.

Also

#else
static inline spinlock_t *lock_addr(const struct percpu_ref *ref)
{
	return &percpu_switch_lock[0].lock;
}
#endif	/* CONFIG_SMP */

I suspect/hope gcc will do exactly this when NR_LOCKS=1, but not if we
switch lock_addr() to hash_ptr() (below).

> +
> +/*
> + * Ensure each lock is in a separate cacheline.
> + */
> +static union {
> +	/* Serializes mode switching and teardown within this hash bucket. */
> +	spinlock_t lock;
> +	char pad[L1_CACHE_BYTES];
> +} percpu_switch_lock[NR_LOCKS] __cacheline_aligned_in_smp;

I agree with Sashiko ;) Can we statically initialize this at compile
time and remove init_percpu_ref_lock().

L1_CACHE_BYTES is too small on machines where SMP_CACHE_BYTES is larger
(ARC and sparc64) - using SMP_CACHE_BYTES here would address that.

I think this:

static struct {
	spinlock_t lock;
} ____cacheline_aligned_in_smp percpu_switch_lock[NR_LOCKS] = {
	[0 ... NR_LOCKS - 1] = {
		.lock = __SPIN_LOCK_UNLOCKED(percpu_switch_lock.lock),
	},
};

will address these things.

> +static inline spinlock_t *lock_addr(const struct percpu_ref *ref)
> +{
> +	unsigned long addr = (unsigned long)ref;
> +
> +	addr >>= L1_CACHE_SHIFT;
> +	addr ^= (addr >> 8) ^ (addr >> 16);
> +	return &percpu_switch_lock[addr & (NR_LOCKS - 1)].lock;
> +}

<ai>The hash is correct for serialization, but it omits address bits 12
and 13 with 64-byte L1 lines.  Four refs at the same offset in
consecutive 4 KiB pages can therefore collide.</ai>

Using hash_ptr() here should address.

