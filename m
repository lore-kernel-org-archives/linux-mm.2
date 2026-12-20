Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2DFCC606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 10:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RF5K6s07
Received: by kanga.kvack.org (Postfix)
	id 0AD176B05BC; Sun, 20 Dec 2026 05:05:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0848A6B05BD; Sun, 20 Dec 2026 05:05:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F03736B05BE; Sun, 20 Dec 2026 05:05:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CEE066B05BC
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 05:05:18 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 56DE1A1026
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:05:18 +0000 (UTC)
X-FDA: 85563928716.02.1586B96
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 8CA4C180015
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:05:16 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RF5K6s07;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797761116;
	b=k03VffXgnFkvVn58QloCDHVeNEwr0TIQUepLsExGAFRiNplv21cXbHogEUhmxCdFvDSf1q
	/+F8Lc3gx6N+ew2EWpni592YcpZH1xutPDSVb0s0xM5rqhu9agAmVjVGz8n6S3sz4xXlsr
	PZIrh3bghe7uVRvB7IMDaM5T+6w5Igk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797761116;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7VOnVaU+BViw+MqHdGEmCXdLL2qlcZQgRjR4cZsT+IY=;
	b=pqq+pj07vthN7z+6AipazvAbsiKeiptBH283K8jXetCR64ddLVFABgdTE/JQi1pQaEJ47h
	0ZFacwEzH4F2WVgatMP24EmSeL29JaqFoOR1CpNyO6P0YQhqQf4PC2ym/WtkeVIVXGaVt9
	/ckFBNAfa6QgSdES/+079WA+WxdFVuQ=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RF5K6s07;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2B37D6142D;
	Sun, 20 Dec 2026 10:05:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9E971F000D9;
	Sun, 20 Dec 2026 10:05:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761116;
	bh=7VOnVaU+BViw+MqHdGEmCXdLL2qlcZQgRjR4cZsT+IY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RF5K6s07GFUf5Ti0DXNZZpQFn0hf9UgXK8oThNO4yuJ/03Qw8YGgSA0iO8Uq5WqDj
	 YTUFsi48SeYW4QSE6jYb+IF7JUThT/OfJCEP4arIyHRE6Rc3q6dcy/8ZdX8msyE1ku
	 HTfVqMy5KhJZ7nbkF2074p3J/EquPsjJoPsrfMgTVagI2XqQc3Ir/6hWEGhuUOhN3s
	 8R7GUagMp/UhecAEb1bSAWOsop8f53LMCOu2xs/QVUZGVuVPDsAprM/hkc2EP1CQYd
	 RVyCM1vx15fCrGACok3MvElRNs8WUgO2ypXr7ZaDxXM4hjnvXwC46fooEcJj8cN+sV
	 hT77a7MwlCkNg==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Sun, 20 Dec 2026 11:04:05 +0100
Subject: [PATCH v8 4/9] rust: xarray: add `find_next` and `find_next_mut`
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-xarray-entry-send-v8-4-c04255faf9f8@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6216; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=guQ3Xee5MeRxDu9ViPdrJsqquI8Qrj7vf2OdIxcm1HI=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrJ6gerMpPkRxjLOd3enl1Ct8vXztNVA7IA5uka
 tDZ4JDHdGWJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayeoHgAKCRD6UCkIqsW9
 0KMbD/0YqkrWvyhEKKynWEtkD7nUtq1XcliTLYP9hYib10XBntxX6mtl3Thh0doOr4c6vmOnw9A
 H0VuzJJQHq1Y6ZV2wjz5DUD87CaREYy65xjC5nzBrZZ/6zZ/XKSyxrzLEDsztPrF1cwBMjYsnvm
 yMc+aJbm7WpPuJerBVMqY4oM0L8Go0GqzBfcq6yObDbO7hH8Dfj8akTgyuu73h+uwtt1f2f3lkw
 eCcjsUhbeiJqn1resSC6M/TGvJ5bPXGdYLoNmP05nlJFDQlk9JrW1P/7HLRyBDoHI+9WYDoV80w
 LCj6PZ3bi1jkxcDP3/FjYkJuVgHuxyrzI0ezDj8HF0j7Uqd6lFPb4TXvAoJwarWqvkPINdHrRRw
 7WQ/rcXKv77WWWQaztXDSu31CMfOXWw3IQTykGhIktRhd1h5M4dT+WcVy57rHRZ5+v2q/HuZAv1
 2sd2qowWhUZeki9sCkmDz1TiWST1d9yvaPgSoNCqg1Zy6VP6yHUJGBo5bD0+wkhot9XQcE5mu8W
 pDliNF4+O7AdtZf4+fexc6LGDFWo8slvsr3BooJWUirqSv8TxgKi5grWbYLsDdMuFpJRws0DS9g
 A99zkpg/6Xdjs77zIC7ptyexIAZwSe3bFcRR0pWnvkS+GU6YfK0s8y1X5KQQzaKbwa7/C9gDOeE
 qttRwlTPCLxIBsw==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: sdr8nqx7iowia8uzhr78erfyqggs9qz6
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8CA4C180015
X-HE-Tag: 1797761116-356012
X-HE-Meta: U2FsdGVkX1/DFkjJVhfLl7VFQDb7sXsC+deKzrdPCYM9c0LdlY5EePtHZQhUwII4xDbsaCpuZc2SXd2ndulha1mGyf8IWHwZYOJlIEuAGDJfqOxRrGS4bFCk2h0CwB2CYJMed7D5CHwbJUlgCurWQepURxRWrdIdOfajJe5GET4HFQbOrWnzVRXjJ4fXG8VH/WQAYX6jovZLNiTcEGwyGVSrCHlCaG4EEgF/LhqJ2rjaoF08HHJ9LeqhDHJtbQMpJZvL74Lb5d6CMB8ZZlmkoW/b4HzQgzNB89qBHCwkzraoFbU9ZvYu67qUkE74KQ+C/FN6dwbXQf02eQVghH18HURI2wsAviRcsaDsa37to52v0OLHfPrUZU2VX4KAakIGkEznI8wCF1Iplcby65iJSXLlR/OsiOfwrI+sKmkWrc7sdwKrWKZa7rd2Zj3v0BTPxQWjNp6LzISOWJNosGBQk55cySi7JXoWfi1HcdiSoYZsVJaHP6tHCZ+lBykncDl70N9ILYfMy5BsohN8SRZ+P3iqZaW6JTEH7+ngLYqhcGSt9QjJsnM0BQkjEaUs+CbOqZeXy4W4m0njuGvCfjUEVKDvXV0pXm/QljN8rkNMp72DUcSoy/8li1V43Hm82cRkEhevbxLfdi9uOP1QteYm4J1Ha1tIHlnzmn3L/2HLrmQXUuS/tqbor7YOIiWbV7ll05eyJjkrAL2w1+D29+mZQ0mLXIMHCcRskSOS9QcQ1NC5ivISHOGOTGm62+YSuB/4LQ+UFnyqD+d3kWJzbaQH7/daPRlUkPNk7hq4u8bDP9fSQKGuAYC7MqYzCdN3OBVTVpciUJp7dQrTdIsbqpXWv/JOs47oXtE8LVLVH0xLcfwxmNeHyaMrk4Ny6TmvTSNizw0asLvEPRJPOgLTMbZz4E4ivvIdxETaVa61V/wkqQrKgvUGKDsmEm8iJSMDHEE02/AwPdp5ZLPDTWneMM/
 I0R/K+f4
 RfLM/i0V/0a3B1ray/K/2lborVToqDOZn9VZXZbTLgaPKCKfAUv4XdWSQqbjrq+i7PFdY2uoHUdzpcRPqIX3726yeFDqICLDUaRwIf1IMUBwqoqXRotEtYSgNyWfAzftE0GZaUhOMpSWfNbxIoC5i2OtGE/As/11ZtIPNg3s0JxeMzzQ/0mpWQtUTPbsFJXz2KO6zn9lGbg30srbFwsP5Apo7OZq0988tBG1vv51moG+N+EEIRb3wgLIe0EYVlbHXr31EHBfxyPGZeM1smFL0HvM71Vufjn246q9FFKBMSruq791HJ240Xnf/asLFcE4CkvWr/LybKrp43TxRMzQPAK7cScW6N8Nr3IQrzTpaeuJoso0CXBNieO46irCJl13C/oFYgzxHtP9lwRBkq0xPA5RSGlFB+n/TZDl747Q4b68ukiOianptLi9m4WyBRIHW5RKIlvncYF7UYAZWAfdXL/gjg+bUujMBkT48EtQMBc8NcIx2P/d8btWz519NbneMaOaYjFhotBX+apI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add methods to find the next element in an XArray starting from a
given index. The methods return a tuple containing the index where the
element was found and a reference to the element.

The implementation uses the XArray state API via `xas_find` to avoid taking
the RCU lock, as an exclusive lock is already held by `Guard`.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/kernel/xarray.rs | 109 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 109 insertions(+)

diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
index 92483c4469e9..189ff34047f5 100644
--- a/rust/kernel/xarray.rs
+++ b/rust/kernel/xarray.rs
@@ -242,6 +242,22 @@ fn load(&self, index: usize) -> Option<NonNull<c_void>> {
     }
 
     /// Provides a reference to the element at the given index.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc1), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// // Expanding an empty `Alloc1` array stores an internal zero entry at
+    /// // index 0. It must not be visible through the API.
+    /// guard.store(5, KBox::new(0xcafeu32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    /// assert_eq!(guard.get(0), None);
+    /// assert_eq!(guard.find_next(0).map(|(i, v)| (i, *v)), Some((5, 0xcafe)));
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
     #[inline]
     pub fn get(&self, index: usize) -> Option<T::Borrowed<'_>> {
         let ptr = self.load(index)?;
@@ -257,6 +273,75 @@ pub fn get_mut(&mut self, index: usize) -> Option<T::BorrowedMut<'_>> {
         Some(unsafe { T::borrow_mut(ptr.as_ptr()) })
     }
 
+    #[inline]
+    fn load_next(&self, index: usize) -> Option<(usize, NonNull<c_void>)> {
+        XArrayState::new(self, index).load_next(usize::MAX)
+    }
+
+    /// Finds the next element starting from the given index.
+    ///
+    /// The search includes `index`. If there is an element at `index`, it is
+    /// the element that is returned.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// guard.store(10, KBox::new(10u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    /// guard.store(20, KBox::new(20u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    ///
+    /// assert_eq!(guard.find_next(5), Some((10, &10)));
+    /// assert_eq!(guard.find_next(11), Some((20, &20)));
+    ///
+    /// // The search includes the given index.
+    /// assert_eq!(guard.find_next(10), Some((10, &10)));
+    ///
+    /// // There is no element at or after index 21.
+    /// assert_eq!(guard.find_next(21), None);
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn find_next(&self, index: usize) -> Option<(usize, T::Borrowed<'_>)> {
+        self.load_next(index)
+            // SAFETY: `ptr` came from `T::into_foreign`.
+            .map(|(index, ptr)| (index, unsafe { T::borrow(ptr.as_ptr()) }))
+    }
+
+    /// Finds the next element starting from the given index, returning a mutable reference.
+    ///
+    /// The search includes `index`. If there is an element at `index`, it is
+    /// the element that is returned.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// guard.store(10, KBox::new(10u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    /// guard.store(20, KBox::new(20u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    ///
+    /// if let Some((found_index, mut_value)) = guard.find_next_mut(5) {
+    ///     assert_eq!(found_index, 10);
+    ///     *mut_value = 0x99;
+    /// }
+    ///
+    /// assert_eq!(guard.get(10).copied(), Some(0x99));
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn find_next_mut(&mut self, index: usize) -> Option<(usize, T::BorrowedMut<'_>)> {
+        self.load_next(index)
+            // SAFETY: `ptr` came from `T::into_foreign`.
+            .map(move |(index, ptr)| (index, unsafe { T::borrow_mut(ptr.as_ptr()) }))
+    }
+
     /// Removes and returns the element at the given index.
     pub fn remove(&mut self, index: usize) -> Option<T> {
         // SAFETY:
@@ -381,6 +466,30 @@ fn load(&mut self) -> Option<NonNull<c_void>> {
         // SAFETY: `xa_zero_to_null` only inspects the value of `ptr`.
         NonNull::new(unsafe { bindings::xa_zero_to_null(ptr) }.cast())
     }
+
+    fn load_next(&mut self, max: usize) -> Option<(usize, NonNull<c_void>)> {
+        loop {
+            // SAFETY: `self.state` is a valid `xa_state` by the type invariant. By the same
+            // invariant, `self.state.xa` aliases the xarray reachable through `self.guard`,
+            // whose lock we hold.
+            let ptr = unsafe { bindings::xas_find(&raw mut self.state, max) };
+            if ptr.is_null() {
+                break None;
+            }
+
+            // Unlike the normal API, `xas_find` does not filter out internal entries. Arrays
+            // created with [`AllocKind::Alloc1`] store `XA_ZERO_ENTRY` at index 0 when they
+            // are expanded from empty. Skip zero entries and continue the search, like the
+            // `xas_retry` loop in `xa_find` does. Retry entries cannot be observed here
+            // because they require concurrent modification of the array, and we hold the
+            // lock.
+            //
+            // SAFETY: `xa_zero_to_null` only inspects the value of `ptr`.
+            if let Some(ptr) = NonNull::new(unsafe { bindings::xa_zero_to_null(ptr) }) {
+                break Some((self.state.xa_index, ptr));
+            }
+        }
+    }
 }
 
 // SAFETY: `XArray<T>` has no shared mutable state so it is `Send` iff `T` is `Send`.

-- 
2.54.0



