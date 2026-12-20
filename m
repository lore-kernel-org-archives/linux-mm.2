Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CAF10606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 10:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCjCt5N5
Received: by kanga.kvack.org (Postfix)
	id 9F9D96B05B2; Sun, 20 Dec 2026 05:04:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9AB536B05B6; Sun, 20 Dec 2026 05:04:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 899976B05B7; Sun, 20 Dec 2026 05:04:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 611E16B05B2
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 05:04:51 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CD1448106B
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:04:50 +0000 (UTC)
X-FDA: 85563927540.27.6E594AB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id F24014000C
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:04:48 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MCjCt5N5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797761089;
	b=j7UkzV+g/cJTXG2V+u25Gn4k6j/jOTY5QOpWM8L3hNKTPALFputRyLA4SFQ28yGSXqw0rg
	YtmYuIL00kl5wbcUuf3coy6HlsaOgBrenzA3Ra2gK0kIyd/KXMuZQLZWs3slcaAxC6W9Wl
	vzeZl7kble+zEcrHEO/++lvTCZQXQhM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797761089;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=qeNepwEZMwC1HxI0IijJ/ZbhqLQZ10G9BHD+3nUXKkc=;
	b=bjYynSr3vv6pyMQPsES0CayMk6g8ZkLs4h1893ihvOEVm85Al/0ONynkLKdBJINSflTOnz
	H9CF07kFTqzl/DBVC9cVkXa7gvdXLH4b+KWPQdqGuoLmUWYzpyJtT8G49MNMdAR8okWTCe
	SjBEDaXo+y4Pp6qrsSdnknEaLBH1p2c=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MCjCt5N5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E2DB640A6C;
	Sun, 20 Dec 2026 10:04:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A18D1F000D9;
	Sun, 20 Dec 2026 10:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761087;
	bh=qeNepwEZMwC1HxI0IijJ/ZbhqLQZ10G9BHD+3nUXKkc=;
	h=From:Subject:Date:To:Cc;
	b=MCjCt5N5OT18n7jjr0Y3OlBloOXfO4ChJeZj9Gu0V0PG6lh6XqR8QkEW1gIXf2mFl
	 y/drFezKjpwccXJmdLXEGrmGYbdfk3oL/hDO1MUdHfJIZYtyhKDGau8ZhtG8TJh1DJ
	 4nIs3o+KRKKFE/UFpwCJIb1CWE7PnxQuJYK5DoIyENWGYCr4JB6OrL21HkWSDcDvIW
	 tFKTrIhIobqnyKuLFag0T8EEMOjDF5qUxDYnPbarUlswB97iUhrVk+wsf4Y2SGN2yh
	 5Xttj3KS0kMzhkY/xqHUTN9/U9GV8m/JWYxRYtaVNtSWUgpKs6+xi+Ehe3+rxwzGa0
	 w2cVu8WWygZiA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Subject: [PATCH v8 0/9] rust: xarray: add entry API with preloading
Date: Sun, 20 Dec 2026 11:04:01 +0100
Message-Id: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABKoJ2sC/33Q3WrDMAwF4Fcpvp6HLP/I3tXeY+zCi+XWbCTDK
 aGh5N3nFLZuJOzyCPQdoasYuRYexdPhKipPZSxD34J/OIjuFPsjy5JaFghoFYKWl1hrnCX35zr
 LkfskAVBDBjKGnWh7n5VzudzMl9eWT2U8D3W+VUxqnf6nTUqCDGxzTpZ1l+H5nWvPH49DPYqVm
 /CbcIDg9ghcCdUZ5UjnpLeE/k2EPUI3IhNR5+ybj4wbwtwJB2aPMOsVzubW4SkAbwh7JwLgHmE
 bkZSPKbIBAr8h3A+h2j/3CNcIlV1IpL3NtP0F3QkE2iOoEdGElNDE6JH+EMuyfAFU2aRlRQIAA
 A==
X-Change-ID: 20251203-xarray-entry-send-00230f0744e6
To: Tamir Duberstein <tamird@kernel.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Matthew Wilcox <willy@infradead.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, Daniel Gomez <da.gomez@kernel.org>, 
 Philipp Stanner <phasta@kernel.org>, 
 Mukesh Kumar Chaurasiya <mkchauras@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=17014;
 i=a.hindborg@kernel.org; h=from:subject:message-id;
 bh=qvMgzXS74Ko4CuHjIG41krf27ZCH5gCYzAhY4NOEyUI=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrJ6gXHttxLzyF0UvOgAS0fZ9nxILcfg+CwcGiM
 O5ys6JpTlWJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayeoFwAKCRD6UCkIqsW9
 0F/RD/9Kb9LZNqoChvkaXRcCmm3KYcbRBm+WBtgs6pIfZ0nGEmotWCaqb5+8hp4jg6v/paE4aV9
 qSjdY/Xg+enS6alatEzC+Op27cKRZpFxdziXXnvF0Or+ZiUkIht+AQb3jzYO/FvSrDB1Hkjtxd8
 FFD+x+NWfIDysP/NsYQQluIqDzdZFU6V7SVWsFwm6PhnPPGYj6N6sQlEPRcVBw9GVXS+0LL7ZrI
 Xdi1tSVbm3LORvc3RFAvM7bjGDfXwIaVYgKVL6vIqusxpcmfSMfC7tvZsli1e7nyPZkA1bvnOFC
 hQn9FXC4QbgPJsys7qL6zrwAlFpD+2diaVLAxXFJoy6Z7FVhfDvYeuYfpqApGGoTkI+989yWLru
 KvJ3yr1PaHuT9GWD0gsRh4ayVqf8n5ai7HbUlBQzLWOr7GUSr5YwwaMj3hjSXLJf8cdF53IH0cY
 GVm7t6eJjAjLDpGzwtJiQJMcfWw86xHnF6YFhDVn3Nxg51Pqc0SYMXX8ehK5qqmylWnvnUeyymd
 Smh3vlrSxDPtGLeYJfEdzMYdDSsqe23zmfksxlsSqxibuENScXJT9gp88HNEcoCcRtqW17Ppn5R
 eG10qJVHF8ASCDpnDELRHyjhSFJXx1oDc/GV3TajK6r22tgMOrcNIzRjcsmkEnegodbSs0eyHf2
 QEhMMFglClUhLsg==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Stat-Signature: hrcoxsewtjnkb7ndsky6nycmypbjcctm
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: F24014000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1797761088-232716
X-HE-Meta: U2FsdGVkX1+MQvrnFLFuzYZUpjpgiDwdiXqmzrIDF/vJRw/VZVy/9UKUfGhpXyJfNzNOqcsHd33MRTE/fT9U0P/1Wt7LBn3LuWs6c4n1gqgevn1NCXja9c/DH4Mq95Y1Gd8K0Rx/3fgwoNV2aQRpspuuVjsRkBwWVcFROvRMCH4Jjux7UJXBvgtgcrUwVvVFxDd6FQ/homfm4bKdSop/oo3IQCT+uugJYohKZgOdKnBdnY4XY8CogVDGn//qSTW9frLbO2cnB+bPjOWDGWxQupiS9IhZLvD3OidooBiGBci8odfx1T6FXVhD3E5Rci3lfh1mULM8SznwoZd4ShOmbQ0W+JCVup2Ya83cFQOTCtEz82vcVgyS/NNmQoZS1jV3PbmFfaPTyQj5EYnbpeRrilCkQWrIgybKY/KyOWIBcV/Qd4jPeyZW8NDhvaoXVgheUrgmPaLjhfYXXysukr8Yk6SMglf3L11A5UM66O/c+aRK3f/wh2LdVZq+TWJSsVOI4ALA3eCm9dk9EqEsF9xF24NVl96N0djYs7Rd0kyqD8UJEadkyxuJlWWnLrgUfyhRuiJf9xnZ5R33U6Lpa8XebSmRiuAjnQ2VcraKngLBjl+qHQk1NzXanT+pHWde10x/TmFkMyaGSovyjOezqT+8WqvkAMS11hzUn4lcSGa2xiQV+JKnH3H+LQkM1o4RbfVhDB7+ESTEzk8oCo4dJ99c8aq2e0n+nhHkgd6J+VCqT+594I6xNm2U7too+Q6TAN5C8mHlYAnxrvOd7ietuQsnuIWoANqvOIgANomvkThTODicN0GIAYLJhHKoRGCN/YIwwS880LKoL/eGQiZDw4TkGTx7drVcpth9Xc4BHvCfgSVXE2j+WPbQzlsaNERqsGj+UvgWUT2s05DCLHdV0AVJ2ycEC1aXqlkudmQ992vuGcbiMKmX9yOmkqWQ06u1gKIEVp2g7F2cuYqKygAVQxn
 VoKhiBRW
 o5yeCklFX62t/cLFyuex/3xUnm3WvW9/wFNGsNNS8ekA6Ccr+M7DRZoGuNYYYFdl3mYqdoXqZQm/HgMPT0bp/QZRmytioxaXPYRjq0wJlMLVbyup59xhbqS6NHreCJ95rbUCQQJa+wrmYxQTECQArqy7rryRtrBtMkPimJdsnXgf+9tBLBTwA+PacrpNUHiVMx93GgBVcxmAV3rbZAmaEwSCDEVNdo2AjmcSRPUPr2LyKaRwrUl81BWiNaJftRNuNOgzvKScthXSmCAjwK9evTn7dbQbBUNtWfXHdXUl050w2ggr4fNQDhGp4gf0GZ7SG2yre8vSitbOZU4FisMTf4ij6futCDi+20B5r6oPTIlwWgWFgwWNpoqulJXG6HepyTemAP/Q2veHgy43yFr2Icuz6oe3xvjqpYVuQMvdh+ipkzHyFeSImE+LN3Q50ExXOGNRuIEmh+0k5P+ifK9chu5+7DWi44iCabJEyPLQ/cFUk8YNJlQ4v0AEKuzI72tstcGKWpFnTidqT9Xchbqcct08Jj6HtIWYHOzbioTULY8UWBgtlwPl/L/d52eBvmcppM3JjiEEDvhQjco8RbIWRiRdl6RHz+kvLnAEEiX8wMlB6zkkle02wUmzxbXFmLDcO3KOk2sXRB/Ak9P6b1UOT1iDLEPhZ3qCq6bvQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series adds an entry API with preloading to the Rust XArray
abstractions, along with the sheaf abstractions that preloading builds on.

 - Patch 1 moves a static C helper function to the xarray header so that
   it can be called from a Rust helper.

 - Patch 2 adds an abstraction for the C `xa_state` structure and uses
   it in `xarray::Guard::load`, removing an unnecessary RCU lock. This
   is a prerequisite for the xarray patches that follow.

 - Patch 3 is a simplifying refactor of `xarray::Guard::load`.

 - Patch 4 adds two new methods for finding the next element in an XArray,
   starting from a given index.

 - Patch 5 adds an entry API.

 - Patches 6-7 add abstractions for sheaf-based object caches to the
   `alloc` module.

 - Patch 8 adds preloading to the new entry API.

 - Patch 9 documents that `Guard::store` may temporarily drop the
   xarray lock.

The series also changes C code. Patch 1 moves `xa_zero_to_null` to
`include/linux/xarray.h`. Patch 7 exports the sheaf functions of the slab
allocator, so that Rust code in modules can call them. Patch 8 exports
`radix_tree_node_cachep` and moves its declaration to
`include/linux/xarray.h`.

The feature additions in this series are dependencies for the Rust null
block driver, most of which is still downstream.

Best regards,
Andreas

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
Changes in v8:
- Pin the objects that are allocated from a sheaf, so that safe code cannot
  move an `XArrayNode`: `KMemCacheInit::init` returns a `PinInit` and
  `Sheaf::alloc` returns a `Pin<SBox<T, A>>` (Sashiko).
- Rename `SBox::into_ptr` to `SBox::into_raw` and `SBox::static_from_ptr`
  to `SBox::from_raw`. `SBox::into_raw` is an associated function that
  takes a pinned `SBox`. `SBox::from_raw` returns a pinned `SBox` and
  requires that the object was not moved (Sashiko).
- Forbid `SLAB_TYPESAFE_BY_RCU` caches in the safety requirements of
  `KMemCache::from_raw`, and require that objects of a cache with a
  constructor are in the constructed state when they are freed (Sashiko).
- Add invariants to `KMemCache` for the properties that
  `KMemCache::from_raw` requires of a cache (Sashiko).
- Reject zero-sized types and types larger than `KMALLOC_MAX_SIZE` at build
  time in `KMemCacheHandle::new` (Sashiko).
- Document that a sheaf must not be created, refilled, returned or dropped
  in interrupt context, and document the rules for `PREEMPT_RT` kernels
  (Sashiko).
- Replace the `CacheRef` enum with the sealed trait `CacheMode`, so that
  the reference a `Sheaf` and an `SBox` hold to their cache is selected at
  compile time (Sashiko).
- Add object lifecycles. `KMemCacheInit::Lifecycle` selects `InitOnAlloc`,
  where an object is initialized when it is allocated, or `Constructed`,
  where the cache has a constructor and objects stay initialized while they
  are free. `Constructed` requires the new unsafe trait
  `ConstructedObject`. `KMemCacheHandle::new` installs a constructor that
  runs `KMemCacheInit::init` for such objects, and `KMemCache::from_raw`
  requires that a cache for such objects has a constructor that initializes
  them.
- Use the `Constructed` lifecycle for `XArrayNode`. The constructor of the
  node cache initializes a node, so do not initialize it again in Rust,
  and do not export `radix_tree_node_ctor` (Sashiko).
- Clear the `parent` pointer of a preallocated node before passing it to
  the xarray, as `xas_nomem` does.
- Correct the comment in patch 6 on why `KMemCache::new` does not install
  a constructor.
- Require a `'static` name in `KMemCacheHandle::new`. The slab allocator
  can keep a pointer to the name of a cache that it merges with another
  cache (Sashiko).
- Remove the type parameter of `KMemCacheInit`. The trait is implemented
  for the type of the objects, so the parameter was redundant (Sashiko).
- Remove the lifetime parameter of `StaticSheaf` and `XArraySheaf`. A
  sheaf of a static cache has the lifetime `'static` (Sashiko).
- Swap the arguments of `Sheaf::refill`, so that the flags are the last
  argument, as in `KMemCache::sheaf` and `KMemCacheHandle::sheaf`
  (Sashiko).
- Document that `KMemCache::sheaf` and `KMemCacheHandle::sheaf` return
  `EINVAL` if the size does not fit in a `u32` (Sashiko).
- Name `KMemCache` as the abstraction for `struct kmem_cache` in the
  commit message of patch 6, and explain the lifetime of `Sheaf` in the
  commit message of patch 7 (Sashiko).
- Assert on the returned value in the example of `Guard::find_next`, and
  document that `find_next`, `find_next_mut` and `find_next_entry` include
  the start index in the search (Sashiko).
- Call `xas_store` directly in `XArrayState::replace` and remove the Rust
  helper for `xas_result`. Patch 1 now only moves `xa_zero_to_null` to the
  header (Sashiko).
- Mark the small functions of the entry API and the preload API
  `#[inline]` (Sashiko).
- Document the invariants of `OccupiedEntry`, make its fields private and
  make its constructor unsafe (Sashiko).
- Add the constant `xarray::MAX_NODES_PER_INSERT`, the number of nodes that
  the insertion of one entry allocates in the worst case, and remove the
  unused constant `XA_CHUNK_SIZE` from the bindings (Sashiko).
- Move the declaration of `radix_tree_node_cachep` to
  `include/linux/xarray.h` instead of repeating it in the bindings
  (Sashiko).
- Remove the `Drop` implementation of `XArrayState`. `XArrayState::insert`
  frees a preallocated node that it did not use (Sashiko).
- Point to `Guard::entry` for storing without dropping the lock in the
  documentation of `Guard::store` (Sashiko).
- Drop the patch that set a sheaf capacity for the xarray node cache. Most
  caches have sheaves by default now, and the default capacity is large
  enough for preloading (Sashiko).
- Describe the arguments of the sheaf functions in the text of their
  documentation instead of in `# Arguments` sections.
- Correct the documentation on the cost of allocating from a sheaf: an
  allocation takes an object from an array that the caller owns and does
  not take the per-CPU lock of the cache.
- Document that a sheaf is prefilled with at least the requested number of
  objects, and correct the documented errors of `Sheaf::refill`: a failed
  refill does not replace the sheaf, but it can add objects to it.
- Add an `// INVARIANT:` comment to `Sheaf::refill`, and give
  `KMemCacheHandle` a summary line that tells it apart from `KMemCache`.
- Add TODO comments for the documentation that names `CONFIG_SLUB_TINY`.
  The slab tree has changes queued after which the option only selects the
  default of the `slab_tiny` boot parameter.
- Use C string literals and `?` in the sheaf examples, remove unused
  imports from the module example of the sheaf abstractions and from the
  xarray examples, and remove `mut` from the array bindings in the xarray
  examples.
- Allocate with `GFP_ATOMIC` in the example of `Guard::entry` from patch 5
  on, as the example allocates while the lock is held.
- Fix documentation that was only correct after a later patch: the
  documentation of `XArrayState` in patches 2 to 4, of
  `VacantEntry::insert` and `VacantEntry::insert_entry` in patch 5, and of
  `KMemCacheInit` in patch 6.
- Drop unrelated changes to `XArray::iter` and `XArray::lock` from the
  preload API patch.
- Correct the documentation of `StoreError` and `VacantEntry::into_guard`,
  and the safety comment of `xarray_kmem_cache`.
- Document that `KMemCacheHandle::new` may sleep, and that it returns
  `ENOMEM` whenever the slab allocator fails to create the cache.
- Document that every node of an `XArraySheaf` has to come from
  `radix_tree_node_cachep`, as an `XArray` frees its nodes to that cache.
- Name the errors of `Guard::insert_entry` in its documentation.
- Assert in `XArrayState::insert` that the slot is vacant when debug
  assertions are enabled, and document in `VacantEntry::new` that an entry
  for an occupied index is a logic error.
- Cite the commit that added `xa_zero_to_null` in the commit message of
  patch 1, and introduce `SBox` in the commit message of patch 6.
- Update the commit messages of the entry API and preload API patches to
  match the code.
- Fix typos in documentation and commit messages, and name the example
  sections `# Examples`.
- Link to v7: https://msgid.link/20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org

Changes in v7:
- Rebase on xarray-next and drop the two patches that were applied there.
- Create the arrays in the examples with `new_xarray!`.
- Move the sheaf abstractions to the `alloc` module (Danilo).
- Replace `Deref` and `DerefMut` on `OccupiedEntry` with `get` and
  `get_mut`, which borrow for the lifetime of the entry borrow and work for
  any `ForeignOwnable` (Sashiko).
- Keep the walked `XArrayState` in the entry returned by `Guard::entry`
  (Sashiko).
- Fix the documented failure condition of `VacantEntry::insert` and
  `VacantEntry::insert_entry`, and the documentation of
  `OccupiedEntry::swap` (Sashiko).
- Do not mention `Guard::insert_entry` in the entry API commit message
  (Sashiko).
- Allocate from sheaves through the `kmem_cache_alloc_from_sheaf()` macro
  so allocation profiling hooks run (Sashiko).
- Use `pin_init::raw_init` in `Sheaf::alloc` (Sashiko).
- Carry the cache mode in `SBox`, so `SBox::into_ptr` and
  `SBox::static_from_ptr` are only available for static caches (Sashiko).
- Take a `&'static KMemCache<T>` in `SBox::static_from_ptr`, and document
  the `CacheRef` invariant where it is established (Sashiko).
- Add missing `#[inline]` annotations to small sheaf functions (Sashiko).
- Use the vertical import style in the sheaf module (Sashiko).
- Link to v6: https://msgid.link/20261120-xarray-entry-send-v6-0-1f69d7385f70@kernel.org

Changes in v6:
- Rebase on v7.4-rc2.
- Assert pointer alignment when inserting through the entry API (Sashiko).
- Correct the documentation of the sheaf capacity: the requested capacity
  is a minimum, and requesting a larger sheaf yields an oversize sheaf
  rather than a warning (Vlastimil, Sashiko).
- Describe static and dynamic caches by whether they are destroyed, rather
  than by the language creating them, in the sheaf documentation and commit
  message (Vlastimil).
- Document that dropping a `Sheaf` never destroys its cache (Sashiko).
- Document the reference counting done when allocating from a dynamic cache
  (Sashiko).
- Merge the two identical `Sheaf::alloc` implementations.
- Add missing `#[inline]` annotations to small forwarding functions
  (Sashiko).
- Move the trailing empty comment to the last item of the import list and
  mention the `crate` to `kernel` change in the commit message (Sashiko).
- Remove the `drop` call from the `Entry::is_occupied` example until `Drop`
  is implemented for `XArrayState`, to keep each patch clippy clean.
- Link to v5: https://msgid.link/20260902-xarray-entry-send-v5-0-d18adae40708@kernel.org

Changes in v5:
- Rebase on v7.2.
- Update the cover letter.
- Adapt the entry API to the new lifetime bounds on `ForeignOwnable::Borrowed` and `ForeignOwnable::BorrowedMut`.
- Squash the `xas_load` conversion into the `XArrayState` patch (Tamir).
- Replace the `GuardRef` trait with a `Deref` bound on `XArrayState` (Tamir).
- Filter internal `XA_ZERO_ENTRY` entries in `XArrayState::load` and `load_next` (Sashiko).
- Add a new patch moving `xas_result()` and `xa_zero_to_null()` to the xarray header instead of duplicating them in the Rust helpers (Tamir).
- Require an exclusive guard reference for `XArrayState::insert`.
- Add `XArrayState::replace` and `XArrayState::restart_at` helpers and use them in the entry code (Daniel).
- Clear `XA_FREE_MARK` when inserting through the entry API (Sashiko).
- Reset the `xa_state` cursor before retrying a failed store in `XArrayState::insert` (Sashiko).
- Check for NULL before running the object initializer in `Sheaf::alloc` (Sashiko).
- Set cache object alignment to the alignment of `T` in `KMemCacheHandle::new` (Sashiko).
- Restrict the `SBox` raw pointer round trip to static caches (Sashiko).
- Implement `Send` and `Sync` for the sheaf types and `Send` for `XArrayNode` where sound (Sashiko).
- Add `#[repr(transparent)]` to `XArrayNode` (Sashiko).
- Document that dropping the last `KMemCacheHandle` reference may sleep (Sashiko).
- Add a new patch documenting that `Guard::store` may temporarily drop the lock (Sashiko).
- Import `kernel::fmt` in the `StoreError` `Debug` implementation (Tamir).
- Add the `__rust_helper` attribute to the new C helpers (Sashiko).
- Add `#[inline]` to small forwarding functions in the xarray and sheaf abstractions (Sashiko).
- Fix the SAFETY comment in `OccupiedEntry::insert` (Sashiko).
- Fix the `KMemCacheInit::init` documentation (Sashiko).
- Update the `Guard::load` simplification commit message to note it establishes the untyped pointer style for the rest of the series (Tamir).
- Remove a stray blank line in `Guard::get_mut` (Tamir).
- Expand the entry API commit message to describe and motivate the added API surface (Tamir).
- Collect Daniel's Reviewed-by tags. The tag for the `XArrayState` patch is dropped due to substantial rework of the patch.
- Link to v4: https://msgid.link/20260604-xarray-entry-send-v4-0-965f6028790e@kernel.org

Changes in v4:
- Rebase on v7.1-rc2.
- Drop `contains_index` patch (Tamir).
- Use `kernel::fmt::*` rather than `core::fmt::*` (Tamir).
- Add `into_guard` to `VacantEntry` and `OccupiedEntry` for releasing the entry borrow while keeping the lock guard (Alice).
- Refactor `XArrayState` over a new `GuardRef` trait to support both `&Guard` and `&mut Guard` borrows.
- Improve the `XArrayState` type invariant and update SAFETY comments.
- Document the `(size_t)XAS_RESTART` cast in `bindings_helper.h` (Tamir).
- Use GFP_ATOMIC when allocating under spinlock in the examples.
- Link to v3: https://msgid.link/20260209-xarray-entry-send-v3-0-f777c65b8ae2@kernel.org

Changes in v3:
- Fix a misconception about sheaf availability under `CONFIG_SLUB_TINY` and `CONFIG_SLUB_DEBUG`.
- Add missing patch to enable sheaf support in xarray kmem_cache.
- Update commit messages for last 3 patches.
- Link to v2: https://msgid.link/20260206-xarray-entry-send-v2-0-91c41673fd30@kernel.org

Changes in v2:
- Rebase on v6.19-rc8.
- Update the cover letter.
- Implement preloading with sheaves.
- Investigate generating RUST_CONST_HELPER_XAS_RESTART as pointer -> Not possible.
- Correct wording of commit message for patch "rust: xarray: use `xas_load` instead of `xa_load` in `Guard::load`".
- Correct wording of commit message for patch "rust: xarray: add `find_next` and `find_next_mut`".
- Remove last patch (lockdep static key fix) from series, to be sent separately.
- Expand note on why store to occupied slot cannot fail.
- Change signature of `OccupiedEntry::swap` to match core::mem::swap.
- Move // NOTEs about storing NULL closer to relevant checks.
- Move `insert_internal` to `XArrayState`.
- Share logic between `find_next` and `find_next_entry`.
- Rename `XArray::get_entry` to `XArray::entry`.
- Make `load_next` a method on `XArrayState`.
- Move load logic to `XArrayState`.
- Use `PhantomData` to capture lifetime of `Guard` for `XArrayState`.
- Link to v1: https://lore.kernel.org/r/20251203-xarray-entry-send-v1-0-9e5ffd5e3cf0@kernel.org

---
Andreas Hindborg (9):
      xarray: move xa_zero_to_null() to the header
      rust: xarray: add `XArrayState`
      rust: xarray: simplify `Guard::load`
      rust: xarray: add `find_next` and `find_next_mut`
      rust: xarray: add entry API
      rust: alloc: add abstractions for allocating from a `sheaf`
      rust: alloc: sheaf: allow use of C initialized static caches
      rust: xarray: add preload API
      rust: xarray: document `Guard` lock drop semantics

 MAINTAINERS                     |    1 +
 include/linux/xarray.h          |   19 +
 lib/radix-tree.c                |    1 +
 lib/radix-tree.h                |    2 -
 lib/xarray.c                    |    5 -
 mm/slub.c                       |    4 +
 rust/bindings/bindings_helper.h |    9 +
 rust/helpers/slab.c             |    7 +
 rust/helpers/xarray.c           |   10 +
 rust/kernel/alloc.rs            |    1 +
 rust/kernel/alloc/sheaf.rs      | 1266 +++++++++++++++++++++++++++++++++++++++
 rust/kernel/xarray.rs           |  691 ++++++++++++++++++++-
 rust/kernel/xarray/entry.rs     |  446 ++++++++++++++
 13 files changed, 2436 insertions(+), 26 deletions(-)
---
base-commit: fe0612239662b50da2fb7b95409be1f3aa7a2f1f
base-tree: https://github.com/Rust-for-Linux/linux.git xarray-next
change-id: 20251203-xarray-entry-send-00230f0744e6

Best regards,
--  
Andreas Hindborg <a.hindborg@kernel.org>



