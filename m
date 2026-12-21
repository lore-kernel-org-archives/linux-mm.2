Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98812606A698
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 10:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2XLFYCy
Received: by kanga.kvack.org (Postfix)
	id AA63D6B05B2; Mon, 21 Dec 2026 05:06:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A7E046B05B3; Mon, 21 Dec 2026 05:06:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9948D6B05B4; Mon, 21 Dec 2026 05:06:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 73AAB6B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:06:00 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EA949813E6
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:05:59 +0000 (UTC)
X-FDA: 85567559238.30.CAE2F3E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 48BE7160009
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:05:58 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E2XLFYCy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797847558;
	b=ZbJ1HUGjOcfEB2wR0FSCoh3ZwIYlVvheYS5s0/H8CbNeDkC1EN/IZsPSa/8h6UQv/5KOsG
	ItBD1Hz9r7AmxDG61c74jlyKLWWdXqSwo/7zDhrylT9haslmDy4vk5dfHxSSKxJI+U10oC
	h03gRTkwxzzQaXaxdQ9Qy2eFwHV9ekA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797847558;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0fVsEhYsdVKypWoyAX4MRhYFKEITSTZ7HYw8pjB+mmk=;
	b=ev6+41XEcqF652CGN6NO3e99spnsS+/JO2VPnZqZbYidMrw4oE55eZwz7ZEnjsQ7t1+N1A
	wAY65DAn4QdbfwSId1pVGJO7BA+gPsGHJ/vJ3ktUcgh4hP7fNaUwn4iyoQIQmvMFF8+PYF
	TNFmP8MWkMcIUHjRl4j/xAETcjydH3E=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E2XLFYCy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 824B944E55;
	Mon, 21 Dec 2026 10:05:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19F5E1F000D9;
	Mon, 21 Dec 2026 10:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847557;
	bh=0fVsEhYsdVKypWoyAX4MRhYFKEITSTZ7HYw8pjB+mmk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E2XLFYCyFMnODhRDW29V+JTgxemuV7qmPWFIwle/jMbwOKsuWCzEhJgYfX5a1N5B2
	 IoufU5IPc/RLTMyNf9/iSWP3L1HNXllYqWY5I1LjUrI39VdQOr5ld7ATLWGwzS1DPT
	 +TmTr7iPesYDTnhoVU8JGEclAu15Kg/5kLk0qNgDAAKUcZvJ72ubNhZ7hsFEYMEqDh
	 hwZIu8+NRryzvp3gcrcfBXIjGrU0gtJP6cjk/kkuW2bZR2brPBylEpOFd82O0pUaYq
	 FRbs71h0BaKCeOxfYmoxNEEfkeXeTI0Zcomz6bAfoaOFRBPdLkk5BtcufKnXTiivgp
	 0IoTzBBhCN8vA==
Message-ID: <sashiko-outbox-281420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 6/9] rust: alloc: add abstractions for allocating
 from a `sheaf`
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
In-Reply-To: <20261220-xarray-entry-send-v8-6-c04255faf9f8@kernel.org>
References: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
 <20261220-xarray-entry-send-v8-6-c04255faf9f8@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 10:05:54 +0000
X-Stat-Signature: 16w6sukycec7i1676btwar8rbcwc5dts
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 48BE7160009
X-Rspamd-Server: rspam07
X-HE-Tag: 1797847558-6281
X-HE-Meta: U2FsdGVkX186cok05fcjO3I2xU92h2f2rR22IdmymgO1louusmjx7geX6viMeaZS+z08QlUVdOUGDrqFAlsYhfWyx4DEFTQsH94GcBpHoXUGzNOg81wUB6v0FcqBtFKkm2E4w7sfUctTu2chV8yKynoKML6OEUSZS5LA5XN2VRnG22V2msbpiP3BLVq6EKucRR7BDbcw4Nv1hySgEx3/xPkm68OHOKqsl+nhw+rfgOPmN4kAWRd1zPalMCm1YnPs0Dk2X9XmFzdU4QSJ64n3F8oG1JAACrfRy1kXr8IebpnSGMgZiImgAMDJrXa43WvYV29jgH2nRDYWBHdGa1332y4EElmDrzCvv84fX6rtE2QYJhKTdA8iG9OQ2d+7VKnt8c85Xa+UpocHz/Zm3L5vnM7iDanVZWJb/hvlU77caiskVgWi4FsWagpuhSbh7k6SZnAwEzJx8J/SvHTjgFKMGeafBTWJplhmGJP6urRFuuPl6Qn56bUpusqmGwVpy2audDn+OdcN0VUIiZyhqXKHj2c0bOZ+nAzjcTLmnvrRmhEkLgmSdV9klD4TbeAfFvoGd9ENDTqVLEKgGzSHsKpx64zs2zdPIYaxzNWEMIrmUfWzYNUHKSyGzxmKGRx36EB+EYYrHZgGwFCvsXGogLr2dg55VXw05VBBZ3pUFrEj8LsQSvdESNhDBiNiFS4uVACJzL+G9sbez4N7lI50k+C7rQFnSpPoOBhj+iLDFPv8xmsqZ9ULeUZRqeNLhIbEwDF4d9DHz5xbapNbwFTOBveM99HhSHxDoTQSD+9504Hht4s6J2ZlzoTKiRsJUz9Vro0rxTLjv+E+gLy4NJtgSmMLsX3H+6TPif4Irrd4E/FVzovJRneconjf/KckKTxMstjmxw+3hlKjlYbfOPpBjiZP3IWVEJKRDcBo4PG7dJzMg+86UaGSsRqRUvWQveJSfNdFVvNlRL/BuSB/C0GghrL
 SRRIek1w
 Ywlvp55hChvm0L9Vz944lZuqKWACEVDnklxu2sdGuLMiZDTZNA2JzUMyIVETSvgKB6lOpuYq0dw9S9zUsi5rcH1WkB2fOMQAmcYz/uqCh+M95CIl+3BEqoKjtAOoZUj6VMczTHpvDI/XvSNNFZMOUx7SfMJi7xrME4iwrkle507WxhoihbJkCjkdo7KQK2obDEaKxhL/ke6goPjXcZ+IJIcpGx55wP8Qgjf5D7lT3Dn8Owf44mVbF2TJZB2eBzBx4o0i4nUJAgAmZrqtPkmSTlaaBVb4I1QRWzz/TN5lcfaYe0kbJMeBKRxVJ1Y4XDRJHkRzYuVauC6Gg/ljc4IvTRFGRhBogv474EoKEZHdxS2Apo8CYmknXMNKCFHQFUaQK7NhbXnGq5hb8t+TQlQWICootsiZgaJLQmUIRhMuF/nxWi8VMZM5B4TolI+NBz3II8b9QQBMUOxc0orKrrfRQ1yLfbTBjpxa6cN4G/mSaDLLlSKgNCHkasBlVDRRSobbfOJHH01aLrdMZN87EDsRu2Poe+fKAu1n9ve1yUGx4UPWHzHos4HFV+vpFJcmCSBoy+XrHCe+qgsaFvAi+x0EEZu3RUNDhXvqPyOVbfTGZCduj5S+pP1l0+wWcX4Jz/2kAEh6QOPXrsfaKXFEJsM/5Aeq0w27COKcQ2RKXJ9K06B1lgrvuMB54OzdJlg8vwzsDk3rp8WUgLZb7mM/vnabI6J8fKVGCpXQOIjXUgWsIMWpqy2jNMbexzNybNZ9GmoGqfEUH+5NdukxhY6gUQBLMhn6nJg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] rust: alloc: safe sheaf APIs allow IRQ reentrancy into
  local_lock()
- [Low] rust: alloc: sheaf.rs multi-item imports do not follow vertical
  import style
--

commit 2598b6c9243b38e2ba71f8e920884d74819fc25e
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: alloc: add abstractions for allocating from a sheaf

This commit adds Rust abstractions for slub sheaves in
rust/kernel/alloc/sheaf.rs, introducing KMemCache, KMemCacheInit, Sheaf,
and SBox along with a C helper for kmem_cache_alloc_from_sheaf().

> diff --git a/rust/kernel/alloc/sheaf.rs b/rust/kernel/alloc/sheaf.rs
> new file mode 100644
> index 0000000000000..e337df7129893
> --- /dev/null
> +++ b/rust/kernel/alloc/sheaf.rs

[ ... ]

> +//! use kernel::alloc::sheaf::{KMemCache, KMemCacheInit};
> +//! use kernel::prelude::*;

[ ... ]

> +use kernel::prelude::*;
> +
> +use crate::sync::{Arc, ArcBorrow};

[Severity: Low]
This isn't a bug, but these multi-item imports use horizontal formatting
instead of the kernel vertical import style (one item per line with a
trailing // comment) from Documentation/rust/coding-guidelines.rst.
Later commit "rust: alloc: sheaf: allow use of C initialized static
caches" converts the crate::sync import to vertical style, while the
module doctest import remains horizontal.

[ ... ]

> +    #[inline]
> +    pub fn sheaf(
> +        self: ArcBorrow<'_, Self>,
> +        size: usize,
> +        gfp: kernel::alloc::Flags,
> +    ) -> Result<Sheaf<T>> {
> +        // SAFETY: `self.as_raw()` returns a valid cache pointer, and `s=
ize`
> +        // has been validated to fit in a `c_uint`.
> +        let ptr =3D unsafe {
> +            bindings::kmem_cache_prefill_sheaf(self.as_raw(), gfp.as_raw=
(), size.try_into()?)
> +        };

[Severity: High]
Can safe Rust code trigger hardirq or softirq reentrancy into
s->cpu_sheaves->lock through KMemCache::sheaf(), Sheaf::return_refill(),
and Drop for Sheaf?

KMemCache<T> is Sync and Sheaf<T> is Send, so safe code running in an
interrupt or softirq handler (such as irq::Handler::handle() or a
workqueue::system_bh() work item) can call sheaf() with GFP_NOWAIT or
drop a Sheaf<T> there.  Both kmem_cache_prefill_sheaf() and
kmem_cache_return_sheaf() acquire s->cpu_sheaves->lock with local_lock().

On !CONFIG_PREEMPT_RT kernels, local_lock() only disables preemption and
does not mask interrupts.  Without CONFIG_LOCKDEP, a same-CPU interrupt
silently re-enters the critical section:

kmem_cache_prefill_sheaf()
  local_lock(&s->cpu_sheaves->lock)
  sheaf =3D pcs->spare
  <hardirq>
    irq::Handler::handle()
      cache.as_arc_borrow().sheaf(..., GFP_NOWAIT)
        kmem_cache_prefill_sheaf()
          local_lock(&s->cpu_sheaves->lock)  <-- re-enters lock
          sheaf =3D pcs->spare                 <-- same slab_sheaf
          pcs->spare =3D NULL
          local_unlock(&s->cpu_sheaves->lock)
  pcs->spare =3D NULL
  local_unlock(&s->cpu_sheaves->lock)

Two Sheaf<T> values can then own the same slab_sheaf, leading to
unsynchronized mutation of sheaf->objects[], aliased &mut T references
through SBox<T> (undefined behavior), and slab double free or heap
corruption.  Under CONFIG_LOCKDEP this hits
lockdep_assert(__tl->acquired =3D=3D 0), and under CONFIG_PREEMPT_RT it
sleeps in atomic context or deadlocks.

The Context doc comment warns against calling these in interrupt
context, but documentation alone cannot uphold memory safety for safe
Rust APIs.  Either the C sheaf prefill and return paths need to handle
non-task or contended local_trylock() contexts safely, or the Rust APIs
need to enforce the non-interrupt context requirement.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-xarray-ent=
ry-send-v8-0-c04255faf9f8@kernel.org?part=3D6

