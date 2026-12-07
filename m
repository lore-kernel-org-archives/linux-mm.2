Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9E12606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LK3kp45+
Received: by kanga.kvack.org (Postfix)
	id 2ED6F6B05C6; Mon,  7 Dec 2026 09:42:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C4DE6B05C7; Mon,  7 Dec 2026 09:42:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B3DD6B05C8; Mon,  7 Dec 2026 09:42:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 79DF36B05C6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:42:56 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F18CF809EC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:42:55 +0000 (UTC)
X-FDA: 85517453910.29.ACEEADD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 385AE140010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:42:54 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LK3kp45+;
	spf=pass (imf26.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796654574;
	b=Triywdm9LkrVlb+hs2s/Ax8MtCf9aFy/dZSCUXA8lxwPvnWc/ZB+OIQY5bXFjoB434+nrj
	SRAwb8dCfsdE5pcDpAgKaB817IMvrJ+ruiDTCqPiomrsakS7O17I44BWt6Wa6v2okiUg7m
	EN/sGCFwIqUrFOJ7DsWwpSiZjzgGD8w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654574;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RYgyej6VJXinG0j5H4snx6qlnpQUrb+pN+lnCP9m9ew=;
	b=f+I4KyelB4T6FiQ0oFzb8t0qbGmeijwpM8VzywpP82y+YqC4RXOlGO6Dyimt/uhcQnNTzF
	yYSr/5wO0XEWpf88UzUcylgvJp/Wxk1ECJbzRR7p5MxSVhe/RSmaapyAlR4Xl9dIPKRdSC
	ZAWuEl7NhVveArGr06M7PyXLrgpwxiM=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LK3kp45+;
	spf=pass (imf26.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C56A7621CD;
	Mon,  7 Dec 2026 14:42:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117B11F00A13;
	Mon,  7 Dec 2026 14:42:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654573;
	bh=RYgyej6VJXinG0j5H4snx6qlnpQUrb+pN+lnCP9m9ew=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LK3kp45+Qu0NLvuJ0FbVeFvdTGbjXXC6SB5YrC1BXy0Ggb4Qgt8E2Ys9lX6EqJHyz
	 n5y8H5dCyz/l35em8jg8hr/eGcmhSJSBOS0rDlMcbThhgIRjWGO/njXUgEBYMMz6hb
	 Jo8Tvu1zFetOSjqTsbzQ11UuLWIldp9CQKUpjeIvnWvaH+KMnjSKx1NMbq3wTxjdel
	 RD7fZpwxpjvXIUdy1XZWxMWHWXZrudhQ/dpMcDh0qdieboY/TdXgPlVmYr7SwI7jEf
	 4QUo/mUw7F6zoxE4rq7Jw8OKIr9eUed43Zi6uifzce0NpYk0O5t0JNIXlDn+IYkvMa
	 MsY6y+23xVTaA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Mon, 07 Dec 2026 15:40:56 +0100
Subject: [PATCH v7 03/10] rust: xarray: simplify `Guard::load`
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-xarray-entry-send-v7-3-a49dd24aa827@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2477; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=OAZ7sXzDc6Yv3oax6CA/0PNUhaMNYIu/ecWoMy7OYhY=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrFsWqT/k6CuziG1PwQTAfZl/KmacnolRHGhnC0
 erkOiLJYvCJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxbFqgAKCRD6UCkIqsW9
 0C2CEACJtLFG47NBx93nhyXoI7TDKxlP1nL7h1BBTg4OblLZ9o8u4MPBGqzibplNaluDWV0GmP3
 l89C+ECtR2PVsHVsFS3dKOo1tjnY5wXbXGbdBokPstEQZOvY4RM7ChYD9huzaO0QDxigFNA/+QA
 cRdTOokGTtg0Zhf1kh3ZzNQSZM2TOJsy0Lq72hNP88SYMMnMxVxwTw9ZW4mWnkR6S/RvDsiaS/H
 +aKRXD3HZLXXTJbcJdhjxZ4WApt4MIeuPzs4FItWUwJtUAZjpl/Ko+gUYO7ISxTql2itEbVtjHo
 F7yLGZifuoZRt9lc46fwAC9zqFeagMjCne5svJ3Ege+zziUi3up8KScmEPy92t2OwhN31ivKQ5F
 gdLxrb9xezr0iwd4SDPoS1kEqd2VlhdWbz2SILmHEfQEo7a62SpmNub+Js2d/QJBW3o7I/ueJ/2
 ui7T1Y+A3qhrYYSpKgcWfyvB0aYNccKdu0MFaO4nZOY93mOwP9SWwIRH2daoQuYyz7AfymkejjG
 XzFoDX5BWZUAjCqYjNPV+8e1VnOojXAIcYKs96YtsITs5kbji+dqKUizggim2j3gEE2r78LTcWh
 1MfYqWHK7QKldhpvZ1wIm0q8x88+LekbPoNYRMHgyptilqckeUlpKEBYV7xkrHkE9PU+17iOtV5
 Aqk4lJNVhAVVySw==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 385AE140010
X-Rspam-User:
X-Stat-Signature: 8tcfj49ajn1qgmy8iz56ajffwp1anmtb
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796654574-968060
X-HE-Meta: U2FsdGVkX18xylzpA/y4yWgtTtmgccgyk+OKmWRw7rThWU43VvXATw4sVBexbP5HkvlXZAMsVPOoLuYuiGu0cgZzYkQ9JP5UCPyynXHhnN2CmxYFSNagFxkVZpeADgchEzu4M1qfp3B4Mp2d/x4jJIbl2Ocw4m3Cw7s/jpHD8RgvdKs7GkP2YN/7nYjZDLN0wEbduL780piijIT/6mTXR/ROCMcjZVji0Dn5hLXZv6nAQRDY00gZhe7OvVd/KA9mgQuUAitobkar8YFJ0+BKYW82Igq8vwGi+QkCev90AQQ4h1ltLdJTyil8e/C4sZE1mc0o88z4R5OSNLq7kO73Td2SlMyJkAsU/Q8+L69CrYAN4IaAVx0RUUiQMDJVpY+i3jnb/4DRVYuUY1eA/fqy17iRP/bAM9q3WMUu+KNEZlR/PfrhFCLTU8AAOWzWYOfyeV8Xmn2luRyBXYGtBNR3q6QqVZroGprpcapYeeA/S74fCIuSn7qyF+qM8tkrbD2TBR8mgZMkKtC9H1rTJfyfOoW/yGBczg/fINwuo6vNxLYYwBscbjOFlhtM0IuNFmSQ/9IuNS7GAs6O0vTlksEa0WVxqCspbgnaE4pHrjk4UOEzGHJP9HqYXApTtf2vvuY5MctJ/p5BhiSwsjYRSr4lBWs4hxjHx7mQFMNhdncyzQspZ789MU89MVquNrUQjgWE2UodYF+gnmkBknBoJuemzFKwHjOeHOlY7q8mkopJDEBl58/Hx/UC9Ea2xsEVKGbUHiiYTavSTWw4RHjquHd8Y/qWH2csHGVb0Aa/DRE5g4wN+nSypNRTKLtMbV3+dhttq9BhLdP/rMPAornhTrYr74lEgU/jJ7tsgnyma3RNFQp4q3ru/qN/jPGk8LOUe1yJSff1N1ztH4sxilX+bYaYgTJ3ui8TpSxqJqA9go7e1ol/eUj1hVu0QA/fqVAGNbeUSPYSXLS3nvqrKW4BVSY
 Y3E+38ht
 6pqFx6rs1insoQTojq0hjF3B47LIeTgFetRRCRWeJL6bBseedTRuQRHIsZ6TayowwByNXCq/yO55D0f3KG5QO9QT4ZGGkNBt0sgnVqdM3gEuit5PYjUTULXStQ/iNb/WhPSAxNA+V5Yewvkcb2aA0n/tWHOQkjJTXlsEGedx6ijLGWcMSuOSWbuNvsCQKb+epws2V0RNC1gzDbzNLTypg3pS/0Z/2AUaLuwJt3J8CAp8k+Jouo90N9YIrQyKoOD+woD5v88Uw/KymvYfxKTgSDMIeUrn8cKYvU3GX++UW5nzjQttkAWtvs8rJbAfJsomT3glJLZ8VCwkHgfmEdifgmM8oMUlPeuoGziUvtawBWTaQOBjcKKZX5xBwPmDA8fMALLquSs/avzCysqY8qvcLbpEJ0+HTnuBDV7LfkbWylPwfwmPhaYVGF/r5jMdove8jMhEiB0ZTxLiUQrmWGZHU5SQNV1TH+KRZv/WFruEY/GAaWBz48Wpt4oduCO0W5XZTurPjikeWJ6aBA+u83KDnnDqPdQ==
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
index 2e00f080c6cd..d205fad67694 100644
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



