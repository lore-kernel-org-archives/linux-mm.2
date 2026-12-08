Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 856E0606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ez9NDgUP
Received: by kanga.kvack.org (Postfix)
	id DE6C66B05BB; Tue,  8 Dec 2026 09:43:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D97386B05BC; Tue,  8 Dec 2026 09:43:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C88256B05BD; Tue,  8 Dec 2026 09:43:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9E3676B05BB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:43:39 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3420780C7C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:43:38 +0000 (UTC)
X-FDA: 85521084516.09.1A8ABB2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 918B24000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:43:36 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ez9NDgUP;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741016;
	b=hSh1EqMQV+1znlnKjlE/pFL596l2g/TBchJj4vi4GR6KI0hHjmAcZTrGEzL8C5t4sM1YSC
	XxpxbTuEjjYvyfrefMe47Rbisyneo4rA1VoEnKul/86Ts8nq+virCRHR3a/8qGdDnaOPlD
	U0Un38XR+j2iqc/4l3iqddNz3Hbjk4o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741016;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+EEciSJvW5urBBPhcgTTa/HSBwqp3gxlSoyPbWwVCk8=;
	b=qgO5RkbIzF4AZ3FshVf8LnbShBULtmFFcPlapMQmTdldJQZ+DHw2DatTWsMRA0zKtZcJci
	f5D2flNtm+5gB41dos1B65Q7cQ7JqY/MQEiP3Mhdo4ZmMKSlnd3EFcMqvVF61uhui+Kl6S
	okpp+c9tN9w0/xZ2IA7z6wGsytt6sn4=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ez9NDgUP;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3105161154;
	Tue,  8 Dec 2026 14:43:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB05F1F0092B;
	Tue,  8 Dec 2026 14:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741015;
	bh=+EEciSJvW5urBBPhcgTTa/HSBwqp3gxlSoyPbWwVCk8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ez9NDgUPzBvCavbsDnY0zOCCEqWhsU7sQ+VXbuqFYOa/cdmhA2pwAEhQBQB3+gS3M
	 BgrGgnNbMY9CAOwdSA/BwWSsN0rY4S3/pXMTV+NHiEx8T4v1CEqy0h6/SbqzMMcow6
	 /sNSFUg3htNbMGUb8ibVzZM86xrYpOAmXvMfdH5t8p8gjPgGzXQZNXcwqmX8U2aOps
	 w9JrhsmTJslreV0M4O2qGmgz4DLHthFLkLrKDuIaUvUMjg2L1gbrCrXT6h+qN+y4pt
	 Omms+pRTQARTH+K0chnUXaW6WkRww4Jx18fBvzRvkQwV9kV/NljOFCS7FDI9Zful6O
	 uolkengJXB7Gw==
Message-ID: <sashiko-outbox-256786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 10/10] rust: xarray: document `Guard` lock drop
 semantics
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
In-Reply-To: <20261207-xarray-entry-send-v7-10-a49dd24aa827@kernel.org>
References: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
 <20261207-xarray-entry-send-v7-10-a49dd24aa827@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:43:34 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 918B24000F
X-Stat-Signature: qcqnei19b734nskk4y4rwndg88oq7u49
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796741016-441582
X-HE-Meta: U2FsdGVkX1/WXNyfQs/Tbw4kpdFWaU2KY4sanBPs9weEUFv7CcYYkQFtt2Sh8WyfiL1ajoKJFSW5kew4p8x0gibZkBJcn7B7dbgOYpi50hZtg9kaM2N899l5M2+c1NpQtx7QjMuhR3uZ+OGY+KZ3iPLiBNI66A06BNv8FGwjRyoQeEaqTzVFMhB7gkyUp06DNCBZVtnA/VqQnju4yed1RVEggUog2PE4B3jBUVegpZbhx44wZW4GbrC+anrAXsR/vUUgeFJj6bPT1O3vKXanV0Ym1CrDE2TzCOLdUSSeIhmzxov4zsqw3mTJj4BG8xowx8wpzRK7mgEzEHRNzDuvcZfVthk5KIc5ISMwBK1o1ucWHEWt2XDvO0MOcTgkb2ITAYIVVQcgK1B+gI4B3XMK8e7aObQZ8VWcVG1bWjivtzheaHvvzAMoJTuxXR9WNZF9c/vReZYCrF5MGtciTockC2VaWQ5Y8vZHObgBbXho916B8bMQhWV0swYeN5m54jlhOOxYXVGnqaCWYyTC+fwosTlyxJ0JV04z8J4Rle5jxFPSHlHnZlAOIlYntRU34KZZlmkm53Z5bPUGsl619KShmfQeNswDuy+pOcDHsNwqaxkrMLu8yxMw6ff5B+85GJH/75vxprXe6v2ZwzncLotRis2kPFa+/g/dOfo/wYhrCUTB8Dr/yNFHDhP17kCYR0h8rnNS9RAHlsZTo4jGJsULXdwEWFIxSszj+5IXoBaWEv5j13FzeJzrFIUIpIbD+VvDfIfdhETCgyIRFWf0n5OoawkJhP34zeFnE32RsraYOXwZGT4pejq1/daFxUQwFtMC6XWOcBmLAnnTpdUme6RD5AJqGrOerdAyNXZd5e+Ob7WLm9eovqDHum1Eq1ep904Tz3g+T3B/eVldKXQ69mB6FG+Jb58LciOFjHzxbiCel3kjKr4aMwhe+hlUnYFC7jvPs899owvJY7iL/D6SwkZ
 C3iCVKmq
 52FNyEmYnkwl3/NC6wtErsf9FLeeiGAV2WYD5IVRqZImSm4RepZwdBVpyk5ug29S18N3LE5lormem/VD9rGDM+jUXuQYKwrvDclAtuGmEUYegyzAoLvx+0DTYgxMCmgyHNwA9sGNntfS3LK3FvmLHUUBnZu/86zQ2H6dho8Nnqfh/JEPYiuqiZhrXvXinjFG7Wo2d0jYhpOpOOucS+bdwY18/oWreI7vZaTt1EpLquD4JbYxHbmDlIYwiM9QboFMeMtDp8ZIOvyFCZ8KORz6BlT5vRL+FvTaZtfgAOA5TEx3/6UT/V/obQIBrv48FiBnJBk5yepHMVObz23rBE5tHOs6IMZ5Y9RSNtomJLydl4kF89i/0IilKHF+hYnfvNsnFAFHNcyngnPKffb5DhYlBA6luIUgUj4w3lPN0gFEotSFzXtNA0AjlQyGhq8RwycyInPWfPJCwQFOy0BHMmGogIbPH53D1viQIx4YZ6BV3/u+jnXMg/NIx8uu1miwiei6E9rEB9s0iGIZE9wkDDUWg6EcVBtvh/oLPLdaYTikBU4WMvkatTioRMvH+gECRdBcTIWXAyAWaXCP4i+HBxzBGRInpSfnevs823JVynGgEdUHils2eBmcXQ0bzTqkusjn1AFtp+ygSKrTqGxjRm5Ln74qpJcUPOXL4XTqWbxvRFkbWkyjjTXSEmZeDBl5tTdq2e7rgF3etXd2lbR/kSOLTeGPQnMaNOSYlAW0+Nb3EJhd1y/IkZtGsuHHGRvJqV9/eeHlLXwwnsN+Kp8s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: xarray: Guard::store() doc recommends insert_entry()
  despite EBUSY
--

commit b89e6740817bbc5966f2b5819404d1bca6d4f875
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: xarray: document `Guard` lock drop semantics

This commit documents on Guard and Guard::store() that Guard::store() may
temporarily drop and reacquire the xarray lock when called with blocking
allocation flags, and points callers to the entry API with preallocated
memory.

> diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
> index 58206d615052f..032a707878bf1 100644
> --- a/rust/kernel/xarray.rs
> +++ b/rust/kernel/xarray.rs

[ ... ]

> @@ -518,7 +533,12 @@ pub fn remove(&mut self, index: usize) -> Option<T> {
> =20
>      /// Stores an element at the given index.
>      ///
> -    /// May drop the lock if needed to allocate memory, and then reacqui=
re it afterwards.
> +    /// If `gfp` contains blocking allocation flags, this method may dro=
p the
> +    /// lock to allocate memory and reacquire it afterwards. Other threa=
ds may
> +    /// lock and modify the array in that window, so callers must not re=
ly on
> +    /// this method being atomic with respect to other operations on the
> +    /// guard. To store without dropping the lock, use [`Guard::insert_e=
ntry`]
> +    /// with preallocated memory.
>      ///
>      /// On success, returns the element which was previously at the give=
n index.
>      ///

[Severity: Low]
Should this also point to Guard::entry(), or clarify that
Guard::insert_entry() only handles vacant slots?

Guard::store() inserts or overwrites an existing element, whereas
Guard::insert_entry() fails with EBUSY when the index is already
occupied.  Callers that need insert-or-replace semantics without
dropping the lock have to use Guard::entry() (matching on Occupied vs
Vacant with preallocated memory), as the Guard doc comment notes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-xarray-ent=
ry-send-v7-0-a49dd24aa827@kernel.org?part=3D10

