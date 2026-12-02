Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F1BE606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWOm8UBn
Received: by kanga.kvack.org (Postfix)
	id 44B226B066E; Wed,  2 Dec 2026 11:05:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3FC686B066F; Wed,  2 Dec 2026 11:05:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2EB0F6B0670; Wed,  2 Dec 2026 11:05:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F28F36B066E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:05:11 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 714C714039E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:05:11 +0000 (UTC)
X-FDA: 85499517222.26.BB0EB28
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	by imf20.hostedemail.com (Postfix) with ESMTP id 6548A1C001A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:05:09 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SWOm8UBn;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.128.175 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796227509;
	b=zoN6sZD6JX8P4K24yrc8kVLlPbisw2qIZXGJe9tcopZpY8JM4tGD/7+yiFcT62UH9J/Le/
	kMzqO5VE5cXwfF/0jOMQ2c2kyJLG26EvxDhLPOK7sT9cm+qnFYWjASuv4fNwPFC0pjem+b
	4H2ze270XZ91BLqDBgUCYlOYaqIi1BQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796227509;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pVmQPaNQMERSLMhDSUg18co+hvwWhERFrg1W1qBJ6z0=;
	b=hcbVKDjMnG1DBM5mEbehks/KOBGuOo5Jd8NK+EAxBIE3MttraLZijy50bHkeum+BCUcP68
	DU8GsIHxaZa9P8FtZ7SsbmdE/oXUr0G2vyyQNztMhPoWX4GdwNsS2anF0dsYU15ariDkaT
	kGclhDV1sqhewVvyxLj0tNUac4OBkrU=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SWOm8UBn;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.128.175 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4fb5d96b3so204492987b3.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 08:05:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796227508; cv=none;
        d=google.com; s=arc-20260327;
        b=nfYsV/mxNYNqsoKSHnI/f8cLr5xxxGWLCvZnTDkCbGhnkjsIlQWBwKBOqN7g2dP8/g
         /13DsdVOvOA/K/RayzxTE4HVMedgNuIe+RpBxYIRXWToQF6SQGyzywE2XGICf6TmKXvM
         yngjW6Uk1gZnqys8MLqBUox9uAf3hsnTDfcLuEQEXIV5IfjWGOBzO18uVMyS0xHOHhFn
         vtpEwNE26YHAVYexAZHbjuhpg07Qinds6TGOlrqztdMt9xm4i1RVEf9TTK/AcG2x2iGW
         kLtDxzCrYX11gbmcjxY2n9KZM7y9KwvMX7PcFdflCX37oeHOXNMo6QQPXwE+7/rvAs9P
         x6Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pVmQPaNQMERSLMhDSUg18co+hvwWhERFrg1W1qBJ6z0=;
        fh=XZJL8U1vOvbWReKL8xIPURrR6kISpKdMD/l7a6390Vw=;
        b=WpFF0YBYnKk6MdmLkffrHpbzwIU3zwfLgjTOZ9IV2qq6iHfMiIwqNpPWhtP6CSwctC
         7XxCMRfUW7x1zhNn3JAOpUNKP14sGz7qqe3c4441XUm6rOzkIRvVMXXLGU5pc94txU2W
         gLE4GB1LdRuwlF6yPs3QHkFXOv/oWPYxerJvFeYOZbgbs+mFNdDxoDFXIwx2KwUJKG7U
         QjyKYvNsOx2Ae4/ojwOWlK5aSYxLpfErv5STZBB0kIV1+S+xc6HoHW3gLNQWvK0I/6a0
         PrjNi4saxiabTMMxb6DzKdDlxaAffU03Hs5/eQYZpVQ6BLTZY+CNEDEGMqolOdK2DWaW
         cCvA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796227508; x=1796832308; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pVmQPaNQMERSLMhDSUg18co+hvwWhERFrg1W1qBJ6z0=;
        b=SWOm8UBnrbpvaBFOdIqRSeNoez+/PB6rMIj//IdmHlTwQzJNmG91f+tZY8V11gaLL2
         macRpBRJewLqfT/St5dV3wl/l8S+cFNrrNFTEQJnePez4Lfb2eE7Tds2vL7zSNHODxKH
         ChZTFu5CUXrwwIxNduu+nVgz1xGBRkvn3NAgtim8zu6UC/VbdtwSd+lvoMwohILaVtd3
         HURQpLffJ8lxYvFaSBbQ79VBnU/zFx3ksr9ms5DMoEJmTDIHUbf5FXaTZpg7aS6mbEwD
         x+xj+zswZ7r7szsgAGspXWSKqeKeHtSKsF+nqeEmmqh85Mm0a8mbHTJp1ryk7hY1M8aY
         ieWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227508; x=1796832308;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pVmQPaNQMERSLMhDSUg18co+hvwWhERFrg1W1qBJ6z0=;
        b=xa7psU8giAZe3kIX4OzNlBZf6JA0GR/WFJGgHfGs24RgIB8uWltaCnDcFl/hq1U3Zl
         hfFEMTPHlVxkA9GovMK3qZhJfikPJQRlEEcv1y27mI2O76OHTDiv0VJW4Oz2uz6T1qA5
         2pyi3RlxQkaRiWF45JI701tFwJ1B0U95Zs8jHE27ovJB3QtNKRPw7z5R+N3sBtAZ/HQF
         8JS99cKeykofrIxYlNjTFZqqJL4zZtN3k3c/VMaK7DIrZIkVnkjH/Qxsx8TZjbEEunVj
         9DvDpMzLgNs5ZLZFKzM4EsYmruELC/gDd/pgMYcDaEpzaO2JNABrdoU/5SKnMvW5Sr7/
         NnVQ==
X-Forwarded-Encrypted: i=1; AL+hErGv8B/00X7IH2iTwS/1PbIqGq2dv8V1qTSbh4uVnmaE1TOV2s0kD54xg24Rcm+TvWDkyxKLNT1pyQ==@kvack.org
X-Gm-Message-State: APuU4Z8k5PNmMGUAp00EwxNEKUIn3xUWoD5/iF6trUJ0J+9qu5o9Xk05
	EEjOPJ0uRGiH4BEn0jthPaRo7l0dkPPqkrM+jNYHm51g76+51S98U6dm3k3m+0IvdvRRTGOmDGL
	+GesokN9kLt8WcbmveMLg7VupIhS26UA=
X-Gm-Gg: AZFdTZebqvxam4o5kY3yk1CpZjtMalQ6VFoSJKRNzImEH33/Z7h5GChNsRuoYvUoRP9
	mE2RibblDL1nV2HjhFv/1V6UV+ijsYqW01OxgJRnLuYJRP+kGfHuy1rmFBaUScImWdn15fmzfX1
	AVSbu6FNwLDeEnBSzBU5biXEX6pQK5kBmbDMRaFSrWgfIgMUfLEJHTi258D0IoFVRua3u8Df4s2
	APHykZSvA05gE01eDkm95zMXaAvgUd3BFQYxP2/deykvSwtSZEkmSfhjzKZ9mhxBI5a9RriPSgO
	QUKfxUXcfI+lXJhrgRVzI41GbCFHJr4xGtzrSmDU90RqgHuYZ7ZuK5rz1HFOiuiqoDaZEFIz/tk
	WwoC5KdC7cVo1MxiR+vgV8RRDolb7yLHOTTdra1avliT1hr1N6/NMEoPhpoFLILN9k8RY6YTW4O
	UBA5vb6rZu+IY=
X-Received: by 2002:a05:690c:e3cd:b0:8b3:b779:fb2c with SMTP id
 00721157ae682-8b518f44b5bmr156034367b3.29.1796227508273; Wed, 02 Dec 2026
 08:05:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
 <20261201165256.1286791-4-ekffu200098@gmail.com> <axAtX70XNAKQOaMK@thinkstation>
In-Reply-To: <axAtX70XNAKQOaMK@thinkstation>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Thu, 3 Dec 2026 01:04:56 +0900
X-Gm-Features: Aa3M54roAo4DVqfGLDy2YjczYRgip7W_mMNdwt1u5ZktZCXWZ-6ejqHdj2PuaUs
Message-ID: <CABFDxMHC0f-9dnB53dfqyeeUOb+yCzq=Bkk5ggERF2UEzY69Pw@mail.gmail.com>
Subject: Re: [PATCH 3/3] mm/slub: copy only the requested size in kvrealloc()
To: Harry Yoo <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, 
	Hao Li <hao.li@linux.dev>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: qjf5q1rtfcjm4dyemr8k84jbprwphehy
X-Rspamd-Queue-Id: 6548A1C001A
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796227509-563809
X-HE-Meta: U2FsdGVkX1+bdoTbGegmBc6uHmVVxQV7nZSs3ZGAN264xcUBdUrK/KeL46cgUsYuJRKPF0gSgAr03rlYwvtSTaOcyJEi9QK3cVhJvf9iGwxnQ9HBc7zZm9lMy2FOsz+p1L02IEWZZ+gDo+0LIUrymgmV1YOpDUjuPg1EZjzhRIZfYA8ndgjVhvXmJXcnGTgvYV/x5Boq3jhlhliniqS0YYAYMxOrkBOxjkg+mk8GxjBknsEWYKSMvAXn8J66wRkVedyrpw7IxEx+Wm5u+WnvfookmBwjEgi/qnTydCydPSVOIZmz2V9CzYvxm2aV1sNk2/SYzjrwpjKuu4KC2tC0/G6Ip1RjD00DJAmL2WN2mxaLZ5pzisTfxYI+i4iKflozITsubdHOezCavnNxZAybeZx6ETw8fve6WVZF+W/uxXE0euo/JVrxNFESsiYWkCBH7Xi7Zjmv6GJ+qFS3BwGO1CWFOV+/2/uqCvJCMnpJ7EQ1NC5j7dRxrQBKbzrPz2vMrL0bEk8p6Royu3iIj5Qg6T0QfOJWrKcMg9FbIhvBn2y1MopVFD1gcBHp8PNDMyXZ0CUwIZQdzllK8K7e2cSQQc/Yd5lSi698+OPOeFWgpaG9wOB9ZM15hCoMoHO83AHCnr8sF/4RBCgQxiVjhWmhAPkVhz3r9zGWPV8e0EUNwiCDLGYz7g27wKh0BSGISctJHYnHW1CEa8ic+KkTmozNw0rL4h4k06DgmDHVNus7rlKcXRFKLOevee/I0Se1GWRzyk+oO0wqyjx6r1DUjV6JLBVPfOZuJii9nIn5VVXjEEZ532WK0qapIWyJY2M/Gtd+j83WnjehU/wnq0g9odd8RCiQKkmNXaIWgiiObqdiYnxvL9E8CiIDqj1HSz9ERfJcv6if1vnuAPPIFnbYvXPrF/DlcMo05ARvzO3gYz57lNuTkTZvqDFDq5tZi1w8fhy6PYGk3U5xcudJJvp0bY/
 lhmnohqY
 dFcfSWUSEAdZo4lpfrpzJ3eJp8ETGUoCqTSwltNVXTZ1qkT9KGyB3I/UJIqWhq0/ByDwJR3/Eq2qpNHcXJtpoMHmvvTc6joy5OuwyX340DETFQPHAHU0r6ZBJQAisCpFvfXBDcUIrLfV8Frp2zYBSftIuanWgHJzdskQk90HdOJTjcUR73YKpgd+4/j261Pk8q2wVGaDN3R3FSvNNdBRlUghQk/k0CiFCjvAELFSQg4LLJaLW5mc8BNCEbOnu95rNhaDSIyEckDQSxqF0zvnCTQCTKUx98wJd2PfpA+bGre7fVhskkQ+l1c+/BdXw4OZpANcA///f4AfG7sLWK685iCL5YVFvS7HujS51liFbQjP14mZi/CW0Bbdc52p6i7aJnnNXscOM1Dz7qLftOvwRcfvtXQkRUyrlqDUt0RC8oUZiHSKh8Ec6DnQB2qG3ehUf915yDdd0uT6YJGDJH0tg2jQ6li1hkxgmzEBm+RFDDURNHsO8aa1z2LywhJI6BL9LksWtFgPyMhTd0puoRguhbct6v11NY26n2IqQShn1XfsOpepxyBrn9QK8E9Kk3LxzWnpZxxlEa+1R7Mg19q+zf2aI6nwDpU6O6TYxiGxFiKcjCN49hNlqdpXWxAlXKIHrEB5trfNtsHOKzORTw5fnkucy7s/41UwOskLNfqkf46rKbRc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026=EB=85=84 12=EC=9B=94 2=EC=9D=BC (=EC=88=98) =EC=98=A4=ED=9B=84 11:51, =
Harry Yoo <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Wed, Dec 02, 2026 at 01:52:51AM +0900, Sang-Heon Jeon wrote:
> > If SLAB_STORE_USER is enabled, the requested size is tracked and
> > kzalloc() zeroes only the requested size.
> >
> > But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> > the requested size up to ksize(p), which might be non-zero even if
> > __GFP_ZERO is set.
>
> ksize() says "This should only be used internally to query the true size
> of allocations. It is not meant to be a wqay to discover the usable size
> of an allocation after the fact. Instead, use kmalloc_size_roundup().
> Using memory beyond the originally requested allocation
> size may trigger KASAN, UBSAN_BOUNDS, and/or FORTIFY_SOURCE"
>
> > So copy only the requested size instead, like krealloc() already does.
> >
> > Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> > Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> > ---
> >
> >  mm/slub.c | 12 ++++++++++--
> >  1 file changed, 10 insertions(+), 2 deletions(-)
> >
> > diff --git a/mm/slub.c b/mm/slub.c
> > index 8e6e900fc39b..9742c2825a06 100644
> > --- a/mm/slub.c
> > +++ b/mm/slub.c
> > @@ -7272,10 +7272,18 @@ void *kvrealloc_node_align_noprof(const void *p=
, DECL_TOKEN_PARAMS(size, token),
> >               if (!n)
> >                       return NULL;
> >
> > -             if (p) {
> > +             if (!ZERO_OR_NULL_PTR(p)) {
> > +                     struct slab *slab =3D virt_to_slab(p);
> > +                     size_t old_size;
> > +
> > +                     if (!slab)
> > +                             old_size =3D ksize(p);
> > +                     else
> > +                             old_size =3D get_orig_size(slab->slab_cac=
he, (void *)p);
> > +
> >                       /* We already know that `p` is not a vmalloc addr=
ess. */
> >                       kasan_disable_current();
> > -                     memcpy(n, kasan_reset_tag(p), min(size, ksize(p))=
);
> > +                     memcpy(n, kasan_reset_tag(p), min(size, old_size)=
);
>
> Do we really need this when kvrealloc() frees a slab object and
> allocates a vmalloc object(), why?

The case that i identified is below, SLAB_STORE_USER enabled:

1. process A allocates with kzalloc(80). write something to it and free.
2. process B allocates with kzalloc(70). get the same object from A
allocated. still 70-80 bytes have data from process A
3. process B calls kvrealloc() with __GFP_ZERO and allocates a vmalloc obje=
ct.
4. then copy ksize(p) =3D 96 bytes which might include non-zero and did
not originate from B.

So, if you feel the existing logic is not harmful to production, I'm
okay with that too. In that case, feel free to drop this patch.

Let me know if I miss or misunderstand something. Thank you.

> >                       kasan_enable_current();
> >
> >                       kfree(p);
> > --
> > 2.53.0
> >
>
> --
> Cheers,
> Harry / Hyeonggon

Best regards,
Sang-Heon Jeon

