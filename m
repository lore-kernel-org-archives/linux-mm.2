Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C2E2606A332
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 10:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7X1Q8Bf
Received: by kanga.kvack.org (Postfix)
	id 242296B05B4; Mon, 21 Dec 2026 05:06:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F20E6B05B5; Mon, 21 Dec 2026 05:06:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BA016B05B6; Mon, 21 Dec 2026 05:06:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CAEE06B05B4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:06:02 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4BC08A95F9
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:06:02 +0000 (UTC)
X-FDA: 85567559364.29.E89C606
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 916801A0014
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:06:00 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W7X1Q8Bf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797847560;
	b=L6mldrGSunyvUR8JWHeroG2YkcjUzFWKuOJyBapBY8FJ5ebH3NG6cXXlxrLZXWmlu6Uj+m
	LbFvOtwB2syIEUoriyN0oxa7nnitUQLWXxcaiIM24TjDwdjW/NA9yNNnhGnMXa9N9Xiok3
	JzaE4zFDqbKlaMO7l8o8Pa3XOYm6dL8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797847560;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wbyk3fNX5iESGxZ85qOoJnB6pFqGDVYxt43X6XyUKqw=;
	b=LjPwTAdE5XSNJGkdTRqMvVF3QnYTM7rDCALLhsK309CSUh7SmXr1GW3kFmJ9pEudFCHQwS
	dPe2o3rfRZrTlyUQ85vx7EekvLGpQdruUg5cD5aYmkW0hnXY2CmLzdMg8BDyecEMrmrEjI
	1co1gn+ZSrmC/A56jhy/jLNjpgBwRgs=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W7X1Q8Bf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5A48E441C0;
	Mon, 21 Dec 2026 10:05:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA36C1F000D9;
	Mon, 21 Dec 2026 10:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847559;
	bh=Wbyk3fNX5iESGxZ85qOoJnB6pFqGDVYxt43X6XyUKqw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W7X1Q8Bfg85qF3iUcFG5CqdHith0C2DOloyI9TkjZlU0EoYPKwcUwfz8ye1VY2YZm
	 N/blRvEGSpB/7K0amQpHCN7Mj7emVvOzxS8ueOpNmWCINJeFqcqskKzGLhPoMqcWVx
	 P3VyGVGGbHh4VXw4F5v7/tsmG12OhoHCcKqeTrutbQugvas0VLh/+SQT/6AFR6G4T4
	 0uvoJH9AlTwsNnubljmqSecFl2v/j7Nd4HneSbbwkrpT22WQAgMRJZx6AVtOhH9ZOL
	 wJbQ6Tr2w+eaq5A1XMVVkuoZSHEfz7CA2CjP0DfLIpY+W0L3svP93qsVXniRNkWHNs
	 JnH22RDFkX+UQ==
Message-ID: <sashiko-outbox-281421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 7/9] rust: alloc: sheaf: allow use of C initialized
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
 Rezki" <urezki@gmail.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Clark
 Williams" <clrkwllms@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>
Cc: linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, "Daniel Gomez" <da.gomez@kernel.org>, "Philipp
 Stanner" <phasta@kernel.org>, "Mukesh Kumar Chaurasiya" <mkchauras@gmail.com>, linux-kernel@vger.kernel.org
In-Reply-To: <20261220-xarray-entry-send-v8-7-c04255faf9f8@kernel.org>
References: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
 <20261220-xarray-entry-send-v8-7-c04255faf9f8@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 10:05:57 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: jdnz63ftzzz19iebz5hsexno14jhpxi7
X-Rspamd-Queue-Id: 916801A0014
X-HE-Tag: 1797847560-613328
X-HE-Meta: U2FsdGVkX19RoXL5PiPOFXAspeSuPfRajHg5Fyhe8dPZd3DHg8k87jMtayqU4itnm0LsTYXKW8aOo9njHWlsmlwU5N1XqY7JusEDYRwHT7qF5z4zEUN/ToBWb52QBILh/fr3WGd1FOTweaKCI525JK+AitKx5akSwe70idKqo3PJA2p5iTMmwka9F1EykgLFrTM+GbDXMkmy07Q+jWgvX84cYX4fDZvedroDNRUwIK6qbt5447iDizf03lzcKnF+yaiG87LwGVOzKIWJ5dNI4jf1hWEAJrpQXmRwpHizV30uy68iey6zoTldJPCdfdja3TaJXz6DxxICYIXJtnKwq/RF53gv+4TGGOdEoLeb4NhYTx5u4lG07tvWoyOGbQeQ6umkEJwKJ1YzARbHZNAesxDl6bU9DvNK6I3cbHAkFWaFGGNYSvt3hmGSHBiSYT8WYi7/nljEzTJkMe+RCkeXrOB93347GVeo7cpak48RKiBM1HFl6g/l85y/ifrMJcbjJoevgVhSHEodstqI5+leDgDBwb7s68JzNllV/UihF2UjYfsLGUxQp0SoMmzHy4HNfpwWGzSLBd0RJHdze2rf+Vjg/ZJUtYmKvIWAXHEPdxI03f1hWqciQLhprWz6CbXVqb3Om/8Jfqpw8V419FBzQxC8/Y96+tC2j3T7whPRI8IOoPzs0At+DfAWqxwrI3TCAAin6tpVYKbwZ1bhTtTAM4bj+Uit2Cu7YZKA3tPB0RW9E2c8X6BMgX7wkr+jpy0v0IOsofh40Spxf0yAUwyRbY/uyvtBIcY9SrPUa9h89wrOzi7zKRCelEcOK5RmGi54jC1Px04S0hYerocL+/jV0rYQA9HHhaUeuuYNQvAGm5/Entu5ywJiUbTkfukuAGHXugU2QVsxfC6k4Eh+c0VNiLwu8Pi8lkHudNUPDkMLUle5z6hyAe51OtS+CHkBb12MA/CtGNp4LqREPQDyq+T
 ZojX7kFK
 UDPczM04JvlG2UirVFw8oBiiPD/N9zGVHZeZ876XXPYHDH47gRDvcM+QawnCGGSXAvMDhFxIrdtYMrPYBZ4Ddrqj+2o6g2L+QSxooQwqbrsozBZ6ill7csVscHto2qCDE67zuwJ5W1wUt4gcbw117UISeoQWTUH6tU3JuEjcgGO8HvI27VEBtt+ffiVo8fxBRn/47j6QfTTZeYCSaBijVK72QERdZltw1D0Py8cuJ/7br80FJM2HTDOBBcYO5+eP+XGfoy41mG7pFqebYb+oRk6lhq106SGD3lTMI8l9NeaEFTaRCH/g1tJ7LntjgkspkCpobCO6Fjg3s1FJT9eG7sEJGHVw0r9eEojyZQ5Xyep2fHqdK1QSOoXCJ8ncIaTKYOk4Q7QYtufm9hTUVMmf4szY8LzWUEGDfvogor+JRnuPPYfrT05C2uQFcO0ZSwLuKw5Ob7jMGTuOS8SPBRGOuVGlyrn0pgxqAJHCa7cSeFwL+ZgV2/Na1DuijOXyCMqHtvZ31OyDTtIXUTAqrQoLXOwlMxtoi4oh9lI1PbwNRiDV1jOyWRxvx7i89xvn+KEWSizdQQIvhFY9bnSnbTKdQq0KitcXvHiSblheGeSEIoPIkEh5rt3ZwiHvJEhXCir1tNO7mQJ+Qhl6481fPwaWjJU+Tu9BDWNGdWgtQqG+s95KSh422eFrsohX5+DjfhhFxjwlLyitx4pU77k+/1Uk8lQHZE2tGso6GbM0VJIra+BXRBz8D8WscFXmAmnbG/2zT6XucPxvteEPUYggUFbB3R5hQDA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] rust: alloc: sheaf: KMemCache covariance in T allows unsound
  subtyping
- [Medium] mm/slub: local_lock() in sheaf APIs enables safe Rust IRQ
  re-entrancy UB
- [Low] rust: alloc: sheaf: CacheMode publicly exposes module-internal
  as_raw()
--

commit 8edff2f73ae87607fbe71f48ef4423a75e0c2201
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: alloc: sheaf: allow use of C initialized static caches

This commit extends the Rust sheaf abstraction to support static
C-initialized slab caches, pins sheaf-allocated objects, adds an object
lifecycle model for caches with constructors, adds sheaf refilling, and
exports the SLUB sheaf functions.

> diff --git a/rust/kernel/alloc/sheaf.rs b/rust/kernel/alloc/sheaf.rs
> index e337df7129893..ecf601b3580c2 100644
> --- a/rust/kernel/alloc/sheaf.rs
> +++ b/rust/kernel/alloc/sheaf.rs

[ ... ]

> @@ -82,22 +110,24 @@
>  //! - Creating a regular sheaf takes the lock.
>  //! - Returning or dropping a regular sheaf takes the lock, unless the s=
heaf
>  //!   was filled from the memory reserves.
> +//! - [`Sheaf::refill`] takes the lock when it replaces a regular sheaf =
with
> +//!   a larger one, as it returns the regular sheaf.
>  //!
> -//! Creating, returning and dropping an oversize sheaf do not take the l=
ock.
> +//! Creating, returning and dropping an oversize sheaf do not take the l=
ock,
> +//! and neither does a refill that keeps the sheaf.
>  //!
>  //! Without `PREEMPT_RT`, taking the lock only disables preemption, so an
>  //! interrupt handler on the same CPU can take the lock while it is held=
. A
>  //! caller cannot rely on a sheaf being oversize, as the allocator selec=
ts
>  //! the sheaf capacity of the cache. A sheaf must therefore not be creat=
ed,
> -//! returned or dropped in hard or soft interrupt context.
> +//! refilled, returned or dropped in hard or soft interrupt context.

[Severity: Medium]
Can safe Rust code trigger same-CPU re-entrancy on s->cpu_sheaves->lock
from interrupt context?

KMemCache::sheaf(), KMemCacheHandle::sheaf(), Sheaf::refill(),
Sheaf::return_refill(), and Sheaf::drop() are all safe APIs, and safe
Rust callbacks such as kernel::irq::Handler::handle() run directly in
hardirq context.  Documentation alone cannot enforce a soundness
requirement on safe functions, especially Drop.

On !CONFIG_PREEMPT_RT with CONFIG_LOCKDEP=3Dn, kmem_cache_prefill_sheaf()
and kmem_cache_return_sheaf() in mm/slub.c acquire s->cpu_sheaves->lock
(a local_trylock_t) with local_lock() instead of local_trylock(), which
only disables preemption and does not prevent IRQ re-entrancy:

kmem_cache_prefill_sheaf()
  local_lock(&s->cpu_sheaves->lock)
  sheaf =3D pcs->spare
  <hardirq>
    Handler::handle()
      KMemCache::sheaf()
        kmem_cache_prefill_sheaf()
          local_lock(&s->cpu_sheaves->lock)
          sheaf =3D pcs->spare  <-- same slab_sheaf claimed twice
          pcs->spare =3D NULL
          local_unlock(&s->cpu_sheaves->lock)
  pcs->spare =3D NULL
  local_unlock(&s->cpu_sheaves->lock)

Both contexts then own the same slab_sheaf pointer, leading to aliased
mutable references, double allocation, and use-after-free when the sheaf
is returned.

Switching kmem_cache_prefill_sheaf() and kmem_cache_return_sheaf() to
use local_trylock(&s->cpu_sheaves->lock) and fall back to their existing
non-percpu paths would prevent this re-entrancy.

[ ... ]

> +#[repr(transparent)]
> +pub struct KMemCache<T: KMemCacheInit> {
> +    inner: Opaque<bindings::kmem_cache>,
> +    _p: PhantomData<T>,
> +}

[Severity: Medium]
Does PhantomData<T> make KMemCache<T> unsoundly covariant in T?

Because KMemCache<T> is covariant in T, &'static KMemCache<T>,
KMemCacheHandle<T>, and Arc<KMemCacheHandle<T>> are also covariant in T.
In Rust, for<'a> fn(&'a u8) is a subtype of fn(&'static u8), yet they are
distinct types that can have different KMemCacheInit implementations.

Safe code can define a covariant wrapper W<F> with InitOnAlloc for
W<for<'a> fn(&'a u8)> and Constructed for W<fn(&'static u8)>, create a
cache without a constructor for the subtype, coerce the handle to the
supertype, and allocate through Constructed::on_alloc() (a no-op).  That
hands out uninitialized slab memory as a Pin<SBox<W<fn(&'static u8)>>>,
and the reverse coercion can cause use-after-free and double free.

Using an invariant marker such as PhantomData<fn(T) -> T> in
KMemCache<T> would close this soundness hole.

[ ... ]

> +pub trait CacheMode<T: KMemCacheInit>: private::Sealed {
> +    /// The reference to the cache that is held by a [`Sheaf`] and by an
> +    /// [`SBox`] of this mode.
> +    type CacheRef: Clone;
> +
> +    /// Returns a pointer to the C cache that `cache` refers to.
> +    ///
> +    /// [`Sheaf`] and [`SBox`] use this function to pass the cache to th=
e slab
> +    /// allocator. It is not meant to be used outside of this module.
> +    fn as_raw(cache: &Self::CacheRef) -> *mut bindings::kmem_cache;
> +}

[Severity: Low]
Should CacheMode::CacheRef and CacheMode::as_raw() be hidden in a
private supertrait?

KMemCache::as_raw() and KMemCacheHandle::as_raw() are private, and the
doc comment above notes that CacheMode::as_raw() is not meant to be used
outside of this module.  Because CacheMode, Static, and Dynamic are
public, external crates can still call Static::as_raw() or
Dynamic::as_raw() to extract the raw *mut bindings::kmem_cache pointer.

Moving CacheRef and as_raw() into a private::CacheModeOps<T> supertrait,
matching how Lifecycle hides its methods in private::LifecycleOps<T>,
would keep raw pointer extraction module-private.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-xarray-ent=
ry-send-v8-0-c04255faf9f8@kernel.org?part=3D7

