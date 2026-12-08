Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B39E606A335
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zDaDc+h8
Received: by kanga.kvack.org (Postfix)
	id 43F3D6B05B8; Tue,  8 Dec 2026 01:13:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C8AC6B05C3; Tue,  8 Dec 2026 01:13:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 268D26B05C4; Tue,  8 Dec 2026 01:13:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id ED9B46B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:13:14 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8A66AC0B6D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:13:14 +0000 (UTC)
X-FDA: 85519798308.27.7AAD2E0
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	by imf13.hostedemail.com (Postfix) with ESMTP id 942E620004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:13:12 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zDaDc+h8;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.47 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796710392;
	b=6aDqiu/ysqkfw/MRqZYP1SxwD3VfyXu1sZR0T1NwhkfCZevB3Xtl6gUtbYpOANJEcLX3DB
	QzqHf6V6u2UVWzRqhCfZjKnEO1SE7pKgFNwlC0TnWV55ef79AtjRpvWeF1quHvVvxrZN2A
	kA21SIAAbzTLeU/bjcI31XtjU+Zq0EI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796710392;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1xhzWh3GLW30CxvQlbmQNgiKt1Genub1knuyjDzfSHU=;
	b=haAyjlWB6cLUlrrOcvw5V8+fGDblejN0tkoyAzRYPN1MbtbBwiAD3R8gL6trzwNyu2aMcc
	NeYdEq73RD9WtY0wbpnqNV13vJLcFaZaBfeQAlB+RYAK/V9EtJGDqMJKM1VmWvSpr7L9vf
	3VJpQ12T8lddsV9yyk0Nvnlr9SMQnYc=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zDaDc+h8;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.47 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so1362855e87.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:13:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796710391; cv=none;
        d=google.com; s=arc-20260327;
        b=N1cNe2uMLSX47+qe5MhOlOB//YTEAW+FZHQZXzl+8i0WssO2b+5wsnMUNnkiIhzjss
         FSBBi4/c+i5cG99z7AP5u0B3aYEhZFlWoAzvM2no73+PFovxPu0pGCQ8I1SVs9/A0Oqs
         882ob6ugaCTA0wiAaEhgoJK4pvYj0Kby9O7n0WHiXZuPyVGthZoUVEyOjwCznLWeP6TO
         2bpEbg5kyTK4FPYhUi4OF+lyEXgLcMEiu3MeV4szLp54M3uBxAAdKm1qjA8W5/sZJbnw
         XdmgKGPzMIfhHXWjOy2zbF1W4ZTWMKjN7jGcCNh8vcCkdrZ0oZIkiO3Iy2aQJDLVlYMT
         AfXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1xhzWh3GLW30CxvQlbmQNgiKt1Genub1knuyjDzfSHU=;
        fh=kOxjypOUJDl5y+hd1+oHNEKfVzsnQEajb+FvKxZbtxQ=;
        b=Lg71iw8UqUEQft2z5PPVFduTD7Yg2FGMFhgrVRfieBwLcjAJ9QiD8H7DzfCA+fr1qs
         A3wSvVCfbtt/pA7hxaO14XnIRoYCGLAEoC+Ew6vgJb8BHsAY/UgIMS5ML2Ta9Z2V0DT3
         naoiHQFRs0vhvE12ZMhEr3xdkdzDQ2o/PP0HUhHqmkpCAnhzMv6Vf57UkhPNfsPW9Pfy
         vJLr+A9XMGrmEhyYyOPRc2ZeosroJKv2JjwkYkK0nDEtNqpU7RqMGOXmFrz8PRhnwmQV
         NHu6VcZiy2f7XzinSDi6uk+4aeypQaCVDfYtce9YFFhOnlXrgdPBwJt/QwwTrDXdnJCq
         1KTg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796710391; x=1797315191; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1xhzWh3GLW30CxvQlbmQNgiKt1Genub1knuyjDzfSHU=;
        b=zDaDc+h8d/nugbA+jhfvBgWqvAKBqikYobXiRPKBxhUQ0mgQew0sIZjG4XnJuwfY1Q
         pX7ZmBc6pnose7KWVYb+VOg4ZZaxPfSOtrEpCNlNePWUi6aX9yvLpItux0l2BTx70nDE
         QFfURswgyYI6SZKR4H8V3oODVWtNoXOrutNmJZe1hNtyuCLUhvtDJOMc7ISQgHZEg4bH
         9ST9d/4oAedAlqsZoa60bUaY9A9ggk8esduBwHRKhPYZXKf9e/hi8EO98khsTSINxACo
         gwigG9dEGdIyIylSdgUjODwq5zyGzlEOP9JVpOmxMLz31DCtX80xPkspKGELymwzDZ5Y
         t/Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710391; x=1797315191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1xhzWh3GLW30CxvQlbmQNgiKt1Genub1knuyjDzfSHU=;
        b=IKwRWtIFeSs/+m+9GjK0/HskP2pWngOmCeJNJRLFkdsVK/9HlQvUbuFXZxZKLH4hZ6
         NjVa8rfjHpLdWXEFRNu6N+XvDm3fse+r8F2/PbtfbXza2Wus5h7eUx4szz/cmGU4WWWC
         aD+Ya9/EMZirt3kdm/g9vt386gKn+276NATgLHXlFoYMHn8QnEj1hc/oppw8xp8ilJYB
         izq0YWbAbvBJ9b76N9MdWYA1My42kSZAdaBiUYPFNAccW+kUCtuqa2FOPBk0w8jI01jy
         WAFxLTvFVh6rI4xuWsEMFGpPOt41986hlNAa5qIK3gSTajzyymaXCaG7Bco4EjHqbmL9
         vd3w==
X-Forwarded-Encrypted: i=1; AL+hErE3p13C0E+QVDKHKGIyWSn2044auZxsaq6QnimqHsOWQgRQvFniF55cR7EG1LhwmDu87zXEETmyPw==@kvack.org
X-Gm-Message-State: AB4q+uF+UJw7ZwM5WRqseG0GPi2ecq3z7LmDl0gygTowYSoh6zZNoaso
	Ep9wYHVpKtGACn8G5vC7aAFdfWibxtvU1PZk3tRRGWIG3as7l8SYdSIw4U5fMcjjwvh9Sxlery/
	t9/rrhIaR95MI2RyLCYv2blah52qpAEk=
X-Gm-Gg: AZFdTZds7zhXqzeJ92YQeqMX40h3y/KE+5sFb/jfvUnR5KnfSgrPGfGOVWarac42EYJ
	meKKHVX2XUyRYhHCEItxl2pfEmXqSNrPss44p4NR687o4sB2w9A9pM2DbDUJERFFfVR94QT1GIN
	QZJCYb9Yx91W8ka2T+DNZu2K8pghy70nREJQ/1wb9a0qljPXG++B6XMWsQ0E4TpVgV3xUAyVeB4
	ngljvtBxhQzqKMrGLuGfkxsGPjmYydZPI1aU47DP85wbC+XBoZD47bYuBrCoVcZoFKZXiAr5JTy
	W9h3lGH6JlnxdbSlz+UD85jasez/gys3PmV5ZrLCsqR7n/ZnpA7xhB5MjdhzgJCZLH0YNz6UBff
	DjN3m4/Dkg1GlgnSLyK+k1orlEqLReG+7Q7kRIg==
X-Received: by 2002:a05:6512:648e:b0:5c3:99f8:fb6d with SMTP id
 2adb3069b0e04-5c399f9d6ccmr1324299e87.22.1796710390815; Mon, 07 Dec 2026
 22:13:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-7-kanchanapsridhar2026@gmail.com> <axb9yK62wSqItol1@google.com>
In-Reply-To: <axb9yK62wSqItol1@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:12:58 -0800
X-Gm-Features: Aa3M54pYD7FbTeb3Tqkt0bIosTVYTACjrmZLHtAe4rRs4H3fq_JN3fUVUWIJVf4
Message-ID: <CACpmpoeRAP33NvpDLRpRhrd50LdmS92rNi9gLo=LxOLR833VCg@mail.gmail.com>
Subject: Re: [PATCH v5 6/9] mm: zswap: Obtain folio's wb_enabled status once
 in zswap_store().
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: kshcytpi8fxwkk5i5seb46ikeo3dtxu6
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 942E620004
X-Rspamd-Server: rspam07
X-HE-Tag: 1796710392-487548
X-HE-Meta: U2FsdGVkX18mBw8yIGCYhDCl5Ydwid5hAycy7xqjeuyUWVzy/FF5vkVaipoCgsqCLx1UzSzl0YHLEDt6hMBRIKLkvylTwzu/RbkL9JTw6DuM3l0v6zkC8mdsujW1AKDEfzp2r2F1Z5zqLsEb4mjq1zVbm1aX4AxBCMrZaOgpHfecAiA/9dYqGx+tV2E4f8IyJ+AQZdOVWMf2sODDkQkA/36xBt+BNPv3obShEVPytL/bVEcA9I8P6pZYjLkQur0Ymq8gikiH8PybW+WYF6cgKPUC6oNf8PE+mM/EARjhia/rYLd3ErdYxAv9roDcdOuSusq6naBx2pW1r1KcpYvIeSsoSOS+BU+u3yZQvtgjQwgLja4Vgc0kFn1Lik7UFH85tuNmTqQacYIUQscpMBAq1ItrrVZmr1Ofz70lur2+E0B7Hh/olUa8vRvy8/2IEvZvKnsxlupjv+ukLGRbLL1FUz2OikTrI9Z6sTkfueJwV4InLbkgPCjmsn+hL5gBIDLODRPKOWHUQpJciv1SR+DaHZacfL21/WIys0boISSFPH+rMZ/ltHZ4aIrEcyd0s3P2+QvfW66nJT9sgi/DUxoftPdxLvJ1XJi7ADwQQvLPQgf0Lg/LLGKWoP2i4862VExbnEF7wmbQt+nYlSMISssmtiZn/dYHzx83B86Y0xH7ek3FSqRIqfJ9f1QahPjRJTVrJ1SkqFxlPopmCKqF5Ro6aomF3mQPwRvfGvGXUsgo2iPQc5+D2ZaGkAq7hOCJ2mPXkhCqIE4iB+vJAAuwIitE/hMHbQXiWiHhbTQvms0WrLGM1zg2ot8ecuWWdPyTdmv4/HARecwHBGrE9qi5lIia2ucYBkCXioh0dCOByDPr7cqjmRImNR5N9QZQJzo5LEtdrTovKXcCH6RpV45fVLSk9tAnBSiyBIIuHvWrhfmv+qLc0A8Y9RzWOE07mwgQoqduLHU8kbBKrn0qKY6Ai/d
 glvf2w6p
 0EeeXDFvZXlt6XHknm8Yb4cPiy/w3fdVTmoY4JBypNAbvINhUB2eAP26e7QlxFx8l80ffMPAQqBbfLWfLEPVoE2dbLSnwhfLMKa3W4XJ/8bnhOZOb4EppArI7dmIipVp8VBIaPckmV8B2goDt8tslZg/F2SUwfE/NMQ29wsvFa6Z0oVSn8FcbxbRSNanEcr4rgM/yJyFPkC+mYpwdEwIBK33hBwqfwJ0Ly0Dy+GXzlj81wRubJxIuKH8yiqhBJLH6c++4y/u8hjNRFnbikujwrG1Ee2vFC+CngF3H56CDd+GQyVGidCN7lxRr8bq2guD2GNTUh8wwSjVkK75DuA5C72pMSJYnNH+nxROI3GDla8MgvnW+UzG6iY3hjq9N0j1kNuaRYYNAFrqfb7vRltucloVqczP1K9sciJNSH+QIAv1ecgqZn+r98UYT21QxU54jXpfJ8nZgpHtGWkkPjf9IqCLYAwITRor5ybPIQTkVyjpJIkkO4cu8rD6qi6Zjqv+s4eg9UpnIc2MaQI8P3PEQ8fk1wmvyjsY1N7T6bG5fvk3Th40TxFwB3KpC671G4QbqSzLewT/XRME+/eX1vitHqds3f2KZgjjZpoiDRpQ8xxEylLFRaqC3L+2R744oa+2OY3mR3zxSWThmdIuVqaZlCBQ6HaiQVNrJ/U0rJUWBkM0mGmq8PA92mAkGJKGfMa2KbbD6htmkX+lgqap+ANgWeo8oPA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 10:42=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Mon, Nov 30, 2026 at 09:37:08PM -0800, Kanchana P. Sridhar wrote:
> > Instead of querying mem_cgroup_zswap_writeback_enabled() in each call t=
o
> > zswap_compress() for large folios, obtain the folio memcg's writeback
> > enabled status once in zswap_store(), and pass it to zswap_store_page()=
,
> > which passes it to zswap_compress(), thus eliminating redundant
> > computes.
> >
> > Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> > ---
> >  mm/zswap.c | 21 ++++++++++++---------
> >  1 file changed, 12 insertions(+), 9 deletions(-)
> >
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index cdca497ef8db..c0c00696599b 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> > @@ -890,7 +890,8 @@ static int zswap_cpu_comp_prepare(unsigned int cpu,=
 struct hlist_node *node)
> >  }
> >
> >  static bool zswap_compress(struct folio *folio, long index,
> > -                        struct zswap_entry *entry, struct zswap_pool *=
pool)
> > +                        struct zswap_entry *entry, struct zswap_pool *=
pool,
> > +                        bool wb_enabled)
> >  {
> >       struct zswap_comp_ctx *comp_ctx;
> >       struct scatterlist input, output;
> > @@ -942,12 +943,8 @@ static bool zswap_compress(struct folio *folio, lo=
ng index,
> >        * to the active LRU list in the case.
> >        */
> >       if (comp_ret) {
> > -             rcu_read_lock();
> > -             if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio=
))) {
> > -                     rcu_read_unlock();
> > +             if (!wb_enabled)
> >                       goto unlock;
> > -             }
> > -             rcu_read_unlock();
> >               comp_ret =3D 0;
> >               dlen =3D PAGE_SIZE;
> >               dst =3D kmap_local_folio(folio, index * PAGE_SIZE);
> > @@ -1532,7 +1529,8 @@ static void shrink_worker(struct work_struct *w)
> >
> >  static bool zswap_store_page(struct folio *folio, long index,
> >                            struct obj_cgroup *objcg,
> > -                          struct zswap_pool *pool)
> > +                          struct zswap_pool *pool,
> > +                          bool wb_enabled)
> >  {
> >       swp_entry_t page_swpentry =3D folio_swap_entry(folio, index);
> >       struct zswap_entry *entry, *old;
> > @@ -1545,7 +1543,7 @@ static bool zswap_store_page(struct folio *folio,=
 long index,
> >               return false;
> >       }
> >
> > -     if (!zswap_compress(folio, index, entry, pool))
> > +     if (!zswap_compress(folio, index, entry, pool, wb_enabled))
> >               goto compress_failed;
> >
> >       /*
> > @@ -1624,6 +1622,7 @@ bool zswap_store(struct folio *folio)
> >       struct mem_cgroup *memcg =3D NULL;
> >       struct zswap_pool *pool;
> >       bool ret =3D false;
> > +     bool wb_enabled;
> >       long index;
> >
> >       VM_WARN_ON_ONCE(!folio_test_locked(folio));
> > @@ -1658,8 +1657,12 @@ bool zswap_store(struct folio *folio)
> >               mem_cgroup_put(memcg);
> >       }
> >
> > +     rcu_read_lock();
> > +     wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(fol=
io));
> > +     rcu_read_unlock();
>
> All these RCU lock-unlocks are annoying. We should add a helper that
> takes in a folio. Can you slot this before this patch (untested):
>
> (Separate note, I don't like mem_cgroup_zswap_writeback_enabled() or
> folio_mem_cgroup_zswap_writeback_enabled(), these names are too long,
> but that's a fight for another day)
>
> diff --git a/mm/page_io.c b/mm/page_io.c
> index c6824fcd483e0..d3bb5489da627 100644
> --- a/mm/page_io.c
> +++ b/mm/page_io.c
> @@ -240,13 +240,10 @@ int swap_writeout(struct swap_io_ctx *ctx, struct f=
olio *folio)
>                 goto out_unlock;
>         }
>
>
> -       rcu_read_lock();
> -       if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
> -               rcu_read_unlock();
> +       if (!folio_mem_cgroup_zswap_writeback_enabled(folio)) {
>                 folio_mark_dirty(folio);
>                 return AOP_WRITEPAGE_ACTIVATE;
>         }
> -       rcu_read_unlock();
>
>         __swap_writeout(ctx, folio);
>         return 0;
> diff --git a/mm/zswap.c b/mm/zswap.c
> index ae19e301fced7..3c3fbb533fa30 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -898,13 +898,10 @@ static bool zswap_compress(struct folio *folio, lon=
g index,
>          * to the active LRU list in the case.
>          */
>         if (comp_ret || !dlen || dlen >=3D PAGE_SIZE) {
> -               rcu_read_lock();
> -               if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio=
))) {
> -                       rcu_read_unlock();
> +               if (!folio_mem_cgroup_zswap_writeback_enabled(folio)) {
>                         comp_ret =3D comp_ret ? comp_ret : -EINVAL;
>                         goto unlock;
>                 }
> -               rcu_read_unlock();
>                 comp_ret =3D 0;
>                 dlen =3D PAGE_SIZE;
>                 dst =3D kmap_local_folio(folio, index * PAGE_SIZE);
> @@ -1207,7 +1204,7 @@ static unsigned long zswap_shrinker_scan(struct shr=
inker *shrinker,
>         bool encountered_page_in_swapcache =3D false;
>
>         if (!zswap_shrinker_enabled ||
> -                       !mem_cgroup_zswap_writeback_enabled(sc->memcg)) {
> +           !mem_cgroup_zswap_writeback_enabled(sc->memcg)) {
>                 sc->nr_scanned =3D 0;
>                 return SHRINK_STOP;
>         }

Please take a look at the v6 optimization I will post shortly,
pertaining to wb_enabled.
Adding a helper is a good idea, I am not sure if it should gate the
batching patch-series, since it is sort of unrelated.

