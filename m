Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3AA7606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axscZn/3
Received: by kanga.kvack.org (Postfix)
	id C1D496B05BA; Tue, 15 Dec 2026 06:49:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BF5196B05BB; Tue, 15 Dec 2026 06:49:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B0B1D6B05BC; Tue, 15 Dec 2026 06:49:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 851806B05BA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:49:08 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1CE0940908
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:49:08 +0000 (UTC)
X-FDA: 85546046376.28.7ECDD60
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 46AE940009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:49:06 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="axscZn/3";
	spf=pass (imf11.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797335346;
	b=tCWYaOtue21iQfoZgs29BNgWppDH8GZihySdIKqWECvzXSFPRCS9RJXmH8szBQGZ0UU60q
	pD7aPzH5RzcadMvo+qpa/gho/GoUStuAvDkm+n/NFFdQbTHqK/2t0HasGnE9zkSeS5qIzH
	k6VD3N0t5FvRICAA9TAacXsgagi1XNg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797335346;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mPoWFQFxpy2EKB+o9QN/xyvNOu8Gj8dzD8Y/ILDP7JU=;
	b=Z+odQwfgeSSrIfNFg1N7G7ct5zaDNPn6YT0Qo+noEk4wle0DQqZCBbcalCbSOcXqC45I7v
	2GjKqrwhl+mgUI66mssy/DknepfeTJyPmv3EZks6rQ2VOpdMEFE/6ID4t8sPyRJ8nI5g02
	ya+M7Oy+JrCWCc2HiqTLI/89tesAhiw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="axscZn/3";
	spf=pass (imf11.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 42C5D405E9;
	Tue, 15 Dec 2026 11:49:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AC591F01565;
	Tue, 15 Dec 2026 11:48:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335345;
	bh=mPoWFQFxpy2EKB+o9QN/xyvNOu8Gj8dzD8Y/ILDP7JU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=axscZn/3InPNk5N8T8rQAB2qioFV/VsNsFkZ+HS25OadL9orqbBs/ROxt+sVzO1ku
	 4I0GiSLgZTlwDB7xH73z2nIqfPwM2WKUoEG51dwy/ZAedgTMlaJeYy0EmUCNZfLhm+
	 mu3eaTdGEWkQAVSVil9VI+K2jlu8oPcJvb2f0alR7n5ffZgP+yon24puF51XAad0Ns
	 4g9MCFPMZbbQskYyvoIMszV/L+Gril+8Q2LEaD9TVEXs7BDq+D7midaFXTgsqDYZ1g
	 vmUIzhWfpuzm+7sczspm+XBfF+JpdH9GTkbiT9ZETmmnW0UIztMwu9PIRvLoSX3CCg
	 NDzCzqYO8iLMA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Tue, 15 Dec 2026 12:22:06 +0100
Subject: [PATCH v24 2/5] rust: types: add Ownable/Owned types
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-unique-ref-v24-2-ceae387e3f20@kernel.org>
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
 linux-serial@vger.kernel.org, Asahi Lina <lina+kernel@asahilina.net>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=16449;
 i=a.hindborg@kernel.org; h=from:subject:message-id;
 bh=L9rA1ehTycfuT035idQeI2bDr4wm2uno3IWF7h2Ds4Y=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrISLrEhH/imCemfkXmPHcGYkshn3iYbnUUBs9o
 IsvUbhZb42JAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayEi6wAKCRD6UCkIqsW9
 0H3rD/9B8svdAqHKvVVT5PkQBtjUXRrrMFq4pj1fd5TsIUizJEI1xqrYNNYMhG/OHPnguMNEIA2
 y9xLEuWZ13fnrcFBdKtBb6EFH3gYhGtKEl+6L6D3gcNeBSboaDRiQo5+wEVya1ir/pY7jlHnZrL
 Plx3qghx+CL/dVswvp7/G9tOR79GHULzGmiBgbUqbBh5pmC04SlrgdjclVMPCKIPWpfOhK3I2M/
 DI3X7arr7PRBxk1jauSI8lQ6pggGJ5InAtseLnxP4xK8El24dZuBdkdX5uwdi8kYLiu+vXxyT4+
 zUjrui8jaZlUxkJSSs1KvtQ1KheJcfrs35w2X11Vi93YZQ1gyaqUc4iwT8tI3LlOmKMa4wI8AqI
 olu2TVPCYcqxn53AP/6zcNGI/1OMeCgUWVDAT48FegqCUyAUsvFYeEEAT7h31taEMWFVopShV0S
 G409k3nDhjexa9xzLMXIFmbTNMM4c067Mk/Mx3Emo4HU63tcwdCdVGt0wYEIe0adfFgywEhwGjx
 7E7q57ZqyglS9bFL5leCYT6Tza1kvazp3UhEpZtJ8iSowhgMLyGLjzyGDT0bDet/za54bcGNgou
 gl3SS4Ge/O4wYi664gBB7livavBR2/f6z0bo4QUsdPR1z7Caq9toVA7usILu4MROUMZ9tmDMW39
 HevDtrIiT45RYow==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspam-User:
X-Rspamd-Queue-Id: 46AE940009
X-Rspamd-Server: rspam03
X-Stat-Signature: op1euwspd46xtc4qqgxxefqtturbsd4z
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797335346-955541
X-HE-Meta: U2FsdGVkX1+ReGid6Vug601OD0iHnQw2OFZzuJ9YtqpXX10HaOU+6eTae5rc2Mt7uBqpJ/n4i6Qp6/RVp2XvcXHrX9K9A5RqXqlYzaV6QBq7LQGGYa3X4TsfGHMck2Bk1HtvFgThB6tDMgSAWV8Tfc0Kxqv85x0nPD6nAbxIoVUSwij7Wsx2bMbxjy2LVdXyTo3Th3E2Dhlag6o+7tZymOHsk1WsBSOVS9cm5vxbhEaGTTdkeYkDPpZIcReVt/R+H+/tOeNcHC+5BZqo49kYrd8x/j2Uj3XK+5nbPuGhF3h6qM6zhROZsaVTzLq2TV1hMfHPh61e9Oa11niqZ4XhJBJlCUURy7MeuyW6Z58tML/eoulMawhocoXIwgcwtzilKMFO2lon5rBgmYbz3azK9KkWrS3KZ/admJqWGeMWq98Rlak1Dmj8JoO6Klk0l9GrIubT5xHj8W9SlpM235ggJN9dtoUZEUbkQr1Tm+tlWUtJQAHi+gRdirHpNbfW4Uzm6d3PDiCvfL6jmAozFjwHDCTkY2My+rYYKN6ugnHXqlW41Zz0yLidtKjnr03Odn2IVhSgsdMYYQo9pZiHx390wm1DbYf7ETKxm+Cif7kv/s7CRvFYretCmRbqXV//3XTF90dcsqy3eF2n60EmO5sCVpUo78ly8Z1HEco1fVARJTuYOjpwdNYaEzFxvhBwzx45dTUaDpNhot3NdL66CHwWFKN7UcpxaRFG5q6NLthHi993BWk+0YWlPYwJYaSd4n6He3aoWFT+GV1KpJVeA3nU15MHeOEzftG9+LUFOFhMWTIvgAIj4JGxIb9ta6ed9IItT9SJHUFk/eHzsa2aY46ArQH5datNB63y3whPOo8h4RemjuFAeomiDUCtZu+GjyWEU1MZGgMa3Qvfa47v2jkEdYfYl97hDAqut5IRxp8PgS/XVh5qmZ1pXqoLC3n66tLO+4IXwBuL4HOG7CFhZc5
 6Y1NN7Em
 /8b+RmAX8nXuU1sC+uD14D89SdUBdoYMeCURXBteawTGRgqkPK+7o7LApWy3rGMfSP5t2WY5JJzpZUh9FA/8BihjMas+mNxs4RnCqpUmUXuspd9+/HWUoVolnSIdjkrkpz0lDvs0jM++8wCK08wfdqAGFnBOh9HCtyF96mQs6wZNXesluyfgY//SeQondj1S5FXSkXBCr9OdWWLKa3yMbmfInnXXSD7wbwXGpnLusWIkDEZUt4PhYByUAyB4Brlq+l3GsJgpEq1JNqiz78dYVC0iuo/+av91AP/KbtAy/fjsfzkHBBmWMaklDLz2vSFaZz9607UflSRA4LRzOmDWySrrCd2S+f335jFmNBw3Z4mpvu2pfbJauXGjc4b7DVavUbbDVddApljLSdFXSGqPaJ1nUGTQkPmOBZoJ3B9Xlmthrwq/QcTkKXJcK7XngZF20K014sE6j5a707tt0n5ecwS2nGBlh6aQLaqF1UCxI0Aeb8FKIq9BkEWuiL92ZhtP83qHD5RdjnjSfz0zyicYzWG88H6Mnd19sxrruzh7OOmubomZXH2IyRDcsUjmCAcyiwUIQtjZo3NDNUl2idati2U06yK9nOk96GWiCiwZuGS/1atD/2IfsT6loPT+06YkuvdtGo3QATQEz59VQzv4unHTlp2blVrHGVoIAZrQbAF/SsjlaRhly1B5mKP+Csmi4NvXZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Asahi Lina <lina+kernel@asahilina.net>

By analogy to `AlwaysRefCounted` and `ARef`, an `Ownable` type is a
(typically C FFI) type that *may* be owned by Rust, but need not be. Unlike
an `ARef<T>`, an `Owned<T>` cannot be cloned. At most one `Owned<T>` exists
for an object at any time, and the type `T` decides whether other
references to the object may exist together with it.

Conceptually, this is similar to a `KBox<T>`, except that it delegates
resource management to the `T` instead of using a generic allocator.

[ om:
  - Split code into separate file and `pub use` it from types.rs.
  - Make from_raw() and into_raw() public.
  - Remove OwnableMut, and make DerefMut dependent on Unpin instead.
  - Usage example/doctest for Ownable/Owned.
  - Fixes to documentation and commit message.
]

Link: https://lore.kernel.org/all/20250202-rust-page-v1-1-e3170d7fe55e@asahilina.net/
Signed-off-by: Asahi Lina <lina+kernel@asahilina.net>
Co-developed-by: Oliver Mangold <oliver.mangold@pm.me>
Signed-off-by: Oliver Mangold <oliver.mangold@pm.me>
[ Andreas: Updated documentation, examples, and formatting. Change safety
  requirements, safety comments. Let `T` decide whether other references
  may exist together with an `Owned<T>`. ]
Co-developed-by: Andreas Hindborg <a.hindborg@kernel.org>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/kernel/lib.rs       |   1 +
 rust/kernel/owned.rs     | 268 +++++++++++++++++++++++++++++++++++++++++++++++
 rust/kernel/sync/aref.rs |   5 +
 rust/kernel/types.rs     |   5 +
 4 files changed, 279 insertions(+)

diff --git a/rust/kernel/lib.rs b/rust/kernel/lib.rs
index 1ab41129d557..fd0f9bf484e4 100644
--- a/rust/kernel/lib.rs
+++ b/rust/kernel/lib.rs
@@ -111,6 +111,7 @@
 pub mod of;
 #[cfg(CONFIG_PM_OPP)]
 pub mod opp;
+pub mod owned;
 pub mod page;
 #[cfg(CONFIG_PCI)]
 pub mod pci;
diff --git a/rust/kernel/owned.rs b/rust/kernel/owned.rs
new file mode 100644
index 000000000000..ce36322ee5d2
--- /dev/null
+++ b/rust/kernel/owned.rs
@@ -0,0 +1,268 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! Unique owned pointer types for objects with custom drop logic.
+//!
+//! These pointer types are useful for C-allocated objects which by API-contract
+//! are owned by Rust, but need to be freed through the C API.
+
+use core::{
+    mem::ManuallyDrop,
+    ops::{
+        Deref,
+        DerefMut, //
+    },
+    pin::Pin,
+    ptr::NonNull, //
+};
+
+/// Types that specify their own way of performing allocation and destruction. Typically, this trait
+/// is implemented on types from the C side.
+///
+/// Implementing this trait allows types to be referenced via the [`Owned<Self>`] pointer type.
+///  - This is useful when it is desirable to tie the lifetime of an object reference to an owned
+///    object, rather than pass around a bare reference.
+///  - [`Ownable`] types can define custom drop logic that is executed when the owned reference
+///    of type [`Owned<_>`] pointing to the object is dropped.
+///
+/// Note: The underlying object is not required to provide internal reference counting, because it
+/// represents a unique, owned reference. If reference counting (on the Rust side) is required,
+/// [`AlwaysRefCounted`](crate::sync::aref::AlwaysRefCounted) should be implemented.
+///
+/// # Access model
+///
+/// An [`Owned<Self>`] is a unique handle: at most one [`Owned<Self>`] exists for an object at any
+/// time. There are two kinds of references to the object to consider, and they are governed by
+/// different rules:
+///
+///  - References that borrow the [`Owned<Self>`]. An [`Owned<Self>`] hands out `&Self` and
+///    `Pin<&mut Self>` to safe code, and also `&mut Self` if `Self` is [`Unpin`]. These references
+///    borrow the [`Owned<Self>`], so the borrow checker ensures that they do not outlive it and
+///    that they follow the usual aliasing rules with respect to each other.
+///  - Other references. These are references to the object that do not borrow the
+///    [`Owned<Self>`], such as an `ARef<Self>`, or a `&Self` obtained from one. The borrow checker
+///    does not relate these to the [`Owned<Self>`].
+///
+/// Whether other references to an object may exist together with the [`Owned<Self>`] is decided by
+/// the implementer of this trait:
+///
+///  - A type may forbid all other references to an object for as long as an [`Owned<Self>`] to
+///    the object exists. For such a type, an [`Owned<Self>`] is the exclusive owner of the object.
+///  - A type may allow other references, such as `ARef<Self>`, to exist together with an
+///    [`Owned<Self>`]. For such a type, an [`Owned<Self>`] has exclusive access only to the parts
+///    of the object that the type reserves for it.
+///
+/// The borrow checker cannot ensure that references that borrow the [`Owned<Self>`] are sound in
+/// the presence of other references. This is the responsibility of the code that creates an
+/// [`Owned<Self>`], see [`Owned::from_raw`]. Note that a `&mut Self` must never alias another
+/// reference, so a type that is [`Unpin`] cannot allow other references to exist together with an
+/// [`Owned<Self>`].
+///
+/// A type that allows other references to exist together with an [`Owned<Self>`] must place all
+/// state that is accessible through those references inside [`Opaque`](crate::types::Opaque) or
+/// [`UnsafeCell`](core::cell::UnsafeCell). A `&Self` asserts that state outside of these wrappers
+/// is not mutated while the reference is live, so such state must not be mutated through the
+/// [`Owned<Self>`]. In addition, a `Pin<&mut Self>` handed out by an [`Owned<Self>`] may only
+/// alias other references because the compiler does not treat a mutable reference to a type that
+/// is not [`Unpin`] as unique. The intent is to express this with `UnsafePinned` instead, once it
+/// is stable.
+///
+/// Implementers should document, as a type invariant of `Self`, which other references may exist
+/// together with an [`Owned<Self>`], and why access through the [`Owned<Self>`] is sound.
+///
+/// # Examples
+///
+/// A minimal example implementation of [`Ownable`] and its usage with [`Owned`] looks like
+/// this:
+///
+/// ```
+/// # #![expect(clippy::disallowed_names)]
+/// # use core::ptr::NonNull;
+/// # use kernel::alloc::{flags, kbox::KBox};
+/// # use kernel::sync::atomic::{Atomic, Relaxed};
+/// # use kernel::types::{Owned, Ownable};
+/// // Let's count the allocations to see if freeing works.
+/// static FOO_ALLOC_COUNT: Atomic<usize> = Atomic::new(0);
+///
+/// // An exclusively owned struct for demonstration purposes.
+/// //
+/// // # Invariants
+/// //
+/// // `Foo` does not allow other references to exist together with an `Owned<Foo>`: while an
+/// // `Owned<Foo>` exists, it is the only reference to the object.
+/// struct Foo;
+///
+/// impl Foo {
+///     fn new() -> Result<Owned<Self>> {
+///         // We are just using a `KBox` here to handle the actual allocation, as our `Foo` is
+///         // not actually a C-allocated object.
+///         let result = KBox::new(
+///             Foo {},
+///             flags::GFP_KERNEL,
+///         )?;
+///         let result = KBox::into_non_null(result);
+///         // Count new allocation.
+///         FOO_ALLOC_COUNT.fetch_add(1, Relaxed);
+///         // SAFETY:
+///         //  - We just allocated the `Self`, thus it is valid until we free it in `release`.
+///         //  - No other pointer to the allocation exists, so this is the only `Owned<Foo>` and
+///         //    no other reference to the `Foo` exists. Thus access through the `Owned<Foo>` is
+///         //    sound, and it can be used from any thread that `Foo` can be used from.
+///         //  - The `Foo` is not moved until it is freed in `release`.
+///         Ok(unsafe { Owned::from_raw(result) })
+///     }
+/// }
+///
+/// impl Ownable for Foo {
+///     unsafe fn release(this: NonNull<Self>) {
+///         // SAFETY: The [`KBox<Self>`] is still alive. We can pass ownership to the [`KBox`], as
+///         // by requirement on calling this function.
+///         drop(unsafe { KBox::from_raw(this.as_ptr()) });
+///         // Count released allocation.
+///         FOO_ALLOC_COUNT.fetch_sub(1, Relaxed);
+///     }
+/// }
+///
+/// {
+///     let foo = Foo::new()?;
+///     assert!(FOO_ALLOC_COUNT.load(Relaxed) == 1);
+/// }
+/// // `foo` is out of scope now, so we expect no live allocations.
+/// assert!(FOO_ALLOC_COUNT.load(Relaxed) == 0);
+/// # Ok::<(), Error>(())
+/// ```
+pub trait Ownable {
+    /// Tear down this `Ownable`.
+    ///
+    /// Implementers of `Ownable` can use this function to clean up the use of `Self`. This can
+    /// include freeing the underlying object, handing it back to the subsystem that allocated it,
+    /// or dropping a reference count.
+    ///
+    /// # Safety
+    ///
+    /// Callers must ensure that:
+    /// - `this` points to a valid `Self`.
+    /// - They hold the ownership of the `Self` pointed to by `this` that is represented by the
+    ///   unique [`Owned<Self>`], and that this ownership is transferred to the `release` method.
+    /// - `this` is not used after calling this method, as the underlying object may have been
+    ///   freed.
+    ///
+    /// `this` is pinned and implementers of this method must observe this constraint.
+    unsafe fn release(this: NonNull<Self>);
+}
+
+/// A unique owning handle to a `T`.
+///
+/// The [`Ownable`] is automatically freed or released when an instance of [`Owned`] is
+/// dropped.
+///
+/// Whether other references to the underlying `T` may exist together with an [`Owned<T>`] is
+/// decided by `T`, see the *Access model* section of [`Ownable`].
+///
+/// # Invariants
+///
+/// Until `T::release` is called:
+/// - `ptr` points to a valid `T`.
+/// - This is the only `Owned<T>` for the underlying `T`.
+/// - The `T` value is pinned.
+/// - It is sound to create a `&T` or a `Pin<&mut T>` to the underlying `T` and to hand it to safe
+///   code, for the duration of a shared or mutable borrow of this `Owned<T>` respectively. If `T`
+///   is [`Unpin`], the same applies to a `&mut T`. This holds in the presence of all the references
+///   that `T` allows to exist together with an `Owned<T>`.
+/// - If `T` is [`Send`], it is sound to use this `Owned<T>` from, and to drop it on, another thread
+///   than the one it was created on. If `T` is [`Sync`], it is sound to use shared references to
+///   this `Owned<T>` from multiple threads concurrently.
+pub struct Owned<T: Ownable> {
+    ptr: NonNull<T>,
+}
+
+impl<T: Ownable> Owned<T> {
+    /// Creates a new instance of [`Owned`].
+    ///
+    /// This function takes over ownership of the underlying object.
+    ///
+    /// # Safety
+    ///
+    /// Callers must ensure that, until `T::release` is called:
+    /// - `ptr` points to a valid instance of `T`.
+    /// - The returned `Owned<T>` is the only `Owned<T>` for the underlying `T`.
+    /// - The `T` pointed to by `ptr` is treated as pinned from this call on: unless `T: Unpin`, it
+    ///   must not be moved for the rest of its lifetime, including after the pointer is recovered
+    ///   with [`Owned::into_raw`].
+    /// - No reference to the underlying `T` exists, or is created, other than the references that
+    ///   `T` allows to exist together with an `Owned<T>`. In the presence of those references, it
+    ///   must be sound to create a `&T` or a `Pin<&mut T>` to the underlying `T` and to hand it to
+    ///   safe code, for the duration of a shared or mutable borrow of the returned `Owned<T>`
+    ///   respectively. If `T` is [`Unpin`], the same applies to a `&mut T`.
+    /// - If `T` is [`Send`], it is sound to use the returned `Owned<T>` from, and to drop it on,
+    ///   another thread than the current one. If `T` is [`Sync`], it is sound to use shared
+    ///   references to the returned `Owned<T>` from multiple threads concurrently.
+    #[inline]
+    pub unsafe fn from_raw(ptr: NonNull<T>) -> Self {
+        // INVARIANT: The function safety requirements match the invariants of `Self`.
+        Self { ptr }
+    }
+
+    /// Consumes the [`Owned`], returning a raw pointer.
+    ///
+    /// This function does not drop the underlying `T`. When this function returns, ownership of the
+    /// underlying `T` is with the caller.
+    ///
+    /// Note that the returned pointer is pinned.
+    #[inline]
+    pub fn into_raw(me: Self) -> NonNull<T> {
+        ManuallyDrop::new(me).ptr
+    }
+
+    /// Get a pinned mutable reference to the data owned by this `Owned<T>`.
+    #[inline]
+    pub fn as_pin_mut(&mut self) -> Pin<&mut T> {
+        // SAFETY: By the type invariants, `ptr` points to a valid `T` and it is sound to create a
+        // mutable reference to the `T` for the duration of the mutable borrow of `self`, given that
+        // we only hand it out as a `Pin<&mut T>` below.
+        let unpinned = unsafe { self.ptr.as_mut() };
+
+        // SAFETY: By type invariant `T` is pinned.
+        unsafe { Pin::new_unchecked(unpinned) }
+    }
+}
+
+// SAFETY: By the type invariants, it is sound to use and drop an [`Owned<T>`] on another thread
+// when the underlying `T` is [`Send`]. For a `T` that does not allow other references to exist
+// together with an [`Owned<T>`], sending an [`Owned<T>`] is equivalent to sending the `T`.
+unsafe impl<T: Ownable + Send> Send for Owned<T> {}
+
+// SAFETY: By the type invariants, it is sound to use shared references to an [`Owned<T>`] from
+// multiple threads when the underlying `T` is [`Sync`]. A [`&Owned<T>`] only gives access to a
+// `&T`, so sending a [`&Owned<T>`] is equivalent to sending the `&T`.
+unsafe impl<T: Ownable + Sync> Sync for Owned<T> {}
+
+impl<T: Ownable> Deref for Owned<T> {
+    type Target = T;
+
+    #[inline]
+    fn deref(&self) -> &Self::Target {
+        // SAFETY: By the type invariants, `ptr` points to a valid `T` and it is sound to create a
+        // shared reference to the `T` for the duration of the borrow of `self`.
+        unsafe { self.ptr.as_ref() }
+    }
+}
+
+impl<T: Ownable + Unpin> DerefMut for Owned<T> {
+    #[inline]
+    fn deref_mut(&mut self) -> &mut Self::Target {
+        // SAFETY: By the type invariants, `ptr` points to a valid `T` and, as `T` is `Unpin`, it is
+        // sound to create a mutable reference to the `T` for the duration of the mutable borrow of
+        // `self`.
+        unsafe { self.ptr.as_mut() }
+    }
+}
+
+impl<T: Ownable> Drop for Owned<T> {
+    #[inline]
+    fn drop(&mut self) {
+        // SAFETY: By the type invariants, `ptr` points to a valid `T` and `self` is the only
+        // `Owned<T>` for it. As we are dropping `self`, we can transfer the ownership it represents
+        // to the `release` method, and we do not use `ptr` afterwards.
+        unsafe { T::release(self.ptr) };
+    }
+}
diff --git a/rust/kernel/sync/aref.rs b/rust/kernel/sync/aref.rs
index 9983ee085248..cffe8e83bab3 100644
--- a/rust/kernel/sync/aref.rs
+++ b/rust/kernel/sync/aref.rs
@@ -39,6 +39,11 @@
 /// Rust code, the recommendation is to use [`Arc`](crate::sync::Arc) to create reference-counted
 /// instances of a type.
 ///
+/// Note: Implementing this trait allows types to be wrapped in an [`ARef<Self>`]. It requires an
+/// internal reference count and provides only shared references. If unique references are
+/// required, [`Ownable`](crate::types::Ownable) should be implemented, which allows types to be
+/// wrapped in an [`Owned<Self>`](crate::types::Owned).
+///
 /// # Safety
 ///
 /// Implementers must ensure that increments to the reference count keep the object alive in memory
diff --git a/rust/kernel/types.rs b/rust/kernel/types.rs
index 132dd428c1f6..b23e1d60cdd6 100644
--- a/rust/kernel/types.rs
+++ b/rust/kernel/types.rs
@@ -18,6 +18,11 @@
     ForLt, //
 };
 
+pub use crate::owned::{
+    Ownable,
+    Owned, //
+};
+
 /// Used to transfer ownership to and from foreign (non-Rust) languages.
 ///
 /// Ownership is transferred from Rust to a foreign language by calling [`Self::into_foreign`] and

-- 
2.54.0



