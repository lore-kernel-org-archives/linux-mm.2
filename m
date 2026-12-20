Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D280B606A325
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 10:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+hWAbFX
Received: by kanga.kvack.org (Postfix)
	id 986706B05B8; Sun, 20 Dec 2026 05:05:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95D406B05B9; Sun, 20 Dec 2026 05:05:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 873376B05BA; Sun, 20 Dec 2026 05:05:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5FDF26B05B8
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 05:05:05 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CD9D21C4BF9
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:05:04 +0000 (UTC)
X-FDA: 85563928128.19.6F6C6B3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 0904040011
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:05:02 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H+hWAbFX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797761103;
	b=JBcivjt0WMR3O2vHDlHPdfXwfFKZ2ijYUX18/ylJNPFPI1sLFBSjZZk1v8KWo6CKb+PE3e
	9J0uW43QLhPOuVVacNH3UPLfCH7gbP0ikmDgPdlCW1Nccu+3k3DD+Qd7a7ztJFo7gNGpTc
	M14bS0ipXx2h4awhsV/cLP0Dn00dDhY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797761103;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+Cr54zP8WkyIRIUd0Z7w4xr9A04mZtdC9bYnE3LkGzY=;
	b=xQlE76Wn4VlMFgjDY02bOByh6YuJyg49Faic9Dq/b1UXxZ97WhjgA3EEz6YCIDY9bEwhwJ
	/uaK2EJBBdXR6JQJszdrHTt2rkJDupGbcxhn0+HthQXV0m9wt//RrewxbTfmx38zZ4fcLG
	ZPF7SL+d16CxJ63cj2ul8l2li0XRwPo=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H+hWAbFX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 51287436A4;
	Sun, 20 Dec 2026 10:05:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E2E01F000DE;
	Sun, 20 Dec 2026 10:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761102;
	bh=+Cr54zP8WkyIRIUd0Z7w4xr9A04mZtdC9bYnE3LkGzY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=H+hWAbFXT3yQbjGKW1WUoRjAZvEd12YHgfcuDHDxo9aUw8/Es46R4a6US3QaQQjFg
	 6K518kEaCJ6HZ4tYQZyop6XorYdfJkFVs6CK7FrcmbA3HiAsXtXWocG9G5sgX7um9W
	 k59Iesy53bXxAwhRZAuhtChQig428IW0vfNnm+/egvow3SW1O/T0UvGqWMkouMHNAd
	 wph/CYOo/i3J7TTKMXAgFwzBBX0HmI8yIigprZntIGbBsW8+HTs7lfqsoSKM2B/TM8
	 HA08Opx+vaKetlaChpal6uasQd8djytE4vK7GzEy5zAqwSkXvKTfV3VcgcnNSXGhbd
	 0T1RlkOQ4C/Gg==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Sun, 20 Dec 2026 11:04:03 +0100
Subject: [PATCH v8 2/9] rust: xarray: add `XArrayState`
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-xarray-entry-send-v8-2-c04255faf9f8@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6414; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=xyyHjYwcfcA8LpvwLgb4IJxckHD0YxlRzdRLrScrrwY=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrJ6gcAntO+nV3vCDlGYV7RsdjAoqC90DA98hOV
 NOlLy2e11qJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayeoHAAKCRD6UCkIqsW9
 0BHqD/4mLmANUsuVSb419I73iadoI6WGBPTCDR1gMvY+4ei/Iv/ip4BV7Pkm4A9thFq8+0kZ+l7
 vM6XkviulHN/QUZEk2bqi3XWcRKr47rTu0uyqZlrMZrzrjiX9C6UpbMGvS8UkXHCk5Ml0YUrpPu
 MDyysPDuw9MmAjEhPX3UlbThpVsPZP6GsR+mgGC3MzMtyog7J1rM3tyYMN4O3MzSkZJ4GCypkd0
 9K/sxvOv2qwVgQu47LzUq9XLeQ1WuidoF7np7bLT6FDdBGRX3ynC1YaoinNGmhhW13gWjf7Ji8u
 ltq1i6/jM6jqKJAo491a7gI/o54jDMPTFKKqTtNXRiCRaWs+gwtfBK0Drzu8FOV9KPrgzFqK0W3
 urhqFzWMf9Wc1nEuZK4RLqBkEDTBWVP/S0gar3esuxcqUONW/aGn/m5gY0uyUUGHzXV7YcSZodq
 /3R2E20v3Kriq4+fYGYYrPfFx9+nfkGgFT8Y5PBsreER2nCACvbd41BN8EqvfFNRcoEzWExbyhp
 2aVJJSJI4asFZv/1hWoc5+Kztmgukp/p8ihpljbsWWOXaDwfJevFmnFeuCR6eNZ10ASxKcsCGHm
 L3NmTJcpEAjf3Dcrhg3PMdDC/xNYAOaXyVpf1i70TkOg8rMc9qIEMLlnmpLuuuv63RNu6I5YlYw
 clv9KfsH0L8kdwA==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0904040011
X-Stat-Signature: uxmpmg6fw8uhxoeky1e7zz9z85o7zzrc
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797761102-796318
X-HE-Meta: U2FsdGVkX1/WJeOXSTrxqlIvZT1SHsmxo1p4hBT+6dRdn8/DjbKURmEHVprdh0/SDly3mWho5eHAxakF1qIyrvR/XjKkOVNRbsO1aHSn/9hxLxN23Ce9DFdeKY7yqB2CYNpDUmZfoJj3Nu96Rkv2SH2smgHPIcXthadasJTZJ1GR5kFEP73PM0s5FH3vncf12hzUJJAmaWW40IbBFPF2+BbyaZgoVjzVWhmJFtEYIaP+SBXMZgwylnXD0RJYb56nBDrWrfWtlRbJDhZ/Djp6Bhm8fVpByS+1WzNRfPfM6KNZmM7uW2Ux9goZT1Qxwj3kkARUfsSU3bgaAHt6vsIUmgUvC3/09qDfmf659O0UhIcJWK/x4z6gXaxmDvqIV2NSL0YxEcJZF9k8Sd4S6MGbYVLj5rY+TwpjO7dgRmz3775beBQMAloinzLL7vTAXvi5qS2sdux+7p8HpauzVm8Vh26wEcvePZ+dp/eEco8XSigr1sDbdqCtfbp0Prj2DEoR1muCfx8N0ZXNNNP2Cl1HL6/NhXJvEizas+A1CaVDgDdgqoCKtI7y7sRkTI9DfPMS1YgN0MrvKY6GVvmiERSWUnA/i9Kd8HfZ+C6Y6DqHOKimN/IH2JCDS/Qyc06sf2EvsWWOm7kfH7ndJEox2iTm3Jtyj5JuJXoD7rkRouymwmSCRm+ugdtjrDKs22YSvCDMaBDvrKWD6YkotQm+2b94Wj2hRS+juCL8kCIQp0RSDkI5QEly33s5ETNyVFRLVSaXQ7LL9nlFbHRPfhPq48si01kr7PGZv03S3L38DxaL4nJICmzrlo5TIN8EWn0CaGVNIoxzyHSG5lDJm7c4+XuzqK06W/rzKfogO3Y4GVm6MOBxX8Pv8XZSB1RYav55g5DwlASDjPKbbUc6wocErRlzGnz6hzV4O/DBKHNOcx8MvCJ9lR6xdi8IAaV8e+Wpxus56aig7mhYobxluCkDs+A
 DocDPeBJ
 pcb0ahmYi67aqn6D4Y2sDDfdFYijLLtZVtPqslJHmbXJ+pCf4WnaVBDUwmKxckgHdlAsrxNpjoS3ZZ2jcPb2tofJSmKVrYMf0n7otfOD0/n+cXUXkFp/bQZGKqQzMapqP2gPEpskA/7AwpPMY4+r+I4XjgpwUmV74x2DqK1Eoedg+W+66Yt3s7qgHrd4abIG2kt9h08gq5sCjRh9jnscjTNOwnrvHNDWwZCG0vLrKl33/f8v4J6P9jw0DURLK1oDJaLZYCh4y5IIk9xa5VZpfJUoi5jl4w6eRnUlQP/Z92s/dUtODrIOuVy0OYBvbi5zszdgtpWt520VGN1B/zGzcIfESXR7Y6aKn4Z4ey7dE1xwZeJ3OnGfY16j2Hf+owk15/SlNk1Epj5OSMskuykauZPQw0/z41XLlbOxQBhuJsRq/nGMJtBrpmtIzb2fxIwXhwaA3fvgQw9h6k46iLGLfRMKUc7hlm1l0Jk6ZXUEPXngjQB+myGPR6/uzPw==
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
 rust/kernel/xarray.rs           | 73 ++++++++++++++++++++++++++++++++++++++---
 3 files changed, 80 insertions(+), 5 deletions(-)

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
index 473aa28ff167..1db3ed3d2fc3 100644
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
@@ -323,6 +324,68 @@ pub fn store(
     }
 }
 
+/// Internal state for XArray iteration and entry operations.
+///
+/// `R` is the borrow held on the guard: either `&Guard` for read-only callers
+/// or `&mut Guard` for callers that modify the array.
+///
+/// # Invariants
+///
+/// - `state` is always a valid `bindings::xa_state`.
+/// - `state.xa` aliases the xarray reachable through `guard`.
+pub(crate) struct XArrayState<R> {
+    // The borrow is held to guarantee exclusive access to the array. Nothing
+    // reads it yet, so silence the dead code warning.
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



