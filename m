Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 086F5606A33C
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVQQqjjC
Received: by kanga.kvack.org (Postfix)
	id 0FA8D6B05BC; Tue, 15 Dec 2026 06:49:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D29A6B05BD; Tue, 15 Dec 2026 06:49:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F04176B05BE; Tue, 15 Dec 2026 06:49:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AAB6D6B05BC
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:49:21 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3919EA8F66
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:49:21 +0000 (UTC)
X-FDA: 85546046922.15.8CD0BDD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 68ED08000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:49:19 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IVQQqjjC;
	spf=pass (imf30.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797335359;
	b=N9/7iCvYd2z4gahMvgPUriq4RAnROPIzoMSmh3ADddTc04MoKjdBecH3hMX1wDDmAIWGsF
	52YrRRCAbXDUkCBVMWEbZheM12N/QR9zi3Smgs22vhxJ/wj9NL3X+28iuBDUsFoYjWEZBt
	oHSR9DGJvdEZOCw9AhCByPKXZoy6K3I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797335359;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mFZ9e+qEf6OhI197R7hbkxRMOYWT5HgRu1aQ4J2V9bY=;
	b=0bsA91+6+eRTnMQui1nNshK3I8oXGyxra+aMdlVvku3IiDIqD2NDDiipJlknhZgLtBw3KP
	CQYFeqCMWVWC+O64rpYFCXTgqLjiXwYA56jFgs3Lm7m++72EldpRp5/DDoJBgAl88WKifd
	DN23ca81jscocPQ5s1uha87JlDj+xUQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IVQQqjjC;
	spf=pass (imf30.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C7182408C9;
	Tue, 15 Dec 2026 11:49:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C00A01F01569;
	Tue, 15 Dec 2026 11:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335358;
	bh=mFZ9e+qEf6OhI197R7hbkxRMOYWT5HgRu1aQ4J2V9bY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IVQQqjjC6LpxP5ZhuctbvwJJbLc8MRMf3in4pvBlpNWxlfRTRkUvfaAOAGcQKwmPD
	 M74RqD3aybpIR1PThBqHsJY8qkjPD+/F/2dXFrMJShHmJqOF3mLhsgLb0jc5xIPl03
	 1pg1nSadh84I/OnHMj95E5Zn3ct9XnyPK6TUg8eSNjb2lhvRCVLRHYMbSuyhgsZI+f
	 0zBh5XrT4rueSTkZEK0SnfN8+mup1KSrcApYF+XzStw3xQbxMb5b7G656HOUT8B+W8
	 rK1HFgZD5H1wrUc2tUivDz2d5eU/e4Fqww7O6JNqCIcg8REWF2fFHCw5cFmt96MHL2
	 lpdrpw6L+7brg==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Tue, 15 Dec 2026 12:22:07 +0100
Subject: [PATCH v24 3/5] rust: implement `ForeignOwnable` for `Owned`
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-unique-ref-v24-3-ceae387e3f20@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3419; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=570AaIkv0xLltdI1eM8w+L74wpkKUZ7NRdM2j5kbvKA=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrISLsWStd/smIld6M7TCMVbNkAagdLK8ma62PC
 i2ynaF7tY2JAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayEi7AAKCRD6UCkIqsW9
 0B0gEAC5rjolI4QVeG5jCXAXRScCrktzG0SgTiFUUj6GiG1Riz52MPfxA2qB8Ng1X2VfUPqTb2R
 ddegIU01dFmHBw+g5lnZq0FsKjIex2TBpvETpLWIeMwvTdptlERZLNr67nGQYDSVqTczy0IgfiE
 LUt3PFTYsz0dkH8Q5QTwAR3mQ+nMXecWwwIY0l2GX6pRZOsagVx63I271pMEg4vH7NFraSOzg75
 CKsgMU9c0bxv8/ii0sIy9IR11ilRDJFgHYAGWq84ndHfj/gLkWmhtxQk+3HajqQEt1FQjour3cO
 MDO+pHM2evuOqbou+QxfNph8d3Mq/xGRvq7eTdp/sio+uL7IsbDuJK7fALKWFnwnoxxb+LOxKIf
 bIDTFafhGk9x4YT5NQgknzK1mDlwKh3Huecf+36iSFWRZVKDtkB5wuUKiSRKVTEb06alj3c3fpm
 E8V1xvwx4NlnUzR1k7Uvsd0x1lHmKvGL05VfQxamLAMnbFJsK2RhZnQGECBCl5oaGyOAYGpYj27
 fbQcds4cCQ/j1+5LyhDlPg/FGJuvIOIEcSSdjLymHaDyhEmt0C3+vvoY5jID8d5eCjuOnpsKFgM
 nPkDQkH6XiZLHSP0po3w2GRy0CFkqHPVximuN9XVFOz5N/1ZGOG3OnNsRkTEP2sJfAzygzmzuGp
 Rdx/YRrQRNwA2YA==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 68ED08000C
X-Rspam-User:
X-Stat-Signature: 69rbd3cnorspusctebmmucb5qwfagn6b
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797335359-788714
X-HE-Meta: U2FsdGVkX1+sviphSatJv22nyA5n/uTX1wXorUbGFiibh97kYnMsCV6HnZkHK0vIi2Yg2fb2hsOJg+tmC61bjZkVvo1bi+xRi/uSacS5l7ZQopKxGhSh2nKyE+A+x8zkmiL5bQMkCvLpzS28mTXfR0gEi/TFoUSlX3XiJpFiQ8ILFTJsGvNYlozZEolHWbMOi4jBcJnUGuW8y9ku4JlgVyXe6r2eH9O+U42eTG+2KhQ2sil8QYRtnCVZpoAuqeYTpu/tj5hBn610jJocadZIqiMfUzkZunXfHBSbuNYT3ysT46sIg7IvvSX9hkNF4pWAMc6UwV+sPr4CsJGb4i09Ij9hGCi8aqEkMyCevRDfXkaMxOe+EljXXNs8P/DehZUZHe1h3ArvK3V7iVe2YW2VJyUzAHbHfx/srOoCkcUt179v7in/fI9NmHV3y7k344Kw2LjgYwLfm/h3QpoevPfm37PKo++riT31FvV4k57BGCdUQuAHb1OmmyPH8YiMCddFhU2P/8LqVXvUR8jRVHnZQufJ7VDOoGeS6Tc1myIF8eI/x8z3jzIIJzxgLyL5SzbJNVM+NG7N5O22ZzOf3VteJQDzqBNHekaIyDF1Qwb4gougv2ptl5BaxG11vbxJzfolufOild3pcprxFtvcs3Ff9kJjvtVyOUf/jtFUm4WjXvPahTePfvAQ+7IC/uTY993+zepZFgO0WS3I1cV6GVle/EqXSMf3gWYsyvVj6/ClEaJYkWt/WIYnu6I/8MtBOuvGPzsxCLq2jThkfWODO87jBP4SU1JPUVVNeR/1tOnCk++CKnhDHOFGpNBjE8Xs8IjtEeSdLU/0jDb98C0ZU3k2/kjzUIE+sO+SF3GWNlXM4GZQSykyV6wAtd+1pNQdQz24t+7W7IFKB460EDTTzMJ0mG/yDCuAtnAfgEKCI7sO0y4Vnrr1cMNRnadtxXj3n5/axNTIWI84CK0MZzMCF1i
 saYPuj46
 ONw+xxh8Lu883ARiVXes9UqnRk+n5n4eVl8Wc3CM/hHm00SpIW4cgZQ90F0HA7yyZ88vuu73YKkiZCDaPiUFPj8QPn1H43UiOrMRZaaDndiHFpFHum6APM4Q/4PW6MzxuvqeH3OXxvxOKaykiu4ThdTlX4xqjo+Xwlt6b9i9/7lUxgixkCu8UYeYhIiaods6X5FedJ5ivMHaMOjv8RWQMyCLlKr2KgIzWgNDBMN6RX5k4O55WL/gCWr61xeIge6F21ZzLzUOK5Vqei6BeDxn/8dJD0GMT9hqKpP6fMSd1fRCN+uwzXclN16l/78Yu8tYESE26BpGjJk9MlpYVx93qS/ocmKW3CMaq8norZuKbm0j1Sn7vhYvwuXg9pA1+ldkZZA6gdP/SFqnJG/T3mbbthy4SUCyuH0Ib4eitQeLVrxU0i3a+NojEKyNrm9ZFOFjqw+P50xC6uP/JJjvi/ugVEdo+CZcnGZO/GX6mOoXbYQKVXxah8lpiW/g6uS1woFeUEuCm6P2V3oMV+HMlAFdguKXQmw4lLZqBHZT7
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
index ce36322ee5d2..f20faeabe22d 100644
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
@@ -266,3 +268,58 @@ fn drop(&mut self) {
         unsafe { T::release(self.ptr) };
     }
 }
+
+// SAFETY: We derive the pointer to `T` from a valid `T`, so the returned
+// pointer satisfies the alignment requirements of `T`.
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



