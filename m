Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4336606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1/0U+sb
Received: by kanga.kvack.org (Postfix)
	id E0E3D6B05B3; Tue,  8 Dec 2026 09:43:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE5D26B05B4; Tue,  8 Dec 2026 09:43:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFB316B05B5; Tue,  8 Dec 2026 09:43:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A51296B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:43:28 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3891B1C4709
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:43:28 +0000 (UTC)
X-FDA: 85521084096.30.CCEFE40
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 6910D1A001E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:43:26 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="O1/0U+sb";
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741006;
	b=NytJ0uZ4xV5qP5mV8p1q9ODXTi4LMV9fD+JWbj0qnzctwr9WTeJDP1rHiZav06M8WhJdZ+
	A/kiIZYLAM5BYVnTXbNggket4uNa2QyMTJURJY7XlUitFX/wxmNg4HMBbfAJGLufVwbTD9
	ZUPS7UuCoagOMNNJbQUPAsjOX3/Hj3M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741006;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7fqoD7PYX1SffjNZjwcScs31vbNmCZnupOauhw19C+I=;
	b=doBla14da7TcaXGtWNgKpt3tblTXZvJHNFGz66LEh2pKnZXSnE6x/Oef2mrcXd9mgDq/aE
	TMHPWFol6b4QZH9eshyEPZEZNLnYvIp3TZUkD1VLHJIzx8ErJEZNkLDWav0JZRagSDUYKx
	jAZBjRU9vyoOFmRcfNX4n6y4QJsxPaY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="O1/0U+sb";
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0CE7D61CE7;
	Tue,  8 Dec 2026 14:43:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCE1A1F0092B;
	Tue,  8 Dec 2026 14:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741005;
	bh=7fqoD7PYX1SffjNZjwcScs31vbNmCZnupOauhw19C+I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O1/0U+sbl2JlMOz6H4BCXSQ1tADEE2KqNQT51caGkzUYwZVU+/mwH8+fHzq2hqgd3
	 v2QH29KWj52u4QjsulNvlF2t5Vz7j7U9BCO+qGyR97CqGiEcp02o3uoi0oYtNJQ/nt
	 wWiT6LGywtpiq6DXWwcUkCfRUEny1Aj7vF50V5LCwbDFCKbLzS15pR+K6FzUPdDlEI
	 tgsCUcsiAElCtXbwuYaNxQMghIgHLjC391MG7CCTh+nv9y9pqfng+/444f+zCkTvs9
	 zeWrvf+zmCcp44qX4HIyvY4z//iFErSbYJo29tuT6wx3T0A/OyeS1Y7rCcIcgGakRH
	 YZM8aKK/rydEw==
Message-ID: <sashiko-outbox-256781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 05/10] rust: xarray: add entry API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Hindborg" <a.hindborg@kernel.org>, "Tamir Duberstein" <tamird@kernel.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "Matthew Wilcox" <willy@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Uladzislau
 Rezki" <urezki@gmail.com>
Cc: linux-mm@kvack.org
In-Reply-To: <20261207-xarray-entry-send-v7-5-a49dd24aa827@kernel.org>
References: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
 <20261207-xarray-entry-send-v7-5-a49dd24aa827@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:43:24 +0000
X-Stat-Signature: nme46ry4k6whudkxq69dooozu93dncma
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6910D1A001E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796741006-454379
X-HE-Meta: U2FsdGVkX1+fiCFizen9l/Rsitx0LUccrwpxj3M0ZRgSko2Ir2rtPtNDHvSH9qqrz+erOGDy3/1dN3nzBicHR8Hu0voHwDQ2AgEGl81hPs7ThPE54Wu/RWSpkteK6ALazJUzGkP98eUVdFJn9gpvyh9DsTxN31Te2z/idJW8P24P0fZe/ckdR/WOkCR5vqZ6SQaz91+596xg3aboOqgwIufnHvbh9vmh2tqcGjIuXXBoWcmJNkCJB+7H06Dz6McdoA2vVDu/a/vd/eF8Rt3CGScu2jvrOGWz5yH2AWrHt7t/CyLZByqHm37YDqD8GYUWdPjHx1nhziTUqhDIAFZdCDYZHYfdo1MdRfGaYskT61dibPlXUIzU8tpG395RZAIpA7Ob3oyn3ZN3e2tEHa/zQlSsxDRt6RYL8fSdYQ3KXG+QYr8wwjJyQmmExtVcQes2hejhhETC8LfuCSeZIZV+cQrnFSSPq2lMNlkiuaEq6dvbmW4H8FAfrbtyG8mwwzOcmVBR+07G1AoOxDVSZuICb93w9sent6OMjDI8Adf6Hpa0cyQSq6kUwAZV8zT8xUYDEv0NXyxTeqlTzCaUvqW+WooObuMN6HuwAKJ7oJo1JuEZnhvINpuIQslBceIwJNrDknZZ9FinG84BMHpoZq5bfAqBa9A0QWcLtFcBJtTO1fNDVE/Yy1nlH3YGlAthzPecyGSdmrT3NkSuMSb+6FRhUeVjuPsZYyNb/OldfF8NiGp9fbv6nh9scvDV6YM2qpxBTO0w/5AKgMSLcayhXMVx7TVhyz7ifkQE1qdCo/5eeXKKX7FFkqj2/RRFSwCmhRUNe8pJqp9pe4QaYUe5lhuKmTpvvSNzMOcbTyMFdtjpc51oS5OxtNCG8wiFGWaoxAHZWadnddoGsY7DqG4VOeuAalJqAjqNEAGGg70g6HQNkOffjLmfPrQQUFWV2JA63LqxeVC1+E95EgRT9H/JYtM
 oQL3mOAq
 IyxGJBaK4nZfMrU8Q7kCuOJraj1y7WoqDT1BPVE+SmXavxq0dMTdl3P5qMniYPFxF1QnImT1Cr1JGu3pJzRE6/vPnAKpIRjRCJhYfIl0JsGTNfUkojnwuXARhgm1ISIM0/1sXHWTo3RWooFYnYXRE30IwA2HjHd773FPchSfODEUxNkManZVyEs9DclMfzkK1B50oJN3Yfa7xAzi4R7djQUUDPzDVdDPe2cYphiNUsifjpy4V/DGoU3K+hvAf6VTEWC4Vedjn028VqpJLvOzZSDPSFCKbrZbn4krDX12wS73tLpKVlV+tuudCzEgizQkzulz3wmZJGyCJfBlvRRIPZd7vAbuH2iFmBo6IavFXTIoFoymF/gRfRle2UhJiE0r0IwOHbBITwq6E5TP1NMU9EbAAutjZE4BvP7cJV/RUI63hSFg/TQtgPZJ9fme5Ygaa4mhjNro8ZiGaqnZqZCdE1f6fS4fswjX1UKPuVcx/UWDM16o3Lzo6OlLM/TsrZXXRrmj2z8d1GoGJfxBiLUsZCF49MC4HXp9+QhSMjDyxypTtw/B4SrecdyWEN6NMdgq6B1tBuR/pkTnnUQI7IJgO0+vlk8o7amlGwV8WLAPd1ejHAOJZyGjS9vfwGdpsPg5logK+aRfll7BHWm3l6BUsfZ6fOOm7Qm+rUGTwBoq1N/x56kBQSHPi7IPcjm3hp2WImtBpIyWPuN0s3qbLzpcoikIt/Zb7/rFnYPpd3FTWUFtYgALVlWWyx4f9eG7Ki2UbwK9vQMTwlrgq/8I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] rust: xarray: unnecessary rust_helper_xas_result() helper in
  replace()
- [Low] rust: xarray: missing #[inline] on small entry abstraction
  wrappers
- [Low] rust: xarray: OccupiedEntry lacks invariants docs and exposes
  fields
--

commit 8a13db9ba6d377d57a7072b70e085b75fe56404b
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: xarray: add entry API

This commit adds an Entry API (Entry, VacantEntry, OccupiedEntry) and
next-entry lookup methods to the Rust XArray abstraction, backed by the
C xas_* state API and new helpers in rust/helpers/xarray.c.

> diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
> index 414be00e0914b..66b20f3f9710d 100644
> --- a/rust/kernel/xarray.rs
> +++ b/rust/kernel/xarray.rs

[ ... ]

> @@ -273,6 +279,38 @@ pub fn get_mut(&mut self, index: usize) -> Option<T:=
:BorrowedMut<'_>> {

[ ... ]

> +    pub fn entry<'b>(&'b mut self, index: usize) -> Entry<'a, 'b, T> {
> +        // Keep the walked state in the entry, so that operations on the=
 entry
> +        // do not walk the tree again.
> +        let mut state =3D XArrayState::new(self, index);
> +        match state.load() {
> +            None =3D> Entry::Vacant(VacantEntry::new(state)),
> +            Some(ptr) =3D> Entry::Occupied(OccupiedEntry::new(state, ptr=
)),
> +        }
> +    }

[Severity: Low]
Should Guard::entry() and the other small entry wrappers be marked
#[inline]?

Sibling methods like Guard::get() and Guard::find_next() carry #[inline]
for cross-crate inlining.  The other new helpers here that omit it are
Guard::find_next_entry(), Guard::find_next_entry_circular(), and
XArrayState's restart_at(), replace(), and insert().

In rust/kernel/xarray/entry.rs, VacantEntry::insert(),
VacantEntry::insert_entry(), OccupiedEntry::remove(), and
OccupiedEntry::insert() also omit #[inline].

[ ... ]

> @@ -487,8 +581,88 @@ fn load_next(&mut self, max: usize) -> Option<(usize=
, NonNull<c_void>)> {

[ ... ]

> +    fn replace(&mut self, new: *mut c_void) -> *mut c_void {
> +        // SAFETY: `self.state` is a valid `xa_state` by the type invari=
ant. By the same
> +        // invariant, `self.state.xa` aliases the xarray reachable throu=
gh `self.guard`, whose
> +        // lock we hold.
> +        let old =3D unsafe {
> +            bindings::xas_result(
> +                &raw mut self.state,
> +                bindings::xa_zero_to_null(bindings::xas_store(&raw mut s=
elf.state, new)),
> +            )
> +        };
> +
> +        // SAFETY: `old` is a valid return value from `xas_result`.
> +        let errno =3D unsafe { bindings::xa_err(old) };
> +
> +        // NOTE: Storing to an occupied slot never fails. This is by des=
ign of
> +        // the xarray data structure. If a slot is occupied, a store is a
> +        // simple pointer swap.
> +        debug_assert!(errno =3D=3D 0);
> +
> +        old
> +    }

[Severity: Low]
Is rust_helper_xas_result() needed here when XArrayState::status() already
wraps xas_error()?

replace() packs xas_error() into old via xas_result() and unpacks it with
xa_err() solely for debug_assert!(errno =3D=3D 0), and rust_helper_xas_resu=
lt()
has no other callers.

Calling bindings::xas_store() directly and checking
debug_assert!(self.status().is_ok()) drops the extra C helper and avoids
redundant xas_result(), xa_zero_to_null(), and xa_err() calls in non-debug
builds.

[ ... ]

> diff --git a/rust/kernel/xarray/entry.rs b/rust/kernel/xarray/entry.rs
> new file mode 100644
> index 0000000000000..55edf576ccab4
> --- /dev/null
> +++ b/rust/kernel/xarray/entry.rs
> @@ -0,0 +1,405 @@

[ ... ]

> +/// A view into an occupied entry in an XArray.
> +pub struct OccupiedEntry<'a, 'b, T: ForeignOwnable> {
> +    pub(crate) state: XArrayState<&'b mut Guard<'a, T>>,
> +    pub(crate) ptr: NonNull<c_void>,
> +}

[Severity: Low]
Should OccupiedEntry document its safety invariants and keep state and ptr
private?

remove(), insert(), into_mut(), get(), and get_mut() rely on self.ptr
coming from T::into_foreign() and self.state pointing to that occupied slot
in self.state.guard.  Unlike XArray and XArrayState, OccupiedEntry has no
# Invariants section or // INVARIANT: comments at construction sites.

Marking both fields pub(crate) also widens the safety boundary to the
entire kernel crate and lets Guard::find_next_entry(),
Guard::find_next_entry_circular(), and VacantEntry::insert_entry() bypass
OccupiedEntry::new().  Making them private keeps the boundary local.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-xarray-ent=
ry-send-v7-0-a49dd24aa827@kernel.org?part=3D5

