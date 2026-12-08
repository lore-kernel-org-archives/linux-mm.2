Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2695606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewGAOiAp
Received: by kanga.kvack.org (Postfix)
	id 905E96B05B4; Tue,  8 Dec 2026 09:43:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B6126B05B5; Tue,  8 Dec 2026 09:43:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A44E6B05B7; Tue,  8 Dec 2026 09:43:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5AE056B05B4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:43:30 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EA46C1A0BA7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:43:29 +0000 (UTC)
X-FDA: 85521084138.30.0118164
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 3BAF740002
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:43:28 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ewGAOiAp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741008;
	b=F/2w85+77MH1xDoSMkB9emi4Pl4ObAAzPOdTxz80WCCZh4uBrXD5hIchcHl2DotldllSqJ
	G438Z8x66VpEXdM2Kt05hWQi7vehnvj5hbq/OJ6c8K1KatNIv9ovakpY1M2wYkRCyM3f8V
	12b7Bz6y/0b1CyJAoFujZPRXCfqvWoc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741008;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zUMtQep1dmEmo/3uGiJwG+zV8Qh//XZJkMkO7k23Lag=;
	b=X0JR31DVauVlYGPS8cJWwXmUWIdAR460Mv4o/jLPA1DQa/27/Ct6rnsaZsgoUrvpoV9g0t
	oLlxIGBeDt55bKiQk+bXfMs5k+gBqgeaofaC9FT4hN09Abri4h+c9DPXzGd4qvHfG2Kyf8
	q0sudqzCFZDzWQ9jGqHitqvAEN4f8YY=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ewGAOiAp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6171C41159;
	Tue,  8 Dec 2026 14:43:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39C611F0092B;
	Tue,  8 Dec 2026 14:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741007;
	bh=zUMtQep1dmEmo/3uGiJwG+zV8Qh//XZJkMkO7k23Lag=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ewGAOiApSbMze5JHI9U/Llw0ScAu8oMeHyiDjVBUj+O41FXYIO+EErtimUTdDcSEB
	 wKl5xKsmgqipGUKsEkUZKUrDqM9FrW6XlOtgg3nj0iNW4pMjj8UVCuCI6AfQqoyUwg
	 CMsli7yyhZK6LuQMmxsLaLyV7lhJpLNkCUMs1nmvRCZJ9wdR37FCaXFT4PpbR2cOKj
	 bDjgF9eChAhxoswnoh6xJLJB9OCULcwCq9QZN23/eV0fgcSo88PL43PFytN9EKQXAu
	 L3GdiSBCMg5RZ4kKHrH0hWhAnG0o4ggi+Uj5LyzYPOu8PjjYpfdsmYtRdQiFf6rZ9B
	 nsnohVm7tXISg==
Message-ID: <sashiko-outbox-256782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 06/10] rust: alloc: add abstractions for allocating
 from a `sheaf`
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Hindborg" <a.hindborg@kernel.org>, "Tamir Duberstein" <tamird@kernel.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "Matthew Wilcox" <willy@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Uladzislau
 Rezki" <urezki@gmail.com>
Cc: linux-mm@kvack.org
In-Reply-To: <20261207-xarray-entry-send-v7-6-a49dd24aa827@kernel.org>
References: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
 <20261207-xarray-entry-send-v7-6-a49dd24aa827@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:43:25 +0000
X-Rspamd-Queue-Id: 3BAF740002
X-Stat-Signature: zkfrisabewm3zzfajenbntdqcrjq9c7i
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796741008-465558
X-HE-Meta: U2FsdGVkX1+/a5X3+7QLUlT8fDQp7ebkwCw68RZrjiy5tnbbJ0h0bMc2eBtttmVRkQgMXdwILq8Ik54Gd70uM5fKyKjPNIrKgP5LRJX1D5bO+il5coYiWy4vjEc7MCAhzhwB85s5a8/Q082ChYVCqFTmf6tScdMWqjXEYZOAJY3POem1TkOIbDYyc1Bga6PARDySSNjcA07dUeoaFxXF5fsFxZgShjJKeM/PX5y8aLdAiT4vK34wan56yD9nYd8rKQ8RrtbafkNXZY474bwv8QpCK5liMqTw/tZ8nB/PzhLQNXYITnKkFNxHMArq9BszS12BsY/jGLoVmIWGukC4L5tXH3zzuGRYXTgDmdUJejT1QugjSJXa8cyVQMhoP7ATHrDuOAelaeLHye8ryX1VTyZ20E7tufMCc28uMzvWkNxdiI75675EjY6MezwnCw/vteP/lkzXzdLfCHuV/vWkajOnVkwGVrNG5zg3CsWPbfVHs19Wa3f/5VGWuUgxT2OxMiNfw0gB+0Df3c8YntbC3gTRJCw8lMfBzUQQthV18EFrjMSPDOjiNifM4DllyMn7dV9K7dr0awfwV1Oi47JarxHmUk3HuZnblrhjZOm8dQ0ZBO2excZx5q4SCCmTFp0ejBMGxWXwm6V+yf8hzV66RstC43a8KjoxUYcslyVACbTXiv8faVzSBIdRMJwI7390XEdW6eB/LUJ12Kg8pYL8aj0N+XZIcYrwjlFa6Uyxc5hwwD19IN4uKmpZ+CyqJxcfkoO5yjZTpmXt+rfrIV4LS5yv6jdEGzLyDf3Pc0rPJiNaNv6hVUUFOoiZOhA3ZW1MKk41rTYReeEPLCmfFIyxGBqFfhqEfdI6E2xUB5AjLVe5Ppd/lXwKF5WNXEXyq7Gaft9gTMkj7+kyAgHYJ3XKN+C2XaE4e4oZf9ETepBD3Irn9Wi3J7nhctcfBWgs7voyCxrhBrpjmdWnoO4BT1q
 kMh7vdcI
 erHRbW01tiUSB6Uhnm6rE7t49Rdfl8ZQaMgSEz0uImYogybDrqtYNSx/4S8SAtSbrBKJTH3B94iYyi9Mx4kOPpoxuWC1SmahV0XI04pbpXBsHAbYayGigKEUli63muHr07p3w/wtzlKdMZ2147QtwCXRy4SBNw0JNxFTXsHZ4C/SqD7rVWLNgg7VoBjbIfUMSqS7AKnbMIupuClM6qkKHqRTC5RMx2/UcEKQukiK1Zx7ng3FuKsijq4MHuZmhinZjBQivyu19kcmQ9BxEQY9rABbtmrtkQWAe2RPMg9bIlzLKI/X7mlcGakoRZQm9z5WVNASXdB0Vzdm4keFxjcdr+94mY7UlLkU3pHO8Nc5cKfrlEaQwQ1x4Tu1xopkVNFstGlCL3Z54htp96ca0blTLYQl3w67rRZQsE9i7y34tjtirl+eK1AEWPbYo+x47yL/AsXmr5cO2djdJFvF88iCt2w+V5Ksg62Y/jQk9QiL8U2qgCTnw2e7EEwcIolEv/ewHoT0hVlYjZrWOZQHCw0J9LtvWJdzOy9ls23crNgiaVnoLpFO5WZMiIkATobgvAuveGP8twJviFnogZmz10zmFtpvY0tFW8O1pmgCvlCqJDVCuKtZCUmWI0anlR787nPH4r7fm+5idU9ZLNqwXlVcPYkcFwK+XNof1DcFDR6KShTLJ89/sr2ay+01bN5b9i2NaCMfTX+nHGS6ST2geBiORuMmxYbwOpcHPcMlugRbtQzY1lmz7PYHx5vfNS2C78G0tud2JyBaR3YkBV/RxVHS+puJMfA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] rust: alloc: unvalidated ZST and oversized T in
  KMemCache::new()
- [High] rust: alloc: unsafe local_lock in sheaf prefill/return from
  atomic contexts
- [Medium] rust: alloc: KMemCache::new() accepts non-static name stored
  in alias_list
- [Low] rust: alloc: restrictive KMemCacheInit trait bound and redundant
  signatures
- [Low] rust: alloc: commit message misnames KMemCache and sheaf() docs
  omit EINVAL
--

commit 0a2c83bdbecf889eb789ab9247e39216f1b93173
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: alloc: add abstractions for allocating from a sheaf

This commit adds Rust abstractions for slub sheaves (KMemCache,
KMemCacheInit, Sheaf, and SBox) in rust/kernel/alloc/sheaf.rs along with a
C helper for kmem_cache_alloc_from_sheaf().

> Introduce a reduced abstraction `KMemCacheInit` for `struct kmem_cache` to
> support management of the `Sheaf`s.

[Severity: Low]
This isn't a bug, but the commit message refers to KMemCacheInit as the
abstraction for struct kmem_cache, whereas KMemCache wraps
bindings::kmem_cache and KMemCacheInit is the initialization trait.

Also, the Errors doc section on KMemCache::sheaf() only mentions ENOMEM,
but size.try_into()? returns EINVAL when size exceeds c_uint::MAX.

> diff --git a/rust/kernel/alloc/sheaf.rs b/rust/kernel/alloc/sheaf.rs
> new file mode 100644
> index 0000000000000..2d8aa237a90a1
> --- /dev/null
> +++ b/rust/kernel/alloc/sheaf.rs

[ ... ]

> +    pub fn new(name: &CStr, sheaf_capacity: u32) -> Result<Arc<Self>>
> +    where
> +        T: KMemCacheInit<T>,
> +    {
> +        let flags =3D 0;
> +        let mut args: bindings::kmem_cache_args =3D pin_init::zeroed();
> +        args.sheaf_capacity =3D sheaf_capacity;

[Severity: Medium]
Can passing a non-static name with sheaf_capacity =3D=3D 0 cause a
use-after-free during late init?

When sheaf_capacity is 0, __kmem_cache_create_args() does not set
SLAB_NO_MERGE and calls __kmem_cache_alias(name, ...) before
kstrdup_const().  If a built-in Rust module calls KMemCache::new() during
initcall level 6 (before late_initcall(slab_late_init) sets slab_state to
FULL) and the cache merges with an existing one, sysfs_slab_alias() stores
the raw name pointer on alias_list without copying it.  If the caller
drops the temporary CString after new() returns,
slab_sysfs_process_aliases() later dereferences the freed pointer.

Requiring name: &'static CStr or setting SLAB_NO_MERGE would avoid this.

[ ... ]

> +        let ptr =3D unsafe {
> +            bindings::__kmem_cache_create_args(
> +                name.as_char_ptr(),
> +                core::mem::size_of::<T>().try_into()?,
> +                &mut args,
> +                flags,
> +            )
> +        };

[Severity: High]
Can KMemCache::new() trigger a divide-by-zero or slab buffer overflow when
T is a zero-sized type or larger than KMALLOC_MAX_SIZE?

With CONFIG_DEBUG_VM disabled, kmem_cache_sanity_check() is a no-op stub,
so __kmem_cache_create_args() does not reject size =3D=3D 0 or sizes above
KMALLOC_MAX_SIZE.  For a ZST, calculate_sizes() leaves s->size at 0 and
calls reciprocal_value(0) -> do_div(m, 0), panicking the kernel.

For a type with size near u32::MAX, 32-bit unsigned int arithmetic in
calculate_sizes() or kasan_cache_create() can wrap to 0 (divide-by-zero)
or to a small size <=3D KMALLOC_MAX_SIZE, creating an undersized cache that
Sheaf::alloc() then overflows when initializing T.  Validating
0 < size_of::<T>() <=3D KMALLOC_MAX_SIZE would prevent both.

[ ... ]

> +pub trait KMemCacheInit<T> {
> +    /// Returns an initializer for creating new objects of type `T`.
> +    ///
> +    /// The initializer is applied to newly allocated objects when they =
are
> +    /// allocated from a sheaf via [`Sheaf::alloc`]. The cache itself ha=
s no
> +    /// constructor. The initializer should set all fields to their defa=
ult or
> +    /// initial values.
> +    fn init() -> impl Init<T, Infallible>;
> +}

[Severity: Low]
Does KMemCacheInit need to be a mandatory trait bound on KMemCache, Sheaf,
and SBox?

Since KMemCache::new() sets args.ctor =3D None and initialization already
runs in Sheaf::alloc(), requiring a single zero-argument, infallible,
unpinned initializer per type prevents callers from passing runtime
arguments, using fallible or PinInit initializers, or allocating foreign
types.  Accepting an initializer directly in Sheaf::alloc() (like
KBox::init) would simplify the API and remove those bounds.

Even if the trait stays, the T parameter on KMemCacheInit<T> is redundant
with Self, and KMemCache::new() repeats a where T: KMemCacheInit<T> bound
already present on the impl block.

[ ... ]

> +impl<T: KMemCacheInit<T>> Drop for Sheaf<T> {
> +    fn drop(&mut self) {
> +        if !self.dropped {
> +            // SAFETY: `self.cache.as_raw()` and `self.as_raw()` return =
valid
> +            // pointers. Using `GFP_NOWAIT` because the drop may occur i=
n a
> +            // context where sleeping is not permitted.
> +            unsafe {
> +                bindings::kmem_cache_return_sheaf(
> +                    self.cache.as_raw(),
> +                    GFP_NOWAIT.as_raw(),
> +                    self.as_raw(),
> +                )
> +            };
> +        }
> +    }
> +}

[Severity: High]
Is it safe to create, return, or drop a Sheaf from atomic or interrupt
contexts using GFP_NOWAIT?

Both kmem_cache_prefill_sheaf() and kmem_cache_return_sheaf()
unconditionally take local_lock(&s->cpu_sheaves->lock) rather than
local_trylock().  On !CONFIG_PREEMPT_RT, local_lock() only disables
preemption, so a softirq or hardirq interrupting a sheaf operation on the
same CPU re-enters the lock:

kmem_cache_prefill_sheaf()
  local_lock(&s->cpu_sheaves->lock)
  pcs =3D this_cpu_ptr(s->cpu_sheaves)
  <softirq/hardirq>
    Sheaf::drop() -> kmem_cache_return_sheaf(..., GFP_NOWAIT, ...)
      local_lock(&s->cpu_sheaves->lock)  <-- re-enters lock, races pcs->spa=
re

This triggers lockdep_assert(__tl->acquired =3D=3D 0) and can alias or leak
pcs->spare.  On CONFIG_PREEMPT_RT, local_lock() acquires a sleeping
rt_mutex, so calling KMemCache::sheaf(), Sheaf::return_refill(), or
Sheaf::drop() in hardirq, under a raw_spinlock_t, or with preemption
disabled sleeps in atomic context or deadlocks even with GFP_NOWAIT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-xarray-ent=
ry-send-v7-0-a49dd24aa827@kernel.org?part=3D6

