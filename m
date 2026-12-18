Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7DD5A606A332
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 16:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YfxNDICj
Received: by kanga.kvack.org (Postfix)
	id 676D86B05E9; Fri, 18 Dec 2026 11:58:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 627E66B05EB; Fri, 18 Dec 2026 11:58:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 515F96B05EC; Fri, 18 Dec 2026 11:58:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2BF996B05E9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:58:33 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AB7304082D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:58:32 +0000 (UTC)
X-FDA: 85557712464.10.B7FD4B2
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	by imf09.hostedemail.com (Postfix) with ESMTP id A4886140005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:58:30 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YfxNDICj;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf09.hostedemail.com: domain of surenb@google.com designates 209.85.160.179 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797613110;
	b=U1xb6/dnaEGYu/eweKAxvl8VI5HcfCj7EIsVlSEIbUU/pwYvJsVc2L3VktEZFy/cMwZixb
	5ZmMNW6NJ9E1NNCFXzkLy783TM8Jxxm4uFkH+8bvvAyspKGxkxDvq8H+JT1GnXIfeTbULu
	OyFgkMet4kqkH0oS1xc8HBiNzyft2Wc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797613110;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xitw6GO692N37F+C+lEcIH5jo/S3NNR1+hhnzeZFaeo=;
	b=Cul87DXF6gcKB9mlFrM6BegpEyIGUdDrbxavlmb0Sz2+zS9NuHygx7KbO42GZVAAqi3OeJ
	ATQ7L02bMd/pRA1Db7V8OKZzvBLHzIaZ2rAVGP/kGqlFPlEt3VliyocTY8AbzX33uRwv0b
	O9bCvum1143iZm/LQPoJ/VY//bT9/Rg=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YfxNDICj;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf09.hostedemail.com: domain of surenb@google.com designates 209.85.160.179 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5605ae666fcso29511cf.1
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:58:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797613110; cv=none;
        d=google.com; s=arc-20260327;
        b=ksLj9MgcxWcPFPH/+WA8kjigZuo+DtlUYrAw1kioMroOGZMkAiYI0hha+VYsKRiJSw
         cGdp8amZ3s/XBPUdHxJyCDm0DWeCOUdPn5B9dn69+2Qqq8aY949RE5moVZOKS5MK/biH
         Tvbjr8z75YcqwD5XRm7nXv1OCmz4gPEweWNVrlfv1nPUTE4Jtcjp00FN4xC+537frYrX
         wkhXaVg6eTB8AXiflyJaqHP9QknuQBTG3g1o38Lh1Gts8d6X8A9vQl+BMBOvrW9RpSL1
         Ev2hoASl5G7XSYCZUXhR3XCelFG3p0iO0wTw4LkAC+825aQH1DNp8nEWG5JvZTqqnz2u
         oD6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Xitw6GO692N37F+C+lEcIH5jo/S3NNR1+hhnzeZFaeo=;
        fh=7al2vuGvF1lt7tz+hPra13G8DUQPzJRgc6YEBbGBQH4=;
        b=B5r/HnB82y49JUsz88RXUNJF8AJoc2v9X+Vq2n2s9NoMC4HAJHnZOrBKd29jRwQRwG
         /iP0QTThnRclBv2nsqHaXeqNB9pbs2zJOrXHOGV+XSAvHS6tAWEMlbZ/57dKEHh1hHl4
         Ts0wyDDEg6uZbw0SEAER5iA3dBDF6VrCgnyOHY4aqgmnp9HTjpMLyVW57AIUcuqVDqja
         KCJiR398gDoSKtG3rKfDVrSZHsmTNhUDo/wP1vwqvk56R2dS4hiW7Nx6vWgUHpr6aJKP
         WYGXs7H6EoRcy8CbF0OA+IaUxzDVxl76YWHk36E18hLlCI7829X49JXIVpjKzD1VCfMm
         HBZw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797613110; x=1798217910; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xitw6GO692N37F+C+lEcIH5jo/S3NNR1+hhnzeZFaeo=;
        b=YfxNDICjZa0oVfq715WOoQbkXd0EjFk9vpb6zq4kRctip7mva0mhbc3vzRxTDbz5Tp
         ycdspldgdXH6DtjHh8sF8/l3WBD6DwKkHcn5KwVeMZ+c//eI9HxQtxxuS8XZdynPMYMa
         WSfIsbzRmgTDdUudKTXx34MTm7lUpGl2QbxZ9jAHPpVwuzlbiUTUYRx1Q/ReoHEFtoaV
         pjZOPGnEANl1jpuV5IRRHZkUQJ3lXCv/9LB2esOQ9gT7QHYsez8nemOlsvN/6iI5QXKU
         3mHXGxBEg+lNnG7HH80sO332RNGXPqsi+e9EzPrQZSJrND9P+YHFVL2GLqjFJ2FxX79p
         lVlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613110; x=1798217910;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xitw6GO692N37F+C+lEcIH5jo/S3NNR1+hhnzeZFaeo=;
        b=2r+Nya9AoW0JJ1AWMu7IiHNCeefyeUMTyoxoo+3iL0IwL9qSO/bc+F4S3+pR2KF9Hu
         EsfBPmFh16kmcHkU01tmiMGjrrbzgCaQKFAnZAPQ6YArRl7/tYUpbCWmrHVclpGDdGXB
         VButf6qcjaR8GYj8Q6KPpM452LXzlwJLUWsVdFUSl7oVt9A366A6R4ktcsu6YuIAK0SM
         cEY0UB0XgHqZuYU+P5UvDpmqT2vGH10V222zD4uyJLwanGjJ+XDwdEWC8ztCrpKezIUw
         4CBa6+zZ11sVMo7QHx0v7N2DRK8EFQIP9nGPd5xS7YkJXjnz/iJMdldhncPRCLhwaI9j
         OJrg==
X-Forwarded-Encrypted: i=1; AL+hErHb+PIkRjS61U72AiWgOc2L7Gn4a2357StrDWD7ItG9iEVnT3chO19YWO5NCYmYkTzUHXpEwPdP0g==@kvack.org
X-Gm-Message-State: AB4q+uFOt7T0MnkU9JjBCogmEBvIfg0yF9c4RRoPDzifiryma9ZKfUYd
	0ijQJi4/8+woVxN2ASbc2SfItZmAFY8weyaBuerynkDxBjqQJ6j7izKXr5EQB3W3y69LkZU9tJT
	80qCKr+60JIG3XeYeWTViouDHQTSbzLYrNoWZmMui
X-Gm-Gg: AZFdTZczP8uMsDzdXEPBC9uBK8+ZsBVlI0r02UtI2DCkMSuuYowqdLjY/PraQRr8rYU
	vW8ckBLF9mmhoAHCvxB7oC7O7ZUUZT288qoaNe4WOzRPQLKMbY880pSwRH5pPkuIQd7zmpkbwuQ
	ybJnzHl7nmxPUvK9je01BLS9+C4SI6GlChI1l1QOLe8fUaGy1VKDbaWEhAQpVfler5jRQgjL6gh
	f5IB32jDs9KNQbZJhN07elrZZQq1BcRy9JWmQaCnZkcVVI/Dq7syHByauynBiUiLaZIqgGX1J+G
	MlxfX0IZZAb2cMBt+B/4uBD7eH3Etw9TAtpwhhUVeDl/wxhkYrYeEj59FgT+UV2CrZ28BlYP/6O
	s3ZSzdhsiIqgtcHWifKBCqNZQMTjXZA4vX6Ok0s/Srobma66NDO4Oz7xbCYINkPnUblC6h3YJPg
	7+IaGFFqF0ha5RU1k+
X-Received: by 2002:a05:622a:1e08:b0:560:217c:2a2b with SMTP id
 d75a77b69052e-560671f0e51mr621011cf.10.1797613109076; Fri, 18 Dec 2026
 08:58:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217164853.3671152-1-surenb@google.com> <20261217164853.3671152-3-surenb@google.com>
 <CAL41Mv4XJcW_f3YHu5TJ8-n_cHDJ0skYBE_XW5DioaSFoBdEkQ@mail.gmail.com>
In-Reply-To: <CAL41Mv4XJcW_f3YHu5TJ8-n_cHDJ0skYBE_XW5DioaSFoBdEkQ@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 18 Dec 2026 08:58:17 -0800
X-Gm-Features: Aa3M54ruOTIatDf8vQfytffJMiSgKikfOrwkjganUY6qMsa-g8GHheCM66i3DM4
Message-ID: <CAJuCfpF2G3KnbmzYqAMMjvcL5fj0fVEzZkze0SNDmfS_hizmxg@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm/percpu: allocate obj_exts only if memory profiling
 is supported
To: Abhishek Bapat <abhishekbapat@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	dennis@kernel.org, souravpanda@google.com, tatashin@google.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A4886140005
X-Rspam-User:
X-Stat-Signature: etptgcr7mmtrwdgdxarb7o767oy3todd
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797613110-775944
X-HE-Meta: U2FsdGVkX1/QgB/mdPN9LsUbc75k2rvkPNpd3dbYpVpycvvYsjB+GvXqIX0whMC6ahsK/IrUzBg3IUNaCPFC+7KAcBpLZSt3PHlPZeTP7wNJ6lSAwYc6Pfx+Bd+ko1+k2f+jkfgDD9TYPWksqjX9wNbGq5fECiO1zKJ01ptjkxhiJEac0WGrztH0ZkQbvPWtF9IjqtG+8MyraMgAgPM6NZfsc1N7AiLXUoi61KpNcPAfjQfJE9RS0hfkM9YbWie9LJBCRWLlNj1uj4hUhrlvAICWeFGLnvB08AVol1hL8eMe7c157ep7Cfl4GPjjmTRxR/6VWae1L5wIyJDq8iJ6uhddq7lr4K/89MiBcaEOvQ0MRF0D1qT9rCW+4q63S9g51+dw4UDeJ4RIA8XRwN0mpwSulUCzddKauScSOzgFtSU59/Jn51iKofDZFLoCC3gHuh7xUVr3ZZ2vpsvddXn3J8ajS5j9TUoSIq7PhHSfDVymdmW0Q5xffObF4D3xMX7FjZbql/IGxnA+1VALW6d3qSB2FNxnsEZYvNJpWgZfELrmhRMTzNLqOu3ttw1LwcxTXcpQbs/lfjEWQEMIHcWIcgtij1h3ZD/RUxvKbiswEgRUCZlBLKEMai63bJZ8OZ09wUqyH3lmf7DwNR805iSILYVKffDh6ge7kmQbP6Jz7EMu7MTuIWYMdLIhx+wGEU8PbcNnFSpQH1/EB6F40q2gQTsGXfVhO9xp7+XU44UpooSyq3gPGL0A5aiF8mXAssaojhdEX4d4WsGpK1UUWT7GQTT0EzQGXu6/WdIG2vuHZagB5qi3EBCqyPprPBI5ofjPMtpNBV+N2V+vOctqaobFSMeEGyg7pUjeVxz0gPNh4jblUeG8NSFcCE1fHVctfM+b4oR2Sn4h5OjaWRmItfbvRVJLQ0JzfDUgVCiZJ89brcvSQrME7JD7A4vl2c6t3jw41KrHe1KwbxEhqd+UblC
 FxhP0Xdu
 /WtojQUQXyd34BIYwAq1JL/EP7lzxkesljZpQNQU8KXhcnhBDYto04SaEiCRhEKbs1kP2fF0k+p1b5SVL4LsPtN1pnBU9Q23KYWEJj4ie6in3VYNeuCtegP2ox2u+27X3p9p7zhrw2qMYlHx2KzHKayw6wS66TLSnz5Smp+C7p1TW6pRvX7bxbi3cU5e0SczIh+UZOwxscLlPOIpbgcEHtnrGEWp3iOolXBs3sDVvrUBWGGJHQChk3Cr0yAERx3n0g6RH8YZcDqMOnmqitM5hE61jTu0q8ZdJ1mZ5+NNs6J3ptH90f9yLJqQY07jnRUvVW+ySTOUgR+FbJA+RijshUBYZjbhy4imLSRGYx7C21Xc0UDcnlVY9HUKnwtDV6Hdh6YveOvSutZutzA87xlmB6r1MB0+kUDSy1Y9zL7E2w7aasCVJloTuI2xrqKBMH7HB/whdlyovFyZ+/d7TzJviTQwITwIFGisdT366cGUzgudraNsgjw2C6M09QDqC8joSqWQTll4DRQs0q8pF0+LCujwfS3WOIP0I5b8VrxrduuB1meDY9x3zSQ3twhtud3ZYkqb+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 9:25=E2=80=AFPM Abhishek Bapat <abhishekbapat@googl=
e.com> wrote:
>
> On Thu, Dec 17, 2026 at 8:49=E2=80=AFAM Suren Baghdasaryan <surenb@google=
.com> wrote:
> >
> > need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
> > enabled, so every percpu chunk gets an obj_exts vector even when memory
> > allocation profiling cannot be used at runtime. This includes:
> > - when it was disabled with sysctl.vm.mem_profiling=3Dnever;
> > - when it is not enabled by default and was not requested on the kernel
> >   command line;
> > - when it was shut down due to an initialization failure.
> >
> > If kmem accounting is disabled as well, this vector is never used and
> > its memory is wasted.
> >
> > Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
> > instead of the compile-time check. The early parameter is parsed before
> > the first chunk is allocated with pcpu_alloc_chunk(), and support can't
> > be turned back on after boot, so profiling can never get enabled for a
> > chunk that was allocated without obj_exts. If support is shut down late=
r,
> > chunks allocated afterwards have no obj_exts, which percpu allocation
> > and free hooks already handle by checking chunk->obj_exts.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > ---
> >  mm/percpu.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/mm/percpu.c b/mm/percpu.c
> > index 3a42265a79bf..60439d34040a 100644
> > --- a/mm/percpu.c
> > +++ b/mm/percpu.c
> > @@ -68,6 +68,7 @@
> >
> >  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
> >
> > +#include <linux/alloc_tag.h>
> >  #include <linux/bitmap.h>
> >  #include <linux/cpumask.h>
> >  #include <linux/memblock.h>
> > @@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk=
 *chunk)
> >  #ifdef NEED_PCPUOBJ_EXT
> >  static inline bool need_pcpuobj_ext(void)
> >  {
> > -       if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> > +       if (!mem_alloc_profiling_permanently_disabled())
>
> My AI noticed a KCSAN race here which I think is worth mentioning:
>
> This introduces the first runtime caller of
> mem_alloc_profiling_permanently_disabled(), which creates a potential
> KCSAN data race on mem_profiling_support.
>
> Previously, the only two callers ran under __init:
> slab_obj_ext_has_codetag_init() in mm/slub.c directly, and __init
> new_kmalloc_cache() in mm/slab_common.c indirectly via
> need_kmalloc_no_objext(). Now pcpu_alloc_chunk() calls
> need_pcpuobj_ext() -> mem_alloc_profiling_permanently_disabled() at
> runtime under pcpu_alloc_mutex.
>
> Concurrently, a module load hitting reserve_module_tags() ->
> shutdown_mem_profiling() runs under module_mutex and writes
> mem_profiling_support =3D false. Because these two paths hold different
> locks and access mem_profiling_support with plain loads/stores, KCSAN
> can report a data race.
>
> Could we use READ_ONCE(mem_profiling_support) in
> mem_alloc_profiling_permanently_disabled() (and
> proc_mem_profiling_handler()) and WRITE_ONCE(mem_profiling_support,
> false) in shutdown_mem_profiling()? (Either in a small prep patch or
> folded here.)

Thanks for catching this!
Yes, adding READ_ONCE/WRITE_ONCE seems like a good solution for this
issue. Sashiko also flagged it. Will add them in the next rev.

>
> >                 return true;
> >         if (!mem_cgroup_kmem_disabled())
> >                 return true;
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >

