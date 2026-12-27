Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73A6D606A31F
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUsylOx7
Received: by kanga.kvack.org (Postfix)
	id 8C4426B05B7; Sun, 27 Dec 2026 06:20:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 89C386B05B8; Sun, 27 Dec 2026 06:20:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 791CD6B05B9; Sun, 27 Dec 2026 06:20:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 575966B05B7
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:20:14 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3D60A80467
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:20:12 +0000 (UTC)
X-FDA: 85589519064.22.8A17629
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	by imf30.hostedemail.com (Postfix) with ESMTP id 4588F80004
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:20:10 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AUsylOx7;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf30.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.51 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798370410;
	b=XaUaJMF9yfZ3ehjWLeo4d3ti9rIeAUpVqewc9VyeVf9Q64aIPrrC2+WBgARyaLT5meTno1
	tyJ4AfkAinv7LVImFXDZiPRYDA6rQu0siVDsmH80n2RATCjjWG0tTZsQLalZAZbYPE+qLn
	9+ujEfYI9es+Ab0emKepOqjJYcoOXoU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798370410;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xT/skGIr/WPlxC3MzUcErMusdn4ovLzqF0g01xES6mY=;
	b=AC5O6Gj4dJmqlTllNHytR8kBCzkFfIwgoQGdbtZ00hiB4xTlGDmEpzdWluCezeWRH65pM2
	18GqAKYVLNSZThEBFJWfcqUN8b7lk9nZOVh43KPgWZhUnSNlVYZp/x/q5PXRkzrhNu/zAQ
	pMac+ry09WbLwoZmSzZ4huGm8ckiz5U=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AUsylOx7;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf30.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.51 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c5a4012fd2so3422632e87.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 03:20:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798370409; cv=none;
        d=google.com; s=arc-20260327;
        b=JcA3Gg+nWHXZhuJ4oa7DWbhB5Ql3EVlJFBmIDBR2K47ANWsAXs9A0Agf/Gu/OI3zO5
         vDOrugr46zXw24IHOPreP15kQVzpQ8ebJCTLKnE91Pu2yxy2/cSJrY/ikMR6NFuHMqyY
         0XRrcwzyfPqUlU2leRj7KHvCuqHazFaCSaSB0BIybYe3T1lrBniMHZ4p6/WNOZKKPpeL
         sBT7mhWKzWS07W8zOy5o6NVGLHbj6OxfQA26O1yxVDRApN4rqYH+oRmBMslKnxOGKvSK
         uvsOwvAApjbgyjLbS9CeR9jgEoK/lGF/K0fFLysTeW2y0D/0a9UlzPi8kbykl9h3GWLq
         Dbdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xT/skGIr/WPlxC3MzUcErMusdn4ovLzqF0g01xES6mY=;
        fh=fQqM5ncsLgWxJ8yc7wcinqk8ip2DGm9ARDqGIxJZAhI=;
        b=Je9043VGqYb0gtdgFW4NwM7a84i+txgrLyvVRu2s0JQzuyRm7NVi2en8T2LAWjBgZa
         3NZN8Rp9B78UPK376NbXHJjAQVdQ6JeChVSq2z+NoO2LOh24AArgGNkxRlnhoJ79tchd
         eWK01mIcCWoW0/L6+Y26msEpfQ75V9yLGN2ITlk6cUQpq+fUyjL35h5sOyXovHfnfJDm
         U3ZCYzALhldZZpVss13lwgYPazHViwKWpOJw2C0kjrMwBScMg2dqnG8is1A2u+iQHVrt
         NQj28f5Tu2HyadW7kY2TDvYzitT5VSrPl5jqtZ98gDAFWZ4zg3c5tPbqwjuQY6Fv8/H9
         q9Tw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370409; x=1798975209; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xT/skGIr/WPlxC3MzUcErMusdn4ovLzqF0g01xES6mY=;
        b=AUsylOx72TCozcmcu6k0ddeydwUDzvKnksVv+stYjgfzP570W1D1aDVTzIvpUxXh13
         tpOqpHY46nu82zToXwZ5coFqTGb3ilaCGJrvIL4//p6lnpymE++cK6CBFUsxLSzPXH3E
         WS+/x1+flVUJqWIfwSDHsORoFlwC5Xe0SGiuE2LUz7CwDXK2kMr+VHc5SUYvT5Dtyl9h
         OGfaxmwjMWFmBduqvOxZa2S/CLFxSbCvj1o/6KixpYBHKrOL31OOXltjH5p/wSgZ/wkB
         GFb6wtEfPB8ez8N2D940TVgNcoWGGruF2hiqazilbrXmH989wk1xMrVmlYeEhYCtXm1y
         mesQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370409; x=1798975209;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xT/skGIr/WPlxC3MzUcErMusdn4ovLzqF0g01xES6mY=;
        b=S4JmZr49XbvJagU6ccD8l8dNUuZoaVBPOEudWnDioW2wThVUG/dd/7Ko5KdM55nOEX
         EkvxR4z4LMGEmkoeWsgrAWpoZ+8PzBmt/mAAihIDxAdQ0XJOcmFKN00Zn2PbvfQQKyDA
         JPVvE1d6XVXZpt/9ICXb5wvmMStI1W3Wd2yLMvNODuOerrxugrhBtL5pO9KlLU1aARam
         JfyakmYRIjUM5WYG8ZeX8i3KXwpB8TthsI4gCJKt9ayaa+FNMetje00XP4NBSK+WNHpd
         DYbUI8wT8O+WIr23vNLSZU6NVspWJpHiQ/1pbVbpk04HFH8j5ON7YOpZ2KB4CyuXlabr
         E+zw==
X-Forwarded-Encrypted: i=1; AL+hErHZHUXb+87qiyAzII8NpUJMWXTYsSblU2jHxShk2CvMpAgi1XZBjgA7wLjh20KND/DcfTxnP0P+Jg==@kvack.org
X-Gm-Message-State: AB4q+uF6r3PMFv+hKiWikeyGQkwaTOfw+5H5Z96hTOO4KA/VyHxxcEvf
	5AKSB+JcLznc7ZbCI0hvAdLAyT9yTfGQTAJLwkjoXMStgvsWxL9oRTEIR6X108C3LpLAqEi4u8Z
	LhLwuvYsCOzEFqC62hF26eRx1WDRJp4o=
X-Gm-Gg: AZFdTZfj9D0nP5GsaM4f8VdouG0dnJnMpcTX5Aj7O/7pH4zXLfNa3e41hMmJ6U2a3A7
	84tbFOB4DZ+CawXvC5NFC1TBpoqsvD8DB68TCx0mFpZE5KwcAkGdIVAaRxyqicQLBivoMEs0XsV
	7ktuwDLcMgjNRhZ5kddAOCo9Y4ljtEOPmdZDdLXCYYZDpA+FU8ajkBNaLbDUEgdZ1R7l4ZbQlaN
	LbmEWUv6DBvIrWujefTfM+pMAWIq/SBLD0kA0sWfDt7T+3Jsz5tBf9ElekldrZlU5dUXYJJtmes
	KD7i/aaLotod779j1ztbq69I23di5kr9KfHtCuiBeqFpMMXGAMo99AF9q5hdGfpHzIdU6JCltjq
	wikDey9BmFkw/JJ/CpO4S2m3NUtZz6Vdl84Q1M38+3DPbPf2vwNytBciddw==
X-Received: by 2002:a05:6512:3b2b:b0:5c5:14ec:cd96 with SMTP id
 2adb3069b0e04-5c5a3ae49f3mr2941863e87.9.1798370408315; Sun, 27 Dec 2026
 03:20:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-5-kanchanapsridhar2026@gmail.com> <CAO9r8zMYN3JKwxx2CgiBQ7w+ctUsN-kXUXDkPU7Peab6AiaAtg@mail.gmail.com>
In-Reply-To: <CAO9r8zMYN3JKwxx2CgiBQ7w+ctUsN-kXUXDkPU7Peab6AiaAtg@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:19:55 -0800
X-Gm-Features: Aa3M54oRcsWB8lVUS7UMMT5twWJxZj0pjD4r2uyXIF_jbrZ4yfAhNAxrrNJ90S0
Message-ID: <CACpmpocp6axNPRazbLgF7fDzfG66sS5HGVjCA7Dua1zgR2ENjQ@mail.gmail.com>
Subject: Re: [PATCH v8 04/10] mm: zswap: Batched objcg charging/referencing
 and pool referencing
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 4588F80004
X-Rspamd-Server: rspam03
X-Stat-Signature: t6ppd8qjpiz35o75kd7m9nkrh8zz9hgh
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798370410-604226
X-HE-Meta: U2FsdGVkX1/X7zxY3WAKzxYYKGuufJIZmv8op/3Dn0KDkr73o/OBEin2g2uen3bOjp/ZzYBgSSNXjdWpaglR7ooj0iVcFR+iJPOv5sxV05iTuER/E8xBFEQFI16P44mW5q4KF8CKdtfiv46ZieX72DxRG2IOcLUNC5yvidXxVfiTcRxZoyHZSR6rcn2/tRHFuxQBC1tNzQ8uRtxe91vYxg7e5WL7DB97effmu5UuBZ4MuClHhN5xVX0Yevqi8MthExXImTLHEmqLxQbnTbH78mChFbirWFkuQ4212tIIcTw6PU1WKZtkQLeUg5Vr/CTz+BB2E5wENkYc59u2pk1c9+JGa1mnm4OE3K92rNkSU/yQktq6xM5GXgIADrK7dgCjmBwOQeN9ChwFr/6YMSM7r0q9bClNgbcGiJlJGB35MEuWneuazmrVxfovorbbpnhIhuvLZuFrjL8xA36DlxUXt0xisvhbtDG+vVypuxvE+0EGueN9Ye9gBAcSe+zhNiKV7y06NfJKGVYuLcseqjGnVq11y1cr2Rx0VKbCp3+GE3Y8mBc8HDCKm+C+d/q3i9kxqHPnGdjxGnca9krViuV5hKaws7X8Fgm5/G+zn9SYYAcBFlpthqrS72YjviiDgKZboAEQ+jUP5LahCGnmr9G8AeLpgPcJFrbcxj3PGwvguynoaKxAR8QCnEpPkXqiE87MsF/UFKipi+xpCTA7wbt1y7NBH5tZLT4XnfGN7YlHZBwtEro4GuOh9jh6rSDzrhnCountAQh3QL4PKSdAAb3RLmxquX9/pRIIAYfrobemDUIMXwTvy0LbZCaUREvhF6x2a+DYWIw5uu7ww4pbfmBoticxNKUdsdKlcCJW11X0u/Fa4zmwPFHbB9HiOm9tNJu+tvfWJNHUsaC0Mls8rDkiv+0YpXLqOhNIPk5KOkglkR2xHu+oV+oPDia0Z+zKAWqffHbSCZ6SNiev5wg0s3i
 morvJlQ8
 uuwo7Qqvdm/PSmkjQjwndBpb2proUc5xLCiwBMz1R4raZazFRwDxBTl9IRpNjCaTm3UqNTjztRDIvExAfPxhXRvp57TaU5ee+Gz1CSbip4LfAzzhtjVqR6r/CEF3YaVhIsk+kdinIKmaJoeomWL1g9H0gi8xwPyOWGQV8XDoVuFoGx9TwKNXHKylKDVxxW2TWraj8ots9rfBIfNUo6L3cCeyJySjBo1dAlIJC1FjFVSVcaQBJiqixicGuP1ADb5+XvxKWoV3Buu7qrtIvipG21rwNxvgrZ7qp6obDb/jeYxPspHNEIkFBUzYO6QCbyf9P06Az9tgTixEx/yqtnV9VHxgwNFp3NjGcDxIag4g92z7Wy4o2U9zp/YiY5quRR4EUvZzloF60DwHMIL+e7ijw0QSnjLGCZKOGIWspePuBCNXNmLR/AFTIdS/Wl6YEXqOGt2mWKjzzdM1C0hHVQvUTCQT6/XGLe6PvcHk7wqPi3PzPUkyLE82dST7jM+Cu9/bux1oS5SZPR65R7fJ3ejILg81h+e+e86yRNA1nfxbd0j8gRPy91Pg7RykIndApHgk8WXpmhE/2FcqxTXZ6vQv5gnb0AjVyFoH1JSn1D055v4LRev5fVbWkvb3K/dJfP4aLa3kfvjzEHYJ3DrI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 12:02=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index f077e59a339f..13bbbaf5b75f 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> > @@ -6348,16 +6348,22 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *ob=
jcg)
> >  }
> >
> >  /**
> > - * obj_cgroup_charge_zswap - charge compression backend memory
> > + * obj_cgroup_charge_zswap_many - bulk charge compression backend memo=
ry
> > + *                                from compressing a batch of pages.
> >   * @objcg: the object cgroup
> > - * @size: size of compressed object
> > + * @size: total compressed length of a batch of compressed objects
> > + * @nr_pages: # of pages that were compressed to store in zswap
> > + * @nr_incomp_pages: # of incompressible pages to store in zswap
> >   *
> >   * This forces the charge after obj_cgroup_may_zswap() allowed
> >   * compression and storage in zswap for this cgroup to go ahead.
> >   */
> > -void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
> > +void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t siz=
e,
> > +                                 u8 nr_pages, u8 nr_incomp_pages)
> >  {
> > +       unsigned int nr_whole_pages;
> >         struct mem_cgroup *memcg;
> > +       size_t rem;
> >
> >         if (!cgroup_subsys_on_dfl(memory_cgrp_subsys))
> >                 return;
> > @@ -6367,16 +6373,26 @@ void obj_cgroup_charge_zswap(struct obj_cgroup =
*objcg, size_t size)
> >
> >         VM_WARN_ON_ONCE(!(current->flags & PF_MEMALLOC));
> >
> > -       /* PF_MEMALLOC context, charging must succeed */
> > -       if (obj_cgroup_charge(objcg, GFP_KERNEL, size))
> > +       /*
> > +        * PF_MEMALLOC context, charging must succeed. Charge whole pag=
es
> > +        * directly and pass only the sub-page remainder to obj_cgroup_=
charge()
> > +        * to preserve the per-CPU obj_stock byte cache (which is u16-b=
ounded
> > +        * on 64KiB base-page kernels).
> > +        */
> > +       nr_whole_pages =3D size >> PAGE_SHIFT;
> > +       rem =3D size & (PAGE_SIZE - 1);
> > +       if (nr_whole_pages &&
> > +           obj_cgroup_charge_pages(objcg, GFP_KERNEL, nr_whole_pages))
> > +               VM_WARN_ON_ONCE(1);
> > +       if (rem && obj_cgroup_charge(objcg, GFP_KERNEL, rem))
> >                 VM_WARN_ON_ONCE(1);
>
> This is something that should probably be handled within
> obj_cgroup_charge(), and perhaps have it depend on the u16-bound
> directly.

Done.

