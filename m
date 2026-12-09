Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D9DC606A334
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqdxLWsA
Received: by kanga.kvack.org (Postfix)
	id 5C9DC6B05B7; Wed,  9 Dec 2026 10:31:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A1826B05BB; Wed,  9 Dec 2026 10:31:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B7076B05BC; Wed,  9 Dec 2026 10:31:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1E68E6B05B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:31:23 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AD6F0160415
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:31:22 +0000 (UTC)
X-FDA: 85524833604.09.8209748
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id C256BC0024
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:31:20 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TqdxLWsA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796830281;
	b=4jKaJep4RZQI3usvX27BxVDOI6qzSaDPCD279xMIAC+Y0jJzfBRI0dCdNvh0iEQjWOFDPC
	POt3CG8fwRoyhaksLg+A3nAC79BhHFZFiSVJePFvnUOHdcknrCqLBODSetRjfeGCxUAkvo
	GeCcR0eaVU57t5qUs+qy76RX2GaAAf4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796830281;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=avroJVXI7FYPP9BX1mpXsZCBZ9F8Uq429Emp0GZBvxk=;
	b=g2Z/P1vZBjeSyLXxHRG+Mzv9u1NxM3Q9to0UlhFphjC76vqzHlnfKhokDI5F+85wWABdIc
	VkfBTBbsc9tMB7vBNIOnn3ZwJKJzlIbISTaEOfA7UadDzB85bJ4P6961zyCPqzIM/rzsJz
	OOncWv7suNf9Rc7e8sMhiOcJ6GsG2Vo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TqdxLWsA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0698A411A4;
	Wed,  9 Dec 2026 15:31:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB26B1F0092B;
	Wed,  9 Dec 2026 15:31:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830279;
	bh=avroJVXI7FYPP9BX1mpXsZCBZ9F8Uq429Emp0GZBvxk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TqdxLWsA2jn3J9rZ5/fD+f6yhpnQXfRjsShrXAgLa+YvBpKspu8bQBttb+cduSkYe
	 TkxPDUaxvT5ZGoeTEXqduYMzv5Qlr1WoaLJbyO1zu/hOSpj7kX6fQ0i5DUjjNB8Uwh
	 A/nHEZtDQPNd1bCIdvcTVeiuQW3x2ozDq4OIBDQO1tef4A645HeYkldwRdXgz+7glz
	 sRzPClqv6h++iUrSg/FlMk+A4Uz4J+jgmKOZkeHDsKkArWvPZ+Iyn7M0tNTo+LW3ZE
	 Z5Y64k5PN0IWpmGlR0Upq9vREPNydyg+QJvDms56sSrFtR/ENRDsW0ylMMwwvFHeGA
	 YzTAtOQgh+57Q==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Wed, 09 Dec 2026 16:29:59 +0100
Subject: [PATCH v23 3/5] rust: implement `ForeignOwnable` for `Owned`
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-unique-ref-v23-3-e0aaf7edc1b5@kernel.org>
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
 linaro-mm-sig@lists.linaro.org, linux-serial@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3413; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=yxSwAMf1WCPKfeJBxmCTAk/DQrKQubqT1B9hug50/gI=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrGXQUETd7bYkanFaq3z2y2FL5hIlO5j9y+yG5v
 0ydiwQTMROJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxl0FAAKCRD6UCkIqsW9
 0ECTD/41RxE+UwTxIsy30r58f92DS8ijMpHcdFilCyolyq14r2R1LR3Kj50DbvFu4gn67eI2ISr
 /7QRYI/7m0WAjwjy6o//Czj6I8Ol0mf8cOi3Ur+9XrG8tMBnoACogF3UD1IIazinE2M7bG36zF8
 MzoMaC+iWrSu5rCaYZLxczTKw9Ge8sVTEvHsaJ43FhmUXyoL6sDl/YAhTHwqYb2i59nxZ9m1jad
 bin/E5AY8C48edot1IwJ/mB2HXtcMhlyjOkGR2aOqpPFIBgoqXoGjogsxDp/hRy/fd2d1tcQDSg
 LNmqA5o4C7G+hbvcgZlNjOneoBjCFs5tvpPGtcU6dCEFtVgqQVRbH94sgP02KQ/rWiHzIdG5xiz
 wm/02Cyx448gEhk2qN+Ld5LogIGdkgdUanNgshP5NqSHvVCl9lpnY8zShToiYKkdIgsXnpjXv3g
 e2YFPjICf7FGsTnCr88Qb57mMVdeIp+3k3agLa75xPCqQG0IFQqmm3u309wk27Doauksn9h7b3k
 SipYgdolkUJjkXQGX3LvIstlBYjOGO668O1jkyw72mAZ1tFAcZGG5uyiZ4VYnpraQbUuXfmJDz/
 1T8cXKj5VZHYJSzFLVvRD6d8OCmuH4j6IwnO0GktV1oy4khBe8O1AjkOlE1y2GXiTvekEaEszOl
 DyGfUqFAOEhLPXw==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Queue-Id: C256BC0024
X-Stat-Signature: gsgeiwcmzsgwj36yqdeayrwgneincyxm
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796830280-271000
X-HE-Meta: U2FsdGVkX18zQGQ5dOREZ1xuJZggmnuImzJdXkimGG/WWdxNt7LPKQdzhgW7vw9xVLfotDFqW54QledGjLSkZmGksuh7o4A2KeshvewWh981qQDpRcR7QBXEpWH5T7sWkfL39biXaUV4m77UuCPPt0eDxlk45ws+YDNhnTrRm+DRh6PhHhB0lBWowHyOhMGpc4SmvYyZyA47ybE5uDvlomxkpdVeClg4uVffJqkt/RGbu3R8gQ/Zq1TLmy4Z7yxJ0JJMmoixt+KuJ+62q5cej+VCXmAQ3Z1lvY/8AnIQVuCZZgaMwwRVO2hP+bs7oR1/4QpiLRvufwn8Tm/NcfoAHbOb8TY8UiD0IXiqppXXxV+xyG6kA2+9ZKtpDbPNgo2tELi0F/d7GZob/khnZG2v7ENfPLrsZ3u0MzhkgDmFbs5Mm+gRBiC8nNoKmfwCtQEanlmtuwW5rrO+vkJrbyeQQ2CngYGrseafCHHp30OFyLMz2aQlAk0J26RwIOxknAqs0wyScYM5++9UV1zkcFrGqrK6onSxLzrbDEStqxdkhUBF3L6t9PNZWfxOwdIVYxbhXAp3LGysxXugevXuNByTkjZIvUJPMVXkSUL20weYmLyKzepArfhSp8hZo4iWfN75rz3ifwK08a68+Nt2LLJ3upllTbhMiqPsAXxH/U3OzrCO5cb1NxrDrAocBJJKr0Uve/1tuShhSw1/I+pNj2hFQYyFdg5jeFe4MIoEOWzU+14auniEFkj98G2xW3QvSJEyglhlFCcQe7yiJ7ddag2fciiP7woI7peaf+6iE3leV/ws0mL0JFCYehJ4JmKIU0by0YDdvN2P21az+pYtJ9VakrNK/4h+or1w/RF1gR7YlRdKgcQ4qVI92OZPaVi7vxyQqn4HxjmCMvOvb2fgZZEqjIFnsLIhjsGIjcIBTB0NfTkg78cNTVeG/fncyD6kQ+YW1RRsyo2J/D3zTr99sxJ
 O/cbipn0
 b0tmKBT1qmPHS8TzjZn6DBa1ttiLFiLbanTKCjB4tnk6aPnUPQtUstRTrlIZXPey7F5c7Ys0H0Bceg49voPGomTrnqjlKitrKyRDMJJXHS6mpIPQuejUbi29lrBEpBFOUpo2HC/NjqK602my8apv0KM2L6vYwIphoCRugTeuXSaJ/5Dz3Kao/e0valHwDY1NuV3LL1WaYLrwhSo3AWezvbqQmdYVM+MNgze1N4MPSyf4foVH1MPhcgbWbSxZRzgR8u1yKMQeTQ+yeKF1GI0iodu2NNtaFWAUBqBjzS7nxjc4kDVHG30tjLKU9Q6+ScDJfInGfI7pGjtlIolVVREWtZl+d6wibz7kr5BXX/uIn0yLr3GiIuoHp2B35FNahSBtd97SEdGAPgDqeHh3eZGY4kuNN7QU2oCH6GBXFK4d3ccipN+Qg8cN65KQA06sdvYb9lim1YaMH0YHES3szPNaay6J6OixiSq2l9EPBMUSAnjcn3SaUnKzHuoVsdzGg15sWhOopWRkiKU3L/FQrVn3TDGrNFR5mFxB1z6bR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement `ForeignOwnable` for `Owned<T>`. This allows use of `Owned<T>` in
places such as the `XArray`.

Note that `T` does not need to implement `ForeignOwnable` for `Owned<T>` to
implement `ForeignOwnable`.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/kernel/owned.rs | 57 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/rust/kernel/owned.rs b/rust/kernel/owned.rs
index 51da9bc7e1f4..c255420f8383 100644
--- a/rust/kernel/owned.rs
+++ b/rust/kernel/owned.rs
@@ -15,6 +15,8 @@
     ptr::NonNull, //
 };
 
+use kernel::types::ForeignOwnable;
+
 /// Types that specify their own way of performing allocation and destruction. Typically, this trait
 /// is implemented on types from the C side.
 ///
@@ -272,3 +274,58 @@ fn drop(&mut self) {
         unsafe { T::release(self.ptr) };
     }
 }
+
+// SAFETY: We derive the pointer to `T` from a valid `T`, so the returned
+// pointer satisfy alignment requirements of `T`.
+unsafe impl<T: Ownable> ForeignOwnable for Owned<T> {
+    const FOREIGN_ALIGN: usize = core::mem::align_of::<T>();
+
+    type Borrowed<'a>
+        = &'a T
+    where
+        Self: 'a;
+    type BorrowedMut<'a>
+        = Pin<&'a mut T>
+    where
+        Self: 'a;
+
+    #[inline]
+    fn into_foreign(self) -> *mut kernel::ffi::c_void {
+        Owned::into_raw(self).as_ptr().cast()
+    }
+
+    #[inline]
+    unsafe fn from_foreign(ptr: *mut kernel::ffi::c_void) -> Self {
+        // SAFETY: By function safety contract, `ptr` came from `into_foreign` and cannot be null.
+        let ptr = unsafe { NonNull::new_unchecked(ptr.cast()) };
+
+        // SAFETY: By the function safety contract, `ptr` was returned by `into_foreign`, which
+        // consumed an `Owned<T>` without calling `T::release`. The requirements that were upheld
+        // for that `Owned<T>` are still upheld, as the ownership it represented was only held by
+        // the foreign pointer in the meantime. We retake that ownership here.
+        unsafe { Owned::from_raw(ptr) }
+    }
+
+    #[inline]
+    unsafe fn borrow<'a>(ptr: *mut kernel::ffi::c_void) -> Self::Borrowed<'a> {
+        // SAFETY: By function safety requirements, `ptr` came from `into_foreign` and the
+        // `Owned<T>` it was created from is not reconstructed or mutably borrowed during `'a`. By
+        // the type invariants of that `Owned<T>`, `ptr` points to a valid `T` and it is sound to
+        // create a shared reference to the `T` for `'a`.
+        unsafe { &*ptr.cast() }
+    }
+
+    #[inline]
+    unsafe fn borrow_mut<'a>(ptr: *mut kernel::ffi::c_void) -> Self::BorrowedMut<'a> {
+        // SAFETY: By function safety requirements, `ptr` came from `into_foreign` and the
+        // `Owned<T>` it was created from is not reconstructed or otherwise borrowed during `'a`. By
+        // the type invariants of that `Owned<T>`, `ptr` points to a valid `T` and it is sound to
+        // create a mutable reference to the `T` for `'a`, given that we only hand it out as a
+        // `Pin<&mut T>` below.
+        let inner = unsafe { &mut *ptr.cast() };
+
+        // SAFETY: We never move out of inner, and we do not hand out mutable
+        // references when `T: !Unpin`.
+        unsafe { Pin::new_unchecked(inner) }
+    }
+}

-- 
2.54.0



