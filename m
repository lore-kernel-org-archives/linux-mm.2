Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6ECE606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iO0bwvel
Received: by kanga.kvack.org (Postfix)
	id 3866F6B05B5; Tue,  8 Dec 2026 09:43:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3101A6B05B7; Tue,  8 Dec 2026 09:43:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18A546B05B8; Tue,  8 Dec 2026 09:43:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 977166B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:43:32 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2C3A680C80
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:43:32 +0000 (UTC)
X-FDA: 85521084264.07.8CA810B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 658D540006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:43:30 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iO0bwvel;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741010;
	b=gRqLhx39V+8eE1C3eV+QRnvs2aeDUz/d7igSBSkW4f8WoWNpHXQVA9lgCqKAi5sTMtRHZJ
	QLeR+BWpXt9hGPJDxPOT87PIAPObMHbPmDsbN+qfCLfPP/kkhl1Iayg2KI4yH57osr1w8H
	vFfd+p8eho1L1VEiLH+1Hdl3IAPA30c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741010;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fUcnrP8sLXBFL74z5tNort1vqkV1Sso9HNbunjRg49Q=;
	b=UB6rCHwmDhNTbS2NObnPZ+K/9TrrrXxYvVanZTlOCl0akxF+uMxAOsB7yAHYQPyx/fk5AX
	nw4Hg/OwLN+gA/fWHFUGUfssHsBqmmyqX1uy6g0hIrTTDUogAWyJDXf0G8rXyZnRcVrnop
	iPlHp0spj3n0n4bUUTm28ycZDbJvhHM=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iO0bwvel;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B14F145739;
	Tue,  8 Dec 2026 14:43:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B966B1F0092B;
	Tue,  8 Dec 2026 14:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741009;
	bh=fUcnrP8sLXBFL74z5tNort1vqkV1Sso9HNbunjRg49Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iO0bwvelEkUv7vH2yQ4P1KFUXEExpp3aHPXGJh///eWQB4cBhzwG0fbuuurKPxSyr
	 wBCCrljxadJrgT02q4Ge1F73TKXAFR2H7BmaQTNAUQ2tFALE3LmijEUoRXQLqXNscX
	 dQe/YpEwjFFT/7q4LnZVgXlPim+u2FwKY9bjUhzKXEecypdPEBt8K1J9dLpuGodGef
	 qjZitqIaEmWzSCPW58ew4Zq1dn3hM5xsFPqU9FKfMoeS0L6EwLHPxN2twnn34VjGaK
	 Ic6ZLkOqyq3eAmsVBP3zAYmdMNdZpuAZNiTpdCIJjv+0Ofc/WfI2yxh+v2wPpAqjz+
	 yPRPqiLREZPRA==
Message-ID: <sashiko-outbox-256783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/10] rust: alloc: sheaf: allow use of C initialized
 static caches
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
In-Reply-To: <20261207-xarray-entry-send-v7-7-a49dd24aa827@kernel.org>
References: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
 <20261207-xarray-entry-send-v7-7-a49dd24aa827@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:43:27 +0000
X-Stat-Signature: 9g93q399zarktih9945f7qkqpkjxp9ip
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 658D540006
X-Rspamd-Server: rspam07
X-HE-Tag: 1796741010-603824
X-HE-Meta: U2FsdGVkX1+YKGIxTXcdY1uO8eDEzQqb1jkj6EQxfqwCMXVGxLBm/kDejfAiYQrgJorEv+xo2yOmHh7eLO2W3sE8YNC11P7kSmaeVg5GnCs2jcId0fRv4o0w4Ij9LD+psiVGRzRz6Qy3RknqFyHsWN1xslbM/9B1dCZhw3kw9dZkFlyKaC6MgFj6yw7XPM7Jbv1oGCCjZHMfiZPpGQ2d+HUqDUZ0ikFz7bVn8kFceV2di3S3G30+N2bXMcq7Nxuv9M+KugDcG/t8oYuotlYW8uLa15JiS7wNDoQXFmHF8l0RXyUcyxrfOsDcdA6LBY/5FiQ91HmPeCE4Pn/vPsMzNXZQSLBZg4UIeoUNhnZF2jeHmY7ym8g4/qWiQuCviNwZRaNG0gxnGPduqS156MpK3fpuFzRoCwCGWKAQnn36gTlmD0cXE/rM2UgUZfB2FTeBmGQphSWfx9bjfE7kQkp26PdGgQlOEFUSJkS84dMupv/1WesyQcqeU5S8pQX2vujiZG/1IQNR9HP9uGHHOWAYa9qjRe8zp21n2G8Vkch7V79h4HZBST1xYRGYaaYyDs5xx525KF/HDezAY1cf0No2a47Y63jGnH3xLezVP0OZEUJ7/7pCGpmSYE7YVc7Q1ZIKJp2mwW4jsuzRteTSQWNIanEKATkXXz1BIzeJcUSdbhGLKZBVW+22+xmfXWZd1kJX2EhTAPQkOzmHbdbdWHYsVIM4MBPyhydNQOEFiCNE0hxXn6LlEjIYLi6XeFkVgGplsdhZ5wL2ZF0k7LphKLMSibn4kRNkSvpY/auywVqudydJMDVHG7xRmcnOa3MRL3dXo7BQXOjjp7W+vWWHPA9TMhS7kIESOm6h+45SW9e3l7aS0cexcKdOgI9z4E/qNF/L8yYI8EJbn+p0rhlGJJE2RIjkS0HAjr06ZVVLStTFLRnK100qsL5k37Y8dxZPSNXxisaOxLbh7giuaZxz57Q
 cSKKIB1B
 SN3lIctzP87A8vxRv8kYhxQs2WzEmyO1Z1tXC6IKmDrb1ZcQpLBFRFkNTDZVjmbuO+1+fYQ+eA565+x2Ym777+2oKUxFsVTW5M9cZ3uojAzECeW9HfL3dTbqJJ57p8peKFSjtv44RJs8PmVl5KuYrNkzcpWPDrpNfY7z7NScX+/dSd4kp7H3NxG9Im9ORvlvUBJVYFEo1IADHXpUAPFWy4fT6M4hlbYnU9/LmMA1FzESQC9e7Blx4onTlDV8iBwiEz8WMtjdkYB07vmQ/Wnrh1YFW4vUY5twwLF1stKW0zW+GCrVvN4MLojmhibznpcXkSrlG12pEE+jetKs7chy4AUOuBa+ix3lSVdhyygoIHWzTAc1fcjrjWQ6uGwIYMXqqvGBXz+FlfK031pmLkbQM9vSrpMyCqD40lIXGdryq/YPHy8lPRXZYValSeCV0EIr4shhg4/9zTea0+CKJPduRApfJ/Pvp6LeTj8iVWJQkBmoQ+yGhYaegQLmjvRdhcFIdiemoZtncMna4Ckrrnh7Zj0lP2HFBRcBFvEZNmwKqZBvJPMFucy5DWwB1/pfO4fXhnA/3S9vzRWDt9AYBxVZHcWPGmv+FlXtVeqoC5FbYWKrkhc3xyXVv/GSpUl2bFPZuUWN/Xl1e87sliCl5CEgF1h6mDvuV9HaXKMTkrV2GFtgUPJhJZ/E095e/m2dZHQx8jaE4JLO5wTqu0UNmtz30PZX+xcQq+XGgaMnWo7efc9rHJwT2ShNPWk17ALoXnp89lmy9iPUljERQSv9pZPRUKTlEKA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] rust: alloc: sheaf: KMemCache::from_raw() omits ctor and RCU
  safety rules
- [Medium] rust: alloc: sheaf: runtime CacheRef enum bloats SBox and
  Sheaf fast paths
- [Medium] rust: alloc: sheaf: missing size validation in
  KMemCacheHandle::new()
- [Medium] mm/slub: local_lock in sheaf APIs violates Sheaf non-sleeping
  guarantee
- [Low] rust: alloc: sheaf: SBox::into_ptr() shadows T and breaks naming
  conventions
- [Low] rust: alloc: sheaf: StaticSheaf carries redundant lifetime
  parameter
- [Low] rust: alloc: sheaf: Sheaf::refill() reverses size and flags
  argument order
- [Low] rust: alloc: sheaf: commit message omits Sheaf lifetime
  rationale
--

commit 3c17147c013f0d8898da53b45d0746f46b3bfd60
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: alloc: sheaf: allow use of C initialized static caches

This commit extends the Rust slab sheaf abstraction to support static
C-initialized kmem_cache instances alongside dynamically created
reference-counted caches, adds Sheaf::refill() and SBox raw-pointer
conversion helpers, and exports the underlying SLUB sheaf functions.

> The `Sheaf` type now carries lifetime and allocation mode type parameters.

[Severity: Low]
Could the commit message explain why Sheaf gained a lifetime parameter?
Tying DynamicSheaf to ArcBorrow's lifetime prevents a sheaf from outliving
its handle so dropping a sheaf never sleeps in kmem_cache_destroy(), and
that lifecycle trade-off is worth recording in the changelog.

> diff --git a/rust/kernel/alloc/sheaf.rs b/rust/kernel/alloc/sheaf.rs
> index 2d8aa237a90a1..f2ce4f2072161 100644
> --- a/rust/kernel/alloc/sheaf.rs
> +++ b/rust/kernel/alloc/sheaf.rs

[ ... ]

> +    /// Creates a reference to a [`KMemCache`] from a raw pointer.
> +    ///
> +    /// This is useful for wrapping a C-initialized static `kmem_cache`,=
 such as
> +    /// the global `radix_tree_node_cachep` used by XArrays.
> +    ///
> +    /// # Safety
> +    ///
> +    /// - `ptr` must be a valid pointer to a `kmem_cache` that was creat=
ed for
> +    ///   objects of type `T`.
> +    /// - The cache must remain valid for the lifetime `'a`.
> +    /// - The caller must ensure that the cache was configured appropria=
tely for
> +    ///   the type `T`, including proper size and alignment.
> +    #[inline]
> +    pub unsafe fn from_raw<'a>(ptr: *mut bindings::kmem_cache) -> &'a Se=
lf {

[Severity: High]
Are the safety preconditions of KMemCache::from_raw() sufficient for
constructor-backed caches like radix_tree_node_cachep or for
SLAB_TYPESAFE_BY_RCU caches?

radix_tree_node_cachep is created with radix_tree_node_ctor(), which zeroes
each node and runs INIT_LIST_HEAD(&node->private_list).  SLUB only runs the
constructor on fresh slab pages, so C callers expect freed objects to keep
those invariants intact and xas_alloc() asserts
XA_NODE_BUG_ON(node, !list_empty(&node->private_list)).

Because SBox unconditionally implements DerefMut exposing unpinned &mut T,
safe Rust code can call core::mem::swap() on two SBox values and move
self-referential fields like private_list to the wrong address, and
SBox::drop() then calls drop_in_place() followed directly by
kmem_cache_free().  Without T's Drop restoring constructor invariants, that
returns corrupted nodes into radix_tree_node_cachep.

Separately, wrapping a SLAB_TYPESAFE_BY_RCU cache allows concurrent C RCU
readers to race with Sheaf::alloc() initializing the object and SBox::drop()
running drop_in_place().  from_raw() should either forbid constructor-backed
and SLAB_TYPESAFE_BY_RCU caches or spell out the constructor-restoration and
RCU requirements in its safety contract.

[ ... ]

> @@ -185,8 +310,7 @@ pub fn new(name: &CStr, sheaf_capacity: u32) -> Resul=
t<Arc<Self>>
>          // `kmem_cache_destroy` is called in `Drop`.
>          Ok(Arc::new(
>              Self {
> -                cache: NonNull::new(ptr).ok_or(ENOMEM)?,
> -                _p: PhantomData,
> +                cache: NonNull::new(ptr.cast()).ok_or(ENOMEM)?,
>              },
>              GFP_KERNEL,
>          )?)

[Severity: Medium]
Can KMemCacheHandle::new() panic or create an undersized cache when T is
zero-sized or near u32::MAX bytes?

KMemCacheHandle::new() is a safe generic constructor that passes
size_of::<T>().try_into()? directly to __kmem_cache_create_args().  When
CONFIG_DEBUG_VM is disabled, kmem_cache_sanity_check() is a stub returning =
0,
so neither !size nor size > KMALLOC_MAX_SIZE is rejected.

For a zero-sized T, calculate_sizes() in mm/slub.c leaves size at 0 and
calls reciprocal_value(0), triggering a divide-by-zero panic.  On 64-bit, a
type with size in 0xffff_fff9..=3D0xffff_ffff wraps ALIGN(size, sizeof(void=
 *))
to 0 in 32-bit arithmetic, causing either the same panic or (if slab debug
or KASAN metadata is added after the wrap) a tiny slab slot that overflows
the heap when Sheaf::alloc() initializes T.  Rejecting size_of::<T>() =3D=
=3D 0
and size_of::<T>() > KMALLOC_MAX_SIZE in KMemCacheHandle::new() would close
both cases.

[ ... ]

> +/// A sheaf from a static cache.
> +///
> +/// This is a [`Sheaf`] backed by a `&'static KMemCache<T>`.
> +pub type StaticSheaf<'a, T> =3D Sheaf<'a, T, Static>;

[Severity: Low]
Does StaticSheaf need the 'a lifetime parameter?  KMemCache::sheaf() always
returns Sheaf<'static, T, Static>, so defining
StaticSheaf<T> =3D Sheaf<'static, T, Static> avoids forcing callers to carr=
y a
redundant lifetime.

[ ... ]

> +/// A sheaf created from a [`KMemCacheHandle`] holds a reference to the
> +/// handle. Dropping the sheaf never drops the last reference to the han=
dle,
> +/// and thus never destroys the cache: [`KMemCacheHandle::sheaf`] ties t=
he
> +/// lifetime `'a` of the sheaf to the [`ArcBorrow`] it is called on, so =
the
> +/// reference the [`ArcBorrow`] was created from outlives the sheaf. A s=
heaf
> +/// can therefore be dropped in a context where sleeping is not allowed.=
 Note
> +/// that this does not extend to [`SBox`] instances allocated from the s=
heaf.

[Severity: Medium]
Is it actually safe to drop a Sheaf (or create one with GFP_NOWAIT) in any
non-sleeping context?

Both kmem_cache_return_sheaf() and kmem_cache_prefill_sheaf() in mm/slub.c
acquire s->cpu_sheaves->lock (a local_trylock_t) with local_lock() rather
than local_trylock().  On !CONFIG_PREEMPT_RT, local_lock() only disables
preemption, so a hardirq or softirq on the same CPU can nest into the lock:

kmem_cache_prefill_sheaf()
  local_lock(&s->cpu_sheaves->lock)
  <hardirq / softirq>
    Sheaf::drop()
      kmem_cache_return_sheaf()
        local_lock(&s->cpu_sheaves->lock)  <-- re-enters lock

This trips lockdep_assert(__tl->acquired =3D=3D 0) in __local_lock_acquire(=
), or
silently races on pcs->spare without lockdep.  On CONFIG_PREEMPT_RT,
local_lock() takes a sleeping rt_mutex (and barn->lock / n->list_lock are
spinlock_t), so calling these functions from hardirq, NMI, preempt_disable(=
),
or under a raw_spinlock_t sleeps in atomic context and violates raw lock
nesting.

kmem_cache_prefill_sheaf() and kmem_cache_return_sheaf() would need
local_trylock() with a fallback path to support interrupt contexts, and the
Sheaf documentation should state the actual context restrictions.

[ ... ]

> +    #[inline]
> +    pub fn refill(&mut self, flags: kernel::alloc::Flags, size: usize) -=
> Result {

[Severity: Low]
Should refill() take (size, flags) instead of (flags, size)?  Both
KMemCache::sheaf() and KMemCacheHandle::sheaf(), as well as kernel::alloc
APIs such as Vec::with_capacity(), place the allocation flags last.

[ ... ]

> +enum CacheRef<T: KMemCacheInit<T>> {
> +    /// A reference-counted handle to a dynamically created cache.
> +    Arc(Arc<KMemCacheHandle<T>>),
> +    /// A pointer to a static lifetime cache.
> +    Static(NonNull<KMemCache<T>>),
> +}

[Severity: Medium]
Can the cache reference be encoded via the compile-time mode parameter A
instead of a runtime CacheRef enum?

Because both variants hold an 8-byte NonNull pointer, CacheRef<T> is 16 byt=
es
on 64-bit, growing SBox<T, A> (and Option<SBox<T, A>>) from 16 to 24 bytes
and Sheaf<'a, T, A> from 24 to 32 bytes.  It also leaves runtime discrimina=
nt
branches and Arc clone/drop glue on the Sheaf::alloc() and SBox::drop() fast
paths even for Static sheaves across non-inlined boundaries.

In addition, KMemCacheHandle::sheaf() still clones an owned Arc via
self.into() even though DynamicSheaf is now lifetime-bound to
ArcBorrow<'a, Self>, adding an unnecessary atomic refcount inc/dec per shea=
f.
Using a sealed mode trait with an associated cache-reference type
(&'static KMemCache<T> for Static; ArcBorrow<'a, KMemCacheHandle<T>> for
Sheaf and Arc<KMemCacheHandle<T>> for SBox in Dynamic mode) would keep SBox
at 16 bytes, eliminate the runtime branches and extra refcounting, and
enforce the Static invariant in the type system.

[ ... ]

> +    #[inline]
> +    pub fn into_ptr(self) -> *mut T {

[ ... ]

> +    #[inline]
> +    pub unsafe fn static_from_ptr(cache: &'static KMemCache<T>, value: *=
mut T) -> Self {

[Severity: Low]
Does SBox::into_ptr(self) shadow any inherent into_ptr() method on T?

SBox implements Deref and DerefMut, so ownership-transferring conversions
should be associated functions without a self receiver, following
Box::into_raw(b: Self) and ARef::into_raw(me: Self).  Naming the pair
into_raw / from_raw would also match Box, Arc, and KMemCache::from_raw() and
drop the redundant static_ prefix inside impl SBox<T, Static>.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-xarray-ent=
ry-send-v7-0-a49dd24aa827@kernel.org?part=3D7

