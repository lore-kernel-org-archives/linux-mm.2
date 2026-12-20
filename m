Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC4F8606A325
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 10:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfrDUt/v
Received: by kanga.kvack.org (Postfix)
	id ABEA96B05B0; Sun, 20 Dec 2026 05:05:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A96536B05BA; Sun, 20 Dec 2026 05:05:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D3146B05BB; Sun, 20 Dec 2026 05:05:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6EB046B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 05:05:12 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9EF18A1021
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:05:11 +0000 (UTC)
X-FDA: 85563928422.14.41105C1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id DF1FE20005
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:05:09 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JfrDUt/v";
	spf=pass (imf03.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797761110;
	b=yz9LM2aonTO7YbsN0463Y4UEVCjNXN9u2baa1JiOgmWvMcBXNpagoYPWvVHgilfFZo0snQ
	8CfNyv5dCqR+SnxhmRp2YE2wOeyowefQIig5Ky2Jn7PyMOH4tS64m+v9gGdtdzooutZ/WN
	TRl9YmRWQU48xRz3uKiVDxYvfA+M1Mo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797761110;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ljlJzMdKe1RBPu8LmBQpUQY6u5VYMUjoZZoR7poDpdE=;
	b=t5cHGO/eRUOio4HFe/dHAQBnjjOf2f9Sjgvpvu9OXORTlN9uJyY0UwkVdEnllMP9LH5Lxt
	ysYdEPhmVu0XSlp8+lvdAKhb6Tu96LoZnVXqQbdkS7GJ2J/iTlkuVQE5zAvcNJtGwfN7LL
	0iTHGFSu5g2iJVLAA299Dhus+uK1ecs=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JfrDUt/v";
	spf=pass (imf03.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7E3FE61378;
	Sun, 20 Dec 2026 10:05:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1FF01F000D9;
	Sun, 20 Dec 2026 10:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761109;
	bh=ljlJzMdKe1RBPu8LmBQpUQY6u5VYMUjoZZoR7poDpdE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JfrDUt/vz7t+Cxn+N71hW/i2NwydbkajeMUWxh+9N8Crk5RQNWjxrIWs8cE1JYE00
	 fDlhlauBSuUoKfv2J0jnavkoN+StCKRHQQU679Sbx26PUtZlTKjlNafFSNmNK72gmP
	 p5vhLtcZWW2660NV9++zLfNWTUZJkBc+u2egOAG/jSaWkedqhezgf6MRTNDM7R4ev/
	 kR/GSYEAtcBK8u1uR4GocgbT8fCd1apg73zE7ztG4RWr/VV/SKPM6SWHRNZVWKhq2I
	 BCeaRjGWZs00B7/Zsnv7OWWKJnoXpm0gYKCcMEzeUBaFN7fSiRY0kyMg4Fq4KAf9Yi
	 pminonlYoB8rA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Sun, 20 Dec 2026 11:04:04 +0100
Subject: [PATCH v8 3/9] rust: xarray: simplify `Guard::load`
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-xarray-entry-send-v8-3-c04255faf9f8@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2477; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=61oB4NH+s/wMAhuRTAJJERGSJDapqpCP2A3chxzS7ac=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrJ6gdh2LpOSk3LBoM9YrtqWgKL0b1XcugV83US
 E2BeaWHhVCJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayeoHQAKCRD6UCkIqsW9
 0NQWD/0Rlg8CWTGRwVlcx78xztvWXAgT/Mdbs3/lLPP7UFgm9e8BaxliCI3kViOiY5NVKROmpDv
 JxnKYBIMsbpm4QiGwxBDAjLg6HltQCFYiSeRP7RzmsNYh0IOogbTnmGLKqaWrl2s2Tfn7ePQ4BU
 nRFGv1zLk1Dwh105yeWjuGD1qocouJ8JycAj2qjmcrNOQ+ey0y0g+xaqt9UiMUl1tLpx1rOco2B
 yhVDOTM8+e/Zs+CKk+QtO68+NpQKur+gJiQa8zfwBSXMfClh3K8n7jfl3wK0EVNFv5jbSj8/f/H
 wyXgXeV5MvQmIC+HG/ipekBndr0wWgVEQ8GzMgq/Lm4XbTCG7QcT31xXdbkY0hgd7Vw4bNTq+SU
 3oUlX7TDmBWrQ19Tz42cqH3NAPxSB3iyp3e8u/5NM9Cb/Y23S0ztG6sOTs4qpbg6SEFC0oCzX6L
 c5HRST5N5F0zn39AYqsi7xUE11z33S4Sd49vtsJbCqDWN8+aCYM+qzLVpaaUOWNRyltdtRQcwfB
 MbdYRv7lVCHM9dtoCBWF0NwJ/FLW9rskqRwo5bkn69ulBBxI+JRGU2wRXOMGUaC8/LJhW8uWCgs
 eoafTH//P6ur8bJIkqIr+hZC0Ucn737pj4Cl6yiGYoAbzrRCDR4z+gkhI8Dg/P9vLUUOS9VzRiz
 lPb/mVJRaZEdS/w==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: DF1FE20005
X-Rspam-User:
X-Stat-Signature: g6ghzyo8465gcqtj7xsusjj5hqbcz9ap
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797761109-441669
X-HE-Meta: U2FsdGVkX1/Mi3KYANDMdVPCRarcAr4B9KZGkX4qs4lVV0ZRPso8Ak4SNolhXSEenQck5Z8tSNzuXwvSbhoUKHm5pW6RisTR4GcOAZPzhsotxOB4iui37dF7rjXHd40ECLsTo9nin4qMrV6qxNaWW4Zmj1pB/19XZ0XGFHG8Gw1+tHA8RL4DFLLYoY5Tzfx9azvfIaDxd6YTvntV8hFwIGSiCjf+NhXAXmCWfMmLfewN+c4qKCVvUmF8cT2+Tq/OJ24TXbTH+JQP7u+B8zlKAgB5fAznYP5c+CexS3oNMvGkNdbjVWQTYRNUT3eszqUtdZnWNqldeNXtyfo94tuRRUITq4s5O7uEAxo6Oz9cOnMSuvyvgXj75jk8gNgSi1bOVxEZLlyWfIbw2SsM2bEJK08GC2QZOg1I+9cSAl1TjuyuH1uPncPGJyYi0issULy8p/P7bb2Jytq3KrOf7CtR9qkri25mxalN/jB+yYAmkjLuIR9uURdv4ZvQfKFs36h/NnqnDysxyTS/1yVOX2pEI7CAhK4/+s1ITHwTyB0iq0aFsu80UygqGz96YCh239+d68jPLp5n0BOQrSNEtnNbfIbz0mRps1t9Vekgo8CR8DXapy2YTl25Xmmib5xSGYbFD8SSKXB8ovP6jLdguIzljM2WA1UuafHdjtn/8s5qe8LUPskRnjPEXGpJofE6GgGpYnPA4Ev3OgUFfiGq3LRQcUjIKLgPivyIckAH8znkop93KaH0CHOnWq3Wewq9z5Symu/UzCrW5E3AtLd6rKf46Ir41XZpuccRl0i78+1CVD98Sb5LkwTifv5PTlDI6WSkcyg30dQsHS2MItqNbiHcGNzH8Y37kNGtV86rHRYEs4eAu6TlKs3NXP9HrCf92ZzhO/f9Cs2J6ijgMQzE0rtmJVQvxYAC2q5wCY4Hq5jM0Siho2H08G2nZfrGzd6ghdbKeb7rQfMPkzfjTnX3a7n
 0jOcy7R3
 ilDinjUEFwHTihj5tPBsA7PZ+K9JSxMdn2TGdFUmoVAluZk7DiMExqn/tNuSGvttLIiDGZB+Yi+UfI6jyKUqrR+KZoDHIG4/v2dsa3mFEaRGecBWS2SXAjCICFwKpuK6IbjAB6zyLPfWR2WUkQuV7LdCtnZIlLyYbrZ03ET64PXORBjkx90lia8t2goN1wTJNjQvKfApMNautGiivB3wO1iBsp7PReU3t+3DXzsUVLSkgqtZ0ucihZ1CZFowYdD+zk5jeDnGqtndDrH/PZnHx4bKrabA2ArksTxYDk0fAa4FS2oGzyOxmjxL7NspSGCzjXyxhNFiL8ftRCB5BO47qu6jy2uGEKTqukaC5ShkXMB8cck/X1zruR0V9ar3JbODUdu4PIPBonyU9XHIsrbS2PaG+y2KSdkjRrFzW7+0/AegHQ85YyMWS3R/mATIuQqIV5MgGZ/ty1hGGNI0nyF9bKEX4AAaXRP80hMn4KxHhtSvWAjPxpD/w/i4XSqqsX43EwCVgFDOhw93v7u8xhudsZQ20Yw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Simplify the implementation by removing the closure-based API from
`Guard::load` in favor of returning `Option<NonNull<c_void>>` directly.

The closure-based API existed to avoid passing around untyped
pointers. The following patches add find and entry operations that
need to store the returned pointer in entry objects and pass it
between internal functions, where the closure style does not scale.
Change `load` to return the pointer directly, establishing the style
used for the rest of the series. Pointers are still only converted to
references at the public API boundary.

Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/kernel/xarray.rs | 25 +++++++++++--------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
index 1db3ed3d2fc3..92483c4469e9 100644
--- a/rust/kernel/xarray.rs
+++ b/rust/kernel/xarray.rs
@@ -236,28 +236,25 @@ fn from(value: StoreError<T>) -> Self {
 }
 
 impl<'a, T: ForeignOwnable> Guard<'a, T> {
-    fn load<F, U>(&self, index: usize, f: F) -> Option<U>
-    where
-        F: FnOnce(NonNull<c_void>) -> U,
-    {
-        let mut state = XArrayState::new(self, index);
-        Some(f(state.load()?))
+    #[inline]
+    fn load(&self, index: usize) -> Option<NonNull<c_void>> {
+        XArrayState::new(self, index).load()
     }
 
     /// Provides a reference to the element at the given index.
+    #[inline]
     pub fn get(&self, index: usize) -> Option<T::Borrowed<'_>> {
-        self.load(index, |ptr| {
-            // SAFETY: `ptr` came from `T::into_foreign`.
-            unsafe { T::borrow(ptr.as_ptr()) }
-        })
+        let ptr = self.load(index)?;
+        // SAFETY: `ptr` came from `T::into_foreign`.
+        Some(unsafe { T::borrow(ptr.as_ptr()) })
     }
 
     /// Provides a mutable reference to the element at the given index.
+    #[inline]
     pub fn get_mut(&mut self, index: usize) -> Option<T::BorrowedMut<'_>> {
-        self.load(index, |ptr| {
-            // SAFETY: `ptr` came from `T::into_foreign`.
-            unsafe { T::borrow_mut(ptr.as_ptr()) }
-        })
+        let ptr = self.load(index)?;
+        // SAFETY: `ptr` came from `T::into_foreign`.
+        Some(unsafe { T::borrow_mut(ptr.as_ptr()) })
     }
 
     /// Removes and returns the element at the given index.

-- 
2.54.0



