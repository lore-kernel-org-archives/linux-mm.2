Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC8A1606A335
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWbIHw+y
Received: by kanga.kvack.org (Postfix)
	id 9262C6B05BD; Wed,  9 Dec 2026 10:32:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8FDCF6B05BE; Wed,  9 Dec 2026 10:32:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 815536B05BF; Wed,  9 Dec 2026 10:32:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1B0956B05BD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:32:06 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A26E8A7F50
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:32:05 +0000 (UTC)
X-FDA: 85524835410.20.09AAE7D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id A2A48120012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:32:03 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nWbIHw+y;
	spf=pass (imf29.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796830323;
	b=rGNB0sXtF2Z1VaLCsXtR66L9XI9GB6ZYaqMDu1qtF+rNOu3nIwKs+++QoRdzTJsEv1KuwF
	X/LA+pjZvlQzau0SpdHjdpnV82v/5O1u5KGK8T4d/yRZNHP92cq46o9t96ueTXEdVza4pd
	cdcrKqYgEi1DSdZvkraunAw6j5XDXYw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796830323;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t+BbduaTKG5lb9GuGekC0PeL4C1MZOuABtVUKYdAAvI=;
	b=WJXxqqdc1JknuEL7BGggQDFYGF6b4OcmJQ+gT1AdyMkUUhVe5S59p99fiegJp8r3FLtXi1
	9VNMWGJWlPo50GBFbjS+tR0HReRHefHEp7lIA3BAJwUQ1wqrnTAm1Fim0T1Mpdq5vqmIyx
	LTEUSK16HQ0GZTNi4SlKIjZMCt0T4ok=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nWbIHw+y;
	spf=pass (imf29.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ECFF7456F0;
	Wed,  9 Dec 2026 15:32:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B0521F00A1A;
	Wed,  9 Dec 2026 15:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830322;
	bh=t+BbduaTKG5lb9GuGekC0PeL4C1MZOuABtVUKYdAAvI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nWbIHw+y8UCznctqFYgri3vyg7IovA8cO5MJOV/ZVtZfOpWvxpp/hdmDZJOn3a07p
	 SN92TA7ACBJ1+6CAwu7Nbf0VDzNId6LjakEiOUW1IUkxtjasBmqOcq+RWjImiQO0Cb
	 Sg6QH/dS0mlaf/YxlIsmhtqFTFd3uHeBi3zkCmfynbwL02qFWisUC3+otDqsWuflN9
	 hgXQv2KdJvb13G2uhTDwRLK7g0UKSlSCO1PNVo72rVeugY/ufcqzFsI7z23Wl83jAg
	 6sqzq3ewTUiQGkZdzYTcCLwLsUCV8pOvuI5xbsWwHURN8tmTuMRRq36FEaiF3pJZNz
	 Dc+NrigHXLqMw==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Wed, 09 Dec 2026 16:30:01 +0100
Subject: [PATCH v23 5/5] rust: Add `OwnableIntoShared` and
 `OwnableTryFromShared`
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-unique-ref-v23-5-e0aaf7edc1b5@kernel.org>
References: <20261209-unique-ref-v23-0-e0aaf7edc1b5@kernel.org>
In-Reply-To: <20261209-unique-ref-v23-0-e0aaf7edc1b5@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Uladzislau Rezki <urezki@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Lyude Paul <lyude@redhat.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Dave Ertman <david.m.ertman@intel.com>, Leon Romanovsky <leon@kernel.org>, 
 Paul Moore <paul@paul-moore.com>, Serge Hallyn <sergeh@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Igor Korotin <igor.korotin@linux.dev>, Viresh Kumar <vireshk@kernel.org>, 
 Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, Ira Weiny <iweiny@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Johan Hovold <johan@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Dave Jiang <dave.jiang@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Saeed Mahameed <saeedm@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Jonathan Cameron <jic23@kernel.org>, 
 Markus Probst <markus.probst@posteo.de>, Ira Weiny <iweiny@kernel.org>
Cc: Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 driver-core@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-security-module@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-fsdevel@vger.kernel.org, linux-pm@vger.kernel.org, 
 linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, linux-serial@vger.kernel.org, 
 Oliver Mangold <oliver.mangold@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=12222;
 i=a.hindborg@kernel.org; h=from:subject:message-id;
 bh=CJPlVup+wXFlZux+6UF9dHQeiAWMV0kD7Yy4wZ4y724=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrGXQWG7QPODvCY1OEvqOmZHmsw0zHGKSqb+pFx
 uQ/iNQEzMSJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxl0FgAKCRD6UCkIqsW9
 0JbxD/0V6mSjT4HFUiLhqRvuKRo4f4bfDa+275usk9d7o3mYbqp2Nk967Uh5dwmkHheS6//HIZr
 0mdZGwm0n3lcvYjGyEdxF70g30S1ImtOLuLjEjxcjk7FArvcIJB3eRoC84NjiamK6Gva/C2+0gq
 331xpQqb3UJmugNX8hGjNLE5vObe3RcPYr6BgMZzycnVYA3um178Ngo7banjiPV4g2VKjeV3lql
 r/3APVhNZsbKRzKM1oruO0OhIN16DFSU9NRoGda+oXsLvXns9Ttnlwn6sUb9u3TA6NeGWtuXtQf
 bpcsSZj+NAASRNsALVA8ABvJTCTm8hB2k5JF13hNbkiJoZo0GBv4ZlyzFfVimhCS45hMB2uFkvs
 N2XsAbN8VLmaMVrpewR4uA2VKisjwDxKeDy1yJEgFRb7KtAMPZyyX2+K0dr8Q4+xxQGy387ygpT
 M0iLO2RxzS0T61TQKwWGVdDuHtc0wMxD1hUZzju0ImQ3tk5atytBDEKg6wZT2SUWGazhNMRAMLR
 6mX07WmKMUS/Hsvu6is4O7m9kOWzI1TIkA8DlAh83qAj+RdSdCBNWt58Qoh8QzGnkAUZM4Pc4h1
 5oJ/QhV5XnbC8i3Uby4pCBCqrwirBkubnw4PV6HmA0pIxxCmc7MxhlBoGV62mwnoGJk7XR1hGIR
 C8wYyRymMX0Xd0Q==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A2A48120012
X-Rspam-User:
X-Stat-Signature: wio9z4rjmut93gka7o5w7kgcawn5kswd
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796830323-289869
X-HE-Meta: U2FsdGVkX19eDsBMywq2PY66VYnZhp+bR6FiiVwV1RfK5xBZuyBtc6x/boRO1nkKydH+MuKI7KYb4+HPvsE328KdeIjDjXdd5h4QorqL+2WOAXLOPIeXNlHvLwFynLQxWkctxCGgFVgQ3Sm43Xux9APzILJdj5pRFNJk09ST1V2hnArArfE7SdI/Sv2NaIFxlfoYFpGmjrW2y+8NW6IEaG8NByOumxh492iNJbQk+pq2ctqNx5uxfP+W3f9yY3IUmTbUmg3rjxd1yI/TEVv2CZj9+/gntFMy5s1Xk69bAXBgtumB3TlqzNiOymuqEFoTahV/kt4VFFecuveEnYUb6CtKWxfZL1nGPDhPGspnsDqaG4g+JV1yheM4q3Ha1GzOrlK5HPn0ogTCDHZ1RKFhEt7evLuLgufm243sMxWEUpnwYyAsGutO2mcjR/J52W2bPsb5BELgjNvtNN3vNvj9zsosbMfespoMVaR2msfx/ngK6jMr8SfaEFLAF5q+hariF+7/CDPiOz45TBSVw+fV3+grQbPNcdFezdiRfb/22NDejq82dMGat6jjhuwVuNAOk+1zwcMxrPrQ+ZL5sX+lLDJAMUxIt7CsOFkmg4z64TMLG0A7cvCyjhsc/znZZ19J8B6QyIVU9kmLQoL3VjILdECU02xDdrP9REa+zgGge3ZTNUz9HCBs59RlUSvVdOKARciW2GZ7rSTs+5zHA2A8U5l3acC35EWuZxM1iAqwfgl1o5WFrHbX5/EJQdBMMdm7AS9u36+chjuFLs6MxNmviPRArgnOY8DpFe655M27767ehygTgHto9CnvNMtFytrLiQXJOsnI+hEOoFANYrW7IU+ifp0A9lD1/IwpAVvjYClBAeXUmVXHxXUaqAVAEcvMpzh9ngBYUNlE74XwYt97JhROd50hohmhJXCGx9R2t6EJnHqNrDrLQOcjzbLrKvNohUq73IAbfm3kft4iqob
 Y2PGeqAV
 VCSEB2TkVz1IICCLYNCAFOn2SqG46wN9YkImtaDpQ4ASlXQizCECN74TthM70lcl8znHhW0ZEbUcWy2a0P/KwLqihxCikINCPEKk3dy7pe7Cm2/eTtG+WruSHEzmufss2A6NFiaR6aKMrZ5E7bfXbka0zLfE2zZFUeX2YGLdrbpvgByeXKPozPI30bIeeRAkL0rT5EtDQe99RwUcv7rPqOxlOjtAKwRrcyg3Jpa302qyt+TWAJIxV7YyEsM+VcrtwzYDdAzwfs3F599nfEO2QMCrtdSWSGlnNXr3NPbH7jpt1CvGg4px6CzkgHzZ9eUU0Hd/KU7nvTPU17ZP56Jk95d7jMzYsWoqTJxjaLlbspJ72aZ53f9lMQjuJVZBwx33B0xxso9MNDnD1LeNhyyLwzlJhpWC6T4oteTgyMS+RIOd16cTuwDzbxN0lGOjnAb49mZhJqtcncMneTI6hSTBY2BggU4pyvqhRNcghpyO70nSEViwTILyn7fQYwpuSLRVOfUz+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Oliver Mangold <oliver.mangold@pm.me>

Types implementing these traits can safely convert between an `ARef<T>`
and an `Owned<T>`.

`OwnableIntoShared` provides the infallible conversion from `Owned<T>`
to `ARef<T>`. `OwnableTryFromShared` provides the fallible conversion
from `ARef<T>` back to `Owned<T>`, which succeeds only when no `Owned<T>`
exists for the object and the requirements for creating one are
satisfied. For a type that does not allow other references to exist
together with an `Owned<T>`, this means that the `ARef<T>` must be the
only reference to the object.

The two conversions are provided by separate traits because they have
different conditions for existing. Some types can never become unique
again after having been shared, and such types can implement
`OwnableIntoShared` only.

This is useful for types which generally are accessed through an `ARef`
but have methods which can only safely be called when the reference is
unique, like e.g. `block::mq::Request::end_ok()`.

Signed-off-by: Oliver Mangold <oliver.mangold@pm.me>
[ Andreas: Fix formatting, update documentation, fix error handling in
  examples. Split `OwnableRefCounted` into two traits. ]
Co-developed-by: Andreas Hindborg <a.hindborg@kernel.org>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/kernel/owned.rs     | 169 ++++++++++++++++++++++++++++++++++++++++++++++-
 rust/kernel/sync/aref.rs |  18 ++++-
 rust/kernel/types.rs     |   2 +
 3 files changed, 185 insertions(+), 4 deletions(-)

diff --git a/rust/kernel/owned.rs b/rust/kernel/owned.rs
index bfc52bc7f645..6584ed4c28c3 100644
--- a/rust/kernel/owned.rs
+++ b/rust/kernel/owned.rs
@@ -15,7 +15,13 @@
     ptr::NonNull, //
 };
 
-use kernel::types::ForeignOwnable;
+use kernel::{
+    sync::aref::ARef,
+    types::{
+        ForeignOwnable,
+        RefCounted, //
+    },
+};
 
 /// Types that specify their own way of performing allocation and destruction. Typically, this trait
 /// is implemented on types from the C side.
@@ -28,7 +34,9 @@
 ///
 /// Note: The underlying object is not required to provide internal reference counting, because it
 /// represents a unique, owned reference. If reference counting (on the Rust side) is required,
-/// [`RefCounted`](crate::types::RefCounted) should be implemented.
+/// [`RefCounted`] should be implemented. [`OwnableIntoShared`] should be implemented if conversion
+/// from unique to shared (reference counted) ownership is needed, and [`OwnableTryFromShared`] if
+/// conversion from shared back to unique ownership is needed.
 ///
 /// # Access model
 ///
@@ -329,3 +337,160 @@ unsafe fn borrow_mut<'a>(ptr: *mut kernel::ffi::c_void) -> Self::BorrowedMut<'a>
         unsafe { Pin::new_unchecked(inner) }
     }
 }
+
+/// A trait for types that support converting a unique reference [`Owned<Self>`] into a shared
+/// reference [`ARef<Self>`].
+///
+/// The conversion consumes the [`Owned`], so it cannot fail. Implementing this trait does not make
+/// the opposite conversion available. Types that can become unique again after having been shared
+/// can implement [`OwnableTryFromShared`] in addition.
+///
+/// # Examples
+///
+/// A minimal example implementation of [`OwnableIntoShared`], [`OwnableTryFromShared`],
+/// [`Ownable`] and its usage with [`ARef`] and [`Owned`] looks like this:
+///
+/// ```
+/// # #![expect(clippy::disallowed_names)]
+/// # use core::ptr::NonNull;
+/// # use kernel::alloc::{flags, kbox::KBox, AllocError};
+/// # use kernel::sync::aref::{ARef, RefCounted};
+/// # use kernel::sync::atomic::Acquire;
+/// # use kernel::sync::Refcount;
+/// # use kernel::types::{Owned, Ownable, OwnableIntoShared, OwnableTryFromShared};
+/// // An internally refcounted struct for demonstration purposes.
+/// //
+/// // # Invariants
+/// //
+/// // - `refcount` counts the live references to the object, so the object is valid while
+/// //   `refcount` is non-zero.
+/// // - `Foo` does not allow other references to exist together with an `Owned<Foo>`: while an
+/// //   `Owned<Foo>` exists, `refcount` is 1 and no `ARef<Foo>` exists.
+/// struct Foo {
+///     refcount: Refcount,
+/// }
+///
+/// impl Foo {
+///     fn new() -> Result<Owned<Self>> {
+///         // We are just using a `KBox` here to handle the actual allocation, as our `Foo` is
+///         // not actually a C-allocated object.
+///         // INVARIANT: We initialize `refcount` to 1, counting the reference held by the
+///         // returned `Owned<Foo>`. No `ARef<Foo>` exists for the new object.
+///         let result = KBox::new(
+///             Foo {
+///                 refcount: Refcount::new(1),
+///             },
+///             flags::GFP_KERNEL,
+///         )?;
+///         let result = KBox::into_non_null(result);
+///         // SAFETY:
+///         //  - We just allocated the `Self`, thus it is valid until the refcount drops to zero.
+///         //  - No other pointer to the allocation exists, so this is the only `Owned<Foo>` and
+///         //    no other reference to the `Foo` exists. Thus access through the `Owned<Foo>` is
+///         //    sound, and it can be used from any thread that `Foo` can be used from.
+///         //  - The `Foo` is not moved until it is freed in `dec_ref`.
+///         Ok(unsafe { Owned::from_raw(result) })
+///     }
+/// }
+///
+/// // SAFETY: We increment and decrement the refcount each time the respective function is
+/// // called, and only free the `Foo` when the refcount reaches zero.
+/// unsafe impl RefCounted for Foo {
+///     fn inc_ref(&self) {
+///         self.refcount.inc();
+///     }
+///
+///     unsafe fn dec_ref(this: NonNull<Self>) {
+///         // SAFETY: By requirement on calling this function, the refcount is non-zero,
+///         // implying the underlying object is valid.
+///         let refcount = unsafe { &this.as_ref().refcount };
+///         if refcount.dec_and_test() {
+///             // SAFETY: The refcount reached zero, so by requirement on calling this function
+///             // no reference to the object remains and it will no longer be used. We can
+///             // reclaim the allocation by passing ownership back to the [`KBox`], which frees
+///             // the `Foo` when dropped.
+///             drop(unsafe { KBox::from_raw(this.as_ptr()) });
+///         }
+///     }
+/// }
+///
+/// impl OwnableIntoShared for Foo {
+///     fn into_shared(this: Owned<Self>) -> ARef<Self> {
+///         // SAFETY: By the type invariants of `Foo`, an `Owned<Foo>` holds the only reference
+///         // (refcount 1). We consume the `Owned<Foo>` and transfer the reference to the new
+///         // `ARef`.
+///         unsafe { ARef::from_raw(Owned::into_raw(this)) }
+///     }
+/// }
+///
+/// impl OwnableTryFromShared for Foo {
+///     fn try_from_shared(this: ARef<Self>) -> Result<Owned<Self>, ARef<Self>> {
+///         // `this` is a live reference, so the refcount cannot drop below 1, and it can only
+///         // grow through an existing reference. Thus observing 1 means that `this` is the only
+///         // reference to the object. The `Acquire` ordering synchronizes with the release
+///         // decrements of references dropped on other threads.
+///         if this.refcount.as_atomic().load(Acquire) == 1 {
+///             // SAFETY: The `Foo` is valid and `this` holds the only reference to it, so we
+///             // can transfer this last reference to the returned `Owned<Foo>`. No other
+///             // reference to the `Foo` exists, so this is the only `Owned<Foo>` and access
+///             // through it is sound. The `Foo` is not moved until it is freed in `dec_ref`.
+///             // INVARIANT: `refcount` is 1 and we consumed the only `ARef<Foo>`.
+///             Ok(unsafe { Owned::from_raw(ARef::into_raw(this)) })
+///         } else {
+///             Err(this)
+///         }
+///     }
+/// }
+///
+/// impl Ownable for Foo {
+///     unsafe fn release(this: NonNull<Self>) {
+///         // SAFETY: Using `dec_ref()` from [`RefCounted`] to release is okay, as the refcount is
+///         // always 1 for an [`Owned<Foo>`].
+///         unsafe { Foo::dec_ref(this) };
+///     }
+/// }
+///
+/// let foo = Foo::new()?;
+/// let foo = ARef::from(foo);
+/// {
+///     let bar = foo.clone();
+///     assert!(Owned::try_from(bar).is_err());
+/// }
+/// assert!(Owned::try_from(foo).is_ok());
+/// # Ok::<(), Error>(())
+/// ```
+pub trait OwnableIntoShared: RefCounted + Ownable + Sized {
+    /// Converts the [`Owned`] into an [`ARef`].
+    fn into_shared(this: Owned<Self>) -> ARef<Self>;
+}
+
+/// A trait for types that support converting a shared reference [`ARef<Self>`] back into a unique
+/// reference [`Owned<Self>`].
+///
+/// The conversion can only succeed when no [`Owned`] exists for the object, and when the
+/// requirements for creating one are satisfied, so it is fallible. For a type that does not allow
+/// other references to exist together with an [`Owned`], this means that the [`ARef`] must be the
+/// only reference to the object. See the *Access model* section of [`Ownable`].
+///
+/// Not all types that implement [`OwnableIntoShared`] are able to become unique again after having
+/// been shared, so this capability is provided by a separate trait.
+///
+/// # Examples
+///
+/// See the example for [`OwnableIntoShared`].
+pub trait OwnableTryFromShared: RefCounted + Ownable + Sized {
+    /// Checks if the [`ARef`] can be converted to an [`Owned`] and converts it if that is the case.
+    /// Otherwise it returns again an [`ARef`] to the same underlying object.
+    fn try_from_shared(this: ARef<Self>) -> Result<Owned<Self>, ARef<Self>>;
+}
+
+impl<T: OwnableTryFromShared> TryFrom<ARef<T>> for Owned<T> {
+    type Error = ARef<T>;
+    /// Tries to convert the [`ARef`] to an [`Owned`] by calling
+    /// [`try_from_shared()`](OwnableTryFromShared::try_from_shared). In case the conversion is not
+    /// possible, it returns again an [`ARef`] to the same underlying object.
+    #[inline]
+    fn try_from(b: ARef<T>) -> Result<Owned<T>, Self::Error> {
+        T::try_from_shared(b)
+    }
+}
diff --git a/rust/kernel/sync/aref.rs b/rust/kernel/sync/aref.rs
index 6bc58aae38ed..7598eed69e35 100644
--- a/rust/kernel/sync/aref.rs
+++ b/rust/kernel/sync/aref.rs
@@ -26,7 +26,11 @@
 
 use crate::{
     prelude::*,
-    types::ForeignOwnable, //
+    types::{
+        ForeignOwnable,
+        OwnableIntoShared,
+        Owned, //
+    },
 };
 
 /// Types that are internally reference counted.
@@ -40,7 +44,10 @@
 /// Note: Implementing this trait allows types to be wrapped in an [`ARef<Self>`]. It requires an
 /// internal reference count and provides only shared references. If unique references are required
 /// [`Ownable`](crate::types::Ownable) should be implemented which allows types to be wrapped in an
-/// [`Owned<Self>`](crate::types::Owned).
+/// [`Owned<Self>`](crate::types::Owned). Implementing the trait [`OwnableIntoShared`] allows to
+/// convert a unique reference into a shared one (i.e. [`Owned<Self>`](crate::types::Owned) into
+/// [`ARef<Self>`]), and implementing
+/// [`OwnableTryFromShared`](crate::types::OwnableTryFromShared) allows to convert back.
 ///
 /// # Safety
 ///
@@ -193,6 +200,13 @@ fn from(b: &T) -> Self {
     }
 }
 
+impl<T: OwnableIntoShared> From<Owned<T>> for ARef<T> {
+    #[inline]
+    fn from(b: Owned<T>) -> Self {
+        T::into_shared(b)
+    }
+}
+
 impl<T: RefCounted> Drop for ARef<T> {
     fn drop(&mut self) {
         // SAFETY: The type invariants guarantee that the `ARef` owns the reference we're about to
diff --git a/rust/kernel/types.rs b/rust/kernel/types.rs
index f97b8ab6dad5..8905dd1c6c4e 100644
--- a/rust/kernel/types.rs
+++ b/rust/kernel/types.rs
@@ -21,6 +21,8 @@
 pub use crate::{
     owned::{
         Ownable,
+        OwnableIntoShared,
+        OwnableTryFromShared,
         Owned, //
     },
     sync::aref::{

-- 
2.54.0



