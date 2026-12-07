Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75DC0606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MvJjH9VQ
Received: by kanga.kvack.org (Postfix)
	id DC2E26B05CB; Mon,  7 Dec 2026 09:43:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D74526B05CC; Mon,  7 Dec 2026 09:43:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BEDAB6B05CD; Mon,  7 Dec 2026 09:43:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 91D626B05CB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:43:15 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F1EE7C0337
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:43:14 +0000 (UTC)
X-FDA: 85517454708.02.182FCA0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 29A61100004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:43:12 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MvJjH9VQ;
	spf=pass (imf05.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796654593;
	b=6Q5WpsU/xSwHJOfXgR0Y36udUEM8saMMj70wgpXiC25tJ90ERiZMM470NGQLjTy3kfa5MS
	M+IKpSt1dRv80VU6gib999nGGUooZt5IiMw/Z5PUQATAWEWlb6EjsAcXZYz2OSUvPHh/Ij
	0G3hKkU63zakzm+T7725rCRBIKWY3B0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654593;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1DVaWNG2Pt7DYzWF+J+VrIS0kXld3kbPWNPtgh83fFE=;
	b=Mly6AbuSL25S0zN66VnAX0uhftcb90sb1uX2mDPPovuYHpeNPKz8rz7f9YT7B+GQU2vmBp
	9DuyhZLcY6gD7h7hUK5i1yIjV+a3hO7Ex5Z/dmh/+ZnDUTZYQq1/HlYcVcs2qJU60biKQA
	6zzUg+0hbg+ScNMJfgLWCLYala1CqAw=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MvJjH9VQ;
	spf=pass (imf05.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 685BA412B3;
	Mon,  7 Dec 2026 14:43:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A06091F00A1C;
	Mon,  7 Dec 2026 14:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654592;
	bh=1DVaWNG2Pt7DYzWF+J+VrIS0kXld3kbPWNPtgh83fFE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MvJjH9VQarV2mvKOwr2/kQFWxerNCyI4AfIYin6d89oBLjeGDzuwCTIDPKOPrI5hN
	 tY2J9GMIdDNFND4qZ8KtdhEIpiCCJqAeWmQzz03nIWWuuptmforHACXf3FXADK3w2G
	 mbuz2f03mxK7uG4urGC331cUi55sGJ5Hnp6NvEisyT6mSbMNNILsW1mxETBzVZ/BEn
	 n5HZARnE5XSLkX+DEc5beM5dBNxgb+fz9TEkyB5qMw9zy1db7oEgT05lkh//0JbHDc
	 fsbLPoTreSugCfvWo38mTJMRZbSvUSzusqYda9LQw294b1FCRM81OEbR/XnvikdFx/
	 fSrY2wY38syNA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Mon, 07 Dec 2026 15:41:03 +0100
Subject: [PATCH v7 10/10] rust: xarray: document `Guard` lock drop
 semantics
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-xarray-entry-send-v7-10-a49dd24aa827@kernel.org>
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
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2687; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=puBYr/ZhkxJwLODNgSCcIBgBhVCrwJrzsKYSGr3JWqQ=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrFsWwd2x234mc2NfRzdBtMa3lkY3CTA4B9t7t/
 KnZFTCTFlaJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxbFsAAKCRD6UCkIqsW9
 0LU1D/9nY3VQHSJQBAdOiRzqvh2X7yuydHOlGyEHc5cJzpl0tTswW4Yj0BdfVsViMAmMkwm6e2L
 nnph1EcF+XDpZ2yf63Bx0be/jT7zDfvr9KZNvi57TKYBSOWX1fnicOoPWt9k5a9/uFUYGIPdXYW
 DUXr+0CVvym7mbUgqZl2scgfr9+QmpVxNSSGKVhoX1UXimIG+RptYMUrkEURY4vr9AhYN9Rv/vN
 AEEDSZ3OhvNZDAR2G3RLE21+Wk3TgqkpMjjRR6CcnoSsZ7rqqjronsVPK6VtS5hEbGlizGRUfO0
 +y1O3e84gHZs3rdNtH/kxp6TZ5eZDgTy1xOhQFtnCH0AaIyVURklBIL434IQN3d1SlAfWYz1deh
 tT/rkxZupybauMs+mxh4k5DxCrLqAd7FyAcp59E35Hw/V9ui1mmG7jRyY+l6rR7T5TepyvRgaDh
 I5mMR+gnMJ2NCtCmpVLd0kVkJDVhec32qSH877zDk9AhEsJKiBn7yMrZgG4APIxKypVLVKObBwH
 VG46sxPCP5sMsP2dxF2A8pCsXInUxXMKjS8OSlGoTI8+NIBlkeAohxHRDL0m7jFRol1GTGF+nCa
 8oRadalQcfiEHVCOdFO8vm7MrIPY5VlcPT7exlCdHDvkp1hueq/isnyQ+iGYxQdeshItMIw7cc/
 GdINvxz3n/2EFbg==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 29A61100004
X-Rspam-User:
X-Stat-Signature: p1o9j7uzqrs7shnutd6qbdprb6q6m83c
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796654592-334689
X-HE-Meta: U2FsdGVkX1/bpvt9gs7rYlTXyTB+0TrSTvxEOZO1dz8aYsLazqeUFLLdbudbbi9Nc7ZLgnkHO/hgNZig9BXo5IyKTqZQ8Wc6qP+uhnedydL3QYw0YEQtWa2yZ9l3fwP+xi6wwQL/ZZP9YRp03PiYL5xBwlKEMFaWTg0g31mAwy7DyDC/iVy+DIzzfEFNj9Z+YV2L2ALJE7Ufbd2tqx33Mcp9Tip9ER8EItmVf8riesNWF5oq7eIu+Kvjh5HveG1ygdeXsyNN2Naek7fjG6FZz5Xl0GKKB5ejL0NfYizJP+tgnqfxrgbyDiq7waPthtwYsRpaeBlebYw+bZjtFl9UDlyTUOYUQawIG4f08QD6Gd7Nt7Odjyi3N+3UbBdtj6OYWmsDgb3cUST6MHdJtAuNoTWcRbVB7VNq/nYMrH5s4Ukhdn8AQZ4okKXwCdIa151q6tMZt9zj1joeeey5o4s4V7zgc1N75ck0tCCUXHIumcMkmoELdEz0+J/x/ueTBVycsjQVTPQgh3A2hwc4OikVH2jUFDbiGut+AEfLGq0K0SYcEAedG3t9ySRlyEm4r0+XG+Oj3JdFYBCLUUtM3lu6LMEZgiZ1PbvJ/fR31oKkXDNIHjQgjQTjSoSoGaMXmqXa2mgDx7X1zeLQcKbRL+R5ieF3GJEbGNf6BmeekLLbDTl9U8Tom7pULA13S1qRG5r0bBFrfHaQNKK7eA1QvBX8VWaU08gFWrirDKhO7X9h93AbqgcwD3jJtv+xYjdpdV+kFsjH/X2duGUhrspiEamgUS9J4Y7g9Yfn32A5RFw/fviv+36tuaxr9pncGvz9KfGilxP/F16N5byswNRQu5hyctDttTe82VzzceZ32eaiI4gmd6p3jjYRseFuuRa6SQPVImnXiz3KwRVmh6D+GT588Ni5fg4KO/MFFUl2GQu6ClfkFfIflaXlPdzhTFtZKMpJBnt/eDGPs8oIlA31Isi
 cTczhY9h
 34aLVWTH9AWLSHLmU9jZZDVl6WRzzlfin7Mr4gkAiJ/9Od9qqE0tv7f8wJmLv8Ed0RpZJluFtO0y5jB7ytQdRmctQHWU70N6ZBBeXL1tl5p7JSuETLaOahG2l4LFJXwpqwj5mtUia7z1TWo5ttc6CA/Aau/5s66m09AZfZIgnX6LEQO78TLmkeYEUH/68C0iHT8/G9hV0A1jGIsi1rtwR67rH5VobNj9gsBc3/nCMro/XOSFN082J5Cw2wwc4jsBuPb0pM+yZVdFlx7QgyReFgR3OJACN6TPnV9gvr5qHB9/wfz1CXmEqbi4b+Rm+G7SYYf1Q2zxGChzGEoQXD972SFX2bnoNxIYa1hDJ34tQjFfy7e2kKqqDvwmrpk1SyaKPKDSjDMD/6jgKp7Q7X6v76PfHs2TJfDFI2e5MUeTLOMits2hxxXfgYaE+P6eLmAHiVQZDir5UFqTGCKwGMDJRYjiUC3qXCKpTWxdQhbTPmMzhsL/HSQm/Oj/ZfIIthXZix4bS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

`Guard::store` calls `__xa_store`, which drops the xarray lock to
allocate memory when called with blocking allocation flags and
reacquires it afterwards. A Rust lock guard is normally expected to
provide continuous mutual exclusion for its entire lifetime, so this
behavior can surprise users: a check-then-act sequence spanning a
blocking `store` call is not atomic.

Document the behavior on `Guard` and expand the `store` docs,
pointing to the entry API with preallocated memory as the way to
modify the array without dropping the lock.

Suggested-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/kernel/xarray.rs | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
index 58206d615052..032a707878bf 100644
--- a/rust/kernel/xarray.rs
+++ b/rust/kernel/xarray.rs
@@ -268,6 +268,21 @@ pub fn lock(&self) -> Guard<'_, T> {
 /// A lock guard.
 ///
 /// The lock is unlocked when the guard goes out of scope.
+///
+/// # Temporary lock drops
+///
+/// Unlike a typical Rust lock guard, holding a `Guard` does not guarantee
+/// continuous mutual exclusion for its entire lifetime: [`store`] may drop and
+/// reacquire the lock to allocate memory when called with blocking allocation
+/// flags. Other threads may lock and modify the array in that window, so a
+/// sequence of operations on the guard that spans such a call is not atomic.
+///
+/// To modify the array without dropping the lock, use the entry API with
+/// preallocated memory, see [`entry`] and [`insert_entry`].
+///
+/// [`store`]: Guard::store
+/// [`entry`]: Guard::entry
+/// [`insert_entry`]: Guard::insert_entry
 #[must_use = "the lock unlocks immediately when the guard is unused"]
 pub struct Guard<'a, T: ForeignOwnable> {
     xa: &'a XArray<T>,
@@ -518,7 +533,12 @@ pub fn remove(&mut self, index: usize) -> Option<T> {
 
     /// Stores an element at the given index.
     ///
-    /// May drop the lock if needed to allocate memory, and then reacquire it afterwards.
+    /// If `gfp` contains blocking allocation flags, this method may drop the
+    /// lock to allocate memory and reacquire it afterwards. Other threads may
+    /// lock and modify the array in that window, so callers must not rely on
+    /// this method being atomic with respect to other operations on the
+    /// guard. To store without dropping the lock, use [`Guard::insert_entry`]
+    /// with preallocated memory.
     ///
     /// On success, returns the element which was previously at the given index.
     ///

-- 
2.54.0



