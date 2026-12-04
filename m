Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E956C606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T8QsC38s
Received: by kanga.kvack.org (Postfix)
	id 011616B05B5; Fri,  4 Dec 2026 13:31:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F04156B05B6; Fri,  4 Dec 2026 13:31:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCBF06B05B7; Fri,  4 Dec 2026 13:31:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A50906B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:31:54 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2EDB21A0158
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:31:54 +0000 (UTC)
X-FDA: 85507144548.25.6A7649E
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	by imf12.hostedemail.com (Postfix) with ESMTP id 0AB914000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:31:51 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=T8QsC38s;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf12.hostedemail.com: domain of surenb@google.com designates 209.85.160.173 as permitted sender) smtp.mailfrom=surenb@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796409112;
	b=cbYOI64wsTMTrO/EktC+DbG7A08ce0fRl5quuahlkpTJhCnrPDJPLk5u1RaiQagz6SDLCW
	P30RuPBCENZ/jckPyh/AaDK84SyWDEtFIzcepyV6nlATpTc1y1zaQuvAATaRRGgxoUmvPs
	yOVIux7/F/xr91wmGH/XRlBKrgYNN4E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796409112;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MkHkwMdE/4X80Ywh0atF7IaCbxlgGL+km4OAxH8v/3o=;
	b=S7nMFQwxTy8z+w3yOoQz107HpVpUJbzoX9iHBBFOonc5S/3aGXTv1NSIIntUnXJ3JZ9HUm
	i5O7n9wH37/H2D9J3uPO9RHGuwjCPrriEadqJXVoyJPbE72JnS4arAPCmyhG+c/DAq4Q7m
	NerU/PmjQV/kiqEGlM5J2W/OS1Zuqmk=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=T8QsC38s;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf12.hostedemail.com: domain of surenb@google.com designates 209.85.160.173 as permitted sender) smtp.mailfrom=surenb@google.com
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55be673e029so13221cf.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 10:31:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409111; cv=none;
        d=google.com; s=arc-20260327;
        b=n/A1ZPqpSgWwTIMt+0CO6+DUlyRK5jGOPU54qTHBbYA6L9vYxaB9e5fTzdaAlXFaG6
         C+hmboU5vnRPv1RLFPSvE/+/TEq+vmV/xSds3Vu04iBixSBU8x6LkiM1OJv8zNoctLXA
         kMYNTwnWGGVU4PgJOj4wCwuiZ61/D451Wqh1x9dFfFtnwo+idLUTPotlz8mUTxE4vRrn
         2PGIckK1VdLKSJFS8umrOIiHpSKzml7FRJ5QDJmOjHjI14EoUehHoIQSUc+cMmnisbfk
         dEc0+Bgv49hauCNKnQFTyDN2HwERLOINNnrPgs8lNQ/KBCRsDKdkqK5RexfcvdUbUccP
         775w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MkHkwMdE/4X80Ywh0atF7IaCbxlgGL+km4OAxH8v/3o=;
        fh=PyBDvDf00pKoKyWVaSPMuXJFW37+10J3/Xg4H+8utKY=;
        b=KBQl6gCtBsEefYv4/Vw0GxoY7lIJrx1Y7lF1JrSMyPDFbE504onOFMHagOzBJUjPPX
         U9ZlwECvF/baqKyBBC3eN2lDZFKXxB3SVLMDUe02pDQNurtt72ia1aPGkJuK46i3D5D1
         mpJb5ecU33F/dr0M5UlSraSR9RRP9BuRiWxWFNLJKM8BpmiFl96i+/Rur1705DRDmL2W
         A33cx5R8ZtDM2NesRBykVLur/RtA07hBCPHYM/hpTSynr6ahfeys//ebG2uYUn63XuqX
         BlKshcHu9SLFBi8MvuC0kdnMLQqkDfD3ORHUIT0aoYlK6ExGAetC8CmR3wAJUQyIWRxZ
         s5KQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409111; x=1797013911; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MkHkwMdE/4X80Ywh0atF7IaCbxlgGL+km4OAxH8v/3o=;
        b=T8QsC38snPZz8HYwis+2dUjyKgX186blrKJGtIE9guLFLUw6mvOkrLYdyGZpdh7Ero
         1zIqsZ67jXgNCWp3dE2j109CWYiF1KjGBWacJvnZs9wEBZLwP30uKcZ+g7yCsQ7sxFzk
         oLD3fYgU2GlVH2I6YoB0ujKW4D5AEsOiktgF9j2E5GYoIv5wWmmoOxl8Ypn57VUjD7RA
         FrjffXoV/+ureMH05wiqqCNFPGcnxlRCNCphk7E75YJ7wr5MdjZf1YHRxfZ5fKxNV+a6
         1P0DnlOTVTR5nBpRLMCD8XHmKr+3E0b3T05ROOqklQMivR9cg6EGQQlJb+1kQoiWlQCW
         +dkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409111; x=1797013911;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MkHkwMdE/4X80Ywh0atF7IaCbxlgGL+km4OAxH8v/3o=;
        b=x6cQdIJDyT9rZplO3Lo/H8MqQNVl/yMXLXo6FHOCm+cuiyoa9DZlUPB0fJYKN0iPWd
         /w3z7NBn0Kw05MehWbbHsqKAsCM6Xtb20tfiAZUZxLHsNh8xWtj8sV83/yOsA4pdjWD0
         v6OgZOVBEfOVtdZ2nRBPj/bTwf4xUx8JOOPFLzXoGxZUWaoh+vgvqNKXWZDNopNV+jXE
         sa0pw8b/Cmkc9BiHrSc9nSiQ0WUIHKGU0Sk3P8lfMmeY9cIeTEv4PplwB/ATsxcyi/Mg
         ITt8f9VcthLwffTD62uxmBDnSWpj+PiulkH1UAL/q82PlVELAAbx0rw8BQfkNuoxod3q
         HhsA==
X-Forwarded-Encrypted: i=1; AL+hErEBZx34Y2KryBED5sAiPUnHXmoP7KsvM/0IG9dRyyefCdHoMSZdClzFvSfqMAQ49TqXOF7diEEJ9g==@kvack.org
X-Gm-Message-State: APuU4Z+n2eiI2xJ/qq3i390PlsAy916NyBtCoZNJ5MV01HsR/FFRyg2c
	phDoIc9cDXquy7ejIk7dkDMDf4Oe9w9pYzn0vX+5bYxRoIcWXdaLD5GB7aPkIEQeNuTBi4HCnrs
	CJLh9jd1S+05SYQ8cIC68eIHN+keCTMIk9AstiRtv
X-Gm-Gg: AZFdTZd/iZSXNErr6+By6PRePCGsd2R7OvMm32HtgPQSLpr5lDakeAaIC1+NwH/wOVW
	3xfp4tLmfe8v9k6zSKK0fFfYO4Z3DR1uBvHMJpHZqlcrdl2OKpP9tHd5t9iK5FjKqx7DCTwvIxJ
	vW1nIQebAc+9ursty2lcgajrtFk4L5H++hSjQMDlYrR6/2Zvak7WTgtMLze/ovkzqbruc7APeZD
	K84qyHYw+dCE7yw3hCDexKWy6hOqcg7lFT/024TAwNIqc05AL9JukbQa33pWQJS5vjei5dNrSxj
	3yWkrUkE3QUZNsecJuroTMYuYtuN282fy6tyyVe4W2s97iVh+29XO5nMhGDm8p3H1LWsqAa6cbH
	hVP/aQ7h83eyf/xlOKsfYoBZLNC30hU7VPLJ4ZfJ0TfQTynZpnSuHiHOJhg7pZ8wvBvXDS4Y=
X-Received: by 2002:a05:622a:5149:b0:535:30a:76c7 with SMTP id
 d75a77b69052e-55e47d662demr527041cf.3.1796409110325; Fri, 04 Dec 2026
 10:31:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204015630.4095988-1-surenb@google.com> <20261204015630.4095988-3-surenb@google.com>
 <2khpoan5dnmkx4iqlefg6ggyzce5rmw4z4k2adonx33auucawn@utrcbxrp6xbf>
In-Reply-To: <2khpoan5dnmkx4iqlefg6ggyzce5rmw4z4k2adonx33auucawn@utrcbxrp6xbf>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 4 Dec 2026 10:31:39 -0800
X-Gm-Features: Aa3M54qCaapvv1Po1yradK-o7DE7rVR8-MpOnu3xqvYsJXfkwgIG0fZGB7vRAeg
Message-ID: <CAJuCfpFJOcWv3xDeO6-Abt=Jc9pBvyibVWofoU2TPH5HNFUtZA@mail.gmail.com>
Subject: Re: [PATCH 2/3] alloc_tag: do not leak module tag areas when removing
 them fails
To: "Liam R. Howlett" <liam@infradead.org>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev, 
	ziy@nvidia.com, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, pasha.tatashin@soleen.com, pyyjason@gmail.com, 
	usamaarif642@gmail.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 0AB914000F
X-Stat-Signature: 7xua4f3yusf7381djd7aedfo5u4sb9bs
X-Rspam-User:
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796409111-74664
X-HE-Meta: U2FsdGVkX18KkZka3DMLvel3JdvJxLnfsfrFzncS115X8x8gXPUWYY4qJjI05/TK/OdYNOqkAk5Kv+6Ef54fWPyE8keMIrm1eRNtZk/RiAXvzvLMAvo9ZA6lyMX7dYXrlvhm5gqigfySeDDoB4dj7Gdg7ttwKgSyCj8SOsFivJPrMNilqh9UwscI5pKDQ+FGK7uTH1v6HynJStJqXqlbT4IMKsBI5oR1kafU+3sU+K3BTIVUXgDu2AUAE3Mm9jKPB/5MuUmd6Dxw8Icjca7SXy5GVjCg4kDkOXpXiuQ+RWSrnu9Sn9wJYjJ5tQgKQQTZkd3Wnc781GznEbly7PJPvvhkLgfy9V/HA2phep1X5/MgclcyXk9F4beRQ+Zoq8f8G16yZYxP/z4RUZJWBzmKJLQWQvKiyDGrqkYKe3QrAkYqhmBtAa67xV2BGwTDZEzogypZGNPItEAFw3YXJz7L0+3QobW/JExfn/6UHE4Uu4tGadAZmxe2+NDNRc7kz220X+2aJhUPu/i7wibb2Lv1G46rRXQP5hhkIbyBjHZyKBYCaWsjM0bJtCXv9iXuvn6QCtkEf9abrLjoj4pob9KrSgAqFHfzWSsXpUa7DBtUoH5S22tMIJJQzjz2lF+8N4ay3ghJoGspnt/NWm8DQ1u5jAo/uGouJKp/gEOFCtPNG9eyg4tdY4utx9HLiYsiW7zoK5BczGFgB/vyn2wOk2//eyVlDI1UaKIzfneG9Glvur4ne1Vuo/udd44Jp/L9HUv9frz8DAR4h1FG9/SfOqa6Z/l2Qsb9TtxUDgqk5dhMjhtHN2Mi+aZqw/zFQZ5HbbLwWRB/t8cvYaU+2f677MfKKMewkNW2M0K/5R7jYkBVvzAS/SHmLHwX4GZVkLITRFJMy2Lgxtej+huC4yKmEvYVCErxVnQDJP1NnAaDQ8IiZBAjakwyA6isq9EFPsISpAdpfwhJ+Q35ByxptHQXPxs
 hJYxlcde
 n6A8sd+Xd2GRThA93NEGd7qzvnjmbeY4oVfdpdexbPSmvbas2KF650ASv8sE8TWdeNtd4Q5L/3SmApf/8iP18ocZIA+4K/pWP3z8ycSG0YTAhuv/plQsecFJoUF5fsyDfr6fRkj4BkBh/OK1EiGV5iAfCHXYHDs/acwKL7KS7xA7GAd7QCn0v3HABVN5+1enXe7iYoBYDINNw8L8Zl6CWVH+EGk1Zssnpu5S1a8JphZnqNFc6aCN0K+dmHGZXSgOQIhZVWMfYGdVCpMmSNpXYnqGNu+bMFIQidMvjrTxY4r6zt0io6WHWRyfif4S23+oOOe+p5iWzpahr52pNhv+qYvXhUjulm1ThozEKrEwFxi2s9V1ovDpfJSpgfwChc32F5FdzeCEuyeweVAYP/tOWORWp/4mMYDoclHzv6izYwQf8b/NFzUdXuBEARC1LYfsKhx85+ncw/XgCTTzg+WJTBaJLeqEghcxHAuZkw6XRaLknyIHdg23A+gAvO0WB74I8FDeYj0/mfC1n78ouwbeAvOLbDqdPZHSK+QNw3oCp8linGbdmdBmyIeh6FEVjGKo2VP7G20NVVE3CqYZ06BbC7CEe3gwudVjvXN9jPMJxpJrTm+zeQR1ExRgN4OFD+0UA3QcSYCZAehKs606oaXBbvXPNWg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 6:29=E2=80=AFPM Liam R. Howlett <liam@infradead.org>=
 wrote:
>
> On 26/12/03 05:56PM, Suren Baghdasaryan wrote:
> > release_module_tags() removes the area of a module, and the padding in
> > front of it, from mod_area_mt with mas_store(&mas, NULL). Storing NULL =
can
> > merge the range with its neighbours and rebalance the tree, which needs
> > new maple tree node allocations (with GFP_NOWAIT) and therefore can fai=
l.
> > If the allocation fails, the area stays in the tree and still points to
> > the module that is going away. The maple state is left in the error sta=
te,
> > so mas_prev_range() returns NULL and the padding is not removed either.
> > If the allocation fails when the padding is removed, the padding is
> > leaked.
> >
> > Use mas_erase() to remove the entries. It retries the allocation with t=
he
> > tree lock dropped and cannot fail. Dropping the lock is fine because al=
l
> > the changes to mod_area_mt are serialized by codetag_lock. Marking the
> > area with unloaded_mod replaces the entry in place using mas_store()
> > which does not allocate and therefore can't fail.
> >
> > Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contigu=
ous memory")
> > Closes: https://sashiko.dev/#/bug/linux-55c2bd22-02fc-49f6-9ee7-e431172=
24340
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
>
> This works.. but mas_erase() will drop the spinlock and reacquire it.

I think that's fine because mod_area_mt tree modifications are done
under codetag_lock anyway.

>
> If you use mas_store_gfp(&mas, used ? &unloaded_mod : NULL, GFP_KERNEL);
> then it will retry the allocation with GFP_KERNEL after a GFP_NOWAIT.
>
> The mas_erase() will use __GFP_NOFAIL, so it should always work.
>
> I'm happy with either way.
>
> Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

Thanks!

>
> > ---
> >  mm/alloc_tag.c | 14 ++++++++++++--
> >  1 file changed, 12 insertions(+), 2 deletions(-)
> >
> > diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
> > index b4e55bbf57f6..7c12053445fe 100644
> > --- a/mm/alloc_tag.c
> > +++ b/mm/alloc_tag.c
> > @@ -1087,10 +1087,20 @@ static void release_module_tags(struct module *=
mod, bool used)
> >               used =3D false;
> >       }
> >  release_area:
> > -     mas_store(&mas, used ? &unloaded_mod : NULL);
> > +     /*
> > +      * Replacing the entry in place does not need new maple tree node=
s and
> > +      * cannot fail. Removing it might, and mas_store() allocates them=
 with
> > +      * GFP_NOWAIT. A failure would leave the area reserved forever, w=
ith a
> > +      * stale module pointer in it. Use mas_erase(), which does not fa=
il.
> > +      */
> > +     if (used)
> > +             mas_store(&mas, &unloaded_mod);
> > +     else
> > +             mas_erase(&mas);
> > +
> >       val =3D mas_prev_range(&mas, 0);
> >       if (val =3D=3D &prepend_mod)
> > -             mas_store(&mas, NULL);
> > +             mas_erase(&mas);
> >  out:
> >       mas_unlock(&mas);
> >  }
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >

