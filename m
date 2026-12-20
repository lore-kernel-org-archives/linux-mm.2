Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37B1D606A332
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 10:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjTqL1ip
Received: by kanga.kvack.org (Postfix)
	id 14A5F6B05C5; Sun, 20 Dec 2026 05:05:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FB696B05C6; Sun, 20 Dec 2026 05:05:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0383C6B05C7; Sun, 20 Dec 2026 05:05:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CEA226B05C5
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 05:05:56 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 703F4A9110
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:05:52 +0000 (UTC)
X-FDA: 85563930144.20.1AF4F76
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id AA2E940006
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:05:50 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GjTqL1ip;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797761150;
	b=w/d/cACSQbPG2B9mOfXYpDdhoS7pwcAZHSQn1r49yJuHBc+V5IXHytivxsJgzMmsJuM0z1
	4eAqz5q1s6XjQHYX1ilVUKemHM/aTHaMeVxU+YbPsAAu+3SS6F5axSGTksxZULxswUm9kW
	5EgzYQM9nkyPJ5sk/ZK9DFjT3w9BQEA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797761150;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BdE5h+kVFtW65wJiCno7JcsauZXpzVE38nZiR4NDj9g=;
	b=Ea+mB+fmKMuX7VpegHvC5FmKrDfUclkmxCVpDk8YxsBbQIInzXVgVP/tWXXpkWxC/vU24r
	sBoTsUSlPQ5mOR2rxIAUONXPqka12RLKJAAZuWRT56uSrJ9JjRb6e6LTDToysZuPraKDFL
	NTsy7o9KdWdUH2Urf+XYlK9mP0qulTs=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GjTqL1ip;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4A37261412;
	Sun, 20 Dec 2026 10:05:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD9AD1F000E7;
	Sun, 20 Dec 2026 10:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761150;
	bh=BdE5h+kVFtW65wJiCno7JcsauZXpzVE38nZiR4NDj9g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GjTqL1ipvEXUfxcpIMf9alKbydffV3OZOEC2joDpvS40yUkfiMyrC/MOGONOX1fnI
	 WdqVevg41qCJwzVYyr+SWbUIv1K0XIs2I3M0asLN7RyVZ/Vn/HU2YnJQ+abQdEaUFn
	 SbK79Q1wa82PaHgCezp8ffkzzm5BV9xTy+IMq0NKWlRF84OO3oOzZKB1ZmTyZe16qD
	 /ZTUsKK3x5tVOfcSzjaDSIa+ps203QzwRVRBYQsmkDpetmRAQnytNW/j1GOiNEKIQV
	 DKWjNYz7Q9gNbi4fW8gt6fDy8o/gwwBJ9kelBh0d/3V/leqt0FJ3VF5pPCEIjuMOjb
	 D6yrt2vE8Fvtg==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Sun, 20 Dec 2026 11:04:10 +0100
Subject: [PATCH v8 9/9] rust: xarray: document `Guard` lock drop semantics
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-xarray-entry-send-v8-9-c04255faf9f8@kernel.org>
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
 Mukesh Kumar Chaurasiya <mkchauras@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2940; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=cRDq0MkB0mc3RXSGm1OkaIQwg0n6lVqRJaWZQ95RGyo=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrJ6gjLq7Ge4MW71qbYWtqCqM9YHI5Egk27e5kW
 VDv/5N8RwqJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayeoIwAKCRD6UCkIqsW9
 0LHSD/4kpEzrKoSHUVguol5O6zfjUxzbYi/R9T1jhGtxg7iGzH2xweHeheO2sZ0nCNR+VPO9O/H
 d2MFaEms2bSpZ0eV1u2Now8U1qgBNO4A47PnvIVEXG8BsJ6YvItM2PC2O0TY7VnSnCRwPhujeZO
 kZZMBjCYhPOAEOdbabWO/JUfglUhGhBF13wINQwv6KvuIHIUeyaqyegx+xkBRJKKDwXyxOkTT7+
 euLj/XYoRO7vBEDc5Y2XHPVazzUZJv0EYc582KVtj/2CFVw1KVZJdtiGzJpVpznDs9aPz/+DeJK
 X0B1Gn0y5CWMRqiai/bATsjJGI9lx3zC46F4dQX3PikeRDubZs7T0m5Yh4mmAKTmGBVaKoeTeV7
 ngyW7hLHG3RXmb+5N3cthqrBYkEzMcrGx+X3KNcf8sZA49XB7d6jLJoK9/3fdezNmbEKIwKWDV0
 oSL7C06LFcy83BBQmTaOPF6wGfnKSDAyjMk4U/+mn8flF/iMO0HIQTTE4RxtqgFN3QKYHbPCJiq
 8h5tD1oxt/aRM0ILks2HzYNK72IFGMvE8GN/c588UGeR/i36DgW+tnT1xT0c6Kwp8LyC1rCaP3Z
 mXRUcWHsXElLjG5U6J+/UL7hBledj8+M91IT9wCO+2LUWsFPuYSaGdLhIGrKVSvZunVNgKhck/C
 rCEM+h+opSaRhNw==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AA2E940006
X-Stat-Signature: zukhx57yeoaztik6bg6eauatwuuzkgia
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797761150-290262
X-HE-Meta: U2FsdGVkX18LTntIUmp/GgmoHBytSZrqoBs1rc3RRcxifeLJyVhbj0MRzvyFkgbxgM+dUKKNR8qVnrhDeombFZF3dWwtXlKmQZGuMWK6RYD+6oezn8wNzz2EH4OlIiMugROlS/NVxRQUKj0H/8smmDRLWyC6LIF5yID18xllvG8WIAFnbc5gSs5gboSRg/R4aOE/tv2OrSc0Lnylbkbp8S54LSWzxOpE4KV3eBO6wQC92ei1yFpX45GDjQ0/Rxjf0/cftDMjXwzdjQayxt9nqYz6igrvZukzL0Vq2Hmn0SRzDru3/feUYM78Le8QltqILoHTmoTOG7B05/4OwCT8aDQ69CGSV6oJwBVa7qxSok+WasxaefEsFbuylip3qe0HPYXRnOttUiyba6Mpu4oIljpFYhWuLzdUfByS3MkYrlu3g7WPmw4SV9zeIBoOGfI7kIpAAxTORYtxWlCxqRFLlLDHHD8R0C6sz+Q9h3WybtBtWeMuYUcQT9cASXzfupCez6WHsWKzkXSn44TXWve0T4Rg9bhjDT12Y/BzromtZeBicnZ66oUVRWPgFkiMxjoUBbebRC2gmSGcnoBuS3U5BavOoLXvRyzaZ+JJwHrYyyEKXtD23I/UddE972Qpr21G8CdsqYKlOO8uX8zOteznE8tbGi9U9Zjn4dvYKXTWS1oR+Z1utTgPOaDPv7m5ve/rKgo4Z62q0RHZhaBfqC4hcIjQH8ozqajz9N6jABvqZPig7P2NGzveWkU60Pi65011oSWBjCjf6YlTsfAurzFx1QdiSsvLtGOvdScrxjOWVPn5vJ/AweLk0hqpw+0AdU7n0T9+UXgyTMUYq1OmyoCyD/shE5oco1ZYhvKbkL3hg0aOeYafJSLzhlOCavZRIeR8ySzMsMDUbqRKkZlP/skvH9kaj0hzH2zFpzJO36GisqoKid+karz15jpptmmBj1JUn5GPX2vY86wXmN2hd1u
 6J7zq0+U
 dj9sXP8PTDga2qUWnYU1L8wLiTuBirkbt6H242HKwry3S52Tw6kTDf3/yW2h8/5XR7CbN+OgnR8UI5ZQgP5yO0N40ab4u9vWUtALW8/6ZIQTlGKLLX+VqOD9fjG4xjjCrv6NoqQnpKo4sxx5O2MteMgkjKHsvlqHMxTvLRy75bPwfS0DVYMWK0wqq7CCTc5ymcA47PgTTTIYtjPykTxvM1OYlsnm9l1uyWlq+rkR715ctnGmqZdRpNaLtjfOvO7c/tApsTLifbYvbMY93eqlGn4h5LrB3gpPMPrThG07w835bZKvxZhZ43b9eG8tpauuLqTZv63I8OigpKEKjmDbXWFK1n7ty92OAhT3ZMLAk7271f/19WpHXxoYfnrOzMWCioH/imVIespx3F/WKpYePZ+RmySa2ha62uvEWzX3QN9ma8aOs0OxUTETWnxRLvtKzfJm1sBjLW5yHryIreTIKmjCOUuwB3M2ZSYhVghjW4HD7J+/IJrkg/ET8daJLp0UDlBDr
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
 rust/kernel/xarray.rs | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
index 88953b92ccf2..1a22e62c1ff1 100644
--- a/rust/kernel/xarray.rs
+++ b/rust/kernel/xarray.rs
@@ -354,6 +354,21 @@ pub fn lock(&self) -> Guard<'_, T> {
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
@@ -625,7 +640,17 @@ pub fn remove(&mut self, index: usize) -> Option<T> {
 
     /// Stores an element at the given index.
     ///
-    /// May drop the lock if needed to allocate memory, and then reacquire it afterwards.
+    /// If `gfp` contains blocking allocation flags, this method may drop the
+    /// lock to allocate memory and reacquire it afterwards. Other threads may
+    /// lock and modify the array in that window, so callers must not rely on
+    /// this method being atomic with respect to other operations on the
+    /// guard.
+    ///
+    /// To store without dropping the lock, use the entry API with
+    /// preallocated memory. [`Guard::entry`] returns an [`Entry`] that can
+    /// store to a vacant index as well as to an occupied one.
+    /// [`Guard::insert_entry`] only stores to a vacant index, and fails with
+    /// [`EBUSY`] if the index is occupied.
     ///
     /// On success, returns the element which was previously at the given index.
     ///

-- 
2.54.0



