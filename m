Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5602606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ku6Zt2yT
Received: by kanga.kvack.org (Postfix)
	id C88B96B05B8; Mon,  7 Dec 2026 09:42:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C5FE66B05B9; Mon,  7 Dec 2026 09:42:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B4F236B05BA; Mon,  7 Dec 2026 09:42:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 843916B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:42:12 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 10FC71609D0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:42:12 +0000 (UTC)
X-FDA: 85517452104.08.B7F0E6C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 3B9C64000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:42:10 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ku6Zt2yT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796654530;
	b=IAKEERtQJJ6N9rycZlngHKAH8awXNqwS3fy2Pd/gJfb+DoMGow5FrnFMzrjRPJnPqzxpYS
	tZGgSYTaXqCHQdr9GoIdGSPul5dSMNzfLSvKlNLd0Q3JWpse0/+b1puTh+2j0nLaEPorFh
	VqrlAUBYvJKoFqKDstitSOw9ZghvkdY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654530;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=hVUD0xb2bjwJrbIwNCHJfzIcHXPlwba40MtwzvIWCE8=;
	b=AXYqtqZ29I164BsBBaKwCEnEAOc9GPxXhxB9eKz600co26/ajKWg14ZadINhmmzXiwseFc
	sVRzxJSPU1U8CYzJpEvOtGIeCi5HDnu9Y3lj3nUbAgIXEQWNyI0PhmLoQtzh0FEzR0uR/M
	WRT9bRI88O7n0idqJd9oQk4XKlilQNI=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ku6Zt2yT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 69E4A44793;
	Mon,  7 Dec 2026 14:42:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00D711F00A13;
	Mon,  7 Dec 2026 14:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654529;
	bh=hVUD0xb2bjwJrbIwNCHJfzIcHXPlwba40MtwzvIWCE8=;
	h=From:Subject:Date:To:Cc;
	b=Ku6Zt2yTdj7pxGJMuOQnokKPjHCiBhr5ugPkXbdYRfwTjebBydaaw34WCz/25xgja
	 08G9qLMTZ6LEFroJ7B6JyTt83UyZPBO0fDk4r3noGtLi+jalRj+MORbkYoXWjFsMgu
	 zbvQFRfhu8STnEdKupUrpCs4Be9Jnp+kYxtnJVNZHWvB4X/yIbfmujT01vUW+aT2Y9
	 DqN+E4zapCa//n1ei/j7dE9HeZ3kpn1Aetk7zgjCQFH66X0/XoOpRtPL6+SJeC8MVp
	 46f6lFgkoWdWQhTXOrKGOpEjnj3zLmsKqgpYvb8Y2eBvkdGdiXyft9mgqn+ASiBiNT
	 nNx4+LZeqHEoA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Subject: [PATCH v7 00/10] rust: xarray: add entry API with preloading
Date: Mon, 07 Dec 2026 15:40:53 +0100
Message-Id: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHbFFmsC/33Q3UrEMBAF4FdZcm1k8jdJvPI9xIvYTHaD0kqyl
 C1L3910QVdp8PIMzHeGubJKJVNlT4crKzTnmqexBftwYMMpjEfiObbMJEgjJCh+CaWEhdN4Lgu
 vNEYOIBUksFoTsrb3WSjly818eW35lOt5KsutYhbb9D9tFhy4J5NSNKSGBM/vVEb6eJzKkW3cL
 L8JBAnYI+RGiEELtCpFtSfUb8L3CNWIZK0d0Ly5QHJH6DuBoHuE3q5Ak1qHsx5oR5g74UH2CNO
 IKFyIgTRYcDsCfwjR/tkjsBEioY9WOZPs31+s6/oFSHt1OQICAAA=
X-Change-ID: 20251203-xarray-entry-send-00230f0744e6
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
 Philipp Stanner <phasta@kernel.org>, Sashiko <sashiko-bot@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9663; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=FbzYXZIQXGSTm84cm3qKm6cfpV55OUdkArjrwbUt2s0=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrFsWLNVz9oPTtND+LjXdka8rZXpMvQxzvMsxyb
 Nnq7b6y2i+JAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxbFiwAKCRD6UCkIqsW9
 0HjuEACmleWstlFofN6DCGBu1F3qt3CDeYzev0uLR4JH0dz1i8a5tBvrBcNOjcG32RCdOBV4YLh
 BNco7vfIqsfRhBjD79/ttnLIqvjKZ4L1ZkBdOlgZaYcRk7A/yVojTM15bkKAcF51S6tS1Ejfy36
 4o7oeR8GlCo8VsuUQiaBzDP1PMRCzc9mdSvR30Gmp/xXeUnmwDICIb54GrJ2brsDbwZ8/Cihlrl
 b816rMgs/L1d8JPv8U3/6A8UJEJ2WHcTUn9I1Me12K+ywQBbA42Sn4J6Yem4pKyI0OGs8dobl5U
 Ra2MMRKD3ypo5ozChGEzHfbeeC+r7ndrQXVmPdOmZQ14VMLmGOZu0Yt2vd8inL2i4C9Bwh9zqVu
 rRP+7mJ0LiBLukcLEP0+OchAzo53OS2w7c0C0dnd+JM0+fwbTOhsskGGJRpCOMAgFhqNxnt4cMN
 VWg63+0TG2pWaIqIlVc8JlqDXnkbMJclbCjrKuBvD74eZyZYITkrE3kYasyHfyCqW7Ti43awm/9
 /zQlYERGLzJ+zOZw1JARt941vDZaU4TglYKfPlG6ZP00EBs/Hk3KECAd6rLs6r4nMJh4wMCx0AT
 I6j/ZpNsEb/76u7hyUURvq1uJbMPvmZVvPLI485JVrC3iQhCae/TXIoYYSud24Oc9nYi1wSm13O
 MT7MUkovPMhvWdw==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Stat-Signature: 5ur33ytfc3wc13b7gusbz8mpbio3obr9
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3B9C64000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1796654530-612759
X-HE-Meta: U2FsdGVkX18bssppaGMpr2b6rXdKTffseFpSXHUbv8qjbWykDY6jqRj3SaGVZjG0ozUpSkIAyIaKR5LG5RVf6AZO8b6JV5dIBoVcFtAAwgrAyr6Oy3IgQaESYVbu2zxCURX77/7ErEJJ2F+jgWMTeYz7dcvLZDxz7luuT6L0qP4cDZSSWEzTLiDmqpRIcqbET+AcAFKOFA52IouAoBjV3wU64pQUnRJQc8v5EbNJn51sWf3XKDbuKev9EWTunN7OTt+sz9TcBFgfSISroco494l6Tle46Rv5XQB02xqPQIZeUokxGQu97/4w3kLMJae53eQUQEMo+NEnktGCSVw73ND5faaNluDrCW/iMcqAtd1oQ7TZeRQXCOiR+4lnhLX2KiX5OV/Q60g5QHd64K9+wKXAuYE1HD0CP/LpcCtulfO6Nw4nWfRcex5tq4rzrYYv1KFL4e9iKUzW1uy+/4vQeqSxbJ06SUKp6K4OBgsD14+H0E3GuG6zQ9M7mWnN9ga/tp1JUSZBnoWh4Zw6jUi/Bzdr2v6M/rKQ5IvD3t+z+Rk2dck2Ad0Mm74gq2whbSXzewnpz9ljldTvZhzPSiQQZT967O/7yb9BqVaAouoZdjhX20byX7vRZ0EPpW3fqP7G3YdGFo5sQnReiNnfODMjsDSgMuQzCL45EhNeV5iKFKDzBcdROcuHbkC1F+4vvgUalQrSl3v6p0yhmfAxG6Ew1jWMbK3rsIe2M6oJ/1bCPbBAAzrAVG+GXfC9TtHlK2YaAZ2Ej9JQskAZGuFXH4SX3fi8wnip1G+9Qv4MOXUKO1C4NaZx5daws2gUjALg3/zfS1NtVw6wQ+OvVHV93D7m9S7bKl6KDtuXIryFRCR82ScqxWv8YbeBRrW0cMnKlGGw+YhIrYhEPD6VLq9EtPj2c4ZFHvG88YrYg7FsDiryCARhhbjNQ0dU9JitULH/sflcNwuJfHfNTwbOfUv05Rs
 /Yeoxqze
 rRnRCuxDh+sytC6+wNR0nJYZ9IykzOtAr2KJcL5tw4q7V9IcyqbIAqHDDOpewj3G4Wi3unwaaQkDhyr8ZgMcdon8TBsA8nspy5FnzXr1yWs7AAQiQoNttaoMQnViprvisufKB2TC+gucTKP1sV6WYZ6XguyOwMDJD4JrGV9D0/AEp3Qtb+wv3AJrqALzPfQM/WePz0jkBF/UvegziIQcKSKY2D5LNza8kgg899fHQYQ34fx1pd2YWJeb5fCJsFqKB4GxLT0t5VBouSzRzveC6Zm4VSV95KnfRjUGmZNwsAfgW024hh054w0e34ldgcjmi0i5iz67xCS180pQj3R+BrGKRdWeBduWqBTbnGi4mcXaSpTsU4cCwv0MxPdn/mx0LcCe/hVoT/xpndV7bAW8f00KmoLI75tW4T2WN6YDffa+zxB9/Micu2mVuGdYufW1nNyfhjPkBtHoghUYNfGNobHaxca5hScR4g790pV7CDzxXY12MZgyhTLWFLaD+1KG60wEjINgrbtcyc2ngQfY7+WVIw7ubZCAHbsHH6tiLY2bNWVY0jpKt1hrojg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series adds an entry API with preloading to the Rust XArray
abstractions, along with the sheaf abstractions that preloading builds on.

 - Patch 1 moves two static C helper functions to the xarray header so
   that they can be called from Rust helpers.

 - Patch 2 adds an abstraction for the C `xa_state` structure and uses
   it in `xarray::Guard::load`, removing an unnecessary rcu lock. This
   is a prerequisite for all the subsequent patches.

 - Patch 3 is a simplifying refactor of `xarray::Guard::load`.

 - Patch 4 adds two new methods for finding items with keys that are larger
   than a given integer.

 - Patch 5 adds an entry API.

 - Patches 6-7 add abstractions for sheaf-based object caches to the
   `alloc` module.

 - Patch 8 enables sheaf support for the xarray kmem_cache.

 - Patch 9 adds preloading to the new entry API.

 - Patch 10 documents that `Guard::store` may temporarily drop the
   xarray lock.

The feature additions in this series are dependencies for the rust null
block driver, most of which is still downstream.

Best regards,
Andreas

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
Changes in v7:
- Rebase on xarray-next and drop the two patches that were applied there.
- Create the arrays in the examples with `new_xarray!`.
- Move the sheaf abstractions to the `alloc` module (Danilo).
- Replace `Deref` and `DerefMut` on `OccupiedEntry` with `get` and
  `get_mut`, which borrow for the lifetime of the entry borrow and work for
  any `ForeignOwnable` (Sashiko).
- Keep the walked `XArrayState` in the entry returned by `Guard::entry`
  (Sashiko).
- Fix the documented failure condition of `VacantEntry::insert` and
  `VacantEntry::insert_entry`, and the documentation of
  `OccupiedEntry::swap` (Sashiko).
- Do not mention `Guard::insert_entry` in the entry API commit message
  (Sashiko).
- Allocate from sheaves through the `kmem_cache_alloc_from_sheaf()` macro
  so allocation profiling hooks run (Sashiko).
- Use `pin_init::raw_init` in `Sheaf::alloc` (Sashiko).
- Carry the cache mode in `SBox`, so `SBox::into_ptr` and
  `SBox::static_from_ptr` are only available for static caches (Sashiko).
- Take a `&'static KMemCache<T>` in `SBox::static_from_ptr`, and document
  the `CacheRef` invariant where it is established (Sashiko).
- Add missing `#[inline]` annotations to small sheaf functions (Sashiko).
- Use the vertical import style in the sheaf module (Sashiko).
- Link to v6: https://msgid.link/20261120-xarray-entry-send-v6-0-1f69d7385f70@kernel.org

Changes in v6:
- Rebase on v7.4-rc2.
- Assert pointer alignment when inserting through the entry API (Sashiko).
- Correct the documentation of the sheaf capacity: the requested capacity
  is a minimum, and requesting a larger sheaf yields an oversize sheaf
  rather than a warning (Vlastimil, Sashiko).
- Describe static and dynamic caches by whether they are destroyed, rather
  than by the language creating them, in the sheaf documentation and commit
  message (Vlastimil).
- Document that dropping a `Sheaf` never destroys its cache (Sashiko).
- Document the reference counting done when allocating from a dynamic cache
  (Sashiko).
- Merge the two identical `Sheaf::alloc` implementations.
- Add missing `#[inline]` annotations to small forwarding functions
  (Sashiko).
- Move the trailing empty comment to the last item of the import list and
  mention the `crate` to `kernel` change in the commit message (Sashiko).
- Remove the `drop` call from the `Entry::is_occupied` example until `Drop`
  is implemented for `XArrayState`, to keep each patch clippy clean.
- Link to v5: https://msgid.link/20260902-xarray-entry-send-v5-0-d18adae40708@kernel.org

Changes in v5:
- Rebase on v7.2.
- Update the cover letter.
- Adapt the entry API to the new lifetime bounds on `ForeignOwnable::Borrowed` and `ForeignOwnable::BorrowedMut`.
- Squash the `xas_load` conversion into the `XArrayState` patch (Tamir).
- Replace the `GuardRef` trait with a `Deref` bound on `XArrayState` (Tamir).
- Filter internal `XA_ZERO_ENTRY` entries in `XArrayState::load` and `load_next` (Sashiko).
- Add a new patch moving `xas_result()` and `xa_zero_to_null()` to the xarray header instead of duplicating them in the Rust helpers (Tamir).
- Require an exclusive guard reference for `XArrayState::insert`.
- Add `XArrayState::replace` and `XArrayState::restart_at` helpers and use them in the entry code (Daniel).
- Clear `XA_FREE_MARK` when inserting through the entry API (Sashiko).
- Reset the `xa_state` cursor before retrying a failed store in `XArrayState::insert` (Sashiko).
- Check for NULL before running the object initializer in `Sheaf::alloc` (Sashiko).
- Set cache object alignment to the alignment of `T` in `KMemCacheHandle::new` (Sashiko).
- Restrict the `SBox` raw pointer round trip to static caches (Sashiko).
- Implement `Send` and `Sync` for the sheaf types and `Send` for `XArrayNode` where sound (Sashiko).
- Add `#[repr(transparent)]` to `XArrayNode` (Sashiko).
- Document that dropping the last `KMemCacheHandle` reference may sleep (Sashiko).
- Add a new patch documenting that `Guard::store` may temporarily drop the lock (Sashiko).
- Import `kernel::fmt` in the `StoreError` `Debug` implementation (Tamir).
- Add the `__rust_helper` attribute to the new C helpers (Sashiko).
- Add `#[inline]` to small forwarding functions in the xarray and sheaf abstractions (Sashiko).
- Fix the SAFETY comment in `OccupiedEntry::insert` (Sashiko).
- Fix the `KMemCacheInit::init` documentation (Sashiko).
- Update the `Guard::load` simplification commit message to note it establishes the untyped pointer style for the rest of the series (Tamir).
- Remove a stray blank line in `Guard::get_mut` (Tamir).
- Expand the entry API commit message to describe and motivate the added API surface (Tamir).
- Collect Daniel's Reviewed-by tags. The tag for the `XArrayState` patch is dropped due to substantial rework of the patch.
- Link to v4: https://msgid.link/20260604-xarray-entry-send-v4-0-965f6028790e@kernel.org

Changes in v4:
- Rebase on v7.1-rc2.
- Drop `contains_index` patch (Tamir).
- Use `kernel::fmt::*` rather than `core::fmt::*` (Tamir).
- Add `into_guard` to `VacantEntry` and `OccupiedEntry` for releasing the entry borrow while keeping the lock guard (Alice).
- Refactor `XArrayState` over a new `GuardRef` trait to support both `&Guard` and `&mut Guard` borrows.
- Improve the `XArrayState` type invariant and update SAFETY comments.
- Document the `(size_t)XAS_RESTART` cast in `bindings_helper.h` (Tamir).
- Use GFP_ATOMIC when allocating under spinlock in the examples.
- Link to v3: https://msgid.link/20260209-xarray-entry-send-v3-0-f777c65b8ae2@kernel.org

Changes in v3:
- Fix a misconception about sheaf availablility under `CONFIG_SLUB_TINY` and `CONFIG_SLUB_DEBUG`.
- Add missing patch to enable sheaf support in xarray kmem_cache.
- Update commit messages for last 3 patches.
- Link to v2: https://msgid.link/20260206-xarray-entry-send-v2-0-91c41673fd30@kernel.org

Changes in v2:
- Rebase on v6.19-rc8.
- Update the cover letter.
- Implement preloading with sheafs.
- Investigate generating RUST_CONST_HELPER_XAS_RESTART as pointer -> Not possible.
- Correct wording of commit message for patch "rust: xarray: use `xas_load` instead of `xa_load` in `Guard::load`".
- Correct wording of commit message for patch "rust: xarray: add `find_next` and `find_next_mut`".
- Remove last patch (lockdep static key fix) from series, to be sent separately.
- Expand note on why store to occupied slot cannot fail.
- Change signature of `OccupiedEntry::swap` to match core::mem::swap.
- Move // NOTEs about storing NULL closer to relevant checks.
- Move `insert_internal` to `XArrayState`.
- Share logic between `find_next` and `find_next_entry`.
- Rename `XArray::get_entry` to `XArray::entry`.
- Make `load_next` a method on `XArrayState`.
- Move load logic to `XArrayState`.
- Use `PhantomData` to capture lifetime of `Guard` for `XArrayState`.
- Link to v1: https://lore.kernel.org/r/20251203-xarray-entry-send-v1-0-9e5ffd5e3cf0@kernel.org

---
Andreas Hindborg (10):
      xarray: move xas_result() and xa_zero_to_null() to the header
      rust: xarray: add `XArrayState`
      rust: xarray: simplify `Guard::load`
      rust: xarray: add `find_next` and `find_next_mut`
      rust: xarray: add entry API
      rust: alloc: add abstractions for allocating from a `sheaf`
      rust: alloc: sheaf: allow use of C initialized static caches
      xarray, radix-tree: enable sheaf support for kmem_cache
      rust: xarray: add preload API
      rust: xarray: document `Guard` lock drop semantics

 MAINTAINERS                     |   1 +
 include/linux/radix-tree.h      |   3 +
 include/linux/xarray.h          |  26 ++
 lib/radix-tree.c                |  19 +-
 lib/xarray.c                    |  12 -
 mm/slub.c                       |   4 +
 rust/bindings/bindings_helper.h |  11 +
 rust/helpers/slab.c             |   7 +
 rust/helpers/xarray.c           |  15 +
 rust/kernel/alloc.rs            |   1 +
 rust/kernel/alloc/sheaf.rs      | 790 ++++++++++++++++++++++++++++++++++++++++
 rust/kernel/xarray.rs           | 577 +++++++++++++++++++++++++++--
 rust/kernel/xarray/entry.rs     | 417 +++++++++++++++++++++
 13 files changed, 1837 insertions(+), 46 deletions(-)
---
base-commit: fe0612239662b50da2fb7b95409be1f3aa7a2f1f
change-id: 20251203-xarray-entry-send-00230f0744e6

Best regards,
--  
Andreas Hindborg <a.hindborg@kernel.org>



