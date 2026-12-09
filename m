Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8876606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPmIgJEa
Received: by kanga.kvack.org (Postfix)
	id E6B886B05B3; Wed,  9 Dec 2026 13:20:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E42D86B05B7; Wed,  9 Dec 2026 13:20:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D58E16B05B8; Wed,  9 Dec 2026 13:20:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AA5E86B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:20:27 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 363C3804E0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:20:27 +0000 (UTC)
X-FDA: 85525259694.06.8679761
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	by imf09.hostedemail.com (Postfix) with ESMTP id 2865514000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:20:24 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YPmIgJEa;
	spf=pass (imf09.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.128.181 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796840425;
	b=tkLdV4AyluE315wwI28057NelSX3oYkN9VANoquSVLONtvZRz2XmrWH4DTi4su3fbdYIUJ
	endBOFCTJcP+MHIPE4d/tmeboZebfiOJvyngcYLgFrQ7NwxBpsw9+ebbHljOUVTHt8D60L
	QcHspULjS/TX8XgfZItO/6tQK9EoZgc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796840425;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GuuXKcMr+/8mUxFNbbUQGW2eybS4sIe/2iuRAsJyJhs=;
	b=RxNkyhqQrKe6lfrjRdtnK4q0nj+6EIJryWNGoIXrufLM8hxeZlW/WrL9gKB95xZTzSkw2k
	Vl5umNUWkwRzq7BSvbtfYlCWGKRbtet8tZaqDKP/iICmVp7c2VB6lpJNkZLNf7NGkBUQoK
	y/RgWWFfpBRcZvtD5BYXZ4PGNnaXh/k=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YPmIgJEa;
	spf=pass (imf09.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.128.181 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4d07494b0so1707677b3.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:20:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796840424; cv=none;
        d=google.com; s=arc-20260327;
        b=gPhQTPeoU/dPihIUA9l8YR1j+81tEg/iTFGbGdC4URbPHF5N9wtgbS2RVldf1D8Oux
         +78c6bCm10gat5T+onTbWxc7YFC74Bhdpu875GJxUACNae/uImhJtlIQTpBGo/FvAUZV
         gHBu/5xxBBFivDFphR59/bVgw19EmiH0RGBrZlUimcqGnCIoo7oUVnaRX6rR9CntDmEG
         uJQ8bIbODte48ifcCt9PZeiLgT+R5uKGAea0XODr1+RUBmqjQhUTxA4F5ZioRSPbJOOX
         CPTG/+mfNb68IHZSBFo8ajoBWE+O0Lf88iErEmfVqpIJLu9Bl0E2zHuX5OO+A6n46HHa
         HPxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GuuXKcMr+/8mUxFNbbUQGW2eybS4sIe/2iuRAsJyJhs=;
        fh=8f6RwMCjh8AP7gXPA4vlMyZA0gG6Oy+rPd0Mw2rtPpo=;
        b=rjb+OmeftDtbtIxFJ1N5c/ovDcLEi2HFGvdqumL+doq563ofmJ0ItDu9zVB6G9Rjls
         3U2fksK2Op7RmMZ3xnv66Drxb6DOVrtVUMjuN1+EFS5D+AiAJS0lH5HDvyODdiRaOF4J
         ZZ60usnHA/nrR2GQObUalYsoUf0v1Zynrz/28Kwe+0uHW0R+z5AZfUXMGI+D+bcEYTip
         QL3dr7wot5yXL/jSJsWn4Mn51em/dofsQbL4CtHHhb4lW95fI6OvYWh7JEFhv6bCZQ4S
         Lj1KwIgmlENj6WrLF51wd2IE4OkURMY2WqBVijMojJHZQffgKFsCEhGzy+eFtSvc52C6
         gpAQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840424; x=1797445224; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GuuXKcMr+/8mUxFNbbUQGW2eybS4sIe/2iuRAsJyJhs=;
        b=YPmIgJEa0MEWo3gihYzfGlFO5DbWyM2TGuVLP6RnZVWSyBwjsy5dc2cWSSb0lTsRLI
         XDuvhTcgUQFKAGU4LZCgi1uXzuAnMp+Ow9701xB8ECbKLDePZMtVs8XHnvvw+Y5PUXEr
         hHaocMqYEKgRRHq6cLA+LtzGk4LpJ1tfyqnnApSw4zY8DK0Upbe6jIWfZ5sol9c5QYtt
         +zBpKXqxhKYv8W8YC7n7y8xFBrGkjF128D8N1nhtqo/53QmrrrlCQg2tz+6fsrOgklAT
         SyIENLfUor1YCf8NtbZrQLmo8Ebjr8IGvNICPU4kagRZM7mSy1GiY8JA8sNC4xbsxeeA
         wXUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840424; x=1797445224;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GuuXKcMr+/8mUxFNbbUQGW2eybS4sIe/2iuRAsJyJhs=;
        b=bDBujKqn3PLzmQZA0pdBcSRR7QrtiKlfd/fdpq4faqIu9rTA0ztO2d3DANoHSj1DZa
         r4FfMOCVUYo5MZ5hPW4z9w1PoPCktqsSd7cQGABFaIyb0dpF4A3fJ64PHzonN4Mo0/VN
         GnYDr9j1ggrI1ec9Rc9a4inX0sarwbLCSOsefK+nPOSoA4zD1bM1+zoLaFOs0ZVPy4nu
         X2An/5VEyXvH8LZTdxQstf6bdFBw2dVm4Ij7Hva/bm8L5alFXCEL3ZAxiicwVOoWlcei
         a+iLl0w0Nel8f8uiNstC4GKQkBPxcUIwMpY8ypv6uuLq3UAbHRwzlJ+l79XPVNkeBcS7
         c+8w==
X-Forwarded-Encrypted: i=1; AL+hErHP8AGn2MSXTkDYyQ1jsoe/2F8dMOkzJJv5a3BFPVfgDYm/winp4ikQxYwNEydl4GR/E4OZvH3DaQ==@kvack.org
X-Gm-Message-State: APuU4Z9r5M32H/WtiMZnqx+ds73ZqBLjEQlWR9Ubx35/6PJg556oK45G
	3RzTnkny5il+pCqDFzsa0kes0bT9zbn3VmQOyuxG0ZroexZqWWLcJwjOviEe9XALbRq71iabj2C
	WqvgKCfwPTHMy82D6BUpNWrn8sffdJy8=
X-Gm-Gg: AZFdTZcOWC7oBWZO7r/2dfMxpRKLKtc09dq0wEtEjQ0Xa1iggqfNJiAWltuKHf9C6b5
	qwh+e33HZENewl7px8eZpsfd+CBa4Gm0d4tCou2uuyKT7VDywgpd4LjWQRNgT+Yq5a05Z4K0PZ7
	UzIXs8XOKgjUe1JWck2hinLS9Nuxd1U9KM8xPxIQVpa86Yejrmc2lolQJR37A8wa5OUZltw8lrO
	JGxO+PKZ6tOxzkcGm/Iqq9CGLIkOK9/gGSi0rLv+bZ6s6oQtsMggb3VYLvx903Z33Ql8UTa2n2y
	rJPtWxEl2iFvxJyTyJIj5Aeag/HNN8Nn5rtZO5MPp4wQWUxUAiyuKYD026N8ablR9ymGmsxogHm
	3bgsDxD1MeCdFxCYtZuSD52SCO0D7//3YJt/XjiCLyUpmYO0efMAvlKE1RvAOffw1aA==
X-Received: by 2002:a05:690e:1189:b0:675:3507:46f7 with SMTP id
 956f58d0204a3-6803cb2fcfemr145125d50.30.1796840424099; Wed, 09 Dec 2026
 10:20:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com> <sashiko-outbox-259224@kernel.org>
In-Reply-To: <sashiko-outbox-259224@kernel.org>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Thu, 10 Dec 2026 03:20:12 +0900
X-Gm-Features: Aa3M54qTVAEXyqTGwJUanrzKNGyPWNeAmwGP_UJep81VJQl4cAh5SjBWYV4quNI
Message-ID: <CABFDxMEYr7P9-X719qrSr00yd==SwhsX3Sp90q1NhJEV4RKRWQ@mail.gmail.com>
Subject: Re: [PATCH RESEND v2 3/4] mm/slub: copy only the requested size in kvrealloc()
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, 
	David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: hp1ortoz785i91g9i5jycmqmsg95c5ag
X-Rspam-User:
X-Rspamd-Queue-Id: 2865514000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796840424-895524
X-HE-Meta: U2FsdGVkX18uvGeBnLr6HCQNjr2PSUq/dOsCZZqocvuVBabfwHIYwm61kuKuZIyOzBsALvvTnYFRLWQMGtvh6MUQT7MdVhdLIC8o8qVthvvzUKHRjxv0aP/8hqs7UlxXIEyfnwPcUdw8LZKVfdSn/Ye5B+pNGfkSnaEY34A50/E6NvDvrzIGUmW9Y+aFs/QjDF0VsVXLCOqnlf7yNVS+8yFOS9LVVNcE3IqoH+9YBmgaErXr76Zv4M2xGFigBDqZc0Hoeef9i/+rTMLFHbPLUx5OrswJaqQd6djktZ/s337XrCKgbcwjlZ+2bD6cshWSgWY/fi3Qks2RIhvHG+jmW2TDLLYDFF98FhPeGaHMD+bwxMNyzk2RrgMLJiyn+VIfVRVON+GKxdvv9rHO9/lyEdXpmWVAGes6TlTBTkxv3nL1C7uBHsQct/RRCPyrPT5+MKyMEHPXKqPDhHclLQ4EqULcmjc21uX+gFpLXEKJQk2dm/Bjr8CPy8CnLpAWi4oLFx0VzLj1ZomYCW0Blxwt3hQDge+IIv/On6JkpXlNm2fz+RJ6o6jX8fbe7MnU2vaHQnX5TpH7M+h7qRH+Vuhv4e8Hf2Am9jHmnNbraFD6T7RkOKKIPYGG1Nz6ZF3S9NK4Vw2Y1Z2k3h4vez6cTHCLauRvs/xrCm+YkKfgXA8jBT48BqA+uxaEWC1zkFkAlkyYw2Ijs7rd7wlPzhBLhjP/ggyyUFQOUMVnYHcFZJ4ewIOhFF0zV40VHdYElyJWvRZOhAjm/KBCLJuLxwQu2aJhPV4n9DtC2NDPzPR1hgG0Kb3I11gYw3iDyUHP86GaqCqixAmYL1pyPXwxu4hE+A18ZVpSlQTwpeXCupggGoVrCw2z533ksuyUT3DyLw37eP4/SG1g6vC8jy3tylM4RU7lUyApx6LMjuU0vw6ccc49UL54YrxXAcCffRMrPX/9J5dnFxE1hnahNT0YCxR0x69
 rPXYOD8k
 5bT/KskZ4g7Nuxj3I4G9NCEF+zD45QD/5h19+COpkk8AWBedNy0/Q2KTWlIeqTEg5QDKfM+aJ0v2SWGaJZ3fOKMpSZynxLfRvnXsGPxL1OAFh+pHs6PZhZ9b5bQtE2XIKlaY+atqPZFYf4CdG9w9ir5ruk+LkSix9McFiUM5HTbIRGNTqUj1nge0I4LLiCRV7ya//rizqAsLbq7eMlqMrOfn/RXDv2llKQkUsXmusG4n5dWn3h2yYUOE7yIF3N8SsykuOyg79376BHrH5eG+XvBcFKP14+/zyj/ovvkFfDrMV74+o2rDPG0GelMsXWEj39onRLB3hksim0tVrEbqJVhnbUvX7tSM0Kq2S2nte9IurpjLwIoSlN6Qh31mUP1iRnTAlDsQUQBAVoZfkP03f5WBTM+KGKZbB7BTxkrAoLNHim4Lo5GiJcVl8GJHd6JFHGc3VvaHVEKtP0NHsw/aML9He64Ur2dIKXipl3kPTBp3yUt8Eo/Zsprf5Tnnxjkd0Af9VR2D9lReB1S2C/HzlWDTG/Rq1xaLGmE9ZeUOsrRgv3TgH8jpVSaRz5d4uRw+Kjgw/a9J/pu2f2adDYF0X0KGlt0/7MLlSboIYAon1ybf9BEsfcvT5xtzyVMiG1X6JHXIhZ5x6CXSxzPljD6OvO1mj1tuOgEgsooP+Xerss8hMXEqSGKpCDmIsoeZYqDET9fGp+7tMWLMJW9JmaakyF+fRv7+ba5G6oZ78
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026=EB=85=84 12=EC=9B=94 10=EC=9D=BC (=EB=AA=A9) =EC=98=A4=EC=A0=84 2:02, =
<sashiko-bot@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/slub: kvrealloc_node_align_noprof() drops
>   kasan_check_byte() guard
> --
>
> commit 5f50febd27e53311ec4acf4542f11bb33db7b899
> Author: Sang-Heon Jeon <ekffu200098@gmail.com>
>
> mm/slub: copy only the requested size in kvrealloc()
>
> This commit factors out realloc_orig_size() from __do_krealloc() and
> uses it in kvrealloc_node_align_noprof() so the fallback path copies
> only the requested size rather than ksize(p).
>
> > diff --git a/mm/slub.c b/mm/slub.c
> > index 8e6e900fc39ba..187d43372d0c8 100644
> > --- a/mm/slub.c
> > +++ b/mm/slub.c
>
> [ ... ]
>
> > @@ -7272,10 +7284,10 @@ void *kvrealloc_node_align_noprof(const void *p=
, DECL_TOKEN_PARAMS(size, token),
> >               if (!n)
> >                       return NULL;
> >
> > -             if (p) {
> > +             if (!ZERO_OR_NULL_PTR(p)) {
> >                       /* We already know that `p` is not a vmalloc addr=
ess. */
> >                       kasan_disable_current();
> > -                     memcpy(n, kasan_reset_tag(p), min(size, ksize(p))=
);
> > +                     memcpy(n, kasan_reset_tag(p), min(size, realloc_o=
rig_size(p, NULL)));
> >                       kasan_enable_current();
> >
> >                       kfree(p);
>
> [Severity: Medium]
> Does replacing ksize(p) with realloc_orig_size(p, NULL) drop the
> kasan_check_byte(p) guard on this fallback path?
>
> When a caller passes a freed or invalid non-vmalloc pointer,
> __do_krealloc() rejects it via !kasan_check_byte(p) and returns NULL.
> kvrealloc_node_align_noprof() treats that as an allocation failure and
> falls back to __kvmalloc_node_noprof(), which can reach this memcpy().

Right. I'd prefer kvrealloc() to return NULL in that case.
26a5ca7a73be ("kasan, mm: fail krealloc on freed objects") explains
why krealloc() returns NULL, and I don't see why kvrealloc() behaves
differently. If so, should I make that change into a separate patch?

> Previously, ksize(p) checked !kasan_check_byte(p) and returned 0 even
> under kasan_disable_current().  realloc_orig_size() omits that check,
> so it now reads page and slab metadata and lets memcpy() copy freed or
> out-of-bounds memory into n while KASAN checks are suppressed.
>
> Checking !ZERO_OR_NULL_PTR(p) && !kasan_check_byte(p) before falling
> back to __kvmalloc_node_noprof() would avoid both the unguarded copy
> and the fallback allocation and kfree(p).
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-slub-cal=
culate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com?part=3D3

Best regards,
Sang-Heon Jeon

