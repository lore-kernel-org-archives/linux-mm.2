Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC76F606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNkQWb6f
Received: by kanga.kvack.org (Postfix)
	id B83916B05C0; Tue, 15 Dec 2026 06:49:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B5A946B05C1; Tue, 15 Dec 2026 06:49:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A71406B05C2; Tue, 15 Dec 2026 06:49:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 801576B05C0
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:49:49 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EBE7712068E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:49:48 +0000 (UTC)
X-FDA: 85546048056.26.30B19F4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 102E4140003
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:49:46 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QNkQWb6f;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797335387;
	b=bnG3tQxLHSh6Lo6anLlFRPlT4uCVvQQcmRQ0P9cyIhDPcB/Z17icBcz2AoA1tA+xaLk07P
	XSupKiCZpBU60Bu6EZ/03h1Y8vDELcMFMS4bBk/1wRaCmUk8PvM7481pSWYmVhaBL/Lbgh
	glLACthAsfR2Iq7KQqKHBttQvCFQyTM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797335387;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GoEUrBOSTV/V9Hf+WFjoUargoe9lbuZo40mgJGUfdYw=;
	b=Jg5rqvyPWYxBW0Kbh0MidpYHN7mjaV3fa5LknKUtBHb3YnF+DQaYOaQ8V3lTmzno9tFs7P
	vqA1bEpEeNqhYmYdrjqBJzljXvTnh+veoMIHWS29jKcVxX7k1iSQa768eUSZhHuAk9I0L8
	xW9gUbzFwxMJQYtl3E6FxySDmqzfTm4=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QNkQWb6f;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 58A2A4068E;
	Tue, 15 Dec 2026 11:49:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AFCF1F01805;
	Tue, 15 Dec 2026 11:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335386;
	bh=GoEUrBOSTV/V9Hf+WFjoUargoe9lbuZo40mgJGUfdYw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QNkQWb6fc3tVz65dlLcNK/pLLamJzbKlD4xtIGQRj7tvtqEic1VsmL7Qlq75bmiEe
	 7lKqkiu16VsvR/0Hpyf+IF8Q3ILPi6QGhAfRtiuG80oVswgmPLY+1EZ2gfNPwfs8UJ
	 Mafz6EZVYbJ359jnaf7q2RIOrkWhpo4cUyH0GYiXU98+pZfe5zme71epRtlaTsTam6
	 MQ6SgJCtvOiJdjEn7t9FWztqI6sOOyQ3a2ELb1HBSVbJ1c4EwYbXtaRWGbzUBqQTB2
	 t/fQORnISPmQiy9FJJxWfGnC/uASO8uqGtiXzkI4hCy0a/7+78hN3S6UDLCULQMHnu
	 kMWgUr8FqEuSA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Tue, 15 Dec 2026 12:22:09 +0100
Subject: [PATCH v24 5/5] rust: add `OwnableIntoShared` and
 `OwnableTryFromShared`
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-unique-ref-v24-5-ceae387e3f20@kernel.org>
References: <20261215-unique-ref-v24-0-ceae387e3f20@kernel.org>
In-Reply-To: <20261215-unique-ref-v24-0-ceae387e3f20@kernel.org>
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
Cc: Philipp Stanner <phasta@kernel.org>, 
 Oliver Mangold <oliver.mangold@pm.me>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 =?utf-8?q?Beno=C3=AEt_du_Garreau?= <benoit@dugarreau.fr>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, driver-core@lists.linux.dev, 
 linux-block@vger.kernel.org, linux-security-module@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-fsdevel@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 linux-serial@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=12176;
 i=a.hindborg@kernel.org; h=from:subject:message-id;
 bh=X/gasBYe5iQIfTZb6mZaJkz7ABmdE2heSP8xllY5zAs=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrISLug4CjiSoRon3AvRZdeA7AG5wxHM1IG15X6
 4eMSy7LOYSJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayEi7gAKCRD6UCkIqsW9
 0FNFD/sG8+VnCciuTcCuWklBfrEaw2d58GWPgU9m7jiFncdK6Qvh4RHxpI6IM4SZ64HgeL9SbZO
 YB+s4E65WIIy8QAs8fIWser/06eEiMxnk98NSP2RyFjvfk+Ft0Hcam9IaR0g9yjc0ra+VNSs5LS
 2pbq9w0HLjvXLE1QrLeq0XTOtWeP9yYKTmGhof1bZVRt33IngBJGoMLF54lY2EUrWOn7XeM/QMJ
 gFSSFedGSZuHh9X0IGta5GaqStgve4dtKCpGPL9ctaqJYnoNZWX/lGuPSoJgXloT8vsXPRIvqJH
 EhPUgYdI+Y6/tDR2YbtgKjyssFEbb02ObqjOs1ecklL7biYrNGTxxRS+43VK2OICIyhXwvhhmeZ
 nqlgs8RQ1j4lEPJS6FAMBDUEnzT4VyR4zrovQVkV2TWshaxqSVmmxT+0PFBsRYFmRq8VpvPHptB
 Nn73wfm5p3VgEVGTbBTkzSyeCut5IvRceIUmORIvAOzw5VVzzJe+Gd26bBpiCdrKK4K3Geu6wm7
 QUC1G4fcqbzUBjCrTTKf1LYXHAO8xwoTjd+9O2vmZzaDqCERAvulRwAj+RQ3lo33ioURGChkEMv
 Og5y5rk2qpk6zePTYfLpiZ8zuzFF169M7eStmI6Z2zst2/rWgWmFHgC9RBlesKZvuNmChTwYVxA
 eGiY99SM78WjnFw==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Queue-Id: 102E4140003
X-Stat-Signature: 6wfj56wtbi3j9nkr5jod1on3m9d61a8m
X-Rspam-User:
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797335386-543259
X-HE-Meta: U2FsdGVkX18DmQij+SIfSKGIoNngDJwABRCXMEJK2M6lWYp8vdqFkO8Tj+hdUlKtPd12EwJGEnGNEFsERY40+CPf7e9FOOrsgXE36CoRVmSPwNUlKp2HNm00+ugnvZplL+BAAF/6dixuaYQvXXRMPRsSK4c0rQljzDndcR83P8+iq5XNvNVSrevaguaildg7b9xPNZ+B0qdMBNHeUXYtJA7oi4AauhBKzYUKDbyRHdAvx6O9veK0J79R6tF7NxxEnC4HF+STZt/fp6lUCBc/sl1Ujps4GUgqtQ1fU/gnDEc94DtDCld2h0cL+aCV0pIBzJ1o2vKc8DSn5ND+DW3rtEMw3m05nKn2cxhaLQIpKfU94YKP/Q5ma5bgIGkA8X1SRyUn5Xkr7qmatJOSRTWcjPcjoUb+lku4PVd1Pmd38VAMhlqCwH4/wDO9xxBvoictc5y4dxtq9W8HMjGGzJeJ3qZRoLBHaITQaYv9EyGq1efoQupFKa4Ob2GkMGbZvZ+SiTVk6KWy2I7vxdTsM2wQdP2aHEF1jMTefaeGE4gepxv8T6F4fgM0Q51eMiVjeuuaBLvwAUG9oglrCAXtPZpM6WsExW1/7UUowKIkJVeafeB4kclrzainL5hLmvtDh1EZhpXEMEMy5XGel6bzP6/ege/KNTh34fYTzASwxdqEaUsGsaLh+stfL97rC7C+ynS7hD+AkBsdRVxEerSYRCJBgCWNf/l1T3gbbloywQqztC8g1yhkaEYGfNEvgMCmaQiJPd5lPzZ8YJEUmKs/SLKE3noNc/Xe17n76k1/QCXdW0DPZsp43Ek81C8t/k4etjdGFXooR+ESGQ4lO9aOJVoKuli3/1Qa6vunzP2cU3f9fFmlgarwsCVTLs5LvV5qBocq8XRS7xcm2fEzy5TaEEKPiPH+j967ylifsalzhqqGyk0H7KFThcyG/+qgTs+o4joVSkdjnX17pHv8ufb/v1l
 klgyDhEW
 w9CR6y3pIgNgXSbOdM26hGEuwO+v4GYiWiIsy0LJLDXy00AHOAMFncfO7REvCBRrimJfRMjZU4gN5VpEny562sMO8DsKgZvDs6uZuYtLayx86UQQhAuX6mMpbOQYnJzjks8PvlzcbIEbd9/PgqlaNudZCdBA6W1SQRNoa/uWitBDcpo/sQsJ/RWJizHR7Ur/yfUbyPySQpshvwbE0JAyAxSmqTzd7vTCOVZmwPy8K6o0YSiNp6Y+VRUv+eWcXd5tN/ZJE5skHiz9/p9e43Jt5c2p0BgQUkpvVvMVVXeBqAXCqHnD0CFY2UJByVVDS7nn0xZIjwvyP06aPtkp+oORVcurwXNvoxNX2atiDqkx6XN9z7GDGFvFUvypu+GUmEKKuVdfJ1LXhhnH7vJR+ocXKyPxuX7KXUhL/7WhKO5fEzuCl00XdjNUk1sQmZVWWDTggMcv58JSkQRDFJYFZ9HtkZvye9xtZuO1kL/4NGN3vpNI33MSUJ76OaYcubxwmG0RFCD1r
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

The two conversions are provided by separate traits because not every
type can provide both. Some types can never become unique again after
having been shared, and such types can implement `OwnableIntoShared`
only.

This is useful for types which generally are accessed through an `ARef`
but have methods which can only safely be called when the reference is
unique, such as `block::mq::Request::end_ok()`.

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
index 6f08515ac2c6..c32e880bb0c6 100644
--- a/rust/kernel/owned.rs
+++ b/rust/kernel/owned.rs
@@ -15,7 +15,13 @@
     ptr::NonNull, //
 };
 
-use kernel::types::ForeignOwnable;
+use kernel::{
+    sync::aref::{
+        ARef,
+        RefCounted, //
+    },
+    types::ForeignOwnable, //
+};
 
 /// Types that specify their own way of performing allocation and destruction. Typically, this trait
 /// is implemented on types from the C side.
@@ -28,7 +34,9 @@
 ///
 /// Note: The underlying object is not required to provide internal reference counting, because it
 /// represents a unique, owned reference. If reference counting (on the Rust side) is required,
-/// [`RefCounted`](crate::sync::aref::RefCounted) should be implemented.
+/// [`RefCounted`] should be implemented. [`OwnableIntoShared`] should be implemented if conversion
+/// from unique to shared (reference counted) ownership is needed, and [`OwnableTryFromShared`] if
+/// conversion from shared back to unique ownership is needed.
 ///
 /// # Access model
 ///
@@ -323,3 +331,160 @@ unsafe fn borrow_mut<'a>(ptr: *mut kernel::ffi::c_void) -> Self::BorrowedMut<'a>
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
+/// # use kernel::alloc::{flags, kbox::KBox};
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
+///     unsafe fn inc_ref(&self) {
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
+    /// Otherwise it returns an [`ARef`] to the same underlying object.
+    fn try_from_shared(this: ARef<Self>) -> Result<Owned<Self>, ARef<Self>>;
+}
+
+impl<T: OwnableTryFromShared> TryFrom<ARef<T>> for Owned<T> {
+    type Error = ARef<T>;
+    /// Tries to convert the [`ARef`] to an [`Owned`] by calling
+    /// [`try_from_shared()`](OwnableTryFromShared::try_from_shared). In case the conversion is not
+    /// possible, it returns an [`ARef`] to the same underlying object.
+    #[inline]
+    fn try_from(b: ARef<T>) -> Result<Owned<T>, Self::Error> {
+        T::try_from_shared(b)
+    }
+}
diff --git a/rust/kernel/sync/aref.rs b/rust/kernel/sync/aref.rs
index a0b9ec8b89e9..ff62559e66df 100644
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
+    }, //
 };
 
 /// Types that are internally reference counted.
@@ -40,7 +44,10 @@
 /// Note: Implementing this trait allows types to be wrapped in an [`ARef<Self>`]. It requires an
 /// internal reference count and provides only shared references. If unique references are
 /// required, [`Ownable`](crate::types::Ownable) should be implemented, which allows types to be
-/// wrapped in an [`Owned<Self>`](crate::types::Owned).
+/// wrapped in an [`Owned<Self>`](crate::types::Owned). Implementing the trait
+/// [`OwnableIntoShared`] allows converting a unique reference into a shared one (i.e.
+/// [`Owned<Self>`](crate::types::Owned) into [`ARef<Self>`]), and implementing
+/// [`OwnableTryFromShared`](crate::types::OwnableTryFromShared) allows converting back.
 ///
 /// # Safety
 ///
@@ -220,6 +227,13 @@ fn from(b: &T) -> Self {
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
index b23e1d60cdd6..b27ef9c7cf33 100644
--- a/rust/kernel/types.rs
+++ b/rust/kernel/types.rs
@@ -20,6 +20,8 @@
 
 pub use crate::owned::{
     Ownable,
+    OwnableIntoShared,
+    OwnableTryFromShared,
     Owned, //
 };
 

-- 
2.54.0



