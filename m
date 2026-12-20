Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F083606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 10:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2lLFBOh
Received: by kanga.kvack.org (Postfix)
	id 4A4B36B05C0; Sun, 20 Dec 2026 05:05:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47C6B6B05C1; Sun, 20 Dec 2026 05:05:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 36B9B6B05C2; Sun, 20 Dec 2026 05:05:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D3CAA6B05C0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 05:05:32 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3795F8107D
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:05:32 +0000 (UTC)
X-FDA: 85563929304.20.F0092EA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 42B201C000F
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:05:30 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U2lLFBOh;
	spf=pass (imf18.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797761130;
	b=dagz68zeyCWOWq1i14ZOXKT6Ta5DJLNe/8U2rNV+gHCVbcxFRTdpTzjbteTfsJ7VJHeW99
	mLhJbZ7P6T2Z18T7ONbrfV+6mXKKmhzXgr42V50gP9vNuoX2/gsIqdhztaJn1IMJIeQ5hH
	teKxIhK+RGSkNWrQb1Oko+0C3cc70lM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797761130;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kiGJsPp34BNmPXw1nazZb31tdEj+kaU5hr5FYk8diSw=;
	b=jp03+HHRd+JuuZWqpwxCqvhy9qgsKeZfqF0r4dZ6ChN2l8KmcN1ZM6qbrgu3hjzNixvHu6
	K3iRZmfCKH+oHKRAkbobRgtpLFRtht5uKqJMJQKnFUvsthPzxkAqC+48q7sDXqxZsZPOtp
	SJu4+3ts0tLaAdqlpnn/MGxN9mtncY4=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U2lLFBOh;
	spf=pass (imf18.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 92FFC42B1D;
	Sun, 20 Dec 2026 10:05:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 514031F000D9;
	Sun, 20 Dec 2026 10:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761129;
	bh=kiGJsPp34BNmPXw1nazZb31tdEj+kaU5hr5FYk8diSw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=U2lLFBOhgOVozyNqGBMXYUgZ0+yJ8Gbv0FWJahSEcHfAJCne1QLCDMcWz31CzNg2N
	 M6hrQ3RfbF5+tAQQ9KTi0byyTCIXS8RPlku0nKjdV/Y18+ZOctHPXdDAMivvAFeAZg
	 1j+m6Y7MYVBei+oyL3m0l1S+ZvkL3YpKZ+bkKZi3GpDchhxSIO/hll+5ZjQSuaHQRJ
	 cHg4dh+IbX4pNzI3+GoT2PsjWm8RtQqNUQ2yTxHBaRzIn3Dwq+2n+QYlETw8IshAm/
	 TjrkWHY9cDH/mlCHycd0toamn9JAYK02+aVV/RIX/yOK4uPmyIzgTt5/EHKXZHuAV+
	 SkOg+00oW8G7Q==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Sun, 20 Dec 2026 11:04:07 +0100
Subject: [PATCH v8 6/9] rust: alloc: add abstractions for allocating from a
 `sheaf`
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-xarray-entry-send-v8-6-c04255faf9f8@kernel.org>
References: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
In-Reply-To: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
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
 Mukesh Kumar Chaurasiya <mkchauras@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=25980;
 i=a.hindborg@kernel.org; h=from:subject:message-id;
 bh=412rrZMdEo3NN/hDGnirE9EhKONgOwwpm+D5yqvqQzA=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrJ6gg/x3K4i6gKb41WZOGGiP33iLhRxl1LWCRL
 7pVhM3Yj9OJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayeoIAAKCRD6UCkIqsW9
 0KMaEACCjFI1A6b2TCdBqPRRFybIruYpmFBrV/ioeIo1EBxsOh0z8xNMxZ1qvm/R/E0e77429G6
 5KV59GKtQb6PTfrrX+V57mc8P374pINx5UQrO/i2ejM6mU7ieEW59JJErODQmXmXO883WFt+pbR
 8gVNrsuhXOR9UHFEir6auFLCHxfzdTzqqqH5QkvjohoqL4NeMcG3cDcyawV2/XYc7uGPlEpETIc
 ktpFP7IqD011K6yRurPUSt7DFa1/CLqjYB8VBqUW7bA++xIvuEem4QqJuYnetnk7gx45W0k2vra
 /Ss7gqz7i5zDxL+Y3Zxs3cTNEHHrjEOdscyEhYe+RstH2VVLEFnRUADeBHCrcYrRESYqiuYabaS
 IGyRC+/YdlUXjBheMvEZc3L538oxkaDtkmtUjvWVygkvPQE8Q6wPwGGFjbrJZ2Rgy5veW1V/IDD
 qKyRg6Q6h4frjDvaiEoXLFPGTSKkqfkJecK/ZKiBS79tv+xc5oEv0BbHM0kjUCD3V0fxVtaaXjF
 S7KgKxOSG68dPC8jeexChihw9ylilavmsrnxfVwIXIx0wFyds9Q/R6QR9T5lxBURxB4Vqtsxwm+
 5s6edeXpA7ZIQ8VZA+AapTCVipKp18B2iWPjrl/dW3nRR9ZcKAqvugw7SS3urFCINzZfERvr9H4
 brKRSnffzizkIcw==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 42B201C000F
X-Rspam-User:
X-Stat-Signature: snfh533ce9zkp7c9xw1gso1ipjyknrir
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797761130-856805
X-HE-Meta: U2FsdGVkX1/F07t8r46FhaA2S0SUubE7qbesAjQhYp5UQwYVnRVQdE/0nl0mV5kaciLbFw1wobPpX1oYtBDND+xzz4jJPd9J7+2DFJSnJ1FajfVbuWHjS/q1VaoLuPIF4EoHcQgxKvTs812LVYGCcXmrxhXyv43e9NKF8sGVe67z/sYGQ3cPCP6cGgWR30Y+BwpQSm/+j41oiIa7F08ln2yJtoQT/83GJRAEYEWlhKD9oRKs4hsQiLnHDg+bWGR/lOsdFhTr+b9RcHm6ipg7MSFWDR8qGQ+0ZqqLkchLutGrUqxpY3E2LQhNPeyK6mlK658UPLotNqjF0MetmDvJyx1HbkHfui6u2kSu0dsEcow3/Qiu7sw2PgYiDrZ1chV7YoX61UdDQqldq0Xkcdp4bzc/BDLx2TjCqf44T0hxPAzRqpSCQm8DYihl8R3mtvVoiANCcOZ75csaMC7vafjRFJNX5aaZovnFy+sgSDfgyXou+V1I6FFrCi/hAC+kVi2Kaug6PxAC9nD1BASe8I/lQcP0E3Bw26NDMyA/rD1zhLpMaIiIv+645CkI+MS7gi9ph3nsMKQPdPicYgnku6drnIlR2wdz0bkl2OyjkwvU9n3iLgBUAM/73wALebtsAhjkMuJSjTjxG4G88WnwdVjOMrK6KEFiM/uDxPxUvSsKfybu1WiZarjB3yf3odI3DyCsacXMggIQjrCY06+Uu8DGxTX2B2eJuoQTTRxap/aWb4OiHzSu5kNXwMmDi+n72ZWCt8dfy2PW4tRm2ZhRoq+9g4s5tlLwH38RrDgrXek2hSp3iMk+GNIkguqrOWHK4tCGZZnI7cnbUrUCB9AJlzOd1ilCHMitVlLT/78EFCdgIQZryTZqo9StKDaLyRlavI3bKVNNJlHWGui/RAGeq2g1gdvgPr8PuCxecg442CJeaeuxjzP7/fqdFxSC0yLeaTmuuYbWCAscrMHGdodDbgt
 DStI4lVF
 jbVsDdOpt/+ywHXlIBG5biFrMzbqj78GD97qQwVTlfGDpaj7Nr4was9tze4+iKq0sfHrKN3L44AVSdN33bEWvSF4SUhggVhJIrceUOVR2y+T6xJSvKvp5/Hm/cGuLZkNxwbE8StFrsY3zrS4hEHMh1m3aDFbg0Jsszm8hska00iWGjywjQNKi+qe5sGXa/63OUNAkT0/I9Rl2C8RKHIW3FMm5pl7FuEa9xxEL0U1IVrNjY7/3qTZbqvykkLQ6SY5NH3AHJ8JYUk7DJLEZpVWL3NuIsxHS/AeogiC21VjHDiCrRwisVtvPiX7bIT0CwH6ufxEnaKYbUgUBTqNampqdzgDQsSoI4a096Ihro3YWzKzKBbCPu0zG9lbGu2yxMCrbfls17A4uuNOB+ORYA62VhhVLosqYkMOs3HU/2EP7OIxS/MuchQH2X/KkDYIiC9IhA1TwtRV1K8vIVaLVWfoVzBx0ofbDY3Br5iEG46j2rwocTED2fmw/wWvhqdbf0zzBvLZSAwFutB/MGiVSteg3bjA+ML4WifibMNla89NHh2GSxvlPVqGo+kAA3hA3Byz/dD7Aikdfo/3+nbLeTs+l6ZT+kgNliGcOc+eQRCot+UWU1vOeesUV76vZJykggUHZXHFj6RFiMdNLKrI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Rust APIs for allocating objects from a `sheaf`.

Introduce a reduced abstraction `KMemCache` for `struct kmem_cache` to
support management of the `Sheaf`s.

Introduce `SBox` as the type of an object that is allocated from a
`Sheaf`. An `SBox` owns the object, similar to a `Box`, and frees the
object back to the cache when it is dropped.

Initialize objects using in-place initialization when objects are allocated
from a `Sheaf`. The type of the objects provides the initializer through
the trait `KMemCacheInit`. This is different from C, which tends to do some
initialization when the cache is filled. This approach is chosen because
there is no destructor/drop capability in `struct kmem_cache` that can be
invoked when the cache is dropped.

Allocate from a sheaf through a helper that calls the
`kmem_cache_alloc_from_sheaf()` macro, so that the allocation is
accounted by memory allocation profiling.

Place the abstractions in the `alloc` module.

Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: linux-mm@kvack.org
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/helpers/slab.c        |   7 +
 rust/kernel/alloc.rs       |   1 +
 rust/kernel/alloc/sheaf.rs | 555 +++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 563 insertions(+)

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
index 000000000000..e337df712989
--- /dev/null
+++ b/rust/kernel/alloc/sheaf.rs
@@ -0,0 +1,555 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! Slub allocator sheaf abstraction.
+//!
+//! Sheaves are percpu array-based caching layers for the slub allocator.
+//! They provide a mechanism for pre-allocating objects that can later
+//! be retrieved without risking allocation failure, making them useful in
+//! contexts where memory allocation must be guaranteed to succeed.
+//!
+//! The term "sheaf" is the English word for a bundle of straw. In this context
+//! it means a bundle of pre-allocated objects. A per-NUMA-node cache of sheaves
+//! is called a "barn". Because you store your sheaves in barns.
+//!
+//! # Use cases
+//!
+//! Sheaves are particularly useful when:
+//!
+//! - Allocations must be guaranteed to succeed in a restricted context (e.g.,
+//!   while holding locks or in atomic context).
+//! - Multiple allocations need to be performed as a batch operation.
+//! - Fast-path allocation performance is critical. Allocating from a sheaf
+//!   takes an object from an array that the caller owns and does not take
+//!   the per-CPU lock of the cache. Note that the abstraction adds reference
+//!   counting on top of this, see [`Sheaf`].
+//!
+//! # Architecture
+//!
+//! The sheaf system consists of three main components:
+//!
+//! - [`KMemCache`]: A slab cache configured with sheaf support.
+//! - [`Sheaf`]: A pre-filled container of objects from a specific cache.
+//! - [`SBox`]: An owned allocation from a sheaf, similar to a `Box`.
+//!
+//! # Examples
+//!
+//! ```
+//! use kernel::alloc::sheaf::{KMemCache, KMemCacheInit};
+//! use kernel::prelude::*;
+//!
+//! struct MyObject {
+//!     value: u32,
+//! }
+//!
+//! impl KMemCacheInit for MyObject {
+//!     fn init() -> impl Init<MyObject> {
+//!         init!(MyObject { value: 0 })
+//!     }
+//! }
+//!
+//! // Create a cache with a sheaf capacity of at least 16 objects.
+//! let cache = KMemCache::<MyObject>::new(c"my_cache", 16)?;
+//!
+//! // Pre-fill a sheaf with at least 8 objects.
+//! let mut sheaf = cache.as_arc_borrow().sheaf(8, GFP_KERNEL)?;
+//!
+//! // Allocations from the sheaf are guaranteed to succeed until empty.
+//! let obj = sheaf.alloc().ok_or(ENOMEM)?;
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
+//!
+//! # Context
+//!
+//! The slab allocator protects the per-CPU sheaves of a cache with a per-CPU
+//! lock. Of the operations on a sheaf, only those on a regular sheaf take
+//! the lock, that is, on a sheaf that is created with a `size` that does not
+//! exceed the sheaf capacity of the cache:
+//!
+//! - Creating a regular sheaf takes the lock.
+//! - Returning or dropping a regular sheaf takes the lock, unless the sheaf
+//!   was filled from the memory reserves.
+//!
+//! Creating, returning and dropping an oversize sheaf do not take the lock.
+//!
+//! Without `PREEMPT_RT`, taking the lock only disables preemption, so an
+//! interrupt handler on the same CPU can take the lock while it is held. A
+//! caller cannot rely on a sheaf being oversize, as the allocator selects
+//! the sheaf capacity of the cache. A sheaf must therefore not be created,
+//! returned or dropped in hard or soft interrupt context.
+//!
+//! These operations do not sleep when they are called with [`GFP_NOWAIT`],
+//! and a sheaf that is dropped is returned with [`GFP_NOWAIT`]. They can thus
+//! be called in atomic context outside of interrupt handlers, for instance
+//! with a spinlock held or with preemption disabled. Note that dropping a
+//! [`Sheaf`] or an [`SBox`] may drop the last reference to the
+//! [`KMemCache`], which may sleep. See the `# Context` section of
+//! [`KMemCache`].
+//!
+//! Allocating from a sheaf with [`Sheaf::alloc`] does not take the lock and
+//! does not sleep, so it is not restricted in this way.
+//!
+//! On `PREEMPT_RT` kernels, the locks of the slab allocator are sleeping
+//! locks. As for any other use of the memory allocator, the functions in
+//! this module must then not be called with a raw spinlock held, or with
+//! preemption or interrupts disabled.
+
+// TODO: The `# Constraints` section above names `CONFIG_SLUB_TINY`. Update it
+// when the `slab_tiny` boot parameter is merged. The option then only selects
+// the default of the parameter.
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
+pub struct KMemCache<T: KMemCacheInit> {
+    cache: NonNull<bindings::kmem_cache>,
+    _p: PhantomData<T>,
+}
+
+// SAFETY: `KMemCache<T>` owns a `kmem_cache`, which is internally
+// synchronized and has no thread affinity. The cache may be destroyed from a
+// thread other than the one that created it.
+unsafe impl<T: KMemCacheInit + Send> Send for KMemCache<T> {}
+
+// SAFETY: All operations available through `&KMemCache<T>` are
+// internally synchronized by the C side, so the cache may be used from
+// multiple threads concurrently if the objects it manages can be sent between
+// threads.
+unsafe impl<T: KMemCacheInit + Send> Sync for KMemCache<T> {}
+
+impl<T: KMemCacheInit> KMemCache<T> {
+    // TODO: The documentation of `new` names `CONFIG_SLUB_TINY`. Update it
+    // when the `slab_tiny` boot parameter is merged. The option then only
+    // selects the default of the parameter.
+
+    /// Creates a new slab cache with sheaf support.
+    ///
+    /// Creates a kernel slab cache for objects of type `T` with at least the
+    /// specified sheaf capacity. The cache uses the provided `name` for
+    /// identification in `/sys/kernel/slab/` and debugging output. The slab
+    /// allocator can keep a pointer to `name` after the cache is created, so
+    /// the name must be `'static`.
+    ///
+    /// Creating a cache may sleep, so this function must not be called from a
+    /// context where sleeping is not allowed.
+    ///
+    /// `sheaf_capacity` is the minimum number of objects that a regular sheaf
+    /// from this cache can hold. The allocator calculates a capacity based on
+    /// the object size and uses the larger of the two, so a value of zero
+    /// selects the calculated capacity. Set `sheaf_capacity` to the largest
+    /// `size` that is expected to be passed to [`sheaf`](Self::sheaf) to avoid
+    /// oversize sheaves. The value is ignored when `CONFIG_SLUB_TINY` is
+    /// enabled or when slab debugging (`slab_debug`) is enabled for the cache.
+    ///
+    /// `T` must not be a zero-sized type, and it must not be larger than
+    /// `KMALLOC_MAX_SIZE`. Creating a cache for such a type is a build error.
+    ///
+    /// # Errors
+    ///
+    /// Returns [`ENOMEM`] if the slab allocator fails to create the cache, or
+    /// if the allocation of the [`Arc`] fails.
+    pub fn new(name: &'static CStr, sheaf_capacity: u32) -> Result<Arc<Self>> {
+        // The slab allocator cannot manage objects of these sizes. It only
+        // rejects a size of zero itself when `CONFIG_DEBUG_VM` is enabled.
+        // Without that option, a size of zero may cause a division by zero
+        // when the cache is created. For objects that are too large, the
+        // creation of the cache fails. Reject both when the code is built
+        // instead.
+        const {
+            assert!(
+                core::mem::size_of::<T>() != 0,
+                "A slab cache cannot hold objects of a zero-sized type"
+            );
+            assert!(
+                core::mem::size_of::<T>() <= bindings::KMALLOC_MAX_SIZE as usize,
+                "A slab cache cannot hold objects larger than `KMALLOC_MAX_SIZE`"
+            );
+        }
+
+        let flags = 0;
+        let mut args: bindings::kmem_cache_args = pin_init::zeroed();
+        args.sheaf_capacity = sheaf_capacity;
+
+        // With an alignment of zero, the slab allocator only guarantees
+        // `ARCH_SLAB_MINALIGN`, which may be smaller than the alignment of `T`.
+        args.align = core::mem::align_of::<T>().try_into()?;
+
+        // NOTE: `T::init` is not installed as the constructor of the cache.
+        // The slab allocator runs a constructor when it adds memory to the
+        // cache, not when an object is allocated, and it has no matching
+        // destructor. Objects are initialized in `Sheaf::alloc` instead.
+        args.ctor = None;
+
+        // SAFETY: `name` is a valid C string. It is `'static`, so the slab
+        // allocator can keep a pointer to it. `args` is properly initialized,
+        // and the size of `T` is not zero and not larger than
+        // `KMALLOC_MAX_SIZE`, as asserted above.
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
+    /// Allocates a sheaf and pre-fills it with at least `size` objects. Once
+    /// created, allocations from the sheaf via [`Sheaf::alloc`] are guaranteed
+    /// to succeed until the sheaf is depleted.
+    ///
+    /// `size` must not be zero. If `size` exceeds the sheaf capacity of the
+    /// cache, an "oversize" sheaf is allocated. Oversize sheaves are slower to
+    /// create, and they are flushed and freed rather than cached for reuse
+    /// when returned.
+    ///
+    /// The allocation flags `gfp` control how memory is obtained. Use
+    /// [`GFP_KERNEL`] for normal allocations that may sleep, or
+    /// [`GFP_NOWAIT`] for non-blocking allocations.
+    ///
+    /// This function must not be called in interrupt context. See the
+    /// `# Context` section of the [module documentation](self).
+    ///
+    /// # Errors
+    ///
+    /// Returns [`ENOMEM`] if the sheaf or its objects could not be allocated,
+    /// or if `size` is zero. Returns [`EINVAL`] if `size` does not fit in a
+    /// `u32`.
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
+impl<T: KMemCacheInit> Drop for KMemCache<T> {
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
+/// This trait provides the initialization logic for the objects of a
+/// [`KMemCache`]. An object is initialized when it is allocated from a
+/// [`Sheaf`].
+///
+/// # Implementation
+///
+/// Implementers must provide [`init`](KMemCacheInit::init), which returns
+/// an in-place initializer for the type.
+///
+/// # Examples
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
+/// impl KMemCacheInit for MyData {
+///     fn init() -> impl Init<MyData> {
+///         init!(MyData {
+///             counter: 0,
+///             name: [0; 16],
+///         })
+///     }
+/// }
+/// ```
+pub trait KMemCacheInit: Sized {
+    /// Returns an initializer for creating new objects of this type.
+    ///
+    /// The initializer is applied to newly allocated objects when they are
+    /// allocated from a sheaf via [`Sheaf::alloc`]. The cache itself has no
+    /// constructor. The initializer should set all fields to their default or
+    /// initial values.
+    fn init() -> impl Init<Self, Infallible>;
+}
+
+/// A pre-filled container of slab objects.
+///
+/// A sheaf holds a set of pre-allocated objects from a [`KMemCache`].
+/// Allocations from a sheaf are guaranteed to succeed until the sheaf is
+/// depleted, making sheaves useful in contexts where allocation failure is
+/// not acceptable.
+///
+/// Allocating from a sheaf is cheap. A sheaf is owned by its user, so
+/// [`Sheaf::alloc`] takes an object from the array of the sheaf without
+/// taking the per-CPU lock of the cache, whereas an allocation directly from
+/// the cache takes that lock. Note that each [`SBox`] allocated from a sheaf
+/// holds a reference to the cache the sheaf was created from, to keep the
+/// cache alive until the object is freed. [`Sheaf::alloc`] thus increments
+/// the reference count of the cache, and dropping the [`SBox`] decrements
+/// it. Both are atomic operations on a counter that is shared by all users
+/// of the cache.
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
+pub struct Sheaf<T: KMemCacheInit> {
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
+unsafe impl<T: KMemCacheInit + Send> Send for Sheaf<T> {}
+
+// NOTE: `Sheaf` is deliberately not `Sync`. The C side mutates sheaf state
+// without synchronization, relying on the caller's exclusive ownership. The
+// mutable receivers of the methods on `Sheaf` enforce this exclusivity.
+
+impl<T: KMemCacheInit> Sheaf<T> {
+    #[inline]
+    fn as_raw(&self) -> *mut bindings::slab_sheaf {
+        self.sheaf.as_ptr()
+    }
+
+    /// Returns the sheaf to the cache and tries to refill it using `flags`.
+    ///
+    /// If the sheaf cannot simply become the percpu spare sheaf, but there's
+    /// space for a full sheaf in the barn, we try to refill the sheaf back to
+    /// the cache's `sheaf_capacity` to avoid handling partially full sheaves.
+    ///
+    /// If the refill fails because `flags` is e.g. [`GFP_NOWAIT`], or the barn
+    /// is full, the sheaf is instead flushed and freed.
+    ///
+    /// This function must not be called in interrupt context. See the
+    /// `# Context` section of the [module documentation](self).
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
+impl<T: KMemCacheInit> Drop for Sheaf<T> {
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
+/// The contained `T` is initialized when the `SBox` is returned from
+/// [`Sheaf::alloc`] and dropped when the `SBox` is dropped.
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
+pub struct SBox<T: KMemCacheInit> {
+    ptr: NonNull<T>,
+    cache: Arc<KMemCache<T>>,
+}
+
+// SAFETY: `SBox<T>` owns a `T`. Sheaf allocated objects are ordinary slab
+// objects that may be freed from any thread, so an `SBox<T>` may be sent to
+// another thread if `T` can.
+unsafe impl<T: KMemCacheInit + Send> Send for SBox<T> {}
+
+// SAFETY: `SBox<T>` has no interior mutability, so sharing `&SBox<T>` between
+// threads only shares `&T`.
+unsafe impl<T: KMemCacheInit + Sync> Sync for SBox<T> {}
+
+impl<T: KMemCacheInit> Deref for SBox<T> {
+    type Target = T;
+
+    #[inline]
+    fn deref(&self) -> &Self::Target {
+        // SAFETY: `ptr` is valid and properly aligned per the type invariants.
+        unsafe { self.ptr.as_ref() }
+    }
+}
+
+impl<T: KMemCacheInit> DerefMut for SBox<T> {
+    #[inline]
+    fn deref_mut(&mut self) -> &mut Self::Target {
+        // SAFETY: `ptr` is valid and properly aligned per the type invariants,
+        // and we have exclusive access via `&mut self`.
+        unsafe { self.ptr.as_mut() }
+    }
+}
+
+impl<T: KMemCacheInit> Drop for SBox<T> {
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



