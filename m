Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8662606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfsX6gkM
Received: by kanga.kvack.org (Postfix)
	id 8B7136B05B8; Tue,  8 Dec 2026 09:43:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8685F6B05B9; Tue,  8 Dec 2026 09:43:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 730EF6B05BA; Tue,  8 Dec 2026 09:43:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4E35A6B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:43:37 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C7A67A8B4F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:43:36 +0000 (UTC)
X-FDA: 85521084432.22.992D0FF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 23EF6100009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:43:34 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gfsX6gkM;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741015;
	b=hgGyJbop52tI6s5lVj3JnOk91zapRaOXA7qPRGzIRhlwasZP0vRUiKL10qfoI10WUI2IG9
	ELit9X9rAPS5b3dlJFO3gFkM7AtsdbGcsj1Gw0LayI2ngbKFNti+cFZyAT5dl3cemnGyUt
	JDk5dU7kdV6TuS28XOrW+dECKg7RBVA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741015;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3sv2zkm0y7yolnrcmHYZffwVN9wz9O1ruT4hkuJjkoE=;
	b=q3RilMWLUHih8qDia53x+T7I4qTQEShS+cWsg70k4T6yqyacx8Ib+1l0wzgXJvUff+Wra+
	LMBVk4tQLO0mdLodG1RZ48njM5KM94euwSf6ay0e8MJgTZ6P8ndq5d1ZtFkcvqZXJzFJSF
	ZoIT46iGFx0l9z+do9cJYxyWM0HszbE=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gfsX6gkM;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B037061952;
	Tue,  8 Dec 2026 14:43:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CF481F00936;
	Tue,  8 Dec 2026 14:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741014;
	bh=3sv2zkm0y7yolnrcmHYZffwVN9wz9O1ruT4hkuJjkoE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gfsX6gkMrqkKCxF7kV4PnQwmDNiYxfCWfVpCHYOe39Je9YKD7W/f0m2Ok/HzCGCZF
	 rh6KpSUQvpKsUQkfOQg3ILsUSAAPustLvV2sVIeCGf9C9FP7zi6MuBieGPWBz+XRyX
	 5/GnXf9rtuQDvwhwk0L1Qu+XL3FWl+nSApuQhXY7E1oKrL4DNw/0wmfIE9YEA1byCe
	 eCTE8vKVZ1616cI1KyCFy3Dof33S/NmSYa7TKgIaapT+6Uj61pjdr/AiQeCsapKhnc
	 n6/bxwcGCHOi83CYfnFmVch+A0QUHhKoF/vwOCHgaKNvEbHMsJA9sGscN2rUgAvOFt
	 IaZGqgRrZdqQA==
Message-ID: <sashiko-outbox-256785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/10] rust: xarray: add preload API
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
In-Reply-To: <20261207-xarray-entry-send-v7-9-a49dd24aa827@kernel.org>
References: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
 <20261207-xarray-entry-send-v7-9-a49dd24aa827@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:43:32 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 23EF6100009
X-Rspamd-Server: rspam03
X-Stat-Signature: 7m3razj9o7knq4awwu5uxsd8m6hnparq
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796741014-300873
X-HE-Meta: U2FsdGVkX19tUu6znUZeat2ft6/1hvdsDRipZXfouwfqozNJMGyvvmETBQ8qo9byJXjsS0hKmdzislgxZRbJKDtHDk98Pf44dodDVTP52xIAFOb5ImUg93P4YFXZum6AyXEihFYSoDz9LmhfMq8rdZ4uqUWS0fSiEPM7Z66/PX1nFU8RBolyyCjzzjhmlKk+H98E1HXyqAOdroku3iVuAKVxta0uVmXJ8dnGccTSnRIpN+FOG2BxCZqZbVWpL4j1zQKmo6ZwDV4p2BeSRJiv8yuh5bqenPk+7z+aPF5B1rkNfeqZWCy7zBvrNiE7N8CRDroGUKkNCq2L59JFjLZYQkKBPCm+HJk9/4oy83aNgd0m2fWuEXiKRen6vpZ+HM9UZo1Oa2qcdkjW1FVQnUKXAjfhQv+i4Y2FEcy9ExGmRDndhhIEj4hXMOoWjNk1qbOOuqPvO4i4qaU0m0H0Co/O/mFco++vBJ57AaGCkt+q5qbWEZ5h4fBldzI7eQ17OAnY3IEJyXuRqfcALBLXzSXj5ODzbSNFmvCcB1d/i3bG9lVufa42pD5eOQPYujUNXDZ/7L/N86KnFJMONDnhXVOwsVdoHXvJt2MqrYL4cGY6DZxaYmwNfSjU0fnU/WjECWgGZT1SKreN5PQToCqWmTL+Nize+IH3wtDOccmQbaBCM+idxolnryOBJPDw04kJ79uamW7wqniXFplC11ut87/IXnUoJcwCXMloqJevbvUYBmV+CuHBbga0EA/cRPjr3gQocD+YpDPbLJk6gO2Nw+0kDA7vSBeEvl3+ocPJKsPA3Xmr8OPduc0jgqSzjN0rfmE77w2w8zCVlpkNHc1Ief3pKrtraUGCCb51ZaI8LvJRK8tLM7A36eOk9yBogRnxi5lVEk1ZKChfQP3ZnPaiOAyN2afaI3WZdnnXbUQFan13487xb3/kV8RvDo+ProbMmHPjBHqGL8JDTfTDyJ1qwST
 wb4/Or1d
 AA0XF6LMWkYxf/+hzQdwYub5X/NdL5IWUZyOG4v19uIv8A/s2oMJ1QFjCxy/HI6EoKEu29NdjlEvOQNVp9/oagkdmDYjprRFAD9u0VJFEMO5MvssshZ8ONBUKyh0ovqsY8bqHtGE+aH3g29feEGbCE0j8PderaCe6mvmG4gOnj5dqDhJKwBZkhIiw1x3RgZWuTuTrzzOtr+T2pzgp7c5FhoCF8n0Fw/J98v0KVckxmVBPhB/ybo0oU12h3Tw/Y0R4LiGfvOKTeDorxSs25/9uFYROXh8g3+m7vDDT6g8k9cl/8sBqeQiCTRZWrAruGJJOLutDYiJzSgHXDXPio5OVKfyuQaU5DJqld2cKSlvkdYjgOUX0sdWtmhVC9tN1HRXN2pT68o8Cg0+f4HIEpdTCzleDT+XTRltrHrghR3X0WctUAkGLn8A2nJXP2cpCc8PXhJozKC4/QzfCvz3SIbAMq/ji+UqiYbVDPAm/WtQceyPkEEoxr9wU55LQUyo6LAqfH4D93+yxcLDyChp+Swf/q+cwaD9AlRQ/RGkTjxUdhrxeydPplFcHBcKvSUjRjUq6H1vzQEzkZH+2LNcNKEPIpdS/WP8O22ZuJCRqwwS1w/z2G2agCNgKY3vHFaH7YsaVlv1YASHwDVI0NSTeNwize77yAArH/6joj1BplR7xYNJ5be9NJi8a2bPh6yQ+hjm55xQmHCt+YHR2dEnbWniZBQR4Ol6qCApWB1LdDZ13YmSqfAjqHgJqGcmL5iTLtqQnkgKEpQFf/od7hV8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] rust: xarray: movable XArrayNode allows safe Rust to corrupt
  slab cache
- [Medium] rust: xarray: redundant radix_tree_node_ctor() export and
  call under xa_lock
- [Low] rust: xarray: unused XA_CHUNK_SHIFT and XA_CHUNK_SIZE in
  bindings_helper.h
- [Low] rust: xarray: unnecessary Drop on XArrayState adds lookup
  overhead
- [Low] rust: xarray: missing #[inline] on small kernel abstraction
  wrappers
--

commit 063bfdf2fcb8e5331c296ca7f439c040145ada9c
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: xarray: add preload API

This commit adds a preload API for Rust XArray insertions using preallocated
node sheaves backed by radix_tree_node_cachep, and updates VacantEntry and
Guard insertion methods to accept an optional XArraySheaf.

[Severity: Low]
In rust/bindings/bindings_helper.h (lines 141-142),
RUST_CONST_HELPER_XA_CHUNK_SHIFT and RUST_CONST_HELPER_XA_CHUNK_SIZE have no
users in rust/ and are not mentioned in the commit message.  Can they be
removed, or wired into a helper for computing the worst-case node count to
preallocate?

[Severity: High]
In rust/kernel/xarray.rs (lines 84 and 108), can safe Rust corrupt
radix_tree_node_cachep by moving an XArrayNode?

XArrayNode::init() uses pin_init::init_from_closure() to call
radix_tree_node_ctor(), which initializes the self-referential
node->private_list via INIT_LIST_HEAD().  Because init_from_closure()
permits moving the initialized value and SBox<T, A> implements DerefMut
without Pin (rust/kernel/alloc/sheaf.rs, line 768), safe code can allocate
two SBox<XArrayNode, Static> handles from xarray_kmem_cache() and
core::mem::swap() them.

Moving copies private_list bitwise so its pointers still reference the old
address, and SBox::drop() frees the node directly back to
radix_tree_node_cachep without repairing it.  SLUB only runs s->ctor when
formatting a new slab page, so later C allocations receive a node with a
non-empty private_list, hitting XA_NODE_BUG_ON() in xas_alloc()
(lib/xarray.c, line 392) under CONFIG_DEBUG_XARRAY or corrupting memory when
workingset_update_node() (mm/workingset.c, line 644) unlinks stale pointers.

Wrapping StaticSheaf in an opaque XArraySheaf newtype and keeping XArrayNode
and xarray_kmem_cache() private would prevent safe callers from moving
slab-backed nodes.

[Severity: Medium]
In rust/kernel/xarray.rs (line 116), does XArrayNode::init() need to call
radix_tree_node_ctor() on every preloaded allocation?

radix_tree_node_cachep already uses radix_tree_node_ctor as its SLUB
constructor (lib/radix-tree.c, line 1604), and radix_tree_node_rcu_free()
(lib/radix-tree.c, line 301) restores slots, tags, and private_list before
returning freed nodes to the cache.  Calling radix_tree_node_ctor() again
from Sheaf::alloc() zeroes all 576 bytes of struct xa_node while holding
xa_lock and requires exporting radix_tree_node_ctor() from lib/radix-tree.c
(line 1570).  If XArrayNode is encapsulated so nodes only come from
radix_tree_node_cachep, XArrayNode::init() can be a no-op.

Separately, rust/bindings/bindings_helper.h (line 143) duplicates the extern
declaration of radix_tree_node_cachep instead of declaring it in a C header
shared with lib/radix-tree.c.

[Severity: Low]
In rust/kernel/xarray.rs, xarray_kmem_cache() (line 84), XArrayNode::init()
(line 108), and Guard::insert_entry() (line 593) are small kernel-crate
forwarding wrappers and should be marked #[inline] so external crates can
inline them without LTO.

[Severity: Low]
In rust/kernel/xarray.rs (lines 624 and 630), does XArrayState<R> need a
Drop implementation calling free_xa_alloc()?

state.xa_alloc is only ever populated inside XArrayState::insert(), yet
attaching Drop to XArrayState<R> adds a non-inlined free_xa_alloc() call
under xa_lock on every read-only lookup such as Guard::load() (line 314),
since passing self.state to extern C xas_load() prevents LLVM from proving
xa_alloc remained null.  It also forces ManuallyDrop and unsafe
core::ptr::read() in XArrayState::into_guard() (line 815) and extends Entry
borrows to the end of the lexical scope, requiring the explicit drop(entry)
added in rust/kernel/xarray/entry.rs (line 36).  Cleaning up xa_alloc inside
XArrayState::insert() before returning would avoid these drawbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-xarray-ent=
ry-send-v7-0-a49dd24aa827@kernel.org?part=3D9

