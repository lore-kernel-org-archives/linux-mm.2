Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67535606A337
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VwkJGE2z
Received: by kanga.kvack.org (Postfix)
	id 891F16B05C2; Mon,  7 Dec 2026 09:42:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86AC76B05C3; Mon,  7 Dec 2026 09:42:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 759826B05C4; Mon,  7 Dec 2026 09:42:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1117A6B05C2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:42:44 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 875D2A8731
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:42:43 +0000 (UTC)
X-FDA: 85517453406.22.DB8BC84
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 9AC5D140006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:42:41 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VwkJGE2z;
	spf=pass (imf23.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796654561;
	b=ACzhki4o+q0ckio7wjMOl0omyLInzqBsnBnZ4wXIX4ni9vJAvf07Dmm07/NrpHUyeybd1F
	dOGNKGX2tQcUUbc2djyRtSxA3n1uydPZV0f3K8Be3fnUPE2f2/mZbsJ2gBcx9417u+sAKJ
	90Aan0R3tKs0PG5HsW0RWJs9q0VTUfs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654561;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZfbLLJ+4dGO6H0BKMB/s74Nj6RXpMlJ+cnIVKjNxXws=;
	b=s73mn55+Ul6kOufIKTiBiv3qFZiWj6quYvxAPg54tEvgJwbbFRKfABpY6XfOFGjdqmyj6h
	vZ87DrLqXgz0EPcuIbk0TCJqSrtxD6RienbKr4HIOK+8CHM6LStQ/0S+9t75fa/a1+Lm+v
	fY1hwb/KKrLjb8vSdZfJ1NrNsiv7fqY=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VwkJGE2z;
	spf=pass (imf23.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 21F94621B0;
	Mon,  7 Dec 2026 14:42:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D25481F00A14;
	Mon,  7 Dec 2026 14:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654560;
	bh=ZfbLLJ+4dGO6H0BKMB/s74Nj6RXpMlJ+cnIVKjNxXws=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VwkJGE2zA+aQ1eAQZEoD7WuUBsu8vd+Xr880jqC3FqyiOwz1VmNaPLVrwXl9eoGSf
	 TfpD+rt7AS0l+4Xf1ULZC9a/2XYtcRRyCdmJvPgMI1furlK+tlcyWa9UKUAcmuoBU5
	 NHIUxiQxosXQXPHO5LpE0QJwspNaUsR47Of++u/XDExAc6XxK8HSU1HNp/YIDzKFKt
	 1ZHNZDNZ9gluFpVPFMq2KiNI96hLwQV0+Y8FgJN1fRJ3Nklu58nv9ULnW8SLC1ZRGq
	 nj3xD21H7xym2bdwbceyVjAT8pASd32xmhGGYKK5GitBrluv4BY4sS64QnRzt2Yb6m
	 bMVaVYUGlHqkA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Mon, 07 Dec 2026 15:41:00 +0100
Subject: [PATCH v7 07/10] rust: alloc: sheaf: allow use of C initialized
 static caches
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-xarray-entry-send-v7-7-a49dd24aa827@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=31133;
 i=a.hindborg@kernel.org; h=from:subject:message-id;
 bh=d9hjU9ovxjLHrNj9+ms3+zqZGff8YWClWfUoHnObMTU=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrFsWu2yaBx9bNHljgM/TF/KRX3Gx3yUX2zl8m4
 yOOliliZeqJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxbFrgAKCRD6UCkIqsW9
 0M5nD/9GLGC2fLaM+xvXHepZ5e7bi+G1cvjm37PC1jpi+O7zvondLocPYY1TL/gVFY0lKHAhud/
 pFhdXMijGOiRDar4K1WSnHcYHvRkkJaf+APRnKHXZLigesOxkkN7oGg+ducL+vSBA0EY+8xUf/L
 nnf3YcDa5dbgq3kRgsXE4hFNlGSGuX/JbD5EG2/czE/48R9T/f5pxYjHjWUeQDgBRLLMmWEL82X
 acgocC/CLivnInvnk4eizh8x7D/8daLUxAe+aAzl5utVgNN10g8mziY9lf+UQR4L63ODb7VlxVn
 3bj7Q0vFAW3X/BU77If109aPMUxtracezWHgC/xx1yLQ2Uz+qLnMwGX5YZYiKH9OGxjX67HZayc
 XTleKUlozb4+zp+Imcx+jFA1N7XVma/D6zFXe+oceeulhdhjgNVj5K1spxzUZ0OZW72vYbshpmp
 0qjfZAdGafGlOBlm1Ka8rerhap+J9ka71p/La3tfoZhXf5n7NebxMLmkPoGY218KMf9N7SjXhWg
 pwcrk2XiVtAAyiQ1M21yw0zoVb55RY32zF6DJIno0XIxZrr6o6h3gUNWUQrd529mE0eUIKcxyVe
 8aZuOoKs7TWtQ8KVeks8DZFh4ZBrkTLQFylwY1+ynlMKkEHqq2hNrCqq1RMY1vzMz7/BnGNoreA
 3hQXlCYaiTqwv9Q==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9AC5D140006
X-Rspam-User:
X-Stat-Signature: ouwziubahte7wojqrnwz83otphhbaw3m
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796654561-442139
X-HE-Meta: U2FsdGVkX1/Be1wDoy4zkdxLITGS3Px7V0DjgCxVqh4BM57AhNsESsO9T9BlcrnrFINVEDd/rxNqgbiqsbNk9bRpSjT67ZBuNRf1bc/p563ca4LDvaWf7/c7eXMOePUAAMRsX237/HPqm27jEQ9Szk90p39RtmhUWZgNccIHuodzFD5SXGl4PQ7NtMwv2xqOeeck8kS8gKCcS6vrn6/FPGhDjSpzGAd7c1yuglZw/R6DVulPwdhEAA8IwxPJfUo7TDtXO/biDBOAFOJwPjGBtOHFqU2FvoGTf9/mreMAslBmh+6v3JUwjgu5xhu6unFkdMCyL32QjaKwZ3zgh213SaFYz4oinh42rt3/lqPIivbiPJpIo7sEUbTEMLFe8k1qt7O9pMe7NM5x62qz6tWQft3QfJHCZ6KvmhRw12niZRUePKSkGEtN0kYlgjUitKh4rNGxmvBvUPlaeCvuFAQ1uE/qy7I1tSJaiutWbZ6vkUPPEjvr5DJxvDbIRBxQHeaJuHzeBXzE1Ai3fF4Q3ESbGEp7I8nm5A7VzYj0VZXvb2p/DERUUnmvrwMMTQb4ympCI/jWV1I/2SIlB7wdJd2Dc7+smWqZZavlfFG1CHo2+9Yz1UUMODAN7o8XZXF1WyVtenUp1hHebARhq4FPYUTUBnI356Gr1VmoNY2PRkFIbrKOkpsuzTdAZeEVx8skJ5zOPHhYvvH/cWMnhXg6lGj8F/Tw0pKJ19aIZ4grk0BYWz8LmEGSkL/e6qXnrs7i1bw/XCjfPUkicgKuxfjYn6L3xuj9ZoWlji4uhRlOskeWcuKuTP4MueI80eF1CwXi8bQVhWw/OeiwQlgBoP5148Oa3Ba88tuI8q9+80NnHKpkOgplL9StHT9/9Ygqwu5vx27tTpD4y80hlCHjJpLlcbCM8Z+69ebg82Vrx/Z3CB1JXuKfX9IvuMiICAoHVw2hiOHbqZaQ7JSdZa/ozD3bT9I
 HqRHQzQR
 ueADytyKOJBHnqdybL1ZB6qKHy6L3ccHkkYYkSBjhJATGhj0esK5cHozXLBdKenIV7HJjQUmhOCipzEsrF9lFd4v5XSNCb9YOw91bglgs0OWuhQhh4Gwy7VO01p/RmQw7i8FkY2zLTiZXFFkxTOf7DeZ0r5KdUCUeowegYDnHVjD3ELZrtGSXasyWONnUrMbJ+B3vGpRDrDjxMpbxsL+vN2IwiwTBNlXZzjC3Qizrqch3HMAkNZo+atKbzhyTI/1MFZmhkatUtO4CztELMajGqV4bZoDc8oFoMC5t+7zNSkBDKfxror+iXduWoO2Hjs8h492njC/FCLXALRrGgvJs6LqYqdljAYJ2mOEYLrRs2MI26stfbaJPcGfJ6mmJjlOl2UeeuyFZDG9B1bymHVDpAgJ39QrRAHDsox02F4pmWT3qeneK6Rbmk41IBpungwxfD8YyrXvcCqOiVIh/BRTAF/8ITloCYe66yC8RQ0pIiRuD+nhU1BTf6owPaPOZBNmIYRgDZZJVw3g530kb4QNmgLSM7REQGLpo/D3hDZir+4oB9cY6kyPVqHwFDtXLxlyHLAYZeh2Hy1KflzMELB+cU4gKchE4JJQtHvJGwPkgsKpNzX9jcw2WcCuPKodz055Nq8nX5kCta4yuCOIZ14rLBT3mn469risEjsKs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend the sheaf abstraction to support caches that are never destroyed,
such as caches created by C code at kernel boot time, in addition to
reference-counted caches created through the abstraction.

Introduce `KMemCache<T>` as a transparent wrapper around `kmem_cache` for
static caches with `'static` lifetime. Rename the previous `KMemCache<T>`
to `KMemCacheHandle<T>` to represent caches that are created through the
abstraction, reference-counted, and destroyed when the last reference is
dropped.

Add `Static` and `Dynamic` marker types along with `StaticSheaf` and
`DynamicSheaf` type aliases to distinguish sheaves from each cache type.
The `Sheaf` type now carries lifetime and allocation mode type parameters.

Add `SBox::into_ptr()` and `SBox::static_from_ptr()` methods for passing
allocations from static caches through C code via raw pointers. `SBox`
carries the mode of the sheaf it was allocated from as a type parameter,
so these methods are not available for allocations from dynamic caches,
whose reference on the `KMemCacheHandle` would leak.

Add `KMemCache::from_raw()` for wrapping C-initialized static caches and
`Sheaf::refill()` for replenishing a sheaf to a minimum size.

Export `kmem_cache_prefill_sheaf`, `kmem_cache_return_sheaf`,
`kmem_cache_refill_sheaf`, and `kmem_cache_alloc_from_sheaf_noprof` to
allow Rust module code to use the sheaf API.

Cc: Vlastimil Babka <vbabka@suse.cz>
Cc: "Liam R. Howlett" <Liam.Howlett@oracle.com>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>
Cc: Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Cc: linux-mm@kvack.org
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 mm/slub.c                  |   4 +
 rust/kernel/alloc/sheaf.rs | 449 +++++++++++++++++++++++++++++++++++++--------
 2 files changed, 381 insertions(+), 72 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index cd671b934719..21811b9ff791 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -5292,6 +5292,7 @@ kmem_cache_prefill_sheaf(struct kmem_cache *s, gfp_t gfp, unsigned int size)
 
 	return sheaf;
 }
+EXPORT_SYMBOL(kmem_cache_prefill_sheaf);
 
 /*
  * Use this to return a sheaf obtained by kmem_cache_prefill_sheaf()
@@ -5347,6 +5348,7 @@ void kmem_cache_return_sheaf(struct kmem_cache *s, gfp_t gfp,
 	barn_put_full_sheaf(barn, sheaf);
 	stat(s, BARN_PUT);
 }
+EXPORT_SYMBOL(kmem_cache_return_sheaf);
 
 /*
  * Refill a sheaf previously returned by kmem_cache_prefill_sheaf to at least
@@ -5402,6 +5404,7 @@ int kmem_cache_refill_sheaf(struct kmem_cache *s, gfp_t gfp,
 	*sheafp = sheaf;
 	return 0;
 }
+EXPORT_SYMBOL(kmem_cache_refill_sheaf);
 
 /*
  * Allocate from a sheaf obtained by kmem_cache_prefill_sheaf()
@@ -5440,6 +5443,7 @@ kmem_cache_alloc_from_sheaf_noprof(struct kmem_cache *s, gfp_t gfp,
 
 	return ret;
 }
+EXPORT_SYMBOL(kmem_cache_alloc_from_sheaf_noprof);
 
 unsigned int kmem_cache_sheaf_size(struct slab_sheaf *sheaf)
 {
diff --git a/rust/kernel/alloc/sheaf.rs b/rust/kernel/alloc/sheaf.rs
index 2d8aa237a90a..f2ce4f207216 100644
--- a/rust/kernel/alloc/sheaf.rs
+++ b/rust/kernel/alloc/sheaf.rs
@@ -20,22 +20,32 @@
 //! - Multiple allocations need to be performed as a batch operation.
 //! - Fast-path allocation performance is critical, as sheaf allocations avoid
 //!   atomic operations by using local locks with preemption disabled. Note
-//!   that the abstraction adds reference counting on top of this, see
-//!   [`Sheaf`].
+//!   that the abstraction adds reference counting on top of this for dynamic
+//!   caches, see [`Sheaf`].
 //!
 //! # Architecture
 //!
-//! The sheaf system consists of three main components:
+//! The sheaf system supports two modes of operation:
+//!
+//! - **Static caches**: [`KMemCache`] represents a cache that is never
+//!   destroyed, typically one created by C code at kernel boot time. These
+//!   have `'static` lifetime and produce [`StaticSheaf`] instances.
+//! - **Dynamic caches**: [`KMemCacheHandle`] owns a cache created through
+//!   this abstraction. These are reference-counted, destroyed when the last
+//!   reference is dropped, and produce [`DynamicSheaf`] instances.
+//!
+//! Both modes use the same core types:
 //!
-//! - [`KMemCache`]: A slab cache configured with sheaf support.
 //! - [`Sheaf`]: A pre-filled container of objects from a specific cache.
 //! - [`SBox`]: An owned allocation from a sheaf, similar to a `Box`.
 //!
 //! # Example
 //!
+//! Using a dynamically created cache:
+//!
 //! ```
 //! use kernel::c_str;
-//! use kernel::alloc::sheaf::{KMemCache, KMemCacheInit, Sheaf, SBox};
+//! use kernel::alloc::sheaf::{KMemCacheHandle, KMemCacheInit, Sheaf, SBox};
 //! use kernel::prelude::*;
 //!
 //! struct MyObject {
@@ -49,7 +59,7 @@
 //! }
 //!
 //! // Create a cache with a sheaf capacity of at least 16 objects.
-//! let cache = KMemCache::<MyObject>::new(c_str!("my_cache"), 16)?;
+//! let cache = KMemCacheHandle::<MyObject>::new(c_str!("my_cache"), 16)?;
 //!
 //! // Pre-fill a sheaf with 8 objects.
 //! let mut sheaf = cache.as_arc_borrow().sheaf(8, GFP_KERNEL)?;
@@ -85,7 +95,118 @@
 
 use kernel::prelude::*;
 
-use crate::sync::{Arc, ArcBorrow};
+use crate::{
+    sync::{
+        Arc,
+        ArcBorrow, //
+    },
+    types::Opaque, //
+};
+
+/// A slab cache with sheaf support.
+///
+/// This type is a transparent wrapper around a kernel `kmem_cache`. It can be
+/// used with caches created either by C code or via [`KMemCacheHandle`].
+///
+/// When a reference to this type has `'static` lifetime (i.e., `&'static
+/// KMemCache<T>`), it represents a cache that is never destroyed, typically
+/// one created by C code at boot time. Such references produce
+/// [`StaticSheaf`] instances via [`sheaf`].
+///
+/// [`sheaf`]: KMemCache::sheaf
+///
+/// # Type parameter
+///
+/// - `T`: The type of objects managed by this cache. Must implement
+///   [`KMemCacheInit`] to provide initialization logic for allocations.
+#[repr(transparent)]
+pub struct KMemCache<T: KMemCacheInit<T>> {
+    inner: Opaque<bindings::kmem_cache>,
+    _p: PhantomData<T>,
+}
+
+// SAFETY: The C `kmem_cache` is internally synchronized and has no thread
+// affinity, so a `KMemCache<T>` may be sent to another thread if the objects
+// it manages can.
+unsafe impl<T: KMemCacheInit<T> + Send> Send for KMemCache<T> {}
+
+// SAFETY: All operations available through `&KMemCache<T>` (creating sheaves
+// and allocating objects) are internally synchronized by the C side, so the
+// cache may be used from multiple threads concurrently if the objects it
+// manages can be sent between threads.
+unsafe impl<T: KMemCacheInit<T> + Send> Sync for KMemCache<T> {}
+
+impl<T: KMemCacheInit<T>> KMemCache<T> {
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
+        &'static self,
+        size: usize,
+        gfp: kernel::alloc::Flags,
+    ) -> Result<Sheaf<'static, T, Static>> {
+        // SAFETY: `self.as_raw()` returns a valid cache pointer, and `size`
+        // has been validated to fit in a `c_uint`.
+        let ptr = unsafe {
+            bindings::kmem_cache_prefill_sheaf(self.inner.get(), gfp.as_raw(), size.try_into()?)
+        };
+
+        // INVARIANT: `ptr` was returned by `kmem_cache_prefill_sheaf` and is
+        // non-null (checked below). `cache` is the cache from which this sheaf
+        // was created, and it is a `CacheRef::Static` as required for a
+        // `Sheaf` of `Static` mode. `dropped` is false since the sheaf has not
+        // been returned.
+        Ok(Sheaf {
+            sheaf: NonNull::new(ptr).ok_or(ENOMEM)?,
+            cache: CacheRef::from_static(self),
+            dropped: false,
+            _p: PhantomData,
+        })
+    }
+
+    #[inline]
+    fn as_raw(&self) -> *mut bindings::kmem_cache {
+        self.inner.get()
+    }
+
+    /// Creates a reference to a [`KMemCache`] from a raw pointer.
+    ///
+    /// This is useful for wrapping a C-initialized static `kmem_cache`, such as
+    /// the global `radix_tree_node_cachep` used by XArrays.
+    ///
+    /// # Safety
+    ///
+    /// - `ptr` must be a valid pointer to a `kmem_cache` that was created for
+    ///   objects of type `T`.
+    /// - The cache must remain valid for the lifetime `'a`.
+    /// - The caller must ensure that the cache was configured appropriately for
+    ///   the type `T`, including proper size and alignment.
+    #[inline]
+    pub unsafe fn from_raw<'a>(ptr: *mut bindings::kmem_cache) -> &'a Self {
+        // SAFETY: The caller guarantees that `ptr` is a valid pointer to a
+        // `kmem_cache` created for objects of type `T`, that it remains valid
+        // for lifetime `'a`, and that the cache is properly configured for `T`.
+        unsafe { &*ptr.cast::<Self>() }
+    }
+}
 
 /// A slab cache with sheaf support.
 ///
@@ -101,34 +222,38 @@
 ///
 /// # Context
 ///
-/// Dropping the last reference to a `KMemCache` destroys the cache via
-/// `kmem_cache_destroy`, which may sleep. [`Sheaf`] and [`SBox`] instances
-/// created from the cache each hold a reference, so the last reference may
-/// be dropped when one of those is dropped. The last reference must not be
-/// dropped from a context where sleeping is not allowed.
+/// Dropping the last reference to a `KMemCacheHandle` destroys the cache via
+/// `kmem_cache_destroy`, which may sleep. [`SBox`] instances allocated from
+/// the handle each hold a reference, so the last reference may be dropped
+/// when an [`SBox`] is dropped. The last reference must not be dropped from a
+/// context where sleeping is not allowed.
+///
+/// A [`Sheaf`] created from the handle also holds a reference, but dropping
+/// a [`Sheaf`] never drops the last one. See the `# Lifecycle` section of
+/// [`Sheaf`].
 ///
 /// # Invariants
 ///
 /// - `cache` is a valid pointer to a `kmem_cache` created with
 ///   `__kmem_cache_create_args`.
 /// - The cache is valid for the lifetime of this struct.
-pub struct KMemCache<T: KMemCacheInit<T>> {
-    cache: NonNull<bindings::kmem_cache>,
-    _p: PhantomData<T>,
+#[repr(transparent)]
+pub struct KMemCacheHandle<T: KMemCacheInit<T>> {
+    cache: NonNull<KMemCache<T>>,
 }
 
-// SAFETY: `KMemCache<T>` owns a `kmem_cache`, which is internally
+// SAFETY: `KMemCacheHandle<T>` owns a `kmem_cache`, which is internally
 // synchronized and has no thread affinity. The cache may be destroyed from a
 // thread other than the one that created it.
-unsafe impl<T: KMemCacheInit<T> + Send> Send for KMemCache<T> {}
+unsafe impl<T: KMemCacheInit<T> + Send> Send for KMemCacheHandle<T> {}
 
-// SAFETY: All operations available through `&KMemCache<T>` are
+// SAFETY: All operations available through `&KMemCacheHandle<T>` are
 // internally synchronized by the C side, so the cache may be used from
 // multiple threads concurrently if the objects it manages can be sent between
 // threads.
-unsafe impl<T: KMemCacheInit<T> + Send> Sync for KMemCache<T> {}
+unsafe impl<T: KMemCacheInit<T> + Send> Sync for KMemCacheHandle<T> {}
 
-impl<T: KMemCacheInit<T>> KMemCache<T> {
+impl<T: KMemCacheInit<T>> KMemCacheHandle<T> {
     /// Creates a new slab cache with sheaf support.
     ///
     /// Creates a kernel slab cache for objects of type `T` with at least the
@@ -185,8 +310,7 @@ pub fn new(name: &CStr, sheaf_capacity: u32) -> Result<Arc<Self>>
         // `kmem_cache_destroy` is called in `Drop`.
         Ok(Arc::new(
             Self {
-                cache: NonNull::new(ptr).ok_or(ENOMEM)?,
-                _p: PhantomData,
+                cache: NonNull::new(ptr.cast()).ok_or(ENOMEM)?,
             },
             GFP_KERNEL,
         )?)
@@ -213,11 +337,11 @@ pub fn new(name: &CStr, sheaf_capacity: u32) -> Result<Arc<Self>>
     /// Returns [`ENOMEM`] if the sheaf or its objects could not be allocated,
     /// or if `size` is zero.
     #[inline]
-    pub fn sheaf(
-        self: ArcBorrow<'_, Self>,
+    pub fn sheaf<'a>(
+        self: ArcBorrow<'a, Self>,
         size: usize,
         gfp: kernel::alloc::Flags,
-    ) -> Result<Sheaf<T>> {
+    ) -> Result<Sheaf<'a, T, Dynamic>> {
         // SAFETY: `self.as_raw()` returns a valid cache pointer, and `size`
         // has been validated to fit in a `c_uint`.
         let ptr = unsafe {
@@ -229,18 +353,20 @@ pub fn sheaf(
         // was created. `dropped` is false since the sheaf has not been returned.
         Ok(Sheaf {
             sheaf: NonNull::new(ptr).ok_or(ENOMEM)?,
-            cache: self.into(),
+            cache: CacheRef::Arc(self.into()),
             dropped: false,
+            _p: PhantomData,
         })
     }
 
     #[inline]
     fn as_raw(&self) -> *mut bindings::kmem_cache {
-        self.cache.as_ptr()
+        self.cache.as_ptr().cast()
     }
 }
 
-impl<T: KMemCacheInit<T>> Drop for KMemCache<T> {
+impl<T: KMemCacheInit<T>> Drop for KMemCacheHandle<T> {
+    #[inline]
     fn drop(&mut self) {
         // SAFETY: `self.as_raw()` returns a valid cache pointer that was
         // created by `__kmem_cache_create_args`. As all objects allocated from
@@ -253,13 +379,13 @@ fn drop(&mut self) {
 /// Trait for types that can be initialized in a slab cache.
 ///
 /// This trait provides the initialization logic for objects allocated from a
-/// [`KMemCache`]. When the slab allocator creates new objects, it invokes the
-/// constructor to ensure objects are in a valid initial state.
+/// [`KMemCache`]. The initializer is called when objects are allocated from a
+/// sheaf via [`Sheaf::alloc`].
 ///
 /// # Implementation
 ///
-/// Implementors must provide [`init`](KMemCacheInit::init), which returns
-/// a in-place initializer for the type.
+/// Implementors must provide [`init`](KMemCacheInit::init), which returns an
+/// infallible initializer for the type.
 ///
 /// # Example
 ///
@@ -284,13 +410,34 @@ fn drop(&mut self) {
 pub trait KMemCacheInit<T> {
     /// Returns an initializer for creating new objects of type `T`.
     ///
-    /// The initializer is applied to newly allocated objects when they are
-    /// allocated from a sheaf via [`Sheaf::alloc`]. The cache itself has no
-    /// constructor. The initializer should set all fields to their default or
-    /// initial values.
+    /// The initializer is applied to newly allocated objects when they are allocated from a sheaf
+    /// via [`Sheaf::alloc`]. The initializer should set all fields to their default or initial
+    /// values.
     fn init() -> impl Init<T, Infallible>;
 }
 
+/// Marker type for sheaves from static caches.
+///
+/// Used as a type parameter for [`Sheaf`] to indicate the sheaf was created
+/// from a `&'static KMemCache<T>`.
+pub enum Static {}
+
+/// Marker type for sheaves from dynamic caches.
+///
+/// Used as a type parameter for [`Sheaf`] to indicate the sheaf was created
+/// from a [`KMemCacheHandle`] via [`ArcBorrow`].
+pub enum Dynamic {}
+
+/// A sheaf from a static cache.
+///
+/// This is a [`Sheaf`] backed by a `&'static KMemCache<T>`.
+pub type StaticSheaf<'a, T> = Sheaf<'a, T, Static>;
+
+/// A sheaf from a dynamic cache.
+///
+/// This is a [`Sheaf`] backed by a reference-counted [`KMemCacheHandle`].
+pub type DynamicSheaf<'a, T> = Sheaf<'a, T, Dynamic>;
+
 /// A pre-filled container of slab objects.
 ///
 /// A sheaf holds a set of pre-allocated objects from a [`KMemCache`].
@@ -300,34 +447,56 @@ pub trait KMemCacheInit<T> {
 ///
 /// Sheaves provide faster allocation than direct allocation because they use
 /// local locks with preemption disabled rather than atomic operations. Note
-/// that each [`SBox`] allocated from a sheaf holds a reference to the cache
-/// the sheaf was created from, to keep the cache alive until the object is
-/// freed. [`Sheaf::alloc`] thus increments the reference count of the cache,
-/// and dropping the [`SBox`] decrements it. Both are atomic operations on a
-/// counter that is shared by all users of the cache.
+/// that each [`SBox`] allocated from a [`DynamicSheaf`] holds a reference to
+/// the [`KMemCacheHandle`] the sheaf was created from, to keep the cache
+/// alive until the object is freed. [`Sheaf::alloc`] thus increments the
+/// reference count of the handle, and dropping the [`SBox`] decrements it.
+/// Both are atomic operations on a counter that is shared by all users of the
+/// cache.
+///
+/// This does not apply to a [`StaticSheaf`]. A static cache is never
+/// destroyed, so objects allocated from it do not hold a reference and no
+/// reference counting takes place.
+///
+/// # Type parameters
+///
+/// - `'a`: The lifetime of the cache reference the sheaf was created from.
+///   The cache is guaranteed to outlive `'a`.
+/// - `T`: The type of objects in this sheaf.
+/// - `A`: Either [`Static`] or [`Dynamic`], indicating whether the backing
+///   cache is a static reference or a reference-counted handle.
+///
+/// For convenience, [`StaticSheaf`] and [`DynamicSheaf`] type aliases are
+/// provided.
 ///
 /// # Lifecycle
 ///
-/// Sheaves are created via [`KMemCache::sheaf`] and should be returned to the
-/// allocator when no longer needed via [`Sheaf::return_refill`]. If a sheaf is
-/// simply dropped, it is returned with `GFP_NOWAIT` flags, which may result in
-/// the sheaf being flushed and freed rather than being cached for reuse.
+/// Sheaves are created via [`KMemCache::sheaf`] or [`KMemCacheHandle::sheaf`]
+/// and should be returned to the allocator when no longer needed via
+/// [`Sheaf::return_refill`]. If a sheaf is simply dropped, it is returned with
+/// `GFP_NOWAIT` flags, which may result in the sheaf being flushed and freed
+/// rather than being cached for reuse.
 ///
-/// A sheaf holds a reference to the [`KMemCache`] it was created from.
-/// Dropping the sheaf may thus drop the last reference to the cache and
-/// destroy the cache, which may sleep. See the `# Context` section of
-/// [`KMemCache`].
+/// A sheaf created from a [`KMemCacheHandle`] holds a reference to the
+/// handle. Dropping the sheaf never drops the last reference to the handle,
+/// and thus never destroys the cache: [`KMemCacheHandle::sheaf`] ties the
+/// lifetime `'a` of the sheaf to the [`ArcBorrow`] it is called on, so the
+/// reference the [`ArcBorrow`] was created from outlives the sheaf. A sheaf
+/// can therefore be dropped in a context where sleeping is not allowed. Note
+/// that this does not extend to [`SBox`] instances allocated from the sheaf.
 ///
 /// # Invariants
 ///
 /// - `sheaf` is a valid pointer to a `slab_sheaf` obtained from
 ///   `kmem_cache_prefill_sheaf`.
 /// - `cache` is the cache from which this sheaf was created.
+/// - If `A` is [`Static`], `cache` is a `CacheRef::Static`.
 /// - `dropped` tracks whether the sheaf has been explicitly returned.
-pub struct Sheaf<T: KMemCacheInit<T>> {
+pub struct Sheaf<'a, T: KMemCacheInit<T>, A> {
     sheaf: NonNull<bindings::slab_sheaf>,
-    cache: Arc<KMemCache<T>>,
+    cache: CacheRef<T>,
     dropped: bool,
+    _p: PhantomData<(&'a KMemCache<T>, A)>,
 }
 
 // SAFETY: A prefilled sheaf is exclusively owned by the caller and has no
@@ -335,13 +504,13 @@ pub struct Sheaf<T: KMemCacheInit<T>> {
 // does not touch percpu state, and `kmem_cache_return_sheaf` reattaches the
 // sheaf to the CPU that is current at return time. Thus the sheaf may be sent
 // to another thread if the objects it manages can.
-unsafe impl<T: KMemCacheInit<T> + Send> Send for Sheaf<T> {}
+unsafe impl<T: KMemCacheInit<T> + Send, A> Send for Sheaf<'_, T, A> {}
 
 // NOTE: `Sheaf` is deliberately not `Sync`. The C side mutates sheaf state
 // without synchronization, relying on the caller's exclusive ownership. The
 // mutable receivers of the methods on `Sheaf` enforce this exclusivity.
 
-impl<T: KMemCacheInit<T>> Sheaf<T> {
+impl<'a, T: KMemCacheInit<T>, A> Sheaf<'a, T, A> {
     #[inline]
     fn as_raw(&self) -> *mut bindings::slab_sheaf {
         self.sheaf.as_ptr()
@@ -366,6 +535,38 @@ pub fn return_refill(mut self, flags: kernel::alloc::Flags) {
         drop(self);
     }
 
+    /// Refills the sheaf to at least the specified size.
+    ///
+    /// Replenishes the sheaf by preallocating objects until it contains at
+    /// least `size` objects. If the sheaf already contains `size` or more
+    /// objects, this is a no-op. In practice, the sheaf is refilled to its
+    /// full capacity.
+    ///
+    /// # Arguments
+    ///
+    /// - `flags`: Allocation flags controlling how memory is obtained.
+    /// - `size`: The minimum number of objects the sheaf should contain after
+    ///   refilling. If `size` exceeds the cache's `sheaf_capacity`, the sheaf
+    ///   may be replaced with a larger one.
+    ///
+    /// # Errors
+    ///
+    /// Returns an error if the objects could not be allocated. If refilling
+    /// fails, the existing sheaf is left intact.
+    #[inline]
+    pub fn refill(&mut self, flags: kernel::alloc::Flags, size: usize) -> Result {
+        // SAFETY: `self.cache.as_raw()` returns a valid cache pointer and
+        // `&raw mut self.sheaf` points to a valid sheaf per the type invariants.
+        kernel::error::to_result(unsafe {
+            bindings::kmem_cache_refill_sheaf(
+                self.cache.as_raw(),
+                flags.as_raw(),
+                (&raw mut (self.sheaf)).cast(),
+                size.try_into()?,
+            )
+        })
+    }
+
     /// Allocates an object from the sheaf.
     ///
     /// Returns a new [`SBox`] containing an initialized object, or [`None`]
@@ -377,7 +578,8 @@ pub fn return_refill(mut self, flags: kernel::alloc::Flags) {
     /// applied.
     ///
     /// The returned `T` is initialized as part of this function.
-    pub fn alloc(&mut self) -> Option<SBox<T>> {
+    #[inline]
+    pub fn alloc(&mut self) -> Option<SBox<T, A>> {
         // SAFETY: `self.cache.as_raw()` and `self.as_raw()` return valid
         // pointers. The function returns NULL when the sheaf is empty.
         let ptr =
@@ -393,15 +595,19 @@ pub fn alloc(&mut self) -> Option<SBox<T>> {
 
         // INVARIANT: `ptr` was returned by `kmem_cache_alloc_from_sheaf`
         // and initialized above. `cache` is the cache from which this object
-        // was allocated. The object remains valid until freed in `Drop`.
+        // was allocated. By the type invariant of `Sheaf`, `cache` is a
+        // `CacheRef::Static` if `A` is `Static`. The object remains valid
+        // until freed in `Drop`.
         Some(SBox {
             ptr,
             cache: self.cache.clone(),
+            _p: PhantomData,
         })
     }
 }
 
-impl<T: KMemCacheInit<T>> Drop for Sheaf<T> {
+impl<'a, T: KMemCacheInit<T>, A> Drop for Sheaf<'a, T, A> {
+    #[inline]
     fn drop(&mut self) {
         if !self.dropped {
             // SAFETY: `self.cache.as_raw()` and `self.as_raw()` return valid
@@ -418,6 +624,48 @@ fn drop(&mut self) {
     }
 }
 
+/// Internal reference to a cache, either static or reference-counted.
+///
+/// # Invariants
+///
+/// - For `CacheRef::Static`: the `NonNull` points to a valid `KMemCache<T>`
+///   with `'static` lifetime, derived from a `&'static KMemCache<T>` reference.
+enum CacheRef<T: KMemCacheInit<T>> {
+    /// A reference-counted handle to a dynamically created cache.
+    Arc(Arc<KMemCacheHandle<T>>),
+    /// A pointer to a static lifetime cache.
+    Static(NonNull<KMemCache<T>>),
+}
+
+impl<T: KMemCacheInit<T>> Clone for CacheRef<T> {
+    #[inline]
+    fn clone(&self) -> Self {
+        match self {
+            Self::Arc(arg0) => Self::Arc(arg0.clone()),
+            Self::Static(arg0) => Self::Static(*arg0),
+        }
+    }
+}
+
+impl<T: KMemCacheInit<T>> CacheRef<T> {
+    /// Creates a `CacheRef::Static` referring to `cache`.
+    #[inline]
+    fn from_static(cache: &'static KMemCache<T>) -> Self {
+        // INVARIANT: The pointer is derived from a `&'static KMemCache<T>`.
+        Self::Static(NonNull::from(cache))
+    }
+
+    #[inline]
+    fn as_raw(&self) -> *mut bindings::kmem_cache {
+        match self {
+            CacheRef::Arc(handle) => handle.as_raw(),
+            // SAFETY: By type invariant, `ptr` points to a valid `KMemCache<T>`
+            // with `'static` lifetime.
+            CacheRef::Static(ptr) => unsafe { ptr.as_ref() }.as_raw(),
+        }
+    }
+}
+
 /// An owned allocation from a cache sheaf.
 ///
 /// `SBox` is similar to `Box` but is backed by a slab cache allocation obtained
@@ -427,31 +675,87 @@ fn drop(&mut self) {
 /// The contained `T` is initialized when the `SBox` is returned from alloc and
 /// dropped when the `SBox` is dropped.
 ///
-/// An `SBox` holds a reference to the [`KMemCache`] it was allocated from.
-/// Dropping the `SBox` may thus drop the last reference to the cache and
-/// destroy the cache, which may sleep. See the `# Context` section of
-/// [`KMemCache`].
+/// An `SBox` allocated from a [`KMemCacheHandle`] backed sheaf holds a
+/// reference to the handle. Dropping the `SBox` may thus drop the last
+/// reference to the handle and destroy the cache, which may sleep. See the
+/// `# Context` section of [`KMemCacheHandle`].
+///
+/// # Type parameters
+///
+/// - `T`: The type of the contained object.
+/// - `A`: Either [`Static`] or [`Dynamic`], the mode of the [`Sheaf`] the
+///   object was allocated from.
 ///
 /// # Invariants
 ///
 /// - `ptr` points to a valid, initialized object of type `T`.
 /// - `cache` is the cache from which this object was allocated.
+/// - If `A` is [`Static`], `cache` is a `CacheRef::Static`.
 /// - The object remains valid for the lifetime of the `SBox`.
-pub struct SBox<T: KMemCacheInit<T>> {
+pub struct SBox<T: KMemCacheInit<T>, A> {
     ptr: NonNull<T>,
-    cache: Arc<KMemCache<T>>,
+    cache: CacheRef<T>,
+    _p: PhantomData<A>,
 }
 
-// SAFETY: `SBox<T>` owns a `T`. Sheaf allocated objects are ordinary slab
-// objects that may be freed from any thread, so an `SBox<T>` may be sent to
-// another thread if `T` can.
-unsafe impl<T: KMemCacheInit<T> + Send> Send for SBox<T> {}
+// SAFETY: `SBox<T, A>` owns a `T`. Sheaf allocated objects are ordinary slab
+// objects that may be freed from any thread, so an `SBox<T, A>` may be sent
+// to another thread if `T` can.
+unsafe impl<T: KMemCacheInit<T> + Send, A> Send for SBox<T, A> {}
 
-// SAFETY: `SBox<T>` has no interior mutability, so sharing `&SBox<T>` between
-// threads only shares `&T`.
-unsafe impl<T: KMemCacheInit<T> + Sync> Sync for SBox<T> {}
+// SAFETY: `SBox<T, A>` has no interior mutability, so sharing `&SBox<T, A>`
+// between threads only shares `&T`.
+unsafe impl<T: KMemCacheInit<T> + Sync, A> Sync for SBox<T, A> {}
 
-impl<T: KMemCacheInit<T>> Deref for SBox<T> {
+impl<T: KMemCacheInit<T>> SBox<T, Static> {
+    /// Consumes the `SBox` and returns the raw pointer to the contained value.
+    ///
+    /// The caller becomes responsible for freeing the memory. The object is not
+    /// dropped and remains initialized. Use [`static_from_ptr`] to reconstruct
+    /// an `SBox` from the pointer.
+    ///
+    /// This method is only available for objects allocated from a static
+    /// cache. An object from a [`KMemCacheHandle`] holds a reference to the
+    /// handle, which would be leaked.
+    ///
+    /// [`static_from_ptr`]: SBox::static_from_ptr
+    #[inline]
+    pub fn into_ptr(self) -> *mut T {
+        let ptr = self.ptr.as_ptr();
+        // By the type invariant, `cache` is a `CacheRef::Static`, which does
+        // not own any resources, so nothing is leaked.
+        core::mem::forget(self);
+        ptr
+    }
+
+    /// Reconstructs an `SBox` from a raw pointer and cache.
+    ///
+    /// This is intended for use with objects that were previously converted to
+    /// raw pointers via [`into_ptr`], typically for passing through C code.
+    ///
+    /// [`into_ptr`]: SBox::into_ptr
+    ///
+    /// # Safety
+    ///
+    /// - `value` must be a valid pointer to an initialized `T` that was
+    ///   allocated from `cache`.
+    /// - The caller must ensure that no other `SBox` or reference exists for
+    ///   `value`.
+    #[inline]
+    pub unsafe fn static_from_ptr(cache: &'static KMemCache<T>, value: *mut T) -> Self {
+        // INVARIANT: The caller guarantees `value` points to a valid,
+        // initialized `T` allocated from `cache`. `cache` is a
+        // `CacheRef::Static`, as required for `Static` mode.
+        Self {
+            // SAFETY: By function safety requirements, `value` is not null.
+            ptr: unsafe { NonNull::new_unchecked(value) },
+            cache: CacheRef::from_static(cache),
+            _p: PhantomData,
+        }
+    }
+}
+
+impl<T: KMemCacheInit<T>, A> Deref for SBox<T, A> {
     type Target = T;
 
     #[inline]
@@ -461,7 +765,7 @@ fn deref(&self) -> &Self::Target {
     }
 }
 
-impl<T: KMemCacheInit<T>> DerefMut for SBox<T> {
+impl<T: KMemCacheInit<T>, A> DerefMut for SBox<T, A> {
     #[inline]
     fn deref_mut(&mut self) -> &mut Self::Target {
         // SAFETY: `ptr` is valid and properly aligned per the type invariants,
@@ -470,7 +774,8 @@ fn deref_mut(&mut self) -> &mut Self::Target {
     }
 }
 
-impl<T: KMemCacheInit<T>> Drop for SBox<T> {
+impl<T: KMemCacheInit<T>, A> Drop for SBox<T, A> {
+    #[inline]
     fn drop(&mut self) {
         // SAFETY: By type invariant, `ptr` points to a valid and initialized
         // object. We do not touch `ptr` after returning it to the cache.

-- 
2.54.0



