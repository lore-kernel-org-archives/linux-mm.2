Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DEA4606A68A
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RuEFsJdi
Received: by kanga.kvack.org (Postfix)
	id 9F3146B05C8; Mon,  7 Dec 2026 09:43:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CA966B05C9; Mon,  7 Dec 2026 09:43:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B9846B05CA; Mon,  7 Dec 2026 09:43:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DA4576B05C8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:43:02 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4F48D140905
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:43:02 +0000 (UTC)
X-FDA: 85517454204.05.D339C35
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 6D14A40012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:43:00 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RuEFsJdi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796654580;
	b=q5UHJ1T5QgeR+UuxnOoqFPbdw1ZKoxxNWPM9XO/L6PiZeUyiPwSnibSW6ulfQbqoQ7duYy
	vtJglXdURFjvF5UJ6spQnJlINLTi7HdPhWzcKUrwpgzAOwoCuo6lU64YAJsC3O34VLW1jA
	NRB4r44T0awtL11Jde1hapuDkDa2JCU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654580;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=90sP2pyB95RIzrmZyEmDqzF5kJUhl7LqD5blZC1GBQE=;
	b=G1QufDlkw2fsHjH/SatnnC+/R7kFdWM97wGyWbntR1CjvLFX3H5ZxuF/D+Xnpo4vahIBzg
	m6omTXpGSuDlcmU1WZT9ayitLmIRR3n6xTnoL1wS44nZHqD9ik5mtZbaGYcVjzfJKGp2yH
	cU4nqfXpBVuaijcbKEg6SoSX6UCHWXQ=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RuEFsJdi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B2EC041AE7;
	Mon,  7 Dec 2026 14:42:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42FD51F00A13;
	Mon,  7 Dec 2026 14:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654579;
	bh=90sP2pyB95RIzrmZyEmDqzF5kJUhl7LqD5blZC1GBQE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RuEFsJdicpcYgF9i2IMH5oLtJdp4skGJLEPXh/AEb9s/D8h74JIpFYFcjHizefldv
	 WiGf/0Vcf6w/Xi07GojC9cH3nqcOLEVLmdyWPorplPgS7qIk+RAtTL8MHw9hmOEXKL
	 MK9XpXZ78oOapAYJQitj3s7Brr183Vuu+cwZonsKs8S3XgEOnu7lrZ1BJJaFAUHSsR
	 wKPBAq7d+VFiadnVgPtEMM0IHUv+hSUPLm8xvahO4Or/CBAb2FAu/JKK+DGIchCnh0
	 FqVsZfYiLqhAzyzQrR+nm2v4rKY7iabzCJ73HNqmjePvEGWEkYfbyriK00/Nplelg/
	 HeRmaQfpM6/mg==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Mon, 07 Dec 2026 15:40:57 +0100
Subject: [PATCH v7 04/10] rust: xarray: add `find_next` and `find_next_mut`
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-xarray-entry-send-v7-4-a49dd24aa827@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5965; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=j+cwy6pvFlLcWutIQpg+uhMLM+IwMoR04lsaZXrVrmk=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrFsWrNNKr+0qFJiIhbLDewnwrGCLGnk9sbUCTm
 ABgIBBFzCaJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxbFqwAKCRD6UCkIqsW9
 0BWED/9BVS+HtUdiAP1Pk7bZ40Rbe88grO0Y0SSD48lv3892hKUstqKLE7NGCLQA3mvfZL6VdRx
 p5pL2BBEtpLHGC5swvPqzwO1tYt51Xo4MDLFsR6Q1otgegmgetJRNGfV6QjSzW3tqbS8nEmca+u
 VeZ4Q0giQNHNdHx+9YGU2Sx2iKvYZ8munbjMVWjJSGhiYs5xXaRX5jnhlzarxlPX0QzxrG2KSfY
 K23Lz8fPR8MT8PducMSDm5JAHdcqGCCtubCKPmdV0Yfyr5qJcEgSFTGcvVHm0OBK59Ybrc8qTE5
 Eh+EuWlh4voaYTJg1sMO99aEhRaRzmnBwS79qJMIyqIXwFJ3843F7UJjeRKALRmllJZSVak4Vr7
 3kZ3lkA3FYRAb82/btzS8nreKqPLFBN2oVKwYAoyJn7hgzNx3e2AdeEOeUWmuSV/f4aznUkwowU
 /bc+ONyM1AkufiCbCbsALy6LmG5Hvwnl8ZzG/fG2AwV1zQcMivPIsn80BVNVpMo2H5LwDh5P+XJ
 gCO6YtDhhg8nU5q8Z8pPHaE6f5Ib5atOSaYCXyeXmlvSTKBbIvgoCVmfXXtWRI9sVoH6LXrMexs
 JgIc3APHSluYsUx1VuY9wwq3BwQWTZdVmruUnE4jDexRqLLhMs40zxD8Fqos4fmUj/ip0a8jpr/
 a0fp7gOL2Muu+jQ==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 57bqyuxrpnwxd3ztacxbthz6cxd847g9
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6D14A40012
X-HE-Tag: 1796654580-424942
X-HE-Meta: U2FsdGVkX19xVJr8qZUIQTNwcPEtrwUG+y6iWytd6ieLaphxjGb/ZLUeyvwvn0S6basBX+Wgpwx+/nP5BceN/tiGe9DvfiuVHYibdyRiOCSsKWgfkUo/i/dRLHl8vNKqsPmMAB87ZbbwJLtfubfABgOCcJybObFOVjsvbQWEkfEFNcLLg2+3hy9+WBkbrcAHgBoAv7I1hqqi3M3lRY/wy7j7SbZ9ATNLUB7KFfAsBJ6wBYKBgOgqSSBVLp6u2YdO7TpGatBPoZjU5ZxTsO6pALFWhE9u0ZpnZcqSWQ4pFZJ44s0V/zNo66dGLudxsY3bRBrlwAYIuvzsE4FAKzrowAUaeHLWvkDlY1aG6QSl25MJ5RMClJhZJylsxaw+psGpweEkDO2clqZHCtFcSUeAWMzVss2ak6HV+L9nZPP37eBvx8/LWnBqHmcD5Ito0abqQoWWY1QFaxsHc/f59TzM4sjKTuiX7DofVOVau0BjXViSgRWaLZgcYJuwViyJINsBnxyy4oMKObpH9DyjtUk5Vl+Q3Mc0KQU7JCd89b4b/OgKAIqYdRxRRVGxY8HQDDdTb29mkiXBpc68glyTt2OLOi2DwRsTCkNbVYJXrPnwZKV24pdiYavYwPxRKBhdCMg2Qu9ocYCkncj9dn0QwLbI5gs0YsJSBq9CjOT1RJYY+KMClHcywGBrQAY+hDUFZdzuXaSOWmTAFfXp4LnqtUk1lZvMpNvIlmD64gglOLCoICyETsyR/dqhUdMBjW4IlX5tqih1Obr6TmUTLPq9AyWZrwvpig1duDARurJaCxXS3Qv+PWxEkOD3AUnjrUDLhIu0enmU9iXFAZKeXC/kdzaAU6YqSoJl1WMPs8imCm7HvGsOEa+DgYLNKpMBRN4oUXc8/xF6e6ClPdTnWmO3sv8zJ18eDlcwxK3eGEHz+6EqL8mpsIiQRgKYVyUcYtVyOmdHecCYbvkXKTkJEI4Net+
 uPreDXn/
 6pxYtVA18vLQGVPUxCkQUnIBBkwm0uFbtaLGPDc7sJPpN6NonFa/vx+9eQQoyhLSV7+UcXaYUEQ4l+2yi4ozbaq4w6BIKMAmyaIR2YdgoA+lA3yB5tO+Z8fApg4mBaRRxotn1YJ7WsVKXCRckaggyGe/gsVTKs4fehWNshVAVog6UFXVMJUHOwQGQhxW2t71DY1whO1qgte641vXWaj5yCj6xS2HpoAbiYYmeq/GRG/+M0pInCnYu2KNQ2T0LORb7Rd0AxupL7qqU+OEw9s7E0EL7fqbE7MAeHOfHhqXaPWgalNWApx91czMbL1uGDB3F0oOiYCosRGXZfenmW6EweXUHrY38pWKFgLnUGp3lY6NNiENQePQn0I6EsEWEyIn6Po6rZ7XyyldIrvFVf+px9qAJUyy+UItbR2viXRGIkQi7ipfJar1VcEK8E8xhL5DrvKce0ExpQLbGXYP0d4yKJao+k+BONCOJGNBBDAYaX5N0cxWoc2DFPWYoRArnqRcjbknxdd3uAoud3JQ=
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
the rcu lock as an exclusive lock is already held by `Guard`.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/kernel/xarray.rs | 104 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)

diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
index d205fad67694..414be00e0914 100644
--- a/rust/kernel/xarray.rs
+++ b/rust/kernel/xarray.rs
@@ -242,6 +242,22 @@ fn load(&self, index: usize) -> Option<NonNull<c_void>> {
     }
 
     /// Provides a reference to the element at the given index.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, XArray}};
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
@@ -257,6 +273,70 @@ pub fn get_mut(&mut self, index: usize) -> Option<T::BorrowedMut<'_>> {
         Some(unsafe { T::borrow_mut(ptr.as_ptr()) })
     }
 
+    #[inline]
+    fn load_next(&self, index: usize) -> Option<(usize, NonNull<c_void>)> {
+        XArrayState::new(self, index).load_next(usize::MAX)
+    }
+
+    /// Finds the next element starting from the given index.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, XArray}};
+    /// let mut xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// guard.store(10, KBox::new(10u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    /// guard.store(20, KBox::new(20u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    ///
+    /// if let Some((found_index, value)) = guard.find_next(11) {
+    ///     assert_eq!(found_index, 20);
+    ///     assert_eq!(*value, 20);
+    /// }
+    ///
+    /// if let Some((found_index, value)) = guard.find_next(5) {
+    ///     assert_eq!(found_index, 10);
+    ///     assert_eq!(*value, 10);
+    /// }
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
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, XArray}};
+    /// let mut xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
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
@@ -383,6 +463,30 @@ fn load(&mut self) -> Option<NonNull<c_void>> {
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



