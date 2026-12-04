Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8085606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=ZLX6y4Af;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=M/6UetaB
Received: by kanga.kvack.org (Postfix)
	id CA9836B05B7; Fri,  4 Dec 2026 06:41:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C80F26B05B8; Fri,  4 Dec 2026 06:41:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B958D6B05B9; Fri,  4 Dec 2026 06:41:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 904846B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:41:59 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EE7E04038F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:41:58 +0000 (UTC)
X-FDA: 85506111516.25.7773050
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	by imf25.hostedemail.com (Postfix) with ESMTP id 954A3A000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:41:56 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=konsulko.se header.s=rsa2 header.b=ZLX6y4Af;
	dkim=pass header.d=konsulko.se header.s=ed2 header.b="M/6UetaB";
	dmarc=none;
	spf=none (imf25.hostedemail.com: domain of vitaly.wool@konsulko.se has no SPF policy when checking 46.30.211.244) smtp.mailfrom=vitaly.wool@konsulko.se
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796384517;
	b=8Ge94vWCQ0lSscyonXWsixc3RZ8ErsN8MVDtt9mY9EXB4zvLjzONNrlEMFdltr1YuiTAnC
	Q+/Btw90KGFgFK78M8WP4X0L/ehsu5UKZ7GrtpwiqtJ6O5zjfdcqbXWrBK4UM8y0xqexyy
	v51Ml1fOzRM7t7zq1pD8tAIKxo2tK98=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796384517;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ayZ5l8ghNjAD66XfJz/FiOm1+5gr/xiCh8SB/nUoZiQ=;
	b=yxdOLerRvklIB4l/luWsxbDx6dZVvqlq9NmzAMx+lBPfhI6rtj19GQ01N6rKK2MLqs60yv
	GvVtKC4bHstfxJHWlke79iiJKbiQWmEuvZUn9aydpoQgdJm2jZB7JhJnnfF9uikzmkKMUe
	lpJNsLezOeXabYSO82mKAy98RYyJiiA=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=konsulko.se header.s=rsa2 header.b=ZLX6y4Af;
	dkim=pass header.d=konsulko.se header.s=ed2 header.b="M/6UetaB";
	dmarc=none;
	spf=none (imf25.hostedemail.com: domain of vitaly.wool@konsulko.se has no SPF policy when checking 46.30.211.244) smtp.mailfrom=vitaly.wool@konsulko.se
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796384515; x=1796989315;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:mime-version:references:in-reply-to:message-id:date:
	 subject:cc:to:from:from;
	bh=ayZ5l8ghNjAD66XfJz/FiOm1+5gr/xiCh8SB/nUoZiQ=;
	b=ZLX6y4AfuEvRzIarBofoqgY+i+ggqFmyr0pkjRPAAmfRDmMZUwDVJJCh2wij+ajBvbhRHVk8jlxue
	 cQhlxsQ7pBzKj/UCXOJxIpLho+tkZjCwq5mMmmmNEiX1yRsgLxLvms1z/u+Pabw6vQcb9RTtZdPmZ7
	 4RiukwIKrwI6RF9AqmFGrHkwpAm0fLbGDH4CDuIPdDjkbAiiIUQoSs3y9kYbE9EQLMP+Z5kuAcn5SK
	 +NvjI0JlxUx9exky6JriO6BIM5jaGmyffRXtl8KDdACbAFWGWyjsrHjmleFVDnNIvGUumjvnQ7xswx
	 vc3tUkkBmHxknkO0mhx8c1x1dvD+2Hg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796384515; x=1796989315;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:mime-version:references:in-reply-to:message-id:date:
	 subject:cc:to:from:from;
	bh=ayZ5l8ghNjAD66XfJz/FiOm1+5gr/xiCh8SB/nUoZiQ=;
	b=M/6UetaBdmtOI6bIjIAqgzRD79AY9rwsjcN0EMXrh4SbBLWp6N1y41luJYK7YvjZtVBMI7Sa0wZd7
	 2+Cu5MWCw==
X-HalOne-ID: b2b5bffc-efd7-11f1-9282-816d8bbe17ea
Received: from vitaly-vul-HP-EliteBook.. (m90-129-126-114.cust.tele2.se [90.129.126.114])
	by mailrelay6.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
	id b2b5bffc-efd7-11f1-9282-816d8bbe17ea;
	Fri, 04 Dec 2026 11:41:54 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Jens Axboe <axboe@kernel.dk>,
	Andreas Hindborg <a.hindborg@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Igor Belousov <igor.b@beldev.am>,
	Vitaly Wool <vitaly.wool@konsulko.se>
Subject: [PATCH v3 1/3] rust: page: add guarded pages
Date: Fri,  4 Dec 2026 12:41:45 +0100
Message-ID: <20261204114147.243508-2-vitaly.wool@konsulko.se>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204114147.243508-1-vitaly.wool@konsulko.se>
References: <20261204114147.243508-1-vitaly.wool@konsulko.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ftmgo1364smf3jdqy95dnc4mcwm8gk5f
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 954A3A000A
X-HE-Tag: 1796384516-833587
X-HE-Meta: U2FsdGVkX1/mliaCYBPYtwAu2EL4DhN8+rqMFjm/W6taS6mW+sBRqxDyrb+gJJYsJ5PlUSLHY420GKk3wYJceQdlEjiTNGWbYK04q4jEiqFGY1bjyl+nJMA5wjgEUrFoC7uZD3tSJdmSnBqKsEUA9sCLf/szdPLOhv+1s1h3exndfEN/HGy2tbPjBdc4NHRSbaj+OifnsoaKq9gi9DFi4HVjYtLQksd0pDscWc13MSDKcQNu7Bw2OyL7E3yvylS9PHoJRPUbQV2/ccKknJwnSJTo2tUowuWJJZXrzAY3aTZC5qUrm/9cDFUAHa+K7DmdsxY/SwcuP5o+Mpm9IXvlTffkb7KXMjm3qHpadDzXzv1b48UFM/iIQ9Tof5wE59NPtGioB5PE/u1sSchs7Rz38RzlulG03pEYXe3410X7NIkhaf8DoW2Ag9hdn0HR5fYo8UfKoKHf0k8rTlj8lKa71/mHcIxZMnGS5Vf7CaxYXyIMbFwTA6oTgdhe2Gdduaotbs4ADvSWphvvL/EY9UdSMAbV4o5FI1MibKgzQBZHJCZWdfGG/pjFqHBq6540DxrlTH0V2UVEy5RUzobhACytJoBdCOU2TjEp7bcTY5XMaxt/GCvyUJhp67a7cNr6stZplgvB9rdicUrBTNL6GuEAnHMxYMKIgyFbut4BjLH/8AI5HtEmE4SGMQ2+oTllwHf6R9iNgx40h+f3K+GQ8oig8Lmk1Ma67cWUDI0QLfUJZyaQR86yv9VvNZsZELnUtaZVMz9WaAEAVXikQ58Il7xi9uGAKw8Zc5r6dyDAej8xqAEtXOEddZcXKMaY760Ipy6A13gVpYg4c7fbIsBIsO0D1KrcU+sESFVpbd6s1JdOJCY/BdyztDmnx/2lsp189k0S7fFFujgGNXFj5p4AtbdP/83DrW/ggqGbh0Ga7xzcEUqnHWo40lDgLq0RxPWPP9YVLMS/Melm9TfHQryoSoR
 JUZRBSSK
 nPJmAd1e1bdrcIIaKWmdIt6H+70iqgz2/pPlCJMuGpOlDSobJlI1kDayuybOPRoJNsvy+ZMEoQoZ9jqzZNmCiUsvp9+4VrFoFkFO4qL4Pqat88M7y5T+cQXBg90IsiVhVS5H5osBeK0blRNdQVDfv+UiTTgegq9kmhw38JEw7sC5d3MyP3cLLNtbYXMqcR0b5LO7XIs6IgxP+JFxnbHYqf/79y6ZRWFOIe/iBty/lP0VivdhV1mrsUUWDPuxqsu0Wr2lAcjRCNjLbUTM5dRKvHkzY2PYXRvb+aW8u26qCvfYSzLsgQflEqleCNOQ5oOLXz1oan3twderl5rrkNaZZl9x4SEuEWO1BbLLVGjC4KD7Ed2OkHgA/O+Rf7pQtHBXnpg0XadFxQ5dGHPTZOrP4lEXYJNfdahoVhZyeJ9vtG73UqeqhTn7EoaufHCBmFHvUgwxzHVXZc8VtBW5Ingv2s1m6F6ecoV8ZhRX7Z0Gu9uA1fmM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Belousov <igor.b@beldev.am>

A reference counted `Page` can be shared through `ARef`s, but its data
can then only be accessed with byte-wise atomic operations, and there is
no way to look up a page lock-free the way brd_lookup_page() does.

Add a `Guarded` page kind for a reference counted page used as plain
memory, such as a page holding the contents of a RAM disk:

- `Page::alloc_guarded()` allocates a zeroed `Page<Guarded>`;
- `Page::lock_data()` takes a bit spinlock in the page's `private` field
  and returns a guard that releases it. While held, the guard gives
  access to the data of the page as a slice, so a page that is shared
  through `ARef`s can be read and written with plain memory accesses,
  such as the bio segment copies. This gives a page a lock of its own at
  no memory cost;
- `Page::try_get_raw()` takes a reference from a possibly stale pointer
  with `get_page_unless_zero()`, for lock-free lookups like
  brd_lookup_page(). This is sound because a `struct page` is never
  freed, even once its memory is. The caller must confirm that the page
  is still the one it looked up before it uses the reference.

A `Page<Guarded>` only dereferences to `Page<Base>`, not to
`Page<Shared>`: the safe operations that access the data of a page
otherwise, such as `with_page_as_sysmem_local()`, or that hand the page
to someone who could, such as `vm_insert_page()`, cannot be applied to
it. So the lock cannot be bypassed, and `lock_data()` is safe.

Add Rust helpers for `get_page_unless_zero()`, `bit_spin_lock()` and
`bit_spin_unlock()`.

Signed-off-by: Igor Belousov <igor.b@beldev.am>
Signed-off-by: Vitaly Wool <vitaly.wool@konsulko.se>
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 rust/helpers/bit_spinlock.c |  13 ++
 rust/helpers/helpers.c      |   1 +
 rust/helpers/page.c         |   5 +
 rust/kernel/page.rs         | 235 ++++++++++++++++++++++++++++++++++++
 4 files changed, 254 insertions(+)
 create mode 100644 rust/helpers/bit_spinlock.c

diff --git a/rust/helpers/bit_spinlock.c b/rust/helpers/bit_spinlock.c
new file mode 100644
index 000000000000..5c59632bd171
--- /dev/null
+++ b/rust/helpers/bit_spinlock.c
@@ -0,0 +1,13 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/bit_spinlock.h>
+
+__rust_helper void rust_helper_bit_spin_lock(int bitnum, unsigned long *addr)
+{
+	bit_spin_lock(bitnum, addr);
+}
+
+__rust_helper void rust_helper_bit_spin_unlock(int bitnum, unsigned long *addr)
+{
+	bit_spin_unlock(bitnum, addr);
+}
diff --git a/rust/helpers/helpers.c b/rust/helpers/helpers.c
index ab8d38b43117..0dc7a587f43c 100644
--- a/rust/helpers/helpers.c
+++ b/rust/helpers/helpers.c
@@ -44,6 +44,7 @@
 #include "barrier.c"
 #include "binder.c"
 #include "bitmap.c"
+#include "bit_spinlock.c"
 #include "bitops.c"
 #include "blk.c"
 #include "bug.c"
diff --git a/rust/helpers/page.c b/rust/helpers/page.c
index 313a3a3b30b7..071de61112af 100644
--- a/rust/helpers/page.c
+++ b/rust/helpers/page.c
@@ -47,3 +47,8 @@ __rust_helper int rust_helper_page_to_nid(const struct page *page)
 	return page_to_nid(page);
 }
 #endif
+
+__rust_helper bool rust_helper_get_page_unless_zero(struct page *page)
+{
+	return get_page_unless_zero(page);
+}
diff --git a/rust/kernel/page.rs b/rust/kernel/page.rs
index 969dd6752841..50a965917190 100644
--- a/rust/kernel/page.rs
+++ b/rust/kernel/page.rs
@@ -16,6 +16,10 @@
         code::*,
         Result, //
     },
+    ffi::{
+        c_int,
+        c_ulong, //
+    },
     io::{
         Io,
         IoCopyable,
@@ -29,6 +33,7 @@
         AlwaysRefCounted, //
     },
     types::{
+        NotThreadSafe,
         Opaque,
         Ownable,
         Owned, //
@@ -178,6 +183,7 @@ impl PageKind for RefCounted {}
 /// - `Page<Base>` is a page for which nothing is known beyond its validity.
 /// - `Page<Shared>` is a page whose data is initialized and not referenced by Rust references.
 /// - `Page<RefCounted>`, or just `Page`, is a page that is managed by the page reference count.
+/// - `Page<Guarded>` is a reference counted page whose data is only accessed under a lock.
 /// - `Page<Frozen>` is a uniquely owned page that references cannot be taken to.
 /// - `Page<Exclusive>` is a uniquely owned page whose data follows standard Rust aliasing rules.
 ///
@@ -709,6 +715,235 @@ pub fn with_page_as_sysmem_local<T>(
     }
 }
 
+/// A [`PageKind`] for a reference counted page whose data is only accessed under a lock.
+///
+/// Like a [`Page<RefCounted>`], a [`Page<Guarded>`] is managed by the page reference count and
+/// shared through [`ARef`]s. Its data, however, can only be reached through [`Page::lock_data`],
+/// which takes a bit spinlock in the `private` field of the page. Since that lock serializes all
+/// accesses to the data, the data can be accessed through plain Rust references while the lock is
+/// held, see [`PageDataGuard::with_slice`] and [`PageDataGuard::with_mut_slice`].
+///
+/// A [`Page<Guarded>`] only dereferences to a [`Page<Base>`]. Thus, the operations that access the
+/// data of a page in other ways, or that hand the page to someone who could, such as mapping it to
+/// user space, are not available for it. This is what makes [`Page::lock_data`] safe: the lock
+/// cannot be bypassed.
+///
+/// A [`Page<Guarded>`] suits a page used as plain memory that is shared between threads, such as
+/// a page holding the contents of a RAM disk.
+///
+/// # Invariants
+///
+/// For a [`Page<Guarded>`]:
+///
+/// - The page was allocated by [`Page::alloc_guarded`]. Its allocation is managed by the page
+///   reference count, and the reference count is non-zero.
+/// - The data of the page is initialized.
+/// - The `private` field of the page is only accessed as the bit spinlock of
+///   [`Page::lock_data`], and the data of the page is only accessed while holding that lock.
+pub struct Guarded;
+
+impl private::Sealed for Guarded {}
+impl PageKind for Guarded {}
+
+impl Deref for Page<Guarded> {
+    type Target = Page<Base>;
+
+    #[inline]
+    fn deref(&self) -> &Self::Target {
+        // SAFETY: `Page` is transparent over `struct page` for all page kinds, so the pointer cast
+        // is valid. `Base` has no invariants in addition to the ones of `Page`, which hold for
+        // `self`.
+        unsafe { &*ptr::from_ref(self).cast() }
+    }
+}
+
+/// The bit of `page->private` that [`Page::lock_data`] uses as a bit spinlock.
+const GUARDED_LOCK_BIT: c_int = 0;
+
+impl Page<Guarded> {
+    /// Allocates a new guarded page.
+    ///
+    /// The page is always zeroed. That is, `__GFP_ZERO` is added to `flags`.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::page::Page;
+    ///
+    /// let page = Page::alloc_guarded(GFP_KERNEL)?;
+    ///
+    /// let data = [0xdeu8, 0xad, 0xbe, 0xef];
+    /// let mut buf = [0u8; 4];
+    /// {
+    ///     let mut guard = page.lock_data();
+    ///     guard.with_mut_slice(|s| s[..4].copy_from_slice(&data));
+    ///     guard.with_slice(|s| buf.copy_from_slice(&s[..4]));
+    /// }
+    /// assert_eq!(buf, data);
+    /// # Ok::<(), kernel::alloc::AllocError>(())
+    /// ```
+    #[inline]
+    pub fn alloc_guarded(flags: Flags) -> Result<ARef<Self>, AllocError> {
+        let flags = flags | __GFP_ZERO;
+
+        // SAFETY: Depending on the value of `gfp_flags`, this call may sleep. Other than that, it
+        // is always safe to call this method.
+        let page = unsafe { bindings::alloc_pages(flags.as_raw(), 0) };
+        let page = NonNull::new(page).ok_or(AllocError)?;
+        // INVARIANT: The page was just allocated with `alloc_pages()`, so it is managed by the
+        // page reference count, and we hold a reference. We allocated with `__GFP_ZERO`, so the
+        // data of the page is initialized. The page allocator clears `private` when it hands out
+        // a page, so the lock starts out released, and the page is newly allocated, so nothing
+        // else accesses its `private` field or its data.
+        // SAFETY: We just successfully allocated a page, so we own the reference count returned
+        // by `alloc_pages`, and we transfer that reference to the new `ARef`. Since `Page` is
+        // transparent, we can cast the pointer directly.
+        Ok(unsafe { ARef::from_raw(page.cast()) })
+    }
+
+    /// Attempts to take a reference to a page from a raw, possibly stale pointer.
+    ///
+    /// Returns a new reference on success, or `None` if the reference count of the page had
+    /// already dropped to zero, i.e. if its last owner released it.
+    ///
+    /// This allows a lock-free lookup, such as `brd_lookup_page()`, to turn a page pointer it
+    /// loaded into a reference without knowing whether the page is still alive. A caller that
+    /// gets a reference checks that the pointer is still published where it was loaded from, since
+    /// the page may have been freed and reallocated in the meantime.
+    ///
+    /// # Safety
+    ///
+    /// - `ptr` must have been obtained from a [`Page<Guarded>`], for instance with
+    ///   [`ARef::into_raw`]. Unlike most kernel objects, a `struct page` is never freed: only the
+    ///   memory it describes is, once its reference count drops to zero. So it is safe to operate
+    ///   on the reference count through a pointer that was once validly obtained, even if the page
+    ///   has been released since.
+    /// - The page may have been freed and reallocated to another user since, who may manage it by
+    ///   other means than the page reference count, and who may use its `private` field and its
+    ///   data in any way. Thus, the caller must not use the returned reference other than to drop
+    ///   it until it has confirmed that the page is still the [`Page<Guarded>`] it looked up.
+    #[inline]
+    pub unsafe fn try_get_raw(ptr: NonNull<Self>) -> Option<ARef<Self>> {
+        // SAFETY: By the safety requirements of this function, `ptr` points to a `struct page`.
+        if unsafe { bindings::get_page_unless_zero(ptr.as_ptr().cast()) } {
+            // INVARIANT: The reference count was non-zero, so the page is managed by it, and we
+            // just took a reference. The caller confirms that the page is still a
+            // `Page<Guarded>` before it uses it otherwise than by dropping it.
+            // SAFETY: We just took a reference to the page, which we transfer to the `ARef`.
+            Some(unsafe { ARef::from_raw(ptr) })
+        } else {
+            None
+        }
+    }
+
+    /// Returns a pointer to the `private` field of this page.
+    #[inline]
+    fn private_ptr(&self) -> *mut c_ulong {
+        // SAFETY: `self.as_ptr()` points to a valid `struct page` by the type invariant. Taking
+        // the address of a field neither reads nor writes it.
+        unsafe { &raw mut (*self.as_ptr()).__bindgen_anon_1.__bindgen_anon_1.private }
+    }
+
+    /// Locks the data of this page.
+    ///
+    /// Spins until the bit spinlock in the `private` field of the page is released, then takes
+    /// it. The lock is released when the returned guard is dropped. As with any spinlock,
+    /// preemption is disabled while it is held. Bit spinlocks are not tracked by lockdep.
+    ///
+    /// While the lock is held, the guard gives access to the data of the page as a slice, see
+    /// [`PageDataGuard::with_slice`] and [`PageDataGuard::with_mut_slice`].
+    #[inline]
+    pub fn lock_data(&self) -> PageDataGuard<'_> {
+        // SAFETY: `private_ptr()` returns a valid pointer, and by the type invariant, the field is
+        // only accessed by this lock.
+        unsafe { bindings::bit_spin_lock(GUARDED_LOCK_BIT, self.private_ptr()) };
+        // INVARIANT: The lock was just acquired.
+        PageDataGuard {
+            page: self,
+            _not_send: NotThreadSafe,
+        }
+    }
+}
+
+/// The lock on the data of a [`Page<Guarded>`].
+///
+/// Created by [`Page::lock_data`]. The lock is released when the guard is dropped. While it is
+/// held, the guard gives access to the data of the page as a slice.
+///
+/// # Invariants
+///
+/// The guard holds the lock of [`Page::lock_data`] on `page`.
+#[must_use = "the lock is released immediately when the guard is unused"]
+pub struct PageDataGuard<'a> {
+    page: &'a Page<Guarded>,
+    _not_send: NotThreadSafe,
+}
+
+impl PageDataGuard<'_> {
+    /// Runs `f` with the data of the locked page as a slice of [`PAGE_SIZE`] bytes.
+    #[inline]
+    pub fn with_slice<T>(&self, f: impl FnOnce(&[u8]) -> T) -> T {
+        self.page.with_page_mapped(|ptr| {
+            // SAFETY:
+            // - `with_page_mapped` maps the page at `ptr` for `PAGE_SIZE` bytes for the duration
+            //   of this closure, and the slice does not escape it.
+            // - By the invariant of `Guarded`, the data of the page is initialized.
+            // - By the invariant of `Guarded` and the type invariant, nobody else accesses the
+            //   data of the page while we hold the lock, and it is only written through
+            //   `with_mut_slice`, which takes `&mut self` and thus cannot run while this shared
+            //   borrow of `self` exists.
+            f(unsafe { core::slice::from_raw_parts(ptr, PAGE_SIZE) })
+        })
+    }
+
+    /// Runs `f` with the data of the locked page as a mutable slice of [`PAGE_SIZE`] bytes.
+    #[inline]
+    pub fn with_mut_slice<T>(&mut self, f: impl FnOnce(&mut [u8]) -> T) -> T {
+        self.page.with_page_mapped(|ptr| {
+            // SAFETY:
+            // - `with_page_mapped` maps the page at `ptr` for `PAGE_SIZE` bytes for the duration
+            //   of this closure, and the slice does not escape it.
+            // - By the invariant of `Guarded`, the data of the page is initialized, and safe code
+            //   can only write initialized bytes through the slice.
+            // - By the invariant of `Guarded` and the type invariant, nobody else accesses the
+            //   data of the page while we hold the lock, and `&mut self` makes this the only
+            //   access through the guard.
+            f(unsafe { core::slice::from_raw_parts_mut(ptr, PAGE_SIZE) })
+        })
+    }
+}
+
+impl Drop for PageDataGuard<'_> {
+    #[inline]
+    fn drop(&mut self) {
+        // SAFETY: By the type invariant, we hold the lock.
+        unsafe { bindings::bit_spin_unlock(GUARDED_LOCK_BIT, self.page.private_ptr()) };
+    }
+}
+
+// SAFETY: By the type invariant, a `Page<Guarded>` is managed by the page reference count.
+// Incrementing it via `get_page()` keeps the page alive at least until a matching `put_page()`,
+// which frees the page when the count reaches zero.
+unsafe impl aref::RefCounted for Page<Guarded> {
+    #[inline]
+    fn inc_ref(&self) {
+        // SAFETY: By the type invariant, `self.as_ptr()` points to a valid `struct page` with a
+        // non-zero reference count.
+        unsafe { bindings::get_page(self.as_ptr()) };
+    }
+
+    #[inline]
+    unsafe fn dec_ref(obj: NonNull<Self>) {
+        // SAFETY: By the function safety requirements, the caller relinquishes a reference count
+        // on the page. Since `Page` is transparent, we can cast the pointer directly.
+        unsafe { bindings::put_page(obj.cast().as_ptr()) };
+    }
+}
+
+// SAFETY: A `&Page<Guarded>` proves that the reference count is non-zero, so it is okay to obtain
+// an `ARef<Page<Guarded>>` from it.
+unsafe impl AlwaysRefCounted for Page<Guarded> {}
+
 // SAFETY: By the type invariant, a `Page<RefCounted>` is managed by the page reference count.
 // Incrementing it via `get_page()` keeps the page alive at least until a matching `put_page()`,
 // which frees the page when the count reaches zero.
-- 
2.39.5


