Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B031606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 08:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MlSQBhWK
Received: by kanga.kvack.org (Postfix)
	id DA2E36B05B5; Tue,  1 Dec 2026 03:53:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D53B36B05B7; Tue,  1 Dec 2026 03:53:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C1B986B05B8; Tue,  1 Dec 2026 03:53:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 968CF6B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:53:11 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 19C47140D7A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:53:11 +0000 (UTC)
X-FDA: 85494799782.10.5A815D0
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	by imf04.hostedemail.com (Postfix) with ESMTP id 21CF040005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:53:08 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MlSQBhWK;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of mbkchelofficialdev@gmail.com designates 209.85.222.169 as permitted sender) smtp.mailfrom=mbkchelofficialdev@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796115189;
	b=u8LBdmK4UON09UQRTUyEIN3fJJNF7e/PULHOzmhnwBAzet+YFpAei2Pa4RIpVu3KvFcLeP
	RDXb7FH5AIW9t9zpaO++Go8EUYMqvjB1GOukeflAZAjOK4siJxNJXOxkUu2LvxbSM/m9W/
	TVAV4ES52YogBHoWXNRSf6BeHQlbsQo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796115189;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rVlShDd3E+RorXnSfSPcUlil0QoauYV9nBo2eipi6GA=;
	b=Dy6w96KxEgx9UWuv2dgeSDA1q8yf8klzLjLZcfQ3/xnWfdp6mKfT6K2UFogidPGNtybKxL
	5bdV52aov029BQsOkadH2gp95VatRvK9MK0VQ/D9G/ehec3+bcr6ucP+r1MP9qFk33sKRS
	tYCgWIJIxnkdBX0TwCbQmjsC1BZ4KdE=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MlSQBhWK;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of mbkchelofficialdev@gmail.com designates 209.85.222.169 as permitted sender) smtp.mailfrom=mbkchelofficialdev@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9495d543b91so699064385a.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 00:53:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796115188; cv=none;
        d=google.com; s=arc-20260327;
        b=ICh7/ddOPBLpdn06u8A7bAQbb/EZfJZDxwv0vtwImKo7gVnOUluMZw1p6apJsTJRc+
         Z5qSTuRzLDwSNPf4ESFYF/NfR6NjkjkC6qTIePYRMKT18e6nFFJtZOk1fvUU/IPjPi3H
         /PCpyrDJ01a16ImyMSrMmgecvC2M+lkyDq7ZdGhDJFmKUejcSYv1otcXg8ECx0FQJGke
         G4+/TBsoPQkzwws9NZfv5+Chby3lUicrr0qRyFTUSd5/VIQN/nYM1xQApFnDkyyvnG4u
         E3q9eE98yV+/uZ4ZStqlC91eSiLGaLErIynXPNcqIWfphmd60nF+lBo6Xl0tg7ov63Tk
         RhCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rVlShDd3E+RorXnSfSPcUlil0QoauYV9nBo2eipi6GA=;
        fh=r3US8SiNRld1Lr4+gpxo5trz8qX+vmAr+fP8oF1CyhM=;
        b=jcvIXsE50k04uIkD12WoTI7LZcA2fiI/ACi0+6LXuybQjE/y6WsJTZOsNpMHiTwtrk
         aBddk/juwokOgf6AtnX8yyWMDmaJWKUktM+zMModXWPl2kklAJ0PzIvLQx60niOMMM+t
         +BMNa3SWN6QcBYdU0k370ToZjAKZ0WhZPow/+ZL+Hbf0FPEgx7bj9b5YuVm0moanq4t3
         3EFHyT0vfJXqGSW5tGIowmhY/wsDqm9K9FjfUGbPXXwYWOy4wMimPdVZZw0+WyKPxK0F
         gfjhc47u3m5mBULzUldi4NmbkyxUR2ZlBmt7zp1RKqJCfb+62qfhTuy7FpoR3e7GSo/s
         Uf5g==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796115188; x=1796719988; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rVlShDd3E+RorXnSfSPcUlil0QoauYV9nBo2eipi6GA=;
        b=MlSQBhWKsFY0Q+I6E64QYQ9Jtdo2rpesBSFYdXFdYl41pcsbWtk5JYZT84u/+LXW73
         KeHWd9de0rbdtC6unI7pTJfr0gfK1nviUU+GaSsiBnoZ04+uhv+u/Bb3koTG8f+JHDgA
         Xj66vMiwiTbIynJ90lWCBr8TKisc7BxyL3QDowa3yieHN4Wx/DDRhoN0miAVXgq4ll/k
         A2UP8DlEBTEhJ5O279hChN5HeT0/fPjhf1/7ZplLfivGk38TUjUlV+ZoMkJzjUjN2o1L
         dExIuE66XzYXAQn9wQHos246jpGq2/ut9rAx/AK1f+i3Be2bu3FBn791Oe9MNtUn4mXX
         2Vyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115188; x=1796719988;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVlShDd3E+RorXnSfSPcUlil0QoauYV9nBo2eipi6GA=;
        b=yNDqB67QzEwj4OeWbFoOKwVGM/yJ2CP9sNHXzv4OmFR1/TZ6skPb69F0gzwcZ5oUL+
         D4mdQ5x8MndBJ41X6+ygzMrmqld/dXtcEGIYs0ika2y/KuxSwxmvG/UIDa/dAEppZRTa
         +4e1purC+Hm9h7vliEpnv5UYtQ38qBKHMM3EknXZ04mqIz/On46fcImVlFwwiUfU19Vz
         ibvXvnQ8eeeRuicVqwC/t9C8UW34JG3HiOyGMdVDz8J+QUsWOlkHz8ypO3FVOE/bxcbT
         rAOPIezij+MR6D/fTl0STGFZavOkBN8NPx9UEmi64JzeodfK8vOhSgKO66yrjSYXOuhR
         uZTg==
X-Forwarded-Encrypted: i=1; AL+hErHKhWRRl/X8PkZEL6TzSLAB5rrIM/na1njlv7fHR0V5rmyD6O8OqxIQpC54Sj0qILkzA1gshqthAQ==@kvack.org
X-Gm-Message-State: APuU4Z8BGKWgKhP8iDV7OIUoJKhiWu/Dawyvdckrd7wvEF1JBOatAew7
	rm4xMyB0eHRVWp6BgjP6ehJFTsdDBcJybJDcIS2WdgQoluZTKCIkKZSblklSQf2iKv6/m5lkvAx
	w4SC2kzDcXBUOYc58WQqhXuclzoO3Y1w=
X-Gm-Gg: AZFdTZfmgrplIvRk7W640ZtOdQhL8PGO/PSGDfBeWL4WqBBKRo9aezRDWyUjHTusRk/
	ulZ1PtdHlLa1vpdbORBpSW0+ujPN91Mf+c1fnlDU4sajMOSThxACmeonIbflbPZIsG+44xfK/29
	+EFuKgr2zQuvpez+snXuNkOZQSg4ZZHjQvfD4MbjMbXf2DJSWrmPHUuhr9ltx3bk4bOAsG44lb3
	gw86HdzzhIIJ99NgkuKIve31fLt5dXj3eeEzSFswAJFW9hFHp35wWoTc2qWY0gMpGyJ6I8CE66d
	NmDISaMlV5d4+KpiCu7msxnuxvp88OeP5qhuNoIzLPZco9prVhtFeWKECC5u7jhKaOi+2c5uH8T
	1XRPrHmbUuuPBLVnVREoFUubz77JLxem5yfhobILe63XZ9QJ82QPvU9+1tQ==
X-Received: by 2002:a05:620a:4453:b0:949:7502:695 with SMTP id
 af79cd13be357-949bab651bdmr6652475485a.68.1796115188166; Tue, 01 Dec 2026
 00:53:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126145257.192636-1-mbkchelofficialdev@gmail.com>
 <20261130141543.3699023-1-aliceryhl@google.com> <20261201.110643.1613182710699989646.tomo@flapping.org>
In-Reply-To: <20261201.110643.1613182710699989646.tomo@flapping.org>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Tue, 1 Dec 2026 10:52:56 +0200
X-Gm-Features: Aa3M54rh0QdDsl5JSORz66FNLUpY35QyYvitQ3bNl-prWvB02VGvSuG4xXPWkDA
Message-ID: <CA+YDrKCmfxafJT1X+BZ9WpyscL+GQkTV-VX2AyJ9BGuV63aYRw@mail.gmail.com>
Subject: Re: [PATCH v3] rust: mm: warn once on invalid VMA range
To: FUJITA Tomonori <tomo@flapping.org>
Cc: aliceryhl@google.com, ojeda@kernel.org, liam@infradead.org, 
	fujita.tomonori@gmail.com, boqun@kernel.org, gary@garyguo.net, 
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, 
	tmgross@umich.edu, dakr@kernel.org, daniel.almeida@collabora.com, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, 
	nico.antinori.7@gmail.com, linux-mm@kvack.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 21CF040005
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 53sdhux1wz84sxkk8gnwqgq44q4ay85r
X-HE-Tag: 1796115188-384527
X-HE-Meta: U2FsdGVkX1/9kBPOwXUxuZB9VO1+wBr2KBS82nKKa5SbV0xe/+3aiIFmfyJTHM7gsOue98l9V1TjbKNWo5iUzvNIAuI81O3Nq0++qBYRS+ygTgVNwdCtEeRfVLKJEgqSiG84XsF+ejclUzgsBLGo9+bZDVQL2czv8MGiMzNhpPVzk+JOC3PHe32UTmFeAnM10JEDLa99TMUkdGJoK+rWkQXc5Eei9W8xDkuEDhacD9h+/Qr09mSb76kksLBjiL61peAcjN4ZFM/YPcRZFY5cIt2VKho10YrY+MLUDyyvrkyWQD86TUHAmk+aRJJGXQbSAthv3YEqbrkA7uLKfuMd2tm1EIUR5B1fk0aGw78z/5x5mmwoNdjLU/TXCtNiPNjo5xV+sAa3k2Dm5G/TDAGK8xWn0YdgFLu17DYXgV1l2dGwLwWexsMXiMXHewMbCpareSwk90PObJvpFmGrFa3/3XoehNqmSGnbCtTpkpPUDHmwhEFS9inHGKI63sRnuI6oudr3v4tJMGdODa6xExur8gIy3mG5rt3IGUj5CbM0zyHtT+FNEwppLKDm6ek2NxbJnFXw4wutRu+dcxMRzMPOn8QmvZPdbwyDOv5MDhGW8UrNlGa/pVxOrnB4RlTClDWFLIN5RP6G/cw5/2mN9FYf3vebZN95a7x1nS85iLRhZhj3Y8zUGcgC8h5ifv2QGdZhcrh9jUhZ+nr9nE1kfjclaPAi58N+UvAdsSqiXmc6s5DG4yF2G9KuDOlW55LkKSy2cWA4IPH4XrYPkhR/3K3kNiZ59uLKDKQn2qv7KhKXrNNiWbWkfsIqzXjzs/yimyLr/hMQT+Cpm2wsQwuHTkFEwlJaqtm7NgR7Spqv3bCGoPypYB1tfD0kX43qZdIK/Ly3Rxs2ruMQ3jgTncqxWn1uXj6FFyyXI8oQJRmXXQlcZvehxGde0RREzfcUfnqFRPVecp23H1DJS6l26LgYiDL
 SiMTq4YG
 zDV+HjrtqZXqZc20WzRlu2Pa4RY2yuIbmYSWhpWn7I6tKXv7cG4WrzV9uw3ouOKVnsSIsYNCzUD37STrV9NC4X9CQc+KXz8yYhMLyoR0KmmejHFWaj3TxGPxhBXF4jbIpX17aafyH5JkV3nfg8hbOER7Gfqb+adZw6ikyjjKDvN+4Pznef3liLE7HDv8w77pBfObhofkUtVf0FKosshET37rqrXDuZXpLD4ZMRWZKmLjtsCXCxKMNuOPkcm2u4XH2cfa1nFICRv4E2GadySVezl4YB3N92mkS1HWSu5RpDWw8Gks4LgexY1/r3dbmDb4ccdIcTNwWiRyedA0fwt/nMaK8AFpAkW9or8DuehyujaF1k6VvqhuJWODvxelshVd67gV4BtRAnadGZzLFv78dWhW2XJc9DUY1n58lQ42cAXTBkMY+UOBDrLFCk/CNHSBqAwmKkbDb4SP0C5bi9K/3l98zuVTAV5ZOgbeUHW2AaWYwsc4Za6kSgTszJJlPw91c6zts7bQoQj8FKjC2tPlH98c0GoFjYHViyhwr2bm+hUCJS1fqhCgxB/6K2QJz0FOICm7V1V5bV6SC5Qpj4vhoHIG98530DHYEuc0c+uA2Z01dT4LPBC4dqBNbD1CYPSvSK2uhLTCS+5L3BPBVYZK3wMkwt7v5k/0ao3guAyMLWiWXNN4IoRQihPglXtqCGbL102VNDefG0l0gQxKQzmKVaYHOAfxXcc5NKZSlQBu15chKmpHTB4XXyAOTIIAqapiKlF+0U53nDAMibbJ4If+Rv9KI74XStgbc0/w2iDp8qQZOvlQlEbmKvBi7GJtD/SJaTvqBqg99aLLGX+F36/18yiXVaxCqZcCg1QzA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fujita, Alice,

Thanks for catching that Binder issue. Makes sense to fix it first so
user space can't trigger WARN_ON_ONCE().

I'll also update the docs to use VmaRef instead of Vma as Alice noted.

I already tested your warn_on_once!() series and sent a Tested-by.
Once both your series and the Binder fix land in linux-next, I'll
rebase and send v4.

Thanks,
Ivan

=D0=B2=D1=82, 1 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 04:06, FUJI=
TA Tomonori <tomo@flapping.org>:
>
> On Mon, 30 Nov 2026 14:15:43 +0000
> Alice Ryhl <aliceryhl@google.com> wrote:
>
> > On Thu, Nov 26, 2026 at 04:52:57PM +0200, Ivan Tverdokhleb wrote:
> >> Use `debug_assert!()` and `pr_warn_once!()` in
> >> `Vma::zap_vma_range()` to report invalid ranges.
> >>
> >> Signed-off-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
> >
> > (Minor nit: the struct is `VmaRef`, not `Vma`.)
> >
> >> --- a/rust/kernel/mm/virt.rs
> >> +++ b/rust/kernel/mm/virt.rs
> >> @@ -115,8 +115,10 @@ pub fn end(&self) -> usize {
> >>      #[inline]
> >>      pub fn zap_vma_range(&self, address: usize, size: usize) {
> >>          let (end, did_overflow) =3D address.overflowing_add(size);
> >> +        debug_assert!(!did_overflow && address >=3D self.start() && s=
elf.end() >=3D end);
> >>          if did_overflow || address < self.start() || self.end() < end=
 {
> >> -            // TODO: call WARN_ONCE once Rust version of it is added
> >> +            #[cfg(CONFIG_DEBUG_VM)]
> >> +            crate::pr_warn_once!("Attempt to zap invalid VMA range\n"=
);
> >>              return;
> >>          }
> >
> > I agree with Gary's reply on v1 [1] that we actually want `warn_on_once=
!()`
> > here rather than `debug_assert!()` + `pr_warn_once!()`.
> >
> > The TODO in `zap_vma_range()` specifically exists because we want a rea=
l
> > `WARN_ON_ONCE` here. Fujita mentioned on v1 that he already has a
> > `warn_on_once!()` patch that works across all architectures (including =
UML,
> > ARM, and LoongArch), so I'd prefer to wait for `warn_on_once!()` and us=
e
> > that directly instead of this change.
>
> I posted warn_on_once!():
>
> https://lore.kernel.org/rust-for-linux/20261130230914.739923-1-tomo@flapp=
ing.org/
>
> With the current Rust Binder, a bug in user space could trigger
> WARN_ON_ONCE() here. If a process unmaps the tail of its Binder
> mapping, the shrinker looks up the vma with inner.vma_addr and calls
> zap_vma_range() with an address outside the vma. I reproduced this on
> QEMU.
>
> Shouldn't this be fixed first, so that only a kernel bug can trigger
> the warning?

