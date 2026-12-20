Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93222606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 10:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X55j9p+v
Received: by kanga.kvack.org (Postfix)
	id DF4556B05C4; Sun, 20 Dec 2026 05:05:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCBCC6B05C5; Sun, 20 Dec 2026 05:05:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE2416B05C6; Sun, 20 Dec 2026 05:05:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A71346B05C4
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 05:05:50 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B3CBF160FD7
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:05:45 +0000 (UTC)
X-FDA: 85563929850.19.4968A45
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id D2B1440009
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:05:43 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X55j9p+v;
	spf=pass (imf12.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797761144;
	b=ApRsdYIVX5DYIBKsambS1HuUiCZ2E9OY9E8Ztz3H9sRZojedK8jY0Mf+vfIl/HVbHj791g
	luWTvsNcA+IgfZLt0Bn/G2OtVAn6rbcdxS/4g9++uTTVmdNjvvWA6YL9UyQKW5v0sTo111
	s/mall+j0kLnBkcUuAXdzaTZSJVa3gA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797761144;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nkIbEGCUOyCVvo9dUayDqCSTB5pEqReldTU69X6fy5w=;
	b=Lpz7c4nO1z3CGYI2jRKF0DwjjUM5DcNR6v94+uBGxexaBYjm4cvzNlzNoFGejaBOcnJ48f
	sEb4986kAbHKjs/vs81Ty7cRcbR0KIsuvPK84iimq4f4U8fOlzOmi0AOdqwxfPy98RHISq
	wLJvwlC12P0EpFfDwRf9r5eT4XmeWhs=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X55j9p+v;
	spf=pass (imf12.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4A490612B2;
	Sun, 20 Dec 2026 10:05:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5EF01F000DC;
	Sun, 20 Dec 2026 10:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761143;
	bh=nkIbEGCUOyCVvo9dUayDqCSTB5pEqReldTU69X6fy5w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=X55j9p+vAwmCVOpJl1/y+dEggs/RDF1OB5nVJa9sopThH/LAv3SY78G+W0bYmcXAc
	 62IdtFac5tqrFKADQsSW4pUW6cXNR3nRGKlHirGlV0bJQ8KIXGjQ8yYjzcd8ktYar4
	 WYQPXBtu1uWfEiQ9+353E1HN0kbjYu/L//Epp96spfEdJl7xmILjEaxKOusBgrXhUz
	 olriUuxrL6cmmBhSgb9lmh1jYoA1ttL7AuTYjKddXQNXk+FUiX8sum0IrgxDmlEYY9
	 JAiC//tk3klwzLzZC9iHo4kadB8tXYcFtM0zvrNoV4pNFUdVqDcGSNBAkF8UW8I1rO
	 AyQhdkqEUi8Dg==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Sun, 20 Dec 2026 11:04:09 +0100
Subject: [PATCH v8 8/9] rust: xarray: add preload API
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-xarray-entry-send-v8-8-c04255faf9f8@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=24680;
 i=a.hindborg@kernel.org; h=from:subject:message-id;
 bh=FIXVcpib2tYphHAniC+O4zU2pvylaVrq1LlWOeWu6k8=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrJ6giXCn5vZUeF8xO2CL92adsum0Nxklk+plWu
 eaJh+ykDPeJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayeoIgAKCRD6UCkIqsW9
 0IIjD/4qABpx/enmtPBn/YSR8qCP4hw4eX27U20CqGTqoB7OH4ge2+07MILvdtPDseqExIXq8+2
 9AzoVMl+f4rLxE2SEPBoPK89FFf20OXSq5cUIJxZhO8m3cNfCuumYILNNJhPNK6EUDG9IYNXhSQ
 o6pKAysz5XW0sEbb2N6vAj3VxuQvM3WI7wFDz65AOI8t75bhGLB1h0HYqc1Z18yIr/Or1v5U1B0
 oZzl9K8eqAMgg7JOBOg7i801YKmRvlNwaBuHvDoTCvk+uXkaRyYPqHd+AsnR7i0dkLFZNaMuoAY
 Rr8eP1RuMjQwUnsXhVBE7qU1LaIjCOWMgauLCJxgE7wGXC2Rhw3TGnQBRyK4g+yLZPq8uZ900/u
 +AW8+kN6zHUJNQEQ0WQOwCbpUrrTrKuYxvD/yr+epEakUMeS6LACkTjAQ6QPq6mHd2UV6UOjlWb
 BgGsLarG9nZlf7/4gkvzgfZ92+fJWBkA1G2nnEbcpJyzOgutfUQmZh4x3ZaU902uEH/0cIWNs9E
 +4ZPFVudd7JVazM3xPOPN7eemiP2czMdFil0VpB8eOHfI4RIkcuImt2YSDZF9LpwBd4BwnzVqZk
 FFk7aTiuNUGP6gLy59tfGs5bT1tT9JxfXfSMKJ5tbZvh+3Yg57PgXMeBxQVqhclKHRtZDZZiRKz
 Vj/w+ML5hcXhGpw==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Stat-Signature: dqxa3notiahqis9dct84nmd5kk43w6u8
X-Rspam-User:
X-Rspamd-Queue-Id: D2B1440009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797761143-487076
X-HE-Meta: U2FsdGVkX1+E+Wn701tH95+WIitOdLd1vWtSPTVaTAjVBWkCNIwAhN7LVglBO3e3JwHUu9noeBnbTCmmZ5DPlBnSGmWOGuf0ahBUY23UEXfLkK2OQSS7yZLuVBBkMUtoEJK/YwZm0nxsShTc4GOaeFf6HUBqCRKi++lSVCGpMuZcaXm2bNHH+0zPX7s+0EaFAZg5HDh4byBTzeEVdngRNbCALP4S7GxVGdfI+Sk7IpdCAntaj3YVTLvUi/pSqjXKuSfHVklHtnl7324fV9HoyyoyBK8frj898uqPdV48gGyCk57WapEApAsnQXMNZMf68WMisGd4KYdLfTVeXUeAl0EqpypH3JeJcfBH2kh9s5xkBLTE0vEfwqjaWdbuqTxpkXtlkgY0dbxw4/tz0eXyK/0B0DrpRQqqsqBiQ0ujxK8vynE5q7tnGJqD5kR1w3wBXO15wX2Voi3+fZpZRw8jEanCbagLW+j+pPiIoSgwtkJnJa98i12pWtDAj61OQuJDWT+EH5GuY8FbccmhcAhXXEEYEuKBJMynbYs+dn/huUCv0auI+HtTmSoIfkCH7Hg/+rqRwtkkvzqa3BPvKtNi9GFpN/V6W7/IcnMm5LldgMFWelGy8UmypGs5k/g3gAkDwgi8Ph4N5hZQzqeWRVE8+AZVs7AXwFI9ep7+C+VgwOP5w3NmEXUg/Sd+PuQOmSHlt/ecUBFid0MHN9WIndV82VbR+2/sMsdICSkGk+y5BM03mGOxBB6akL5UzikUDCeB2r+qJ8/HPtS5ho0k8kbIjDWVJEKV1az8kGkQPXMXRhKJfdBpxL0m0jNL0VhxJxv0fB+PjU3feaGXDpdW8LERA27x4dAJ2drVglucdcA9C+JfEA/PzmE3dWTX+UXesBDoH7Z9waEi9VNVJikkgp/DRpksZjgg8k7zUKbWDOxzTm91bs7hvPz6/jkiwKlTVQalAh6cGy4frHlsbhBcr0v
 1dcEYagR
 aD9XeEK3lcNPkhshz3A0UGp47PhHHjba0up9Vtpxqe62j1PLkghrSkjlQp04KYqVbUVBING7IsDWJ+mCWOHJ615X23AaJhoGSuPcfvPSaeIkDoXR5xxtcYKt35qSgH5SfYkRxMwPe4ghhXhs5YjTAM02nqCxA/qjZqo62Zt6hB10Ue3ijo3aQAyyYFrdXDhnY8dEHBClGtvjoJHAXWl9VxKawmw3rzOTErnhBoPVArfOeGmo3rbTGcWO9Zhf9ouMIUrHUF5dpp8sh9a2ujBVYcQ9qiFU0zUACGYYamG9Pu+Aob08Uxb0pL9wZ9zyrxC6DkuafYJ7Lgm3lXRG57eaC5T+y80yhz0h0dvQvLTzDOWLkAcUGWMxD0fxe4xDtBvUY+uadAj27RlT9Bf/fhJc8dU9ZDhBzfbTq7kfEvtTS7kRgbB6ijPITNZaj6IklzrvwfganLCrHhJWySz1NEmyYJLhatM63YExMpoaYr6v78PrlwTC5xLnTR+pj/IUp6cd18Kn+8qwODITVtbZDCEcMJyZXRUG3zK9YzpyZHxseZ7IFi5g6VH0KDzg6WOaDAwC0z+28W0ssvDlj8GK8gsWgRuvJ/FsSbVTOS+2E
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a preload API that allows preallocating memory for XArray
insertions. This enables insertions to proceed without allocation
failures in contexts where memory allocation is not desirable, such as
in atomic contexts.

The implementation introduces `XArrayNode` representing a single XArray
node and `XArraySheaf` as a type alias for a sheaf of preallocated
nodes.

Add the function `xarray_kmem_cache` to provide access to the global XArray
node cache for creating sheaves. Add the constant `MAX_NODES_PER_INSERT`,
the number of nodes that the insertion of one entry allocates in the worst
case, so that users can size a sheaf.

Update `VacantEntry::insert` and `VacantEntry::insert_entry` to accept
an optional sheaf argument for preloaded memory. Add a new
`Guard::insert_entry` method for inserting with preload support. When a
store fails with ENOMEM, the insertion takes a node from the sheaf, if
one is available, hands it to the XArray state API through `xa_alloc`
and retries the store, as `xas_nomem()` does.

Export `radix_tree_node_cachep` from C to enable Rust code to work with
the radix tree node cache, and move its declaration from the private
header `lib/radix-tree.h` to `include/linux/xarray.h`. The nodes in this
cache are initialized by the constructor of the cache, so `XArrayNode` has
the `Constructed` lifecycle and a node is not initialized again when it is
allocated from a sheaf.

Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 include/linux/xarray.h          |   8 ++
 lib/radix-tree.c                |   1 +
 lib/radix-tree.h                |   2 -
 rust/bindings/bindings_helper.h |   1 +
 rust/kernel/xarray.rs           | 304 +++++++++++++++++++++++++++++++++++++---
 rust/kernel/xarray/entry.rs     |  29 ++--
 6 files changed, 312 insertions(+), 33 deletions(-)

diff --git a/include/linux/xarray.h b/include/linux/xarray.h
index a4b53bd4fc13..e35248190f1e 100644
--- a/include/linux/xarray.h
+++ b/include/linux/xarray.h
@@ -22,6 +22,7 @@
 #include <linux/spinlock.h>
 #include <linux/types.h>
 
+struct kmem_cache;
 struct list_lru;
 
 /*
@@ -1194,6 +1195,13 @@ struct xa_node {
 	};
 };
 
+/*
+ * The slab cache that the nodes of an XArray are allocated from and freed to.
+ * It is shared with the radix tree. The Rust XArray abstraction preallocates
+ * nodes from it.
+ */
+extern struct kmem_cache *radix_tree_node_cachep;
+
 void xa_dump(const struct xarray *);
 void xa_dump_node(const struct xa_node *);
 
diff --git a/lib/radix-tree.c b/lib/radix-tree.c
index 976b9bd02a1b..be27f4b2ed3c 100644
--- a/lib/radix-tree.c
+++ b/lib/radix-tree.c
@@ -33,6 +33,7 @@
  * Radix tree node cache.
  */
 struct kmem_cache *radix_tree_node_cachep;
+EXPORT_SYMBOL(radix_tree_node_cachep);
 
 /*
  * The radix tree is variable-height, so an insert operation not only has
diff --git a/lib/radix-tree.h b/lib/radix-tree.h
index 40d5c03e2b09..19976ea11c13 100644
--- a/lib/radix-tree.h
+++ b/lib/radix-tree.h
@@ -1,8 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0+
 /* radix-tree helpers that are only shared with xarray */
 
-struct kmem_cache;
 struct rcu_head;
 
-extern struct kmem_cache *radix_tree_node_cachep;
 extern void radix_tree_node_rcu_free(struct rcu_head *head);
diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index dd7c84b1a564..92b46a5eaabb 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -138,6 +138,7 @@ const gfp_t RUST_CONST_HELPER_XA_FLAGS_ALLOC1 = XA_FLAGS_ALLOC1;
  * see https://github.com/rust-lang/rust-bindgen/issues/3347.
  */
 const size_t RUST_CONST_HELPER_XAS_RESTART = (size_t)XAS_RESTART;
+const size_t RUST_CONST_HELPER_XA_CHUNK_SHIFT = XA_CHUNK_SHIFT;
 
 const vm_flags_t RUST_CONST_HELPER_VM_MERGEABLE = VM_MERGEABLE;
 const vm_flags_t RUST_CONST_HELPER_VM_READ = VM_READ;
diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
index bfa717ac89e7..88953b92ccf2 100644
--- a/rust/kernel/xarray.rs
+++ b/rust/kernel/xarray.rs
@@ -5,6 +5,7 @@
 //! C header: [`include/linux/xarray.h`](srctree/include/linux/xarray.h)
 
 use core::{
+    convert::Infallible,
     iter,
     marker::PhantomData,
     pin::Pin,
@@ -19,10 +20,22 @@
     VacantEntry, //
 };
 use kernel::{
-    alloc,
+    alloc::{
+        self,
+        sheaf::{
+            Constructed,
+            ConstructedObject,
+            KMemCache,
+            KMemCacheInit,
+            SBox,
+            Static,
+            StaticSheaf, //
+        }, //
+    },
     bindings,
     build_assert::build_assert,
     error::{
+        code::*,
         to_result,
         Error,
         Result, //
@@ -60,6 +73,147 @@ macro_rules! new_xarray {
 }
 pub use new_xarray;
 
+/// Sheaf of preallocated [`XArray`] nodes.
+///
+/// A sheaf is created from [`xarray_kmem_cache`]. See [`MAX_NODES_PER_INSERT`] for the number
+/// of nodes that an insertion needs.
+pub type XArraySheaf = StaticSheaf<XArrayNode>;
+
+/// The maximum height of the tree of an [`XArray`].
+///
+/// A node of the tree resolves `XA_CHUNK_SHIFT` bits of an index.
+const MAX_HEIGHT: usize = (usize::BITS as usize).div_ceil(bindings::XA_CHUNK_SHIFT);
+
+/// The maximum number of nodes that the insertion of one entry into an [`XArray`] allocates.
+///
+/// An insertion that finds this number of nodes in its [`XArraySheaf`] does not fail with
+/// [`ENOMEM`]. Nodes that the insertion does not use stay in the sheaf.
+///
+/// The worst case is an insertion at index [`usize::MAX`] into an array whose only entry is at
+/// index 0. The tree first grows to the maximum height, which takes one node for each level.
+/// Then the path to the new index is built, which takes one node for each level below the
+/// root.
+///
+/// # Examples
+///
+/// ```
+/// use kernel::xarray::{
+///     new_xarray,
+///     xarray_kmem_cache,
+///     AllocKind,
+///     MAX_NODES_PER_INSERT, //
+/// };
+///
+/// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+/// let value = KBox::new(0x1337u32, GFP_KERNEL)?;
+///
+/// // Allocate the nodes before taking the lock.
+/// let mut sheaf = xarray_kmem_cache().sheaf(MAX_NODES_PER_INSERT, GFP_KERNEL)?;
+///
+/// let mut guard = xa.lock();
+/// guard.insert_entry(usize::MAX, value, Some(&mut sheaf))?;
+/// assert_eq!(guard.get(usize::MAX).copied(), Some(0x1337));
+/// drop(guard);
+///
+/// // Return the nodes that were not used.
+/// sheaf.return_refill(GFP_KERNEL);
+/// # Ok::<(), kernel::error::Error>(())
+/// ```
+pub const MAX_NODES_PER_INSERT: usize = 2 * MAX_HEIGHT - 1;
+
+/// Returns a reference to the global XArray node cache.
+///
+/// This provides access to the kernel's `radix_tree_node_cachep`, which is the
+/// slab cache used for allocating internal XArray nodes. This cache can be used
+/// to create sheaves for preallocating XArray nodes.
+#[inline]
+pub fn xarray_kmem_cache() -> &'static KMemCache<XArrayNode> {
+    // SAFETY:
+    // - `radix_tree_init` sets `radix_tree_node_cachep` early during boot,
+    //   before any code that can call this function runs, and nothing writes
+    //   to it afterwards. It points to a valid `kmem_cache` that is never
+    //   destroyed.
+    // - The cache is configured for `xa_node` objects which match our
+    //   `XArrayNode` type.
+    // - The cache is not created with `SLAB_TYPESAFE_BY_RCU`.
+    // - The constructor of the cache is `radix_tree_node_ctor`. A node is in
+    //   the constructed state when it is allocated, and it still is when it
+    //   is freed: `XArrayNode::init` does not write to a node, safe code can
+    //   neither modify nor move a node, and the C code either consumes a
+    //   node that it gets through `xa_alloc` or leaves it unchanged.
+    //   `XArrayState::insert` clears `parent`, which is not part of the
+    //   constructed state, as the C code frees a node without clearing it.
+    // - The lifecycle of `XArrayNode` is `Constructed`. The constructor
+    //   initializes a node, and the C code frees a node in the constructed
+    //   state. `XArrayNode` wraps an `Opaque<xa_node>`, so a node that is
+    //   allocated from the cache is a valid `XArrayNode`.
+    unsafe { KMemCache::from_raw(bindings::radix_tree_node_cachep) }
+}
+
+/// A preallocated XArray node.
+///
+/// This represents a single preallocated internal node for an XArray.
+///
+/// This type is `#[repr(transparent)]` as it is cast to and from pointers to
+/// the inner [`bindings::xa_node`].
+///
+/// A node is pinned. An initialized node is self-referential, because
+/// `radix_tree_node_ctor` leaves `private_list` as an empty list that points to
+/// itself, and the C code expects to find every node it gets from
+/// `radix_tree_node_cachep` in this state.
+///
+/// The nodes in `radix_tree_node_cachep` are initialized by the constructor of
+/// the cache, so the lifecycle of a node is [`Constructed`]. A node is not
+/// initialized again when it is allocated from an [`XArraySheaf`].
+///
+/// An [`XArray`] frees its nodes to `radix_tree_node_cachep`, so every node
+/// that it takes from an [`XArraySheaf`] has to come from that cache.
+/// `radix_tree_node_cachep` is thus the only cache that may be passed to
+/// [`KMemCache::from_raw`] to get a `KMemCache<XArrayNode>`. Use
+/// [`xarray_kmem_cache`] to get a reference to it.
+#[pin_data]
+#[repr(transparent)]
+pub struct XArrayNode {
+    #[pin]
+    node: Opaque<bindings::xa_node>,
+}
+
+// SAFETY: A preallocated `xa_node` is opaque storage for the C XArray
+// implementation, which moves nodes between CPUs freely. It is not tied to
+// the thread that allocated it.
+unsafe impl Send for XArrayNode {}
+
+// SAFETY:
+// - An `XArrayNode` has no destructor and owns no resources, and nothing
+//   refers to a node that is free. A node can thus be freed without being
+//   dropped.
+// - `XArrayNode::init` does not do anything, so it does not sleep.
+unsafe impl ConstructedObject for XArrayNode {}
+
+impl KMemCacheInit for XArrayNode {
+    type Lifecycle = Constructed;
+
+    /// Returns an initializer that does not write to the node.
+    ///
+    /// The constructor of `radix_tree_node_cachep` initializes a node, not this initializer.
+    /// The initializer runs when a node is about to be freed, after the `XArrayNode` is
+    /// dropped. The node is in the constructed state then, see [`xarray_kmem_cache`], so there
+    /// is nothing to do.
+    ///
+    /// A node is thus only initialized if it comes from [`xarray_kmem_cache`]. The nodes of a
+    /// cache that is created with `KMemCacheHandle::new` are left uninitialized. An
+    /// `XArrayNode` wraps an [`Opaque`], so this is valid, and such a node cannot be used for
+    /// anything, as the [`XArray`] API only takes nodes from an [`XArraySheaf`].
+    #[inline]
+    fn init() -> impl PinInit<Self, Infallible> {
+        pin_init!(Self {
+            // The closure must not write to the node. Do not use `Opaque::uninit` here, which
+            // would mark the memory of the node as uninitialized.
+            node <- Opaque::ffi_init(|_node: *mut bindings::xa_node| {}),
+        })
+    }
+}
+
 /// An array which efficiently maps sparse integer indices to owned objects.
 ///
 /// This is similar to a [`crate::alloc::kvec::Vec<Option<T>>`], but more efficient when there are
@@ -292,7 +446,7 @@ pub fn get_mut(&mut self, index: usize) -> Option<T::BorrowedMut<'_>> {
     ///
     /// match guard.entry(42) {
     ///     Entry::Vacant(entry) => {
-    ///         entry.insert(KBox::new(0x1337u32, GFP_ATOMIC)?)?;
+    ///         entry.insert(KBox::new(0x1337u32, GFP_ATOMIC)?, None)?;
     ///     }
     ///     Entry::Occupied(_) => unreachable!("We did not insert an entry yet"),
     /// }
@@ -518,6 +672,47 @@ pub fn store(
             Ok(unsafe { T::try_from_foreign(old) })
         }
     }
+
+    /// Inserts a value and returns an occupied entry for further operations.
+    ///
+    /// - This method will fail with [`EBUSY`] if a value is already present
+    ///   at `index`.
+    /// - This method will fail with [`ENOMEM`] if nodes on the path to `index`
+    ///   have to be allocated, the `GFP_NOWAIT` allocation of a node fails,
+    ///   and no node is available via the `preload` argument.
+    /// - This method will not drop the XArray lock.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// assert_eq!(guard.get(42), None);
+    ///
+    /// let value = KBox::new(0x1337u32, GFP_ATOMIC)?;
+    /// let entry = guard.insert_entry(42, value, None)?;
+    /// let borrowed = entry.into_mut();
+    /// assert_eq!(borrowed, &0x1337);
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn insert_entry<'b>(
+        &'b mut self,
+        index: usize,
+        value: T,
+        preload: Option<&mut XArraySheaf>,
+    ) -> Result<OccupiedEntry<'a, 'b, T>, StoreError<T>> {
+        match self.entry(index) {
+            Entry::Vacant(entry) => entry.insert_entry(value, preload),
+            Entry::Occupied(_) => Err(StoreError {
+                error: EBUSY,
+                value,
+            }),
+        }
+    }
 }
 
 /// Internal state for XArray iteration and entry operations.
@@ -530,11 +725,33 @@ pub fn store(
 ///
 /// - `state` is always a valid `bindings::xa_state`.
 /// - `state.xa` aliases the xarray reachable through `guard`.
+/// - `state.xa_alloc` is null, except while `XArrayState::insert` runs. The state thus owns no
+///   memory, and it has no destructor.
 pub(crate) struct XArrayState<R> {
     guard: R,
     state: bindings::xa_state,
 }
 
+/// Frees the preallocated node in `xa_alloc`, if there is one.
+#[inline]
+fn free_xa_alloc(state: &mut bindings::xa_state) {
+    if !state.xa_alloc.is_null() {
+        // SAFETY:
+        // - `xa_alloc` is only set via `SBox::into_raw()` in `insert()` where
+        //   the node comes from an `XArraySheaf`. An `XArraySheaf` is a sheaf
+        //   of `radix_tree_node_cachep`, see the documentation of
+        //   `XArrayNode`.
+        // - `xa_alloc` points to a valid, initialized `XArrayNode`, which
+        //   was not moved since it was allocated.
+        // - The caller has exclusive ownership of `xa_alloc`, and no other
+        //   `SBox` or reference exists for this value.
+        drop(unsafe {
+            SBox::<XArrayNode, Static>::from_raw(xarray_kmem_cache(), state.xa_alloc.cast())
+        });
+        state.xa_alloc = null_mut();
+    }
+}
+
 impl<'a, R, T> XArrayState<R>
 where
     T: ForeignOwnable + 'a,
@@ -544,7 +761,7 @@ impl<'a, R, T> XArrayState<R>
     fn new(guard: R, index: usize) -> Self {
         let xa_ptr = guard.xa.xa.get();
         // INVARIANT: `state` is initialized to a valid `xa_state` whose `xa` field aliases the
-        // xarray reachable through `guard`.
+        // xarray reachable through `guard`, and whose `xa_alloc` field is null.
         Self {
             guard,
             state: bindings::xa_state {
@@ -645,34 +862,79 @@ fn replace(&mut self, new: *mut c_void) -> *mut c_void {
         old
     }
 
-    fn insert(&mut self, value: T) -> Result<*mut c_void, StoreError<T>> {
+    fn insert(
+        &mut self,
+        value: T,
+        mut preload: Option<&mut XArraySheaf>,
+    ) -> Result<*mut c_void, StoreError<T>> {
         build_assert!(
             T::FOREIGN_ALIGN >= 4,
             "pointers stored in XArray must be 4-byte aligned"
         );
         let new = T::into_foreign(value).cast();
 
-        // SAFETY: `self.state` is a valid `xa_state` by the type invariant. By the same
-        // invariant, `self.state.xa` aliases the xarray reachable through `self.guard`,
-        // whose lock we hold. `new` came from `T::into_foreign`.
-        let old = unsafe { bindings::xas_store(&mut self.state, new) };
+        let result = loop {
+            // SAFETY: `self.state` is a valid `xa_state` by the type invariant. By the same
+            // invariant, `self.state.xa` aliases the xarray reachable through `self.guard`,
+            // whose lock we hold. `new` came from `T::into_foreign`.
+            let old = unsafe { bindings::xas_store(&mut self.state, new) };
 
-        // NOTE: An insertion is only valid for a vacant slot, which holds `NULL` or a
-        // zero entry. A store to an occupied slot would overwrite the value in the slot
-        // without dropping it. A store that fails returns `NULL`.
-        //
-        // SAFETY: `xa_zero_to_null` only inspects the value of `old`.
-        debug_assert!(unsafe { bindings::xa_zero_to_null(old) }.is_null());
+            // NOTE: An insertion is only valid for a vacant slot, which holds `NULL` or a
+            // zero entry. A store to an occupied slot would overwrite the value in the slot
+            // without dropping it. A store that fails returns `NULL`.
+            //
+            // SAFETY: `xa_zero_to_null` only inspects the value of `old`.
+            debug_assert!(unsafe { bindings::xa_zero_to_null(old) }.is_null());
+
+            // All arrays created by this abstraction have `XA_FLAGS_TRACK_FREE` set, so the
+            // free mark must be cleared for a newly occupied index, as `__xa_store` does.
+            // This is a no-op if the store above failed.
+            //
+            // SAFETY: `self.state` is a valid `xa_state` by the type invariant, and we hold
+            // the lock on the xarray it refers to.
+            unsafe { bindings::xas_clear_mark(&self.state, bindings::XA_FREE_MARK) };
+
+            match self.status() {
+                Ok(()) => break Ok(new),
+                Err(ENOMEM) => {
+                    debug_assert!(self.state.xa_alloc.is_null());
+                    let node = match preload.as_mut().map(|sheaf| sheaf.alloc().ok_or(ENOMEM)) {
+                        None => break Err(ENOMEM),
+                        Some(Err(e)) => break Err(e),
+                        Some(Ok(node)) => node,
+                    };
+
+                    let node = SBox::into_raw(node).cast::<bindings::xa_node>();
+
+                    // The node is in the constructed state, as the lifecycle of `XArrayNode` is
+                    // `Constructed`. This does not cover `parent`: the C code frees a node
+                    // without clearing it, and it links the nodes in `xa_alloc` through it.
+                    // Clear it, as `xas_nomem` does.
+                    //
+                    // SAFETY: `node` points to a valid `xa_node` that we have exclusive access
+                    // to.
+                    unsafe { (*node).parent = null_mut() };
+
+                    self.state.xa_alloc = node;
+
+                    // On allocation failure, `xas_store` leaves `XA_ERROR(-ENOMEM)` in
+                    // `self.state.xa_node`, which makes further operations on the state fail
+                    // immediately without consuming `xa_alloc`. Reset the state so the retry
+                    // walks the tree again, as `xas_nomem` does.
+                    self.restart_at(self.state.xa_index);
+                    continue;
+                }
+                Err(e) => break Err(e),
+            }
+        };
 
-        // All arrays created by this abstraction have `XA_FLAGS_TRACK_FREE` set, so the
-        // free mark must be cleared for a newly occupied index, as `__xa_store` does.
-        // This is a no-op if the store above failed.
+        // A store takes the node out of `xa_alloc` when it uses it. Free a node that was not
+        // used, so that the state does not own a node when this function returns.
         //
-        // SAFETY: `self.state` is a valid `xa_state` by the type invariant, and we hold
-        // the lock on the xarray it refers to.
-        unsafe { bindings::xas_clear_mark(&self.state, bindings::XA_FREE_MARK) };
+        // INVARIANT: `xa_alloc` is null after this call.
+        free_xa_alloc(&mut self.state);
 
-        self.status().map(|()| new).map_err(|error| {
+        result.map_err(|error| {
             // SAFETY: `new` came from `T::into_foreign` and `xas_store` does not take
             // ownership of the value on error.
             let value = unsafe { T::from_foreign(new) };
diff --git a/rust/kernel/xarray/entry.rs b/rust/kernel/xarray/entry.rs
index 7e4568760dfc..a6bb619d03d1 100644
--- a/rust/kernel/xarray/entry.rs
+++ b/rust/kernel/xarray/entry.rs
@@ -3,6 +3,7 @@
 use super::{
     Guard,
     StoreError,
+    XArraySheaf,
     XArrayState, //
 };
 use core::ptr::NonNull;
@@ -80,8 +81,8 @@ pub fn into_guard(self) -> &'b mut Guard<'a, T> {
     /// Returns a reference to the newly inserted value.
     ///
     /// - This method will fail if nodes on the path to the index represented
-    ///   by this entry have to be allocated and the `GFP_NOWAIT` allocation
-    ///   of a node fails.
+    ///   by this entry have to be allocated, the `GFP_NOWAIT` allocation of a
+    ///   node fails, and no node is available via the `preload` argument.
     /// - This method will not drop the XArray lock.
     ///
     /// # Examples
@@ -95,7 +96,7 @@ pub fn into_guard(self) -> &'b mut Guard<'a, T> {
     ///
     /// if let Entry::Vacant(entry) = guard.entry(42) {
     ///     let value = KBox::new(0x1337u32, GFP_ATOMIC)?;
-    ///     let borrowed = entry.insert(value)?;
+    ///     let borrowed = entry.insert(value, None)?;
     ///     assert_eq!(*borrowed, 0x1337);
     /// }
     ///
@@ -104,8 +105,12 @@ pub fn into_guard(self) -> &'b mut Guard<'a, T> {
     /// # Ok::<(), kernel::error::Error>(())
     /// ```
     #[inline]
-    pub fn insert(mut self, value: T) -> Result<T::BorrowedMut<'b>, StoreError<T>> {
-        let new = self.state.insert(value)?;
+    pub fn insert(
+        mut self,
+        value: T,
+        preload: Option<&mut XArraySheaf>,
+    ) -> Result<T::BorrowedMut<'b>, StoreError<T>> {
+        let new = self.state.insert(value, preload)?;
 
         // SAFETY: `new` came from `T::into_foreign`. The entry has exclusive
         // ownership of `new` as it holds a mutable reference to `Guard`.
@@ -115,8 +120,8 @@ pub fn insert(mut self, value: T) -> Result<T::BorrowedMut<'b>, StoreError<T>> {
     /// Inserts a value and returns an occupied entry representing the newly inserted value.
     ///
     /// - This method will fail if nodes on the path to the index represented
-    ///   by this entry have to be allocated and the `GFP_NOWAIT` allocation
-    ///   of a node fails.
+    ///   by this entry have to be allocated, the `GFP_NOWAIT` allocation of a
+    ///   node fails, and no node is available via the `preload` argument.
     /// - This method will not drop the XArray lock.
     ///
     /// # Examples
@@ -130,7 +135,7 @@ pub fn insert(mut self, value: T) -> Result<T::BorrowedMut<'b>, StoreError<T>> {
     ///
     /// if let Entry::Vacant(entry) = guard.entry(42) {
     ///     let value = KBox::new(0x1337u32, GFP_ATOMIC)?;
-    ///     let occupied = entry.insert_entry(value)?;
+    ///     let occupied = entry.insert_entry(value, None)?;
     ///     assert_eq!(occupied.index(), 42);
     /// }
     ///
@@ -139,8 +144,12 @@ pub fn insert(mut self, value: T) -> Result<T::BorrowedMut<'b>, StoreError<T>> {
     /// # Ok::<(), kernel::error::Error>(())
     /// ```
     #[inline]
-    pub fn insert_entry(mut self, value: T) -> Result<OccupiedEntry<'a, 'b, T>, StoreError<T>> {
-        let new = self.state.insert(value)?;
+    pub fn insert_entry(
+        mut self,
+        value: T,
+        preload: Option<&mut XArraySheaf>,
+    ) -> Result<OccupiedEntry<'a, 'b, T>, StoreError<T>> {
+        let new = self.state.insert(value, preload)?;
 
         // SAFETY: `new` came from `T::into_foreign` and is guaranteed non-null.
         let ptr = unsafe { NonNull::new_unchecked(new) };

-- 
2.54.0



