Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC610606A681
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRWUwGJY
Received: by kanga.kvack.org (Postfix)
	id 5ABE46B05C3; Mon,  7 Dec 2026 09:42:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 55CED6B05C4; Mon,  7 Dec 2026 09:42:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 473306B05C5; Mon,  7 Dec 2026 09:42:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AC2086B05C3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:42:50 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 15CC0409FF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:42:50 +0000 (UTC)
X-FDA: 85517453700.23.031F896
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 3638D4000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:42:48 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aRWUwGJY;
	spf=pass (imf04.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796654568;
	b=VUYg4HrrANdMYoCk1qiM3NyD16qfK0jxejsGINMnBwVFvpM8J2vjkgAehEhRHaxgJWQJJt
	i7bzpK9005yMUraadYyVX2qPA5XbohWk8GN57i5djJykI4jF3HyK7/pxCZgphphAy7IJUG
	LqtmlkGjc4+Ha2msiEhe75SNjBtAkLI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654568;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=maCIBHljbkHN1Xm59LeS37Fjs3SQHEGDkNnJCwqBh6o=;
	b=OAwnu9iJgsB05NshDKDBBEJ7jXLylPPu4btd0e96JonLIm8rcXjlDp8jUd6dNYm3zJMlop
	V4sW19jNT2mIYllYVOhhwMBkZtfR8lHyS1QHhV31X1JGqL/yLDZViJpvMFQSHMnZz5caO0
	lD+RZwIfGGeR4ai6WDMHFas1KueXzi8=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aRWUwGJY;
	spf=pass (imf04.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 813A344266;
	Mon,  7 Dec 2026 14:42:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7662B1F00A15;
	Mon,  7 Dec 2026 14:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654567;
	bh=maCIBHljbkHN1Xm59LeS37Fjs3SQHEGDkNnJCwqBh6o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aRWUwGJYhzHwnvrwbgcTDj4py0m5UCmeJH4tD0FpCiJnm3zmquckqsDWJdGM325Op
	 BOtErJpiEkTRZJHOhNiNLRPIhiPCYGgdp0T6l2ithVGbN53D3Qyud6sDfY7uPV6lf6
	 jAyMkGv4BavnGxmeQFDHqAfulyTPBiNrA5xxgcVen9t9KiMIwnGCGSpXb/fQn7t8U+
	 7dTlOiF5xtjSyzgDQiGvO72sjut4QhiEA5cLkVPTgXB1PVvp5MUTuAedx9YNg37WEk
	 0KodKaKYYgl7klow/gmyOrIFMPhKtoXq8Zk7ehMYo8+DGXLBR4TPJApnKLfUoffKRx
	 tu+mcOCY/FGPQ==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Mon, 07 Dec 2026 15:40:59 +0100
Subject: [PATCH v7 06/10] rust: alloc: add abstractions for allocating from
 a `sheaf`
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-xarray-entry-send-v7-6-a49dd24aa827@kernel.org>
References: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
In-Reply-To: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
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
 Uladzislau Rezki <urezki@gmail.com>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=21844;
 i=a.hindborg@kernel.org; h=from:subject:message-id;
 bh=PqGunglvw68LFWNaeROBkuUKxcopO99RLoQpTN7E/wY=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrFsWthg3oIZTC5/bx2X/vG4GsVUq7NycuXu8Ty
 AH8sHvr4NGJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxbFrQAKCRD6UCkIqsW9
 0M/YD/4wg9X+xQ3EWbQXmNM2LxAJSR45yPDLj1Z/xlJ93zFeyOxkLBumyXFy5vYHPmyvXixzvjP
 aC/NTaevnSbOJZXxFsfvGPrJv9eG/gcjoQbRKaabTmYFTq1mvpbPp2almsJktqOReTx+2RPVn7L
 NPWNbFPffLPlc1LPeLPE2RJQlzhTJ9Dnekfth5goNsQ4jmMi/iU7QQNDkuv93tfYn2+fXBsVZ3n
 6RgxkFo3Gm0tr526kwgJEOfjQo0axJXE6kCSy508uM5GBCK/PxZdBHumVQB0HuiryLlLKDHIFs+
 Z89qkQFRy1uK1u9fBp/7ZkJx2cjzI4oZAnHpEXxGYLh4vQ++wrVB9SjDCsLLhuMzyT3I2YcOjuv
 173zQCWWV6npLh4qErYgIWnLkDcG3X1Bt0cB3A4xqnPdvLfcGQV7pxLEC83/Xyc1m898lXUFiiL
 G7WQhNLjYbo79jSD04LJ8OJPuKZzERZ0QmF23zjXTf94YT/mqEcKmSCtSFBof0AWmww1v10Q96C
 a2nSw+ZW05OGVE+Nit8z1Z5NisVvSJeoHQY/NYBdy8NHZ5jPvrmXHJ0cxvwNhFU28UxVF7npY4/
 kg3Mb1+Y716Bs8BUn1BhDN5L23ggBlOLwqM3bCopS+fndqYMwezql8pbr/zB8d8qn1TzN2qwc0F
 tReOJkXuj3aa7FQ==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3638D4000F
X-Rspam-User:
X-Stat-Signature: sp659nkgthkfo18m7tp9tnnn9fzm411t
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796654568-565980
X-HE-Meta: U2FsdGVkX1+gVOtROGdLmYzy6QBzBRTVzuwuWXbujbJ5hTqTKzzfPzXsZKzbb53MF20A64ByMlmAFiPK05IrcoWX4jNKgAEAI4UEcK22U6OvQMviqOKH+qyn+H2QDtxOrRrNebxWru1632f0iaKqNMQsRLrS+lhK8KfA+C1XQAHke7o4AcbziJBL+e/6xS1ZhrTmg84abTzOjWHpfp8BbQDAGixzIlCsjpgOwcvaRHUDtLSQiZtQwhmLSiov8SDJ9YrVuOV2VuamPHeMcWZ9qZ3m9dX6ov0z8cSLzQnsN0min1WuEGmKEOWj92dSuxjVpUXhpXwlcVJpVdM/qu2duRHwsMYPaeD19QnI2MZbj1Iej4pJlfg+laSaooRWLSW9BSMQ1IlM1AvOaoKrsIHu6VRnYgnUAalFxohnlMD90kHKyzrzSBbfbN9KJ2OMyA0gkbePMMsUchARGXar7uuxRW6PriyQNshCJYUYJhTDKRYvrZoJwgFUpJ9AvuxKFC1AJGg/sF8fGjDF6Or6lom1zCkFG0z9ZiVt1qYklj34W3nZSrONhsok9GJ3O8EuQZJMFfVNOzjr7ykcA1DW1rJPZlLxL/3WA+I9NfkaRedT6AiiUQaizexns+m5RgSD0kem4n4LqrMxsIaWbemvLx11b5MDvsRBlv59snDRLWNjkL4bQvmN0qiKD3mkLku3bqk5DtEGmzdxrxOxzwUZGa4QXfysHnqWUuwShDCguvj09WuioBuMwJ4mY9pQVbaCyAvMsWOPVNp7uQxEdGJb8v90N0jAMBPiVnd5PsSrS5R/KSEJ9L7T9+znphORcMXnjEgU0VtlfidaGkBRM6paZSw93YE/KYpoBRuGBechdS8N9c5YKGFhCMTW8EgyQ9OeCtPkp1+5QEBfB8i3S39k2sSIoVhnpslSl/91oWfnW5qJWxbSmgV7j1eX2BvuXNloVGXvsr3AWDIpr9vYav2i0I7
 Hog/xTZc
 3y9rbWUT79HLvyBUR37QHmuz4GBMoVLFNoQ1plrq3UQ8lgO8Mv9TNwmkpUISTRZ3DUYLZv82J6AzNgbPZyh6ogIXZGbRze2cB8FuGijVvtqZb5eimMoKZl/Gim8gV+L2E0Fwuc0cIT+atL0ZxiY8JkJcQ6PdsuhuOhQzGrED0oxf+x/ny9SaCxAAdBTSOpn6GNgTcJrvFwui4WyhXEgSV9nUqmdOUehZkCQpENGnSsLY1cf5ORUYPvXh9jGAOQeRQi55I6C3CwI+oD4Tl8CjXNaB/WCptq7nT/VdoYmC1coJqgrKuRpY6WclrqkNBLqB4957d4ygh9IXSw/2ylmGlJZLI2ASuEV1iCQMLETXi0hUihYrZpCtXD7H68J8vLHaPco4R7MdZIVdKsZ+U8pRFtHj4Y/NTSFLVyGMsRADMYevw2psS4uqsnekZrVUYl/OfaxTMPIGSPhMfO8oWe2Jo6zW5KFd83dh6GyCIAjH4CngfnLiX/68e1BKs7/4TGAcTxoVfWaQ/EfokN5qAgl+Yw48cVY7xKxo8rCdF2hU2vWskZLNTe5/zdYRwIEgVazoXGUIsx5ptmjMUTlBTUNENBZKpE2WSXRSHl6JSiDyCLw9mfEprCSTDB1Sv2HJdobC7QQSs7V5D41KTJCfJRbWnRtfjUuIyW+a3qNgm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Rust APIs for allocating objects from a `sheaf`.

Introduce a reduced abstraction `KMemCacheInit` for `struct kmem_cache` to
support management of the `Sheaf`s.

Initialize objects using in-place initialization when objects are allocated
from a `Sheaf`. This is different from C which tends to do some
initialization when the cache is filled. This approach is chosen because
there is no destructor/drop capability in `struct kmem_cache` that can be
invoked when the cache is dropped.

Allocate from a sheaf through a helper that calls the
`kmem_cache_alloc_from_sheaf()` macro, so that the allocation is
accounted by memory allocation profiling.

Place the abstractions in the `alloc` module.

Cc: Vlastimil Babka <vbabka@suse.cz>
Cc: "Liam R. Howlett" <Liam.Howlett@oracle.com>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>
Cc: Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Cc: linux-mm@kvack.org
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/helpers/slab.c        |   7 +
 rust/kernel/alloc.rs       |   1 +
 rust/kernel/alloc/sheaf.rs | 485 +++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 493 insertions(+)

diff --git a/rust/helpers/slab.c b/rust/helpers/slab.c
index 9279f082467d..4a99fdf53022 100644
--- a/rust/helpers/slab.c
+++ b/rust/helpers/slab.c
@@ -15,3 +15,10 @@ rust_helper_kvrealloc_node_align(const void *p, size_t size, unsigned long align
 {
 	return kvrealloc_node_align(p, size, align, flags, node);
 }
+
+__rust_helper void *
+rust_helper_kmem_cache_alloc_from_sheaf(struct kmem_cache *s, gfp_t gfp,
+					struct slab_sheaf *sheaf)
+{
+	return kmem_cache_alloc_from_sheaf(s, gfp, sheaf);
+}
diff --git a/rust/kernel/alloc.rs b/rust/kernel/alloc.rs
index 68d80f3fa6c8..7028d64e964f 100644
--- a/rust/kernel/alloc.rs
+++ b/rust/kernel/alloc.rs
@@ -6,6 +6,7 @@
 pub mod kbox;
 pub mod kvec;
 pub mod layout;
+pub mod sheaf;
 
 pub use self::kbox::Box;
 pub use self::kbox::KBox;
diff --git a/rust/kernel/alloc/sheaf.rs b/rust/kernel/alloc/sheaf.rs
new file mode 100644
index 000000000000..2d8aa237a90a
--- /dev/null
+++ b/rust/kernel/alloc/sheaf.rs
@@ -0,0 +1,485 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! Slub allocator sheaf abstraction.
+//!
+//! Sheaves are percpu array-based caching layers for the slub allocator.
+//! They provide a mechanism for pre-allocating objects that can later
+//! be retrieved without risking allocation failure, making them useful in
+//! contexts where memory allocation must be guaranteed to succeed.
+//!
+//! The term "sheaf" is the english word for a bundle of straw. In this context
+//! it means a bundle of pre-allocated objects. A per-NUMA-node cache of sheaves
+//! is called a "barn". Because you store your sheafs in barns.
+//!
+//! # Use cases
+//!
+//! Sheaves are particularly useful when:
+//!
+//! - Allocations must be guaranteed to succeed in a restricted context (e.g.,
+//!   while holding locks or in atomic context).
+//! - Multiple allocations need to be performed as a batch operation.
+//! - Fast-path allocation performance is critical, as sheaf allocations avoid
+//!   atomic operations by using local locks with preemption disabled. Note
+//!   that the abstraction adds reference counting on top of this, see
+//!   [`Sheaf`].
+//!
+//! # Architecture
+//!
+//! The sheaf system consists of three main components:
+//!
+//! - [`KMemCache`]: A slab cache configured with sheaf support.
+//! - [`Sheaf`]: A pre-filled container of objects from a specific cache.
+//! - [`SBox`]: An owned allocation from a sheaf, similar to a `Box`.
+//!
+//! # Example
+//!
+//! ```
+//! use kernel::c_str;
+//! use kernel::alloc::sheaf::{KMemCache, KMemCacheInit, Sheaf, SBox};
+//! use kernel::prelude::*;
+//!
+//! struct MyObject {
+//!     value: u32,
+//! }
+//!
+//! impl KMemCacheInit<MyObject> for MyObject {
+//!     fn init() -> impl Init<MyObject> {
+//!         init!(MyObject { value: 0 })
+//!     }
+//! }
+//!
+//! // Create a cache with a sheaf capacity of at least 16 objects.
+//! let cache = KMemCache::<MyObject>::new(c_str!("my_cache"), 16)?;
+//!
+//! // Pre-fill a sheaf with 8 objects.
+//! let mut sheaf = cache.as_arc_borrow().sheaf(8, GFP_KERNEL)?;
+//!
+//! // Allocations from the sheaf are guaranteed to succeed until empty.
+//! let obj = sheaf.alloc().unwrap();
+//!
+//! // Return the sheaf when done, attempting to refill it.
+//! sheaf.return_refill(GFP_KERNEL);
+//! # Ok::<(), Error>(())
+//! ```
+//!
+//! # Constraints
+//!
+//! - Sheaves are slower when `CONFIG_SLUB_TINY` is enabled, or when slab
+//!   debugging (`slab_debug`) is enabled for the cache, due to cpu sheaves
+//!   being disabled. All prefilled sheaves become "oversize" and go through a
+//!   slower allocation path.
+//! - The sheaf capacity of a cache is decided at cache creation time. The
+//!   capacity requested when creating the cache is a minimum. The allocator
+//!   calculates a capacity based on the object size and uses the larger of the
+//!   two.
+
+use core::{
+    convert::Infallible,
+    marker::PhantomData,
+    ops::{
+        Deref,
+        DerefMut, //
+    },
+    ptr::NonNull, //
+};
+
+use kernel::prelude::*;
+
+use crate::sync::{Arc, ArcBorrow};
+
+/// A slab cache with sheaf support.
+///
+/// This type wraps a kernel `kmem_cache` configured with a sheaf capacity,
+/// enabling pre-allocation of objects via [`Sheaf`].
+///
+/// For now, this type only exists for sheaf management.
+///
+/// # Type parameter
+///
+/// - `T`: The type of objects managed by this cache. Must implement
+///   [`KMemCacheInit`] to provide initialization logic for new allocations.
+///
+/// # Context
+///
+/// Dropping the last reference to a `KMemCache` destroys the cache via
+/// `kmem_cache_destroy`, which may sleep. [`Sheaf`] and [`SBox`] instances
+/// created from the cache each hold a reference, so the last reference may
+/// be dropped when one of those is dropped. The last reference must not be
+/// dropped from a context where sleeping is not allowed.
+///
+/// # Invariants
+///
+/// - `cache` is a valid pointer to a `kmem_cache` created with
+///   `__kmem_cache_create_args`.
+/// - The cache is valid for the lifetime of this struct.
+pub struct KMemCache<T: KMemCacheInit<T>> {
+    cache: NonNull<bindings::kmem_cache>,
+    _p: PhantomData<T>,
+}
+
+// SAFETY: `KMemCache<T>` owns a `kmem_cache`, which is internally
+// synchronized and has no thread affinity. The cache may be destroyed from a
+// thread other than the one that created it.
+unsafe impl<T: KMemCacheInit<T> + Send> Send for KMemCache<T> {}
+
+// SAFETY: All operations available through `&KMemCache<T>` are
+// internally synchronized by the C side, so the cache may be used from
+// multiple threads concurrently if the objects it manages can be sent between
+// threads.
+unsafe impl<T: KMemCacheInit<T> + Send> Sync for KMemCache<T> {}
+
+impl<T: KMemCacheInit<T>> KMemCache<T> {
+    /// Creates a new slab cache with sheaf support.
+    ///
+    /// Creates a kernel slab cache for objects of type `T` with at least the
+    /// specified sheaf capacity. The cache uses the provided `name` for
+    /// identification in `/sys/kernel/slab/` and debugging output.
+    ///
+    /// # Arguments
+    ///
+    /// - `name`: A string identifying the cache. This name appears in sysfs and
+    ///   debugging output.
+    /// - `sheaf_capacity`: The minimum number of objects a regular sheaf from
+    ///   this cache can hold. The allocator calculates a capacity based on the
+    ///   object size and uses the larger of the two, so a value of zero
+    ///   selects the calculated capacity. Set this to the largest `size` that
+    ///   is expected to be passed to [`sheaf`](Self::sheaf) to avoid oversize
+    ///   sheaves. The value is ignored when `CONFIG_SLUB_TINY` is enabled or
+    ///   when slab debugging (`slab_debug`) is enabled for the cache.
+    ///
+    /// # Errors
+    ///
+    /// Returns an error if:
+    ///
+    /// - The cache could not be created due to memory pressure.
+    /// - The size of `T` cannot be represented as a `c_uint`.
+    pub fn new(name: &CStr, sheaf_capacity: u32) -> Result<Arc<Self>>
+    where
+        T: KMemCacheInit<T>,
+    {
+        let flags = 0;
+        let mut args: bindings::kmem_cache_args = pin_init::zeroed();
+        args.sheaf_capacity = sheaf_capacity;
+
+        // With an alignment of zero, the slab allocator only guarantees
+        // `ARCH_SLAB_MINALIGN`, which may be smaller than the alignment of `T`.
+        args.align = core::mem::align_of::<T>().try_into()?;
+
+        // NOTE: We are not initializing at object allocation time, because
+        // there is no matching teardown function on the C side machinery.
+        args.ctor = None;
+
+        // SAFETY: `name` is a valid C string, `args` is properly initialized,
+        // and the size of `T` has been validated to fit in a `c_uint`.
+        let ptr = unsafe {
+            bindings::__kmem_cache_create_args(
+                name.as_char_ptr(),
+                core::mem::size_of::<T>().try_into()?,
+                &mut args,
+                flags,
+            )
+        };
+
+        // INVARIANT: `ptr` was returned by `__kmem_cache_create_args` and is
+        // non-null (checked below). The cache is valid until
+        // `kmem_cache_destroy` is called in `Drop`.
+        Ok(Arc::new(
+            Self {
+                cache: NonNull::new(ptr).ok_or(ENOMEM)?,
+                _p: PhantomData,
+            },
+            GFP_KERNEL,
+        )?)
+    }
+
+    /// Creates a pre-filled sheaf from this cache.
+    ///
+    /// Allocates a sheaf and pre-fills it with `size` objects. Once created,
+    /// allocations from the sheaf via [`Sheaf::alloc`] are guaranteed to
+    /// succeed until the sheaf is depleted.
+    ///
+    /// # Arguments
+    ///
+    /// - `size`: The number of objects to pre-allocate. Must not be zero. If
+    ///   `size` exceeds the sheaf capacity of the cache, an "oversize" sheaf
+    ///   is allocated. Oversize sheaves are slower to create, and they are
+    ///   flushed and freed rather than cached for reuse when returned.
+    /// - `gfp`: Allocation flags controlling how memory is obtained. Use
+    ///   [`GFP_KERNEL`] for normal allocations that may sleep, or
+    ///   [`GFP_NOWAIT`] for non-blocking allocations.
+    ///
+    /// # Errors
+    ///
+    /// Returns [`ENOMEM`] if the sheaf or its objects could not be allocated,
+    /// or if `size` is zero.
+    #[inline]
+    pub fn sheaf(
+        self: ArcBorrow<'_, Self>,
+        size: usize,
+        gfp: kernel::alloc::Flags,
+    ) -> Result<Sheaf<T>> {
+        // SAFETY: `self.as_raw()` returns a valid cache pointer, and `size`
+        // has been validated to fit in a `c_uint`.
+        let ptr = unsafe {
+            bindings::kmem_cache_prefill_sheaf(self.as_raw(), gfp.as_raw(), size.try_into()?)
+        };
+
+        // INVARIANT: `ptr` was returned by `kmem_cache_prefill_sheaf` and is
+        // non-null (checked below). `cache` is the cache from which this sheaf
+        // was created. `dropped` is false since the sheaf has not been returned.
+        Ok(Sheaf {
+            sheaf: NonNull::new(ptr).ok_or(ENOMEM)?,
+            cache: self.into(),
+            dropped: false,
+        })
+    }
+
+    #[inline]
+    fn as_raw(&self) -> *mut bindings::kmem_cache {
+        self.cache.as_ptr()
+    }
+}
+
+impl<T: KMemCacheInit<T>> Drop for KMemCache<T> {
+    fn drop(&mut self) {
+        // SAFETY: `self.as_raw()` returns a valid cache pointer that was
+        // created by `__kmem_cache_create_args`. As all objects allocated from
+        // this hold a reference on `self`, they must have been dropped for this
+        // `drop` method to execute.
+        unsafe { bindings::kmem_cache_destroy(self.as_raw()) };
+    }
+}
+
+/// Trait for types that can be initialized in a slab cache.
+///
+/// This trait provides the initialization logic for objects allocated from a
+/// [`KMemCache`]. When the slab allocator creates new objects, it invokes the
+/// constructor to ensure objects are in a valid initial state.
+///
+/// # Implementation
+///
+/// Implementors must provide [`init`](KMemCacheInit::init), which returns
+/// a in-place initializer for the type.
+///
+/// # Example
+///
+/// ```
+/// use kernel::alloc::sheaf::KMemCacheInit;
+/// use kernel::prelude::*;
+///
+/// struct MyData {
+///     counter: u32,
+///     name: [u8; 16],
+/// }
+///
+/// impl KMemCacheInit<MyData> for MyData {
+///     fn init() -> impl Init<MyData> {
+///         init!(MyData {
+///             counter: 0,
+///             name: [0; 16],
+///         })
+///     }
+/// }
+/// ```
+pub trait KMemCacheInit<T> {
+    /// Returns an initializer for creating new objects of type `T`.
+    ///
+    /// The initializer is applied to newly allocated objects when they are
+    /// allocated from a sheaf via [`Sheaf::alloc`]. The cache itself has no
+    /// constructor. The initializer should set all fields to their default or
+    /// initial values.
+    fn init() -> impl Init<T, Infallible>;
+}
+
+/// A pre-filled container of slab objects.
+///
+/// A sheaf holds a set of pre-allocated objects from a [`KMemCache`].
+/// Allocations from a sheaf are guaranteed to succeed until the sheaf is
+/// depleted, making sheaves useful in contexts where allocation failure is
+/// not acceptable.
+///
+/// Sheaves provide faster allocation than direct allocation because they use
+/// local locks with preemption disabled rather than atomic operations. Note
+/// that each [`SBox`] allocated from a sheaf holds a reference to the cache
+/// the sheaf was created from, to keep the cache alive until the object is
+/// freed. [`Sheaf::alloc`] thus increments the reference count of the cache,
+/// and dropping the [`SBox`] decrements it. Both are atomic operations on a
+/// counter that is shared by all users of the cache.
+///
+/// # Lifecycle
+///
+/// Sheaves are created via [`KMemCache::sheaf`] and should be returned to the
+/// allocator when no longer needed via [`Sheaf::return_refill`]. If a sheaf is
+/// simply dropped, it is returned with `GFP_NOWAIT` flags, which may result in
+/// the sheaf being flushed and freed rather than being cached for reuse.
+///
+/// A sheaf holds a reference to the [`KMemCache`] it was created from.
+/// Dropping the sheaf may thus drop the last reference to the cache and
+/// destroy the cache, which may sleep. See the `# Context` section of
+/// [`KMemCache`].
+///
+/// # Invariants
+///
+/// - `sheaf` is a valid pointer to a `slab_sheaf` obtained from
+///   `kmem_cache_prefill_sheaf`.
+/// - `cache` is the cache from which this sheaf was created.
+/// - `dropped` tracks whether the sheaf has been explicitly returned.
+pub struct Sheaf<T: KMemCacheInit<T>> {
+    sheaf: NonNull<bindings::slab_sheaf>,
+    cache: Arc<KMemCache<T>>,
+    dropped: bool,
+}
+
+// SAFETY: A prefilled sheaf is exclusively owned by the caller and has no
+// affinity to the CPU or thread that created it: `kmem_cache_alloc_from_sheaf`
+// does not touch percpu state, and `kmem_cache_return_sheaf` reattaches the
+// sheaf to the CPU that is current at return time. Thus the sheaf may be sent
+// to another thread if the objects it manages can.
+unsafe impl<T: KMemCacheInit<T> + Send> Send for Sheaf<T> {}
+
+// NOTE: `Sheaf` is deliberately not `Sync`. The C side mutates sheaf state
+// without synchronization, relying on the caller's exclusive ownership. The
+// mutable receivers of the methods on `Sheaf` enforce this exclusivity.
+
+impl<T: KMemCacheInit<T>> Sheaf<T> {
+    #[inline]
+    fn as_raw(&self) -> *mut bindings::slab_sheaf {
+        self.sheaf.as_ptr()
+    }
+
+    /// Return the sheaf and try to refill using `flags`.
+    ///
+    /// If the sheaf cannot simply become the percpu spare sheaf, but there's
+    /// space for a full sheaf in the barn, we try to refill the sheaf back to
+    /// the cache's sheaf_capacity to avoid handling partially full sheaves.
+    ///
+    /// If the refill fails because gfp is e.g. GFP_NOWAIT, or the barn is full,
+    /// the sheaf is instead flushed and freed.
+    #[inline]
+    pub fn return_refill(mut self, flags: kernel::alloc::Flags) {
+        self.dropped = true;
+        // SAFETY: `self.cache.as_raw()` and `self.as_raw()` return valid
+        // pointers to the cache and sheaf respectively.
+        unsafe {
+            bindings::kmem_cache_return_sheaf(self.cache.as_raw(), flags.as_raw(), self.as_raw())
+        };
+        drop(self);
+    }
+
+    /// Allocates an object from the sheaf.
+    ///
+    /// Returns a new [`SBox`] containing an initialized object, or [`None`]
+    /// if the sheaf is depleted. Allocations are guaranteed to succeed as
+    /// long as the sheaf contains pre-allocated objects.
+    ///
+    /// The `gfp` flags passed to `kmem_cache_alloc_from_sheaf` are set to zero,
+    /// meaning no additional flags like `__GFP_ZERO` or `__GFP_ACCOUNT` are
+    /// applied.
+    ///
+    /// The returned `T` is initialized as part of this function.
+    pub fn alloc(&mut self) -> Option<SBox<T>> {
+        // SAFETY: `self.cache.as_raw()` and `self.as_raw()` return valid
+        // pointers. The function returns NULL when the sheaf is empty.
+        let ptr =
+            unsafe { bindings::kmem_cache_alloc_from_sheaf(self.cache.as_raw(), 0, self.as_raw()) };
+
+        let ptr = NonNull::new(ptr.cast::<T>())?;
+
+        // SAFETY:
+        // - `ptr` points to uninitialized memory for a `T`, as it was just
+        //   returned by the cache.
+        // - The initializer is an `Init`, so `ptr` does not need to be pinned.
+        unsafe { pin_init::raw_init(ptr.as_ptr(), T::init()) };
+
+        // INVARIANT: `ptr` was returned by `kmem_cache_alloc_from_sheaf`
+        // and initialized above. `cache` is the cache from which this object
+        // was allocated. The object remains valid until freed in `Drop`.
+        Some(SBox {
+            ptr,
+            cache: self.cache.clone(),
+        })
+    }
+}
+
+impl<T: KMemCacheInit<T>> Drop for Sheaf<T> {
+    fn drop(&mut self) {
+        if !self.dropped {
+            // SAFETY: `self.cache.as_raw()` and `self.as_raw()` return valid
+            // pointers. Using `GFP_NOWAIT` because the drop may occur in a
+            // context where sleeping is not permitted.
+            unsafe {
+                bindings::kmem_cache_return_sheaf(
+                    self.cache.as_raw(),
+                    GFP_NOWAIT.as_raw(),
+                    self.as_raw(),
+                )
+            };
+        }
+    }
+}
+
+/// An owned allocation from a cache sheaf.
+///
+/// `SBox` is similar to `Box` but is backed by a slab cache allocation obtained
+/// through a [`Sheaf`]. It provides owned access to an initialized object and
+/// ensures the object is properly freed back to the cache when dropped.
+///
+/// The contained `T` is initialized when the `SBox` is returned from alloc and
+/// dropped when the `SBox` is dropped.
+///
+/// An `SBox` holds a reference to the [`KMemCache`] it was allocated from.
+/// Dropping the `SBox` may thus drop the last reference to the cache and
+/// destroy the cache, which may sleep. See the `# Context` section of
+/// [`KMemCache`].
+///
+/// # Invariants
+///
+/// - `ptr` points to a valid, initialized object of type `T`.
+/// - `cache` is the cache from which this object was allocated.
+/// - The object remains valid for the lifetime of the `SBox`.
+pub struct SBox<T: KMemCacheInit<T>> {
+    ptr: NonNull<T>,
+    cache: Arc<KMemCache<T>>,
+}
+
+// SAFETY: `SBox<T>` owns a `T`. Sheaf allocated objects are ordinary slab
+// objects that may be freed from any thread, so an `SBox<T>` may be sent to
+// another thread if `T` can.
+unsafe impl<T: KMemCacheInit<T> + Send> Send for SBox<T> {}
+
+// SAFETY: `SBox<T>` has no interior mutability, so sharing `&SBox<T>` between
+// threads only shares `&T`.
+unsafe impl<T: KMemCacheInit<T> + Sync> Sync for SBox<T> {}
+
+impl<T: KMemCacheInit<T>> Deref for SBox<T> {
+    type Target = T;
+
+    #[inline]
+    fn deref(&self) -> &Self::Target {
+        // SAFETY: `ptr` is valid and properly aligned per the type invariants.
+        unsafe { self.ptr.as_ref() }
+    }
+}
+
+impl<T: KMemCacheInit<T>> DerefMut for SBox<T> {
+    #[inline]
+    fn deref_mut(&mut self) -> &mut Self::Target {
+        // SAFETY: `ptr` is valid and properly aligned per the type invariants,
+        // and we have exclusive access via `&mut self`.
+        unsafe { self.ptr.as_mut() }
+    }
+}
+
+impl<T: KMemCacheInit<T>> Drop for SBox<T> {
+    fn drop(&mut self) {
+        // SAFETY: By type invariant, `ptr` points to a valid and initialized
+        // object. We do not touch `ptr` after returning it to the cache.
+        unsafe { core::ptr::drop_in_place(self.ptr.as_ptr()) };
+
+        // SAFETY: `self.ptr` was allocated from `self.cache` via
+        // `kmem_cache_alloc_from_sheaf` and is valid.
+        unsafe {
+            bindings::kmem_cache_free(self.cache.as_raw(), self.ptr.as_ptr().cast());
+        }
+    }
+}

-- 
2.54.0



