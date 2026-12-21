Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04FA4606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 10:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWytCKAM
Received: by kanga.kvack.org (Postfix)
	id C06056B05B5; Mon, 21 Dec 2026 05:06:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B8F116B05B6; Mon, 21 Dec 2026 05:06:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A31AB6B05B7; Mon, 21 Dec 2026 05:06:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 788096B05B5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:06:04 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E944141468
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:06:03 +0000 (UTC)
X-FDA: 85567559406.30.3C546DE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 2C1E4C0019
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:06:02 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oWytCKAM;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797847562;
	b=taJQlip/qvDK7HaFHH5iHaJEypFRz8pGMmGqdTNetwx6jrgAMNG1Ep3z+Om2Si/HAUPcBv
	SakeJirByVpskFI2In7OpcZ1hnKC3iTnbSTXcyHuHaemYpB3h/v249361+0ytlWusgVhut
	uhLZSlLWc/KAeTinK7SAjmYu4O3vMrs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797847562;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9hp95B1ZUbdCVVW4Mt/vAtdg6NcNC+My1tinkCjciOE=;
	b=D/KaX5HVQwUKU1+IqzVeDDb7PeCoDXkUkYSN2C83TMs3yey0k41xSN/AucvcVkpAJFwSMl
	8x0YONFyxbQ8AJpN3WDU4QXWvuK4RxwxKOaQqEaf6m27rBrLBkaqvxuvP3dBmHl2oPh4fd
	d2ib7YDg+t92iNm6W8Zgxj+3bbHviIY=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oWytCKAM;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7C46944DB0;
	Mon, 21 Dec 2026 10:06:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8EA1F000E4;
	Mon, 21 Dec 2026 10:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847561;
	bh=9hp95B1ZUbdCVVW4Mt/vAtdg6NcNC+My1tinkCjciOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oWytCKAMnjSB0GdaYxjHvXPz/C5s+mBjsX06NW+X87laOraNftAIRMyQ5HBJV10Q2
	 mQ8dbvSY3QdwO0L0TXtLqi1s/vAiCpIfik8qlKW8IJb79cU3mvfcsWRCXo8G5kFlrY
	 OqipBKJrFLfv31HNoNt0N7uHGRxR1Jo13yLxzgk4E/IY+IiVR5XMcRvxPwmzWO9iTj
	 P32cQwjkdVll1xXt6yCk0xRrvfANc3qT+oiWWkchwEpoqhQB4mAt0UgQAN3KKLs3Qt
	 W9qkveqsCqz+9vwDP5ft8LZU7RZHGWqbe0KdMjJCWPduFF4axkJkruKMvtsjwJDKPS
	 TQAijxs94ofFw==
Message-ID: <sashiko-outbox-281422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 8/9] rust: xarray: add preload API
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
In-Reply-To: <20261220-xarray-entry-send-v8-8-c04255faf9f8@kernel.org>
References: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
 <20261220-xarray-entry-send-v8-8-c04255faf9f8@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 10:05:59 +0000
X-Stat-Signature: 94arkeouskd5zczmoszuxpsehohemm53
X-Rspam-User:
X-Rspamd-Queue-Id: 2C1E4C0019
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797847562-534641
X-HE-Meta: U2FsdGVkX1/GG9e4W/Sjznl4wweZe92pSFATGxlASzRwMYXLCvjAJzk3Cbs/bfa4E/Fe28P2zvDnhFKkUaXVdQUlHE9tPwXOz6+yWRurxAKGUkPJHN8QeF5aDaUWgPUCR0WUmfJA2mWWJPWFslPH0iwGvUicbqkaT91HcHwhIBYFFqv0uS6A9BuFDJ63Uz1q+DQ046MwGsnyxMoo6MOhKOjs0OMLS5clIddnu+quLlN3f+BSm+02ltVnVZLlxeEUY4MD51yPs+t7lYQzcJGzgfgPFSkm7frGzqRgQNHmHBzihkeoVoT+AuJdMKT3OrYQlYF4BcnG5n4WfRJX5m9hLFkY2bdnE4eYWKdMwIggayfRf2Y7ITq2X7mtncsi8mULNmb9UKoe4/D2VXp8EHwIGiaYFVfr+Rbswq/MYozzPvr1ZlqKS//fT7vnZvWBLzk4wMTAMQRIEI4GUJ1BivX5YtdoMtQA5kXswrEQO6cwztJj2qXdtDjCEAe8hC0V0ahf05SMfwAVo9U40WXiA54s64mMSG8ulxKssRSij8YpEaA5Z7LgzYHNWLM81MhG7qt648Cufw5tMsERpRa5SR6eXzWIGfNnC8HOuXzJN3gAPi9remDK4ABARGXS0gktm0wicyJiZn42GeuQSMG3ShFEErT4FyeoVIGfnal0ZO8QMLksj0K2wnxNNayUW2VNwxRGy/vidTaqYhreH3iJoHu6CFsq11sBWPRdS9unkr3XF8EmEoqhAUfXB4ifnqvd5+HqhIcqMqLIelg/y/ufLdZGh5DeixVRClhs6VdHQZpN0ksNXnWuoFHXZ9pLIPFgEJ7bVqpme2cYMfms9U12yWC+IBWjqgBM9R5Hssx3Jzs6QUfMv96EoKm/ouFgZ+vPgnWh4vT+y0SUNrNf8Ju0tOKfhEl/HtHy2BePMpqzGaWTFevVxWpeCaIHaXYt/TTXCLFC9l+llBmp/MydC5EozGK
 xs+AEUxk
 a8cl7LIOqsiXhT+YPkfks+QVk/o3ri4OnhM+eat5RJFL9c6X5mi3ew33uFdiBkCfFbi67GHWMEbv3GU3ZXJx2E4eb2GScYrFY6vI13c/rtTqmia2PJjv05G7hQhT6Cr5NhwXGCLbsol+dfbu9RDNPAxJiTrZBgAT7KMHBoJGZUtR+M9upI7+05AoAPV7wMxCOgYOH6Knis+XzWB2XSUVqIZfgs+ntthgWuY3mVr1qwGxgass+NaYFQZ6iOUZatm9kMHlCj6w1+Hg7KyjTyXCw5dGPh1KXk2IVqmHEgu3suB7zL/qtfHyT8lB78ShATNsUF3GweILscUvXZwe8m9WrhoVfxMkFft7wCn1D+bcp454lpehpANJu25ADrlTJLGsb9uZg9uEyIr1oxs0WYSblOnC+MXwcplIncoGY42SaILQkmfxY/ebpwoY09UUpw+qG2zkf6TyVFrsKkFL0uSCkYTUuYccygB+Kn18iNJGC6pvyVDWTUAdbc8ulLGPO8ZWva0vPqAHZ9wcr7rqqbBY59JVuYcLSWydWMuW83tl8Kf16CobO3diFXkvJ0i7XilmNN8lW3jzVW6VPtu3U8Nu+NzMtAmmH+KAr65yAgQxRU2wM7DzrC8SiMkrSaLoOobmb7jmsFbx60rGlaxZwg05PBywgjPelwal95811OT96VnR4Zbwp0eNZWFXKZIpo7n8N2OMfkwbf4MQ15P7uCs3fiL8Jv2hWpj5r3ArtCIJboHtWP1Ufh3QG8FcufaYr8O8cJy0bPrOpu3Weze3UoZnQtPx5qQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] rust: xarray: insert() tries GFP_NOWAIT before sheaf and
  repeats slowpath
- [Low] radix-tree: export radix_tree_node_cachep with EXPORT_SYMBOL_GPL
- [Low] radix-tree: set sheaf_capacity in radix_tree_init() for XArray
  preload
--

commit 57ede4390c984634eeb3acb59b03863aecbe3bfb
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: xarray: add preload API

This commit exports radix_tree_node_cachep and adds a Rust XArray preload A=
PI
(XArrayNode, XArraySheaf, xarray_kmem_cache(), MAX_NODES_PER_INSERT, and
Guard::insert_entry()) so callers can preallocate nodes in a sheaf before
acquiring the XArray lock.

> diff --git a/lib/radix-tree.c b/lib/radix-tree.c
> index 976b9bd02a1b5..be27f4b2ed3c1 100644
> --- a/lib/radix-tree.c
> +++ b/lib/radix-tree.c
> @@ -33,6 +33,7 @@
>   * Radix tree node cache.
>   */
>  struct kmem_cache *radix_tree_node_cachep;
> +EXPORT_SYMBOL(radix_tree_node_cachep);

[Severity: Low]
Should radix_tree_node_cachep be exported with EXPORT_SYMBOL_GPL instead of
EXPORT_SYMBOL?

This slab cache pointer was previously private to lib/radix-tree.c and
lib/xarray.c.  The advanced xas_* API it is paired with, the sibling
radix_tree_preloads variable in lib/radix-tree.c, and the Rust kernel crate
symbols are all GPL-only exports.

[ ... ]

> diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
> index bfa717ac89e74..88953b92ccf21 100644
> --- a/rust/kernel/xarray.rs
> +++ b/rust/kernel/xarray.rs

[ ... ]

> @@ -60,6 +73,147 @@ macro_rules! new_xarray {

[ ... ]

> +/// The maximum height of the tree of an [`XArray`].
> +///
> +/// A node of the tree resolves `XA_CHUNK_SHIFT` bits of an index.
> +const MAX_HEIGHT: usize =3D (usize::BITS as usize).div_ceil(bindings::XA=
_CHUNK_SHIFT);
> +
> +/// The maximum number of nodes that the insertion of one entry into an =
[`XArray`] allocates.
> +///
> +/// An insertion that finds this number of nodes in its [`XArraySheaf`] =
does not fail with
> +/// [`ENOMEM`]. Nodes that the insertion does not use stay in the sheaf.

[ ... ]

> +pub const MAX_NODES_PER_INSERT: usize =3D 2 * MAX_HEIGHT - 1;

[Severity: Low]
Does radix_tree_init() need to set kmem_cache_args.sheaf_capacity so that
sheaves of size MAX_NODES_PER_INSERT stay on the SLUB fast path?

On 64-bit builds with CONFIG_BASE_SMALL and CONFIG_KASAN_GENERIC enabled,
MAX_NODES_PER_INSERT is 31 (matching RADIX_TREE_PRELOAD_SIZE), while KASAN's
64-byte redzone bumps the 192-byte xa_node object size to 256 bytes.

With args->sheaf_capacity left at 0, calculate_sheaf_capacity() sets the
capacity to 28.  Every xarray_kmem_cache().sheaf(MAX_NODES_PER_INSERT, ...)
call then takes the oversize sheaf slowpath instead of reusing per-CPU spare
sheaves.

Passing struct kmem_cache_args with .sheaf_capacity =3D RADIX_TREE_PRELOAD_=
SIZE
in radix_tree_init(), similar to maple_tree_init(), avoids this demotion.

[ ... ]

> @@ -645,34 +862,79 @@ fn replace(&mut self, new: *mut c_void) -> *mut c_v=
oid {
>          old
>      }
> =20
> -    fn insert(&mut self, value: T) -> Result<*mut c_void, StoreError<T>>=
 {
> +    fn insert(
> +        &mut self,
> +        value: T,
> +        mut preload: Option<&mut XArraySheaf>,
> +    ) -> Result<*mut c_void, StoreError<T>> {
>          build_assert!(
>              T::FOREIGN_ALIGN >=3D 4,
>              "pointers stored in XArray must be 4-byte aligned"
>          );
>          let new =3D T::into_foreign(value).cast();
> =20
> -        // SAFETY: `self.state` is a valid `xa_state` by the type invari=
ant. By the same
> -        // invariant, `self.state.xa` aliases the xarray reachable throu=
gh `self.guard`,
> -        // whose lock we hold. `new` came from `T::into_foreign`.
> -        let old =3D unsafe { bindings::xas_store(&mut self.state, new) };
> +        let result =3D loop {
> +            // SAFETY: `self.state` is a valid `xa_state` by the type in=
variant. By the same
> +            // invariant, `self.state.xa` aliases the xarray reachable t=
hrough `self.guard`,
> +            // whose lock we hold. `new` came from `T::into_foreign`.
> +            let old =3D unsafe { bindings::xas_store(&mut self.state, ne=
w) };

[ ... ]

> +            unsafe { bindings::xas_clear_mark(&self.state, bindings::XA_=
FREE_MARK) };
> +
> +            match self.status() {
> +                Ok(()) =3D> break Ok(new),
> +                Err(ENOMEM) =3D> {
> +                    debug_assert!(self.state.xa_alloc.is_null());
> +                    let node =3D match preload.as_mut().map(|sheaf| shea=
f.alloc().ok_or(ENOMEM)) {
> +                        None =3D> break Err(ENOMEM),
> +                        Some(Err(e)) =3D> break Err(e),
> +                        Some(Ok(node)) =3D> node,
> +                    };
> +
> +                    let node =3D SBox::into_raw(node).cast::<bindings::x=
a_node>();

[ ... ]

> +                    self.state.xa_alloc =3D node;
> +
> +                    // On allocation failure, `xas_store` leaves `XA_ERR=
OR(-ENOMEM)` in
> +                    // `self.state.xa_node`, which makes further operati=
ons on the state fail
> +                    // immediately without consuming `xa_alloc`. Reset t=
he state so the retry
> +                    // walks the tree again, as `xas_nomem` does.
> +                    self.restart_at(self.state.xa_index);
> +                    continue;
> +                }
> +                Err(e) =3D> break Err(e),
> +            }
> +        };

[Severity: Medium]
Can XArrayState::insert() avoid falling back to GFP_NOWAIT allocations and
restarting from the root for every node when a preloaded sheaf is provided?

Because self.state.xa_alloc starts as NULL even when preload is Some,
xas_store() -> xas_alloc() tries kmem_cache_alloc_lru(..., GFP_NOWAIT) under
xa->xa_lock before touching the sheaf, entering __pcs_replace_empty_main()
whenever the per-CPU main sheaf is empty.

Under memory pressure where GFP_NOWAIT fails, popping one node from the
private sheaf does not refill SLUB, and xas_alloc() clears xas->xa_alloc
after consuming it.  A multi-node insertion (up to 21 nodes on 64-bit) then
repeats the SLUB/buddy slowpath and root restart per node under xa->xa_lock.

bindings::xas_clear_mark() is also called on each ENOMEM iteration even
though the store failed.

Extending xas_alloc() to consume a preloaded sheaf or linked chain of nodes
in xas->xa_alloc (as xas_split() does via parent) and moving xas_clear_mark=
()
into the Ok(()) branch would avoid both the repeated slowpaths and the
quadratic tree restarts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-xarray-ent=
ry-send-v8-0-c04255faf9f8@kernel.org?part=3D8

