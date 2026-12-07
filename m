Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACB61606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnjFSOI5
Received: by kanga.kvack.org (Postfix)
	id AB4166B05BA; Mon,  7 Dec 2026 09:42:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A8B1F6B05BB; Mon,  7 Dec 2026 09:42:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 954356B05BC; Mon,  7 Dec 2026 09:42:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 67A5F6B05BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:42:18 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E5AF240943
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:42:17 +0000 (UTC)
X-FDA: 85517452314.06.004BCB8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 17713C000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:42:15 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QnjFSOI5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796654536;
	b=8kL5sYRizqglnO4e+Gqdckoz2X0Vx4wHYsac1GnhTIVki2IuDwYdtrsrgPURw2nxjnEfX7
	n71zi/2u7ayjCCUMbnLRLfgpNdznudsAYR0tGBPwJX4GLhWDjvtkAy0bFER15kW9Dd9KGE
	fCuptsFEfKYx/wyMdFUSDn8EBXMFw/8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654536;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Yfc0GvpBSvdnRc+2Q4fOB0STJ02MSJKVJ00BjgNHKdg=;
	b=vYH0AV4qf95Nl96VNitTH8aOtxILA7haNEApMCE1fTJSm8lcVc4z5pvQ8eM4jSgGashwzR
	pVWjotPHi0o+hjleA5GGFs8Qfgp4w7MZjVbUx6SlJ65v/Iu7oXq9+v34XT8c4apDxqHM4S
	idw9tWjBxKEwoUG7/+roU/Sn0+oVQs4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QnjFSOI5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6EAAB45374;
	Mon,  7 Dec 2026 14:42:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E887F1F00A15;
	Mon,  7 Dec 2026 14:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654535;
	bh=Yfc0GvpBSvdnRc+2Q4fOB0STJ02MSJKVJ00BjgNHKdg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QnjFSOI5MfByLipVasDy+gmbOxae/KPT0ldqGMYwhZKrRVzCVLCkDwg+B31evwrbn
	 fAgZy4oa8LjwgMdRAADQUHwNS6cXWg2AKwRSXKo/rw183X8cG7wGYb+ws/yZcipflu
	 mlJUrrygkWjAg644gT1+h8U9CK56bWm5a7GXIQn+clX9+7MIz86Bm8KfCkRHeQbSnG
	 o1PEX7CqK/D136r9O0IGYACfWM/IxpFxJrFzmCDaANy+7L+Z6QRmJEN1LxTEVw5Xxl
	 gPSNufte/mIWAHtZJJTGa8R9ixbQwrATQeDOvL9i5BdiVfbzjYEVW/2A7HyKnsBAKu
	 4wER1YQheHzuA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Mon, 07 Dec 2026 15:40:55 +0100
Subject: [PATCH v7 02/10] rust: xarray: add `XArrayState`
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-xarray-entry-send-v7-2-a49dd24aa827@kernel.org>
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
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6530; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=hj4OAUx4cXjI6P3ZbWPc+c/JcJlwYK4UedEmQjrL/Fw=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrFsWpgBYZ8RneUvR4WatGDKADxthr8XMOuzLUA
 /GoK8KaM++JAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxbFqQAKCRD6UCkIqsW9
 0MrPEACF402mfp19xBSmsjmoCM0ISocQhXuxTjSUpIKuf32V6s1Zgyo4YDDptIr6E3bcvwBHKi9
 U7ArcomLf0kNQI7AjPG2Y/e6lAAViQWA+JmDOC2p7VQjhjy3ozgoXVNZGuGY41Il7gG/eXCHDr0
 cBlXeGUbu7osfKsQa0MyYMy+PFJ3oXBICT1X/iGoFe3paGz1AlR55FsWBD5MOUmc5nQwVSO6mTt
 vuvK3TCn+sW6fhHeI5FAKDYAR1/j0NnYIzvnzMDj89urlIKtOCHO+lJ3PuK/zDEOSUquAOxFZVo
 lf1RyS32iQXXeRFS6IxdkIySCqaxR7j9BYDjxFmwzkBlC2JtgTurXWvf82KxGjW3hi3FTsky37U
 8/e+NBJg5qzjUuP/l93NcZMluQY0xs/BbjhqEau6JukFszLBHis892OxrN4R9smxHcP0SojGSZa
 T85pXAEx3+XCRVMi0i9ml+HgoMcm6SE+2axw0eV+Ck9F5hbiMlnntFsUw+A5DUdIgOLdRs2TIld
 GwqDwERYRVwSK+hM0tjiLZIbaZsZ0WLx5hT4oIRMnp2T0XlE41rA5bhaFjnvw/QBayR67+SqpYl
 8510c8dG4FRlgCQNEaImQ6OqDW090EMH38aj4sZwKjOHyjDX9tPihRqBgRNDLiMRdpjrBohqYjl
 FeVTFEqgADoZszQ==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Stat-Signature: nnfxhpm49npd57kexwpxwqe1185xeq8o
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 17713C000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796654535-771880
X-HE-Meta: U2FsdGVkX1+NdenMjndpcVbR6pgxpPs53i7SU88sCsU8XS2QAPsQVJJu5Zqt37pNZqaLggs/0fxtv4Xkiz42E77LP5u6/pCoW6Tj7BtMlKRykb3GSSaUQfBjgLu1aFnrIYrUVAtVLwjCEiAEtCkDwvzmKAJGYzu16NSfAixKBIs6238J2EV+hJHgiL8MY0kTJhtrWrLr8mydFLEL9n1guRM8zoZ7KWt7Dws7CFzk8y+qmVN0b7iSdYGy5hvuAjU7nu8mRqPMe6xSGOwo/PuxFu7sDv9BgDR90+0p/Fs80D2c1004FUcKQWS09ridwctmQIqcwDgoINCsSFUofRALbCtJz/gpN1TKEoHH8Ah4extZC7/uMrzmBXbKUwcl2bi8ZDwCYeYBVrDmNfuF2/YVMJ3nxVbzH6nPPrULZOddxW3DFhtv7M0237+fBaGZ6guBc7kdHkhgqc9isLYrPqO/21Z0INkCAQFEEqdN6wGVBEiBLo30AKTE3hEeIXWdFuj4gSzUxHS6/8SFPnvajE8tKW7FsWs6Sb+vtrtUsXY5XqJIAncz0KNgLS8VOIwPh8C30ezY3h1mbbl0SCdLXYI5cioLLeNkf3cHQ+Bw2kBIHg75WSx2xscLodcmgDlQ1I0E7ICQh2rD4yxkHvSqCvC5AHhZmRhRLfzWowx90iAuSd7ow1SeALb8Q00qL98pMIjY7VKu5zKfB/8snaAw6yGYeYk4ZvpCPSGH2ZvqcEhJJLkDazHhrlfxOvlyxDDr7biCnLmCKRqTt8EuhrjY+ON49hZicfFc0IkV0q5ggmP1BmUIHgXzeaQSmZJcyrJWNe+6kkrOYnf3QHKbntkW1jI7kkNcP34qOPV+Do8ixGjeij9JEghmLbXd1eEkEes1JCyorXByueUE29fMkoqmdNafsbMfmbEOhgSp4MOt7DL9Q1yvECn4ky/R/oz66j9yd/eijO0QBRP1FHWSdYGRpud
 qkCgURkc
 EIlO3/yK+SoMp5JVr2SaLE6H/dRHDOamjfgEPCChegyTPXjyA2tEaI9k2Qo0YEoHmZW/odkqY0/bfka6nfgbbmXDZgbQnVGjTCmyD7lPop49N58reuaLRikD2tAqI9BozW9wwgRyDCK/HaK8dRsoyCZCxqWErEZ68GGZ8Ro+6fhWgSzuEPN5vzu/BIrwCJgC2Eg2RjEq5GC6oJivjFoXFoxXHWp0SoY//xb2PI7gWHWVKG3gGMdKqsQm0hwWUvvIRvwbmSjteOj8Z3yWE7EEbsdEtRno0hqS7AiK1P/GNrCiTjD40/zO65iO03O/LDsLmgSsbZTDlVNIBdnkxuTAFOyfXUpOnHBVyv5WKMs9K+7tteZi3VL2QMCFgfW81tVHeIoTbtN8DOAH2fqizP/thUUpYcoGdVZ/DHEQ2AWczA6avSz9rSMuIrEIXrUKRPju6Umte1OGE01Ujur6wAzdewVsE50JpI9wAf+csciDgxpqX64Zvx3g1IOxCJw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add `XArrayState` as internal state for XArray iteration and entry
operations. This struct wraps the C `xa_state` structure and holds a
reference to a `Guard` to ensure exclusive access to the XArray for the
lifetime of the state object. `XArrayState` is generic over the guard
borrow through a `Deref` bound, so it can hold either a shared or a
mutable reference to the guard.

Use the new state in `Guard::load` by replacing the call to `xa_load`
with `xas_load`. The `xa_load` function takes the RCU lock internally,
which we do not need, since the `Guard` already holds an exclusive lock
on the `XArray`. The `xas_load` function operates on `xa_state` and
assumes the required locks are already held.

Unlike `xa_load`, `xas_load` does not filter out internal entries.
Arrays created with `AllocKind::Alloc1` store `XA_ZERO_ENTRY` at index
0 when they are expanded from empty, so convert zero entries to `NULL`
like the C normal API does, exposing the `xa_zero_to_null` helper for
this purpose.

The `XAS_RESTART` constant is also exposed through the bindings helper
to properly initialize the `xa_node` field.

The `guard` field of `XArrayState` is not read until a later patch
adds `into_guard`, so it is annotated with `#[expect(dead_code)]`
until then.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/bindings/bindings_helper.h |  7 ++++
 rust/helpers/xarray.c           |  5 +++
 rust/kernel/xarray.rs           | 75 ++++++++++++++++++++++++++++++++++++++---
 3 files changed, 82 insertions(+), 5 deletions(-)

diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index 3791af0aadc7..517c5872ad25 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -130,6 +130,13 @@ const xa_mark_t RUST_CONST_HELPER_XA_PRESENT = XA_PRESENT;
 
 const gfp_t RUST_CONST_HELPER_XA_FLAGS_ALLOC = XA_FLAGS_ALLOC;
 const gfp_t RUST_CONST_HELPER_XA_FLAGS_ALLOC1 = XA_FLAGS_ALLOC1;
+/*
+ * `XAS_RESTART` is `((struct xa_node *)3UL)` -- a sentinel pointer value, not
+ * an address. Cast to `size_t` so bindgen emits a plain `usize` constant; for
+ * pointer-typed macro values bindgen otherwise generates a `pub static mut`,
+ * see https://github.com/rust-lang/rust-bindgen/issues/3347.
+ */
+const size_t RUST_CONST_HELPER_XAS_RESTART = (size_t)XAS_RESTART;
 
 const vm_flags_t RUST_CONST_HELPER_VM_MERGEABLE = VM_MERGEABLE;
 const vm_flags_t RUST_CONST_HELPER_VM_READ = VM_READ;
diff --git a/rust/helpers/xarray.c b/rust/helpers/xarray.c
index f6cc05b26cc0..473d7bd47a74 100644
--- a/rust/helpers/xarray.c
+++ b/rust/helpers/xarray.c
@@ -39,3 +39,8 @@ __rust_helper void rust_helper_xa_unlock(struct xarray *xa)
 {
 	return xa_unlock(xa);
 }
+
+__rust_helper void *rust_helper_xa_zero_to_null(void *entry)
+{
+	return xa_zero_to_null(entry);
+}
diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
index 473aa28ff167..2e00f080c6cd 100644
--- a/rust/kernel/xarray.rs
+++ b/rust/kernel/xarray.rs
@@ -8,7 +8,10 @@
     iter,
     marker::PhantomData,
     pin::Pin,
-    ptr::NonNull, //
+    ptr::{
+        null_mut,
+        NonNull, //
+    },
 };
 use kernel::{
     alloc,
@@ -237,10 +240,8 @@ fn load<F, U>(&self, index: usize, f: F) -> Option<U>
     where
         F: FnOnce(NonNull<c_void>) -> U,
     {
-        // SAFETY: `self.xa.xa` is always valid by the type invariant.
-        let ptr = unsafe { bindings::xa_load(self.xa.xa.get(), index) };
-        let ptr = NonNull::new(ptr.cast())?;
-        Some(f(ptr))
+        let mut state = XArrayState::new(self, index);
+        Some(f(state.load()?))
     }
 
     /// Provides a reference to the element at the given index.
@@ -323,6 +324,70 @@ pub fn store(
     }
 }
 
+/// Internal state for XArray iteration and entry operations.
+///
+/// `R` is the borrow held on the guard: either `&Guard` for read-only callers
+/// or `&mut Guard` for entry-style APIs that need to surrender the borrow back
+/// via [`XArrayState::into_guard`].
+///
+/// # Invariants
+///
+/// - `state` is always a valid `bindings::xa_state`.
+/// - `state.xa` aliases the xarray reachable through `guard`.
+pub(crate) struct XArrayState<R> {
+    // The borrow is held to guarantee exclusive access to the array. It is
+    // not read until a later patch adds `into_guard`, so silence the dead
+    // code warning until then.
+    #[expect(dead_code)]
+    guard: R,
+    state: bindings::xa_state,
+}
+
+impl<'a, R, T> XArrayState<R>
+where
+    T: ForeignOwnable + 'a,
+    R: core::ops::Deref<Target = Guard<'a, T>>,
+{
+    #[inline]
+    fn new(guard: R, index: usize) -> Self {
+        let xa_ptr = guard.xa.xa.get();
+        // INVARIANT: `state` is initialized to a valid `xa_state` whose `xa` field aliases the
+        // xarray reachable through `guard`.
+        Self {
+            guard,
+            state: bindings::xa_state {
+                xa: xa_ptr,
+                xa_index: index,
+                xa_shift: 0,
+                xa_sibs: 0,
+                xa_offset: 0,
+                xa_pad: 0,
+                xa_node: bindings::XAS_RESTART as *mut bindings::xa_node,
+                xa_alloc: null_mut(),
+                xa_update: None,
+                xa_lru: null_mut(),
+            },
+        }
+    }
+
+    #[inline]
+    fn load(&mut self) -> Option<NonNull<c_void>> {
+        // SAFETY: `self.state` is a valid `xa_state` by the type invariant. By the same
+        // invariant, `self.state.xa` aliases the xarray reachable through `self.guard`, whose
+        // lock we hold.
+        let ptr = unsafe { bindings::xas_load(&raw mut self.state) };
+
+        // Unlike the normal API, `xas_load` does not filter out internal entries. Arrays
+        // created with [`AllocKind::Alloc1`] store `XA_ZERO_ENTRY` at index 0 when they are
+        // expanded from empty, so convert zero entries to `NULL` like `xa_load` does. Retry
+        // entries cannot be observed here because they require concurrent modification of the
+        // array, and we hold the lock.
+        //
+        // SAFETY: `xa_zero_to_null` only inspects the value of `ptr`.
+        NonNull::new(unsafe { bindings::xa_zero_to_null(ptr) }.cast())
+    }
+}
+
 // SAFETY: `XArray<T>` has no shared mutable state so it is `Send` iff `T` is `Send`.
 unsafe impl<T: ForeignOwnable + Send> Send for XArray<T> {}
 

-- 
2.54.0



