Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E288B606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eyLP+0x5
Received: by kanga.kvack.org (Postfix)
	id DC1A76B00EF; Mon, 14 Dec 2026 11:49:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D72416B05B4; Mon, 14 Dec 2026 11:49:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C60CD6B05B8; Mon, 14 Dec 2026 11:49:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A5ADA6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:49:41 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 375201C3C0F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:49:41 +0000 (UTC)
X-FDA: 85543174962.04.25971E9
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	by imf11.hostedemail.com (Postfix) with ESMTP id 451474000A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:49:39 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=eyLP+0x5;
	spf=pass (imf11.hostedemail.com: domain of aliceryhl@google.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=aliceryhl@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797266979;
	b=u4Cy2cRfIDwlDXK0BS8fA4KkgRNJGgAibgPUav0+rKCnB2oCmaRhLIlmIO1OO2+Mtz1F30
	KG0rnZ6PCo0rfYLmBgtsBhZ2bBhN/X2JKL4HkYWN2JrdWFY3ECkRWVzqT6/zKdDOKYIFA4
	98QC6SQWMbxTJ6EQ9yjpbYq3JZ3xkdM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266979;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
	b=CLgLh9cdUn/6FGs8GCpSV8WwoaHDen6G6XzdkaK+ltnKF3yiXQZ60vq2lGFcPwzSDAh58g
	iPZihJEq+WPrr2CaNhzaneA4TflgDtd6BZ6wmtd7GFOSG48uipjPc2iyDzxE0cXoFvNbM5
	WB3FHhKsPggJldNsy79INt/yfNkuua4=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=eyLP+0x5;
	spf=pass (imf11.hostedemail.com: domain of aliceryhl@google.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=aliceryhl@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso4153675e9.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:49:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266978; cv=none;
        d=google.com; s=arc-20260327;
        b=I6CwADRNOfslWgiqXoyOZTuu+M3LOi8/n8ciu2UuVe3F2NLOydi8TcFcJJwZIRlTor
         Zo/ZTTM5IA5W+WYOt23McYrRIQV9PsjDLTGqT5ShIxHKOkR1YUj+NT1pvYxDPPryxqmr
         Zc1fwHv5e5Gz/DU3kjMiHUHiR229b4mF0MzEB9cUj84lSLs0kiBiTdtJp1cM/FUHecn9
         qN3nfTZ+nKIF3CHA3qMF2NEPv5TN4jdtvSFixCWnmqUCjC09DKujXEe9k8rs2sYsyyYC
         IQX9Dn42FpGvDhal7BiDNSKV3bsv+w4ixA1YcFC2/LeCppTHWTIgL3ffd4dMBcwqe0B/
         D64g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
        fh=DRhGF91kxODHteP4GiDDR3qny/8tlPbkhzWKoMfv8Y8=;
        b=Oe4mfMp/WmCSV7oBz6R8AjH7O6zmCtIFsiFUjfsP0VsWjOEilga+HEzjdjT56ytKRa
         ksqg2NocYX6qohKmnqDklq3uhcirbhaRl9RitXkpns55FIYYZGBz73u+bGdp1x7MeYDu
         20Z+8/vbyPzA1QSFfxNmH4WzosLTyI4LrPOkLar4FWHEpoBd0KifLfzTHJGjfyFayVoL
         dVywCnuJgW5S0PyXkrmynBSwuUE4Wtt1ahDth8C81S1FMxjXyvUDhQMYaGIlz/9YMyyo
         H6lhjOLpdFWNKgsMi5BmOVOmzWoNf28JDaWI8mzdIaeIp2H63AJyeQYNDCVnA8oLwP3t
         dVrQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797266978; x=1797871778; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
        b=eyLP+0x5njnrtyqaFzmRi+AesZUmaBnqAm/thXB/vWjml7Ls71DqKjsfiLaYocZFeN
         CO6mr+A6kFNZMR5DmVnAZPnPUle1YjXFqlg32ndcOpVO3TM+nojXuIAqgI1DcbYa/+6g
         XpVuY16qxzcy1oK3FIcaHPeVrW3cbwqQOs9jVqGqkVTUB9QcBpFy2PXlU2dZANdzJFkI
         p6CfI/HQJYnyADxOkQicOAphZe/6oQxB5No50Z1C0c7Ads7pW2eMJyQPb65222MD57WE
         SRUbCTOqU3KSZeLAFfVy7+K3OI+v4xJDeYWmlsRM4gjhISkOvMWd9cswA68cRHLeKeoI
         0JKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266978; x=1797871778;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
        b=Goy4xjcEJdnB1RCgU87Y/XcHO0A5JZwVvft+KyzJ8jUgMKg2Vk4Ol0fNDJrxZbJ9wM
         Zsjo5CgYnHHyNPXlSSKWHduWlyo59P4uRH4CJqhKqUCihlE9aQOMxNBAiDjOqeNk3/Jh
         HcZg3DyypXfgsEVm2Otm/bhhmldpl7KVyl6+JsBfAFHyMgwJjBgw9qKkgWA5BZU4cbFd
         7M9uO1S/mZuWwyNTiONtDl2QCRvLMZk/jr5ItAPq5e1qZJcamLnXbyTPvL1TupSmV0pR
         9cPVCL0ztw+MqRneC2N9rFf31Yhx/f0BWt2p8TS/lCQIDhujK47ChzD95wPgdnc+xEkD
         +bSA==
X-Forwarded-Encrypted: i=1; AL+hErHxvsB+1U+f4dMRwaI2PYYAb5kLdUdavvp+J+ogtz81EyM87iZ7VYOFxB/Xpn+G/z/RaTT4npZudw==@kvack.org
X-Gm-Message-State: APuU4Z8EcUpPQrRdWSBASPuyBL287WHtJ7ejIeBaawoAYmWkWhEfS0ho
	1EqQpuwWvFvCrIBWsB75jYAoGGzYgosvbsOLlpsFyRjbBC+7sNtNOGFoMuXaNJcJDvDiuZZ1jxg
	FUTTYEB4qoK82xltfiu+dO+sUj1ICcfFcFu8XBYoa
X-Gm-Gg: AZFdTZcQLWWzJ/BdIuncx9b7t5kBzY3ivofsZDAO0kT3K+ttVNgJJ+KvvhNwGzVWu7Y
	1Yymwe1qr35MNLb35xb+r4MOTSFGma1D9DvVHK5T+M2HQ2l8Befj6mXougzW1Rd+n7NdsTj+uh6
	MOlSriO81xMfCITQsnKqDVXgGTSOexegHYKBTANXXsX5FUJw7AZEpW5ZUbfgxckSjSNIX9xoC+R
	6TBeSQE4ivPQ7Mk+EKR1kf8SGFcGhaBUL8cUWwACsjETSnRsmBRUN7qnQ9/gC0Xm5ZookuDGaYn
	5MAYR/6mrWlfB+8fv9Z4ITdCqfaLaLOr2ilr3iAwMZ3F33YwInBwvBqlmxYADXbnW/9vLlCjLR0
	2lI3ZsNHwbXGkWtvG82RYuzrM1fDZAJP56JUND0pDH+CuEaeezzfKKX0EvE8HnzExjtkEcriHgo
	rcCkvr5opzbr3cvxfulWQ7tZXwYtYnhOMYmuE=
X-Received: by 2002:a05:600c:b8d:b0:4bb:aa4f:c01d with SMTP id
 5b1f17b1804b1-4bc36816e4amr134470265e9.1.1797266977298; Mon, 14 Dec 2026
 08:49:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113-page-volatile-io-v6-0-5603e527c919@kernel.org> <20261113-page-volatile-io-v6-2-5603e527c919@kernel.org>
In-Reply-To: <20261113-page-volatile-io-v6-2-5603e527c919@kernel.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 14 Dec 2026 17:49:24 +0100
X-Gm-Features: Aa3M54ol95TRAldS8qlAEgigigf7MrLjWLegGhCKpJsgIXN6hTPxiOfzNv2xLAA
Message-ID: <CAH5fLggy1YryUuZV7pvAgLB-D0wHx8-1Zcp55mskr94c0jbFdA@mail.gmail.com>
Subject: Re: [PATCH v6 2/4] rust: sync: atomic: add memcpy
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Mark Rutland <mark.rutland@arm.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Lyude Paul <lyude@redhat.com>, Abdiel Janulgue <abdiel.janulgue@gmail.com>, 
	Robin Murphy <robin.murphy@arm.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, linux-mm@kvack.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
	dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 451474000A
X-Stat-Signature: ez4yx935nexn4utccrgsn15ej3w4g4m9
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797266979-260117
X-HE-Meta: U2FsdGVkX196OMV8RGvkk/7LZaTWdTHhmN3Zxq7tHDliMW0AzY9UnLxH79bJmAf39RPZ8KPb1qkbP9+lDVSgQ81Hp186V8fEu4nK51fviQYpK+qrIusuekpxgM7YywXI2teluwtys8lCYrmxsefbOUi94Rb5WbG0m2S+Kk/xFNVcdoEGIVvMkry+qcRjt3KU2qISBxX1ZfBclUvWnwuegWPnkxSqLa9wR6OXwSaHe+3av4s6HoMRCJGD7VbypJMnigz25tECYR5WC61IsRQGXtxojUk0lNOJca1cUVvvkA9O5RNGR2bhm00AdEORe4HBcBfik9pqvbQYnQmxwSEX1qWaupZ+Lh9ZMv2B0VAPZKvNzgPejx9ngWgtODgxCllF+9vzDsLTVS9E6scAO1zOoCiBJ88My4FYF/4NPyRtIuYj/E6TNAfinkfN7a+gnRbY0MS8CxzzQmCYQ2Y3Pxidh67wit/1RmzZHaSwWH1IfgUlzcIhcxJ0xalzR+MGtielxyXcFloSNTD0tUbY7q3riJ3s0LXH1KkEGaVLdJbb5IRoy9bb1172qp6sV8GExPow95QnTrFDHFTKHcXwZcygURBLzYpLmlGlzKUSppgE8BauMZUdSxaUXFsZ1tKYE7URWZffeM2xmGCShUbkOfvgVsIyt6tEpcNjAncHvIzyZo4tHq5gUkODg1toqMnfL7SpLffv2pTvaauw2fB3f1yyfp/Xk4ztnfp+xcyZMEI6JB/4vcs6DTaswGZm9GU3pzICERUrDhzRco6K+YeQmNSAEbGGF+Gv68dxliA5mKGWgjbnToVGu5yaAxweYiWlO7YXQ9PsuB25TEb49Ha7vHrFGWaYY3M/tx+nw2YF02FLU4YP1s1A5xaASaj214zc7uQsCzRXjhz5JOo2HX62mpujF7ivKtfAFgWjhD0VaI+btcqSj58y5AoAO+/MOw4kX6fLbG0kv4ikpBE3M5G9eMI
 jClNXNzx
 e0NW98DNe1/I2r/Lx2kT7nlXYsvbV5NE6Tvp26i8tomucIi11pNu5qy2Ym+Hz4fpL1m7a3g7BH/+pqdhPJAcl1kexqLEfU8uRvLj94HLT+kBlRsnNNXUlYpNFR3Ebkqk19aDCppEpy6IBrw9WS6Zos/lcKgnd+Kb0/PcnGD1pB4KNh/uMW66rPgPv9LbID14wBYjhxbbs92lx83pk2lEBmbkHSa84zwuS7BPzPy0WFA/dXJWyGo10XVRXudBLkT/kDvo+AQAKjFTKvQDTsqSjOv84bNEgZ5NM5WfTypU7yotP4XpircuVJGIayXqo1mO69ejWHR4uPsuBy7Uqw4Ei5oWLakun4uO44wFtigYTX+4BN6mNB+Mg68zu15Cae59IFktuDueFD0qeCuJjdUDE8boX5Qv3rRpg5oOar3N5ribfuVpeID3Yi8S5BNB4Q1/4R66Qg17SiOuw1iNxMJBjkGo5gQ2UJJVZ+xFjqJBXsX/f/9HJwVrvfVaZIrLfIYqT4aalHQQIdoUNXI6JokOKJkj4WY7ZxqWPJYBJGpZ602grYRXLDEWlYaQH9yC3UjNJ6NvwAdB0NQpZnQd033hGcGn5xeumKWseQI91
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 13, 2026 at 2:15=E2=80=AFPM Andreas Hindborg <a.hindborg@kernel=
.org> wrote:
>
> Add a helper to copy `len` bytes from `src` to `dst` using byte-wise atom=
ic
> memory operations. This is the concurrent-safe counterpart of
> `core::ptr::copy_nonoverlapping()` (the equivalent of standard C's
> `memcpy()`). Because of the atomicity at byte level, when the copy races
> with another concurrent atomic access (or when a normal read races with a=
n
> atomic read), or with an external access (from DMA or userspace), the
> behavior of this function is defined: the memory is copied at (at least)
> byte granularity.
>
> The helper is the building block for higher-level copy operations that ne=
ed
> to remain defined under racing accesses, such as the `SysMem` I/O backend=
,
> which copies to and from memory that may be shared with hardware or user
> space.
>
> The implementation forwards to the kernel's `memcpy()`, which is
> implemented in a way that byte-wise atomic memory load/store instructions
> are used.
>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> ---
>  rust/kernel/sync/atomic.rs | 36 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 36 insertions(+)
>
> diff --git a/rust/kernel/sync/atomic.rs b/rust/kernel/sync/atomic.rs
> index 6d27898add42..d25627fa6557 100644
> --- a/rust/kernel/sync/atomic.rs
> +++ b/rust/kernel/sync/atomic.rs
> @@ -848,3 +848,39 @@ pub unsafe fn cmpxchg<T: AtomicType, Ordering: order=
ing::Ordering>(
>      // per LKMM.
>      unsafe { Atomic::from_ptr(ptr) }.cmpxchg(old, new, o)
>  }
> +
> +/// Copy `len` bytes from `src` to `dst` using byte-wise atomic operatio=
ns.
> +///
> +/// This is the concurrent-safe counterpart of `core::ptr::copy_nonoverl=
apping()` (the equivalent
> +/// of standard C's `memcpy()`). Because of the atomicity at byte level,=
 when racing with another
> +/// concurrent atomic access (or when a normal read races with an atomic=
 read), or with an external
> +/// access (from DMA or userspace), the behavior of this function is def=
ined: the memory is copied
> +/// at (at least) byte granularity.
> +///
> +/// Implementation note: this is currently implemented by the kernel's `=
memcpy()`, which is
> +/// implemented in a way such that byte-wise atomic memory load/store in=
structions are used.
> +///
> +/// # Safety
> +///
> +/// Callers must ensure that:
> +///
> +/// - `src` is valid for atomic reads for `len` bytes for the duration o=
f the call.
> +/// - `dst` is valid for atomic writes for `len` bytes for the duration =
of the call.
> +/// - The memory regions `src .. src + len` and `dst .. dst + len` do no=
t overlap.
> +#[inline]
> +pub unsafe fn memcpy(src: *const u8, dst: *mut u8, len: usize) {
> +    // SAFETY: By the safety requirements of this function, the followin=
g operation will not:
> +    //  - Trap.
> +    //  - Invalidate any reference invariants.
> +    //  - Race with any operation by the Rust AM, as `bindings::memcpy` =
is a byte-wise atomic
> +    //    operation and all operations by the Rust AM to the involved me=
mory areas use byte-wise
> +    //    atomic semantics.
> +    //  - Copy between overlapping regions, which `memcpy()` does not su=
pport.
> +    unsafe {
> +        bindings::memcpy(
> +            dst.cast::<kernel::ffi::c_void>(),
> +            src.cast::<kernel::ffi::c_void>(),
> +            len,
> +        )
> +    };

It was previously believed that bindings::memcpy is not treated
specially by LLVM, but it looks like that isn't the case (or if it
used to be, I don't think it is anymore). Should we ask Rust about
using the unstable volatile memcpy intrinsic instead?

Alice

