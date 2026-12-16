Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 390FF606A322
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 17:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yyvs346W
Received: by kanga.kvack.org (Postfix)
	id 595BD6B05C7; Wed, 16 Dec 2026 12:53:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56CE26B05C9; Wed, 16 Dec 2026 12:53:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4827A6B05CA; Wed, 16 Dec 2026 12:53:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 25C736B05C7
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:53:12 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A98401A0412
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:53:11 +0000 (UTC)
X-FDA: 85550592582.24.58D1AF8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 94C94100010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:53:09 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Yyvs346W;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of boqun@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=boqun@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797443589;
	b=MGfvQ9GYWQoLxWVdhAb1VOiVwkHdH+DwBINt3AoiOgZ3BOvMoe8m+SxHI3DM2nviEBMSju
	2pZbJq99s3+V/8oQQWcYHCUFjgOEAP1kn5MWZi3H7RdbUlUoEvrMjyjmB+A/6pOgdL5PCB
	pdpMQLQLCjoC5OLTnJtZnbLDaiR64Kw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797443589;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZmKjf5EcYUukEPg4WxGToYJll47S6BoyUz2nFK3nCG0=;
	b=XrUCVkJjd22HRWqAYndvkWDMIElJ3QDdnZTbmmDDBSGoKWQXP0X6Flzi3A6Bc0PCahwHZi
	qYgAmTK7XfWxa7kxzPYeYbNSQAq3DLPoPGowy4WHQIrdhPIbrCrwm5+zbF4FyzLp94QgyN
	I8eQS2au/v7L4Hs0hWP2gx5e/W7NANU=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Yyvs346W;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of boqun@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=boqun@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E86DA40250;
	Wed, 16 Dec 2026 17:53:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3CDD1F01565;
	Wed, 16 Dec 2026 17:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443588;
	bh=ZmKjf5EcYUukEPg4WxGToYJll47S6BoyUz2nFK3nCG0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yyvs346W8PgY1+E1BWNBEG/EfmCpspQLWankzUH6aD0gMfSIa/y6hRL6gwsLMPXQm
	 7AnSumH/vn1lxa3EP4Is70RDMYDCY5sXIqJR3EoV/7zvA0Tg2MPQo41LXuA+otF7Vb
	 RP9JvoDh4iCElYbBLHzDbc+manxI5dAgQwPtQ8fhkPY5gHSCdmTxfe6Zovja+4379e
	 VegGQI6cFm91YBqFMaGmhpU6Y5l4J5NGhSfuY7xTr39v4pa7bnrXs+8MIdugWGPaxn
	 Vgpg1dnPpPQXv7mppbxeAjN5tCl22FHjB0y+ogG82EwqQaUaTM6yX0/a5MtT05haF6
	 jnMVStErghQKQ==
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfauth.phl.internal (Postfix) with ESMTP id 236A6F40068;
	Wed, 16 Dec 2026 12:53:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 16 Dec 2026 12:53:07 -0500
X-ME-Sender: <xms:A9Aia6i1QMUp7FLHUCddLi_j4izBPWx5IeAUS3tOAOKJmOF0R3-MZA>
    <xme:A9AiawJfRtBFVNx7Ko6OOQ95LFztPY0kEgvWHG1KoAlNgvCbfxep11oc5Kdjw_wI6
    Up4qP6eM6JdUF-_4v6HbnDVpw6qBYVwLI5jbWDGlT7cmXQ9vP4wcUY>
X-ME-Received: <xmr:A9Aia5VJ24j44cuuLR1gGEt_c3rgBs5b8cQUhXRZK1Zd93ODCNnN46t6aCC5RoPImy7fN8Y4saskpiFpq4hWFFm_LRJK-X5H>
X-ME-Proxy-Cause: dmFkZTGtqT01fjrTfkqc1s82wM26hp8Tw2olYvw8zh2nwKActq4HTynlxR4Ei6mvRB6iNv
    /BTyXfceZ4TPuXD+xVwN3R2ybSrb7UY4iuRSiF8TNZRxA98jXOmqqK1JB3+J4B68VMeTso
    QvWmWn0MmrZMmFbwB+TCDwB5vYG68RZQuLV1ORgYlzkrZsxInQbRSOMFS15EPy41lcetWl
    MscekU4o+Pkd5I+p7G4PGbQuTos0n0gVQocZQA5+GVe/s8ZOYRYKtEziGnxaPpWlhK8xnL
    1L4HqfK3cc15hMycIgli6x1JYrFdYqb6tctZ3rkmvLVuUgOW3M5XDmaqAfo3Ua0ks0OWg3
    DPO43idi7tADbarkkoPXH1prKxcOjqCO5BhPKilfwBCkwWZpgs6ykrxMCY+PakFGkbXY7f
    ZYRinDIHGXwx4uQUz5SBnDsC7f2gHB5XnhjJJp/52ufqEXKSVQAxA2i7WNgcPigycJ1Ffc
    hylja+7peBlBQ3jSvaQBd0LCUhFr+g+JkswL2kgv2nixQZhxR9IMOkjLC0YZAxWRYzMIJh
    HNWZybTtYMBq7aVbGEwzTS0RzVEs2cPl1pOlbxaBo7eU/2jNepyM+RbKC25X27egdSrCMh
    Km9N11mt6mx4GpAgNosTnIV4qNanjIB6Ptk/Ypp20zqvAagGo95v8xVKfobw
X-ME-Proxy: <xmx:A9Aia60ThFIpv-ORA8_WVPo3BYk59iBr8ZcbSfZkQiV0bE2eqgUAMw>
    <xmx:A9Aia-QhiTIEqs8zGwFmwHP2iDeUtxngmAyC1vmrEMZwWwgr89xUlQ>
    <xmx:A9AiazUwwZOwp2z2eLWzjPX923fmA-H87h-URGAboEKXRxG8HY8xCQ>
    <xmx:A9Aia1OouF1yqWEwd4ui-Nf8Qqb4Ko6vqV7KAdOfYTZQE-KfXBkssg>
    <xmx:A9Aiay2lwyFjWvowAIhBGrxjsU189rr_p3oTRckALTdFh6mpI6wMr7EL>
Feedback-ID: i8dbe485b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 12:53:06 -0500 (EST)
Date: Wed, 16 Dec 2026 09:53:05 -0800
From: Boqun Feng <boqun@kernel.org>
To: Gary Guo <gary@garyguo.net>
Cc: Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>, Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Lyude Paul <lyude@redhat.com>,
	Abdiel Janulgue <abdiel.janulgue@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	linux-mm@kvack.org, rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v6 2/4] rust: sync: atomic: add memcpy
Message-ID: <ayLQAamnlw863AIj@tardis.local>
References: <20261113-page-volatile-io-v6-0-5603e527c919@kernel.org>
 <20261113-page-volatile-io-v6-2-5603e527c919@kernel.org>
 <CAH5fLggy1YryUuZV7pvAgLB-D0wHx8-1Zcp55mskr94c0jbFdA@mail.gmail.com>
 <DNMCBAWWHVWU.Z4JSDSN3W8TP@garyguo.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <DNMCBAWWHVWU.Z4JSDSN3W8TP@garyguo.net>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 4h38u7fzhe3ikm6cpx4fp3nitnaozt5p
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 94C94100010
X-HE-Tag: 1797443589-759840
X-HE-Meta: U2FsdGVkX1+XCaK8ZDrH+pDG70peYX0NHg4uRE0ER+M7bEZ1J2jtkUbP7eLypZENU7zxFZMkqEsendwQ82HmVN/C55UFMtCUOUhyHbqNztN6zSCQOq3yBvsu/TCqbmKIAi6Y1WNcvCuBCviR6uwr//C/9wLHPiP1MxEbYhnFw9yMtYRgeMNY+s32+P8eAOHdl7LQSPMyENNYLKiNPiP+9V+jZ5KYelDJprtJwFIs1bn7ILDGsbJ8pRIdR64F/8bceXkvV+Kue5wDAnEUp/AOLHQpxNYv6SSdux4ie9zXQJymbHxpDuakITH2+6gIp/ihQrvvhfLjjSPJH4bNyHqyesEY/LPqQJLS8uC9j1Y/sK96u+6OfIur/sk1NJo+FWECHrESZLeh0LOn6SBIXxpVhZwR+Mar3CNaXSDzai1oM6eNTmBc5pY4yWdh2XrYWSZSdsAeB5n2fh4D2JsdUc3CBipQFAC1cHUc/uYm2//BmrLI3z11/7VrMIivhuR7UvgRu1pO1PLRzikFO0rWc1NrNDRHwhpGIxx7FEDNrd53KS0t6pGdCbC1O7x1SLHnlBH6CDHtNsNm4uJQIK40Qv4gSQh4HP9ZcH0kbI2pu0fHVm0pNkBnXt5CetUUdsm+iALUmVeLFqPR2BjnoqrTp2oay63AzoBM8US2YE2vkI4KShIQMIW530u2S1uVXknYvevkn5u4E7faw1F+jMdpsbPW63BYx06TMepVhbwVLKlG+F5/hbl/I3i9DY73i/FSz4kPYyxJtvk1EE40Mpx5kaHNIojli72kECr+v1CUGDYNJH/k9a64vRpeufgiAZ7sZFwQ3xJVAzVnXfLVeB+5b8Q66DMLAWV9uUWqAGkR88dfzSG2cjz00PPmGIkh6Ikow+0WUf2xHAEinWUGusOOY5o70GYC7Cu44GWhSp+oljP/IJpR2oxAGB6lIV53RbvgbkSDAOY0DqJAstw6rg9h3tl
 v+eEaYTr
 4TVAeuyto5ZuTtlJCNi4HE+MFqI7Lj1BJoqVOZ1eTzXVXiHCWtaff1V5wwY1oSJLBG9awi5IzTtvNyN5BxsWtcgyV4n6T2QMFs2+2EEo1xIUhFJbhBPvkVvTwIpelEqpdw+WkqDcjCmG+KF0ziZPnQExNV/YpeLCG872j6FUpzKRFSOtYfcQFCEJ32RFPZ74/A4kvUL9e1c599e3aA1H2efZXN1TMIpbAoi3iyjcbkPumm+Gnv8WzV7Grgv562OwO86wJn9M3WVUDoOX70k5tARQ9JASerTmZQJVC8OjuQ34UQaIpRRZjFuc7KdpYveG34UjzfAns0RJMuCAiBFLkmv0894Fvbv1peUTuvLAzGWNkdTS+ZETSUp5kInxx4vUNNzt7HETGdYFlH4hcoG38xCGpx0wh2Us+E7yS+v/ZWRERBOw9Bwk+d2LPWPjmBz8AvfHuI+5dJqZ+AsCgG8d6LHB+AITWock7OB03BFIX4nNbrt3V7YLfApE8H4iHeKzWv/30GdP/8K/h3k2zOdEY0PxUvp1wSFDxxjU99vDZt+QuYC9w3oJztBBXn9tj7x4j9Fg5A87tavpdxecm/APEKNxdDj6P0APUQg9UU5ChfKP3pXssoZK+Pps1Qy57jkTLxDSm6p4TT/C4xxm6AerkuWqTV8X2UfuIs1y2cwBDkWwGijay9Z/+u8qTMQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 05:40:52PM +0000, Gary Guo wrote:
> On Mon Dec 14, 2026 at 4:49 PM GMT, Alice Ryhl wrote:
> > On Fri, Nov 13, 2026 at 2:15 PM Andreas Hindborg <a.hindborg@kernel.org> wrote:
> >>
> >> Add a helper to copy `len` bytes from `src` to `dst` using byte-wise atomic
> >> memory operations. This is the concurrent-safe counterpart of
> >> `core::ptr::copy_nonoverlapping()` (the equivalent of standard C's
> >> `memcpy()`). Because of the atomicity at byte level, when the copy races
> >> with another concurrent atomic access (or when a normal read races with an
> >> atomic read), or with an external access (from DMA or userspace), the
> >> behavior of this function is defined: the memory is copied at (at least)
> >> byte granularity.
> >>
> >> The helper is the building block for higher-level copy operations that need
> >> to remain defined under racing accesses, such as the `SysMem` I/O backend,
> >> which copies to and from memory that may be shared with hardware or user
> >> space.
> >>
> >> The implementation forwards to the kernel's `memcpy()`, which is
> >> implemented in a way that byte-wise atomic memory load/store instructions
> >> are used.
> >>
> >> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> >> ---
> >>  rust/kernel/sync/atomic.rs | 36 ++++++++++++++++++++++++++++++++++++
> >>  1 file changed, 36 insertions(+)
> >>
> >> diff --git a/rust/kernel/sync/atomic.rs b/rust/kernel/sync/atomic.rs
> >> index 6d27898add42..d25627fa6557 100644
> >> --- a/rust/kernel/sync/atomic.rs
> >> +++ b/rust/kernel/sync/atomic.rs
> >> @@ -848,3 +848,39 @@ pub unsafe fn cmpxchg<T: AtomicType, Ordering: ordering::Ordering>(
> >>      // per LKMM.
> >>      unsafe { Atomic::from_ptr(ptr) }.cmpxchg(old, new, o)
> >>  }
> >> +
> >> +/// Copy `len` bytes from `src` to `dst` using byte-wise atomic operations.
> >> +///
> >> +/// This is the concurrent-safe counterpart of `core::ptr::copy_nonoverlapping()` (the equivalent
> >> +/// of standard C's `memcpy()`). Because of the atomicity at byte level, when racing with another
> >> +/// concurrent atomic access (or when a normal read races with an atomic read), or with an external
> >> +/// access (from DMA or userspace), the behavior of this function is defined: the memory is copied
> >> +/// at (at least) byte granularity.
> >> +///
> >> +/// Implementation note: this is currently implemented by the kernel's `memcpy()`, which is
> >> +/// implemented in a way such that byte-wise atomic memory load/store instructions are used.
> >> +///
> >> +/// # Safety
> >> +///
> >> +/// Callers must ensure that:
> >> +///
> >> +/// - `src` is valid for atomic reads for `len` bytes for the duration of the call.
> >> +/// - `dst` is valid for atomic writes for `len` bytes for the duration of the call.
> >> +/// - The memory regions `src .. src + len` and `dst .. dst + len` do not overlap.
> >> +#[inline]
> >> +pub unsafe fn memcpy(src: *const u8, dst: *mut u8, len: usize) {
> >> +    // SAFETY: By the safety requirements of this function, the following operation will not:
> >> +    //  - Trap.
> >> +    //  - Invalidate any reference invariants.
> >> +    //  - Race with any operation by the Rust AM, as `bindings::memcpy` is a byte-wise atomic
> >> +    //    operation and all operations by the Rust AM to the involved memory areas use byte-wise
> >> +    //    atomic semantics.
> >> +    //  - Copy between overlapping regions, which `memcpy()` does not support.
> >> +    unsafe {
> >> +        bindings::memcpy(
> >> +            dst.cast::<kernel::ffi::c_void>(),
> >> +            src.cast::<kernel::ffi::c_void>(),
> >> +            len,
> >> +        )
> >> +    };
> >
> > It was previously believed that bindings::memcpy is not treated
> > specially by LLVM, but it looks like that isn't the case (or if it
> > used to be, I don't think it is anymore). Should we ask Rust about
> > using the unstable volatile memcpy intrinsic instead?
> 
> I used to believe that this doesn't affect Rust, as Clang is involved in
> lowering `memcpy` into `llvm.memcpy` intrinsics, and Rust just turns
> `bindings::memcpy` into a `memcpy` itself (where copy_nonoverlapping would
> generate llvm.memcpy).
> 
> However, it turns out that the SimplifyLibCalls pass can also make that
> transformation, so clang is not the only thing making that transformation.
> https://github.com/llvm/llvm-project/blob/main/llvm/lib/Transforms/Utils/SimplifyLibCalls.cpp
> 
> So if we don't have volatile memcpy intrinsic, the best way is to ensure that
> all platforms have `_memcpy` and we call that instead.
> 

Do you have an example that shows `bindings::memcpy()` would be compiled
to an intrinsic instead of a call to the our C function? Or there may be
some discussion about it?

Regards,
Boqun

> Best,
> Gary

