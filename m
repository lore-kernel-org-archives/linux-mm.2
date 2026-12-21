Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A721606A691
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 10:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWXLl/He
Received: by kanga.kvack.org (Postfix)
	id 2908D6B05B3; Mon, 21 Dec 2026 05:06:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 267E56B05B5; Mon, 21 Dec 2026 05:06:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 090856B05B3; Mon, 21 Dec 2026 05:06:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CD20C6B05B3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:06:01 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 24FCD12139F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:05:58 +0000 (UTC)
X-FDA: 85567559196.08.D68C6A0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 431AC1C0015
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:05:56 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="jWXLl/He";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797847556;
	b=rnYZLA8cZ+1rONBc+bn5hpAfPNTJLU62nKgWZ+ALauuroPJ6mnbgDg37vNArLVcS7Nk266
	d4bdG1zt+JV997nvTJmz9DbRJPa05Kku4WrofGQX1tSKwUy5wtxZ3yVIM9eju01IQLDWJR
	GyKtQlVVtiW5SVI5XgKIIgx0cRBwo5I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797847556;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MdE6cFZnXoUfdNmHploth2Y+ZINQS6cDhiWZoYYHpNo=;
	b=cXuT5bZO8PDgYc+RIKS0PdXjA3Fpg9tM0/cU2kjSgvvsyhiyu44+FVbbF5H3K+2BeJQ8ah
	DkTGD6a1EWmfqqMdo6WYUo3k62BDZCQVFgyVcTgAQOVXj8eUzD+ns4FkVWIHo8gLbMps5N
	2DPXW2ul9I4C6yhsWRU0eF5QK6ggSE4=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="jWXLl/He";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B26C243D17;
	Mon, 21 Dec 2026 10:05:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742CF1F000DA;
	Mon, 21 Dec 2026 10:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847554;
	bh=MdE6cFZnXoUfdNmHploth2Y+ZINQS6cDhiWZoYYHpNo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jWXLl/He6zNIwxdi1OBq79BX4NaBf065CPd7pRjmW6Kbsda978HjklqxEVC5M3BFL
	 894NgrmgJs2C4e2y4SoKbZiFfOTOTeDQ4AHCyZJioTsfZrpnW3E/vtBan/fwQNJyEL
	 s5G81y3/XTSckq0Uw93NGUOGZ/XEuLpds9xNl9k1rtNFF4g61J0fv5N+SL1dSH6L11
	 mc4Qgrm8MQpWycC16NmlyFY+gmevrf46atfYwr4DDK++rVkw5+pIr/IvKDvt4F8lf4
	 JdtEcXCElLVhCX3I6fJ+G40OzDAcJSdif7GxdZiz81nhT/P4R6KOnf9NAE8zBYuVHr
	 Pdri9uJxtMnqA==
Message-ID: <sashiko-outbox-281418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/9] rust: xarray: add `find_next` and
 `find_next_mut`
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
 Rezki" <urezki@gmail.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Clark
 Williams" <clrkwllms@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>
Cc: linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, "Daniel Gomez" <da.gomez@kernel.org>, "Philipp
 Stanner" <phasta@kernel.org>, "Mukesh Kumar Chaurasiya" <mkchauras@gmail.com>, linux-kernel@vger.kernel.org
In-Reply-To: <20261220-xarray-entry-send-v8-4-c04255faf9f8@kernel.org>
References: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
 <20261220-xarray-entry-send-v8-4-c04255faf9f8@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 10:05:52 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 431AC1C0015
X-Stat-Signature: 7tpm3jrepsist8qnxtpngu3rezeb4hqk
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797847556-913467
X-HE-Meta: U2FsdGVkX19jN1fQ2N1KCKPtbkVQTsPPq/fiuYa49V2UMJMNQadFwPWfmNNv+ROYn7r9sJcBUgdBV2qFfD4LlDWLn6D6CWLS04MIf4F/ZKtBt71AIMRCf+cWFEBFkFtYkjLRj7xgVXpHEn/s2tKODcYcg7SND0cqsvOFmHd+kPRldTlUbdEjlzeiN0FSLZAX229aUKh0C1PRXwfhkaRx3vn3AJ511ETWa2cy9Z3UZwJdKc56JuUY7FGUo8tq9FbMxbDyP7cSv8n49J9ftE5CthvqnMP++yTEYRovyfQwnjgxYTwv57NDdiF7iMcWnnUlPkHwN5+Cj8heaqYKncSyGt1AJdxa6eHM121BHiO8BGwLew5S6HVktQvtWSTG9hth+wrXNgA3qnYekBPAeXTwXFnq5I77UZVd/pw4Ovr1X8C6KyZx958VMsHfAAVI8uhzkbqn5ALwlx91qP3fg/C6KIMvR69+bokutDqUBwwUlp2LOoalTz05/KRfsIux0quaBJUZHYhsXPR7BSQwsY5hqwe9k1oLz1fqNrjUZJ9UUR35VyVF/XXvwqxFjk7Z40pgxLhIxLW/wkOaLEPJpf3Bzll5DBWyN+izllYmXOmfZ6z6YhRVMmgatINYgpcYNBNfGu2Qge6QBBhaz9nxKqCvA7pae7cJ65AOrN4SfzMsY/BiSnhu7D0dMQD7h0QcHcirWWrGFciOqlePEIuvJYHvAytZ6kwSwcePwIaBgjPAGmqI15zfloHnDMmKScUwWiVO0pxfAYFeBLd05BBE0jTlsjMZsGrlsK6W9GQ2W+8O1P6n8bcnErGfxRoFuFGZiRblPuf74Zgp8ZQSPrsJWUqoLGW2isVTlfb21zpvV3kNbayxoFpH5gYORazcK8a8Mu0/bw00q2Z9jdxRjch5F+0jikHCUdO4vs2ciIhY03UJkSkYMVSb1QUbbTULdIaDTROxTywqNTN62f9mb4z0hiz
 TTGpnun7
 pyxQ3rTEz8mnabDKgKT4Vf1jXBX3d0js9Ki+Xd4+z8WqdTK8/3mD56w9zm+HLttLSJRYV+wa6+aGnqtkxGVlx1bejFs0CSfndC+uXQxCDgR93Oy7rQVD+m3fptWjEleptVPNCApKChqgTGcqTKBE758HI4BHqENfyf8wdQZ5uMvf8SXfyJOqUArEB70h1VV3GxnhRlwoPe2fPUYsXqo1lwWMS5pfn2yvVfMnh8DXt82bO3SGCvDL+8u7E0fFmnCmjcCb6c/qFm1n7jR4416Ef7mlyNdFKG8YX7xylhiiIStswoc7tPyBSDq35xp/6qX7PJEvPWiBATmEMxRZKljU4Dpmr7wZ/9y5DtIAwvDRfn79VqS7EY+V6qZ+4lo7NE++n/ANCGqPVmM5YXI+g2Loj3iNKktY64u+5z6JBZCzpD+t0u1l8zeym4lOt2HzWc5gQQJUhpi3kYiCGNPlhvUIsFVhKg/N8INfjX5WE0myXgdXLwsZV9YHRSb9sQU21NXoqugmbMOOiwbv/NlBou0ne6A25avXXCZGB8BxLSQIM5171urJRvgOD4b3znOW0o8QKnVa52msJirMdGvcqsW1tLaMss0eEcJRgp6QAMu2YoudKTVWVKbbEfVCncNk1KXO3ucDk6P6KCFSmoW/iI28nx8c0X3bv8SJNsqYhiMm5BqGlfyBkhDc3i6dTKBH08lAxCSErcQIh12HiFKDLs2NZVide4c95J2ObNNZsNahoBe/HILLeQe8yAns3POUXEWc/Wz364HAfOkz9MO4JO7kBVJxxr77ie4Q4wbihi9ID0lorOeVgdTW5i8o+ij++T+vT0ZcE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: xarray: missing inline attribute on
  XArrayState::load_next()
--

commit b8c08597646cd9bea910fdb0c316b3e23c14d3b5
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: xarray: add `find_next` and `find_next_mut`

This commit adds Guard::find_next() and Guard::find_next_mut() to locate the
next element in an XArray starting from a given index using xas_find().

> diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
> index 92483c4469e96..189ff34047f52 100644
> --- a/rust/kernel/xarray.rs
> +++ b/rust/kernel/xarray.rs

[ ... ]

> @@ -381,6 +466,30 @@ fn load(&mut self) -> Option<NonNull<c_void>> {
>          // SAFETY: `xa_zero_to_null` only inspects the value of `ptr`.
>          NonNull::new(unsafe { bindings::xa_zero_to_null(ptr) }.cast())
>      }
> +
> +    fn load_next(&mut self, max: usize) -> Option<(usize, NonNull<c_void=
>)> {
> +        loop {
> +            // SAFETY: `self.state` is a valid `xa_state` by the type in=
variant. By the same
> +            // invariant, `self.state.xa` aliases the xarray reachable t=
hrough `self.guard`,
> +            // whose lock we hold.
> +            let ptr =3D unsafe { bindings::xas_find(&raw mut self.state,=
 max) };
> +            if ptr.is_null() {
> +                break None;
> +            }
> +
> +            // Unlike the normal API, `xas_find` does not filter out int=
ernal entries. Arrays
> +            // created with [`AllocKind::Alloc1`] store `XA_ZERO_ENTRY` =
at index 0 when they
> +            // are expanded from empty. Skip zero entries and continue t=
he search, like the
> +            // `xas_retry` loop in `xa_find` does. Retry entries cannot =
be observed here
> +            // because they require concurrent modification of the array=
, and we hold the
> +            // lock.
> +            //
> +            // SAFETY: `xa_zero_to_null` only inspects the value of `ptr=
`.
> +            if let Some(ptr) =3D NonNull::new(unsafe { bindings::xa_zero=
_to_null(ptr) }) {
> +                break Some((self.state.xa_index, ptr));
> +            }
> +        }
> +    }

[Severity: Low]
Should XArrayState::load_next() be marked #[inline]?

Small helpers in the kernel crate that forward to C binding calls are
conventionally annotated with #[inline], matching XArrayState::new(),
XArrayState::load(), and Guard::load_next() here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-xarray-ent=
ry-send-v8-0-c04255faf9f8@kernel.org?part=3D4

