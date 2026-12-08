Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17C34606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXcMertm
Received: by kanga.kvack.org (Postfix)
	id 33AC16B05B1; Tue,  8 Dec 2026 01:02:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2EB026B05B2; Tue,  8 Dec 2026 01:02:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 201186B05B4; Tue,  8 Dec 2026 01:02:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B43306B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:02:33 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2D058120B9D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:02:33 +0000 (UTC)
X-FDA: 85519771386.10.438F264
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	by imf28.hostedemail.com (Postfix) with ESMTP id 33B42C000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:02:31 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oXcMertm;
	spf=pass (imf28.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.175 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796709751;
	b=VbRk394lXG4shZEI/vDPBw1KlqTVDBEW0NOCwTlHprdt2j872M/fKoJSzguzc7hri1MuI2
	KyirXXdiXyB1ClTag5UuTfjsNs+2bHmWWSetKPN94zoOlvHHMzd2qinLfnAjS84FacwvKo
	eBXWAaTcPbod38DnG+WpWIMsu0tOQlw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796709751;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g28TxJAh5rerhFvk0qIKMihNJ2UuMJ2XLSplpGJzpp8=;
	b=ql2t7+e5kb8ZDdRliwNJ+mqepr0J31Fu54hE3HwLG3avQnfNvDmnS2M8GTe1ZPmM58RDtg
	epgPbiO04yGvPO79swrBI88aqazO3WrFitVwTS93N3yrzdqXV6MlavEKkQarlVvUB9P5jk
	qyxxJvqRkU84OBXJ0G7lc97ns11AC6g=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oXcMertm;
	spf=pass (imf28.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.175 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b035644debso5550411fa.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:02:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796709750; cv=none;
        d=google.com; s=arc-20260327;
        b=rAw6ZDYYT+OMjiICJfXwIIRakHB9dmXAJPB2AvTI3n0CDWyxKuB8291UGDAAWr/P0x
         Jowvnff/9oOOys4G+CyJCOyYuPD/vhc7CyKDILBvCtDz2rN6ly2htev2BIAZeYHHnE9g
         L8PSkKpOlCX6Mti7BMzEXi9psMaDW86F0wKOrjMOUzWsvbAIlTVX3HgQ9DQRAYhf2B2Z
         4Sf6jJCJKxYOtech49Uw8W4we0agRAI07P5WZdH1BKt6uV7n1uG7EGiY5aoR8tUYMzBd
         3Z0PA+v99hcvBHcC5AvlA1romSOFid8PurCGysITmBSs5L2+iaMMBcNBF9HWiL7TaIjH
         fMcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g28TxJAh5rerhFvk0qIKMihNJ2UuMJ2XLSplpGJzpp8=;
        fh=2bxYNy7z0P+M0dWhG/ouYg7AXMWiXJQJp/3glmn/FsA=;
        b=lLWHTQrAXvsH/eS/1Y/GXgfnGn6asonEK5/uTLMDPKxtPwfxPxe45FNeSKzvvOt6Pp
         cfU3yApp6figY1FbqO+CDTmWmOPoukcX1z0kJFmJTiSwKsCgDh1DFQbil3UY3Jh3LYvD
         FadTdbPj+qOaV11Jzo8dMa7kpW/81PXZsrVn5aY1bswgwEdEuOm+OnZdKWUnpsfP9mCn
         kdD5/S+iI77V79xtgGUp+PBLiT/iZLv6+oJCjiK9rkUmaJIWXYFY/6Zrku/jaT06TCe2
         zJlK6tSLZgfMWbJricp5XJ+NM60SH0kfp65rDusDj/W/8zRVWdoxx1IrgVG2dRlYC/3y
         rAJw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796709750; x=1797314550; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g28TxJAh5rerhFvk0qIKMihNJ2UuMJ2XLSplpGJzpp8=;
        b=oXcMertmjd+wpd8UsLzD4YFtzYA+J6j0Fcpp62cQg5XB9EUvwoc2fucHiVewhpU+Dy
         ZiLGANtQrAG9otfL4tzWphxrAFQw9QaMq+4zgaUfTYG0bH3dIWRgh8p+Gxkl9g4mm3vl
         tESEBCuuFQOiqR2hEggziRDkG1hJTbz+dhHU31tZNnDdt2OkhkgWHU3Q8vFPul8oINv4
         uFptlLw5gA0A1MK9VGcjF/2wdQjjuoJahgrQ4cgssfl19c7e8h8+jubo6erd/g8ukGcw
         Mfp9P71QAHNtH9IvrLF2kPZWpBll/MHPUdvM9dg6cuPtfEqBCDovbtl911nGK7pxpLUO
         H18w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709750; x=1797314550;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g28TxJAh5rerhFvk0qIKMihNJ2UuMJ2XLSplpGJzpp8=;
        b=tN4dZb8dRb1GUCcV2ISEKLYEiW+mgppIc94fZflY3qa1D1xJoKrcTABBHen6+DwaUP
         jHKGnFVXTz+GA58vg+SO6aOMfOvuixkyCT+IlTrFT5F522NXA3lm9f7HihbCFoAcAg1+
         9dzDJllCepwj9yMDTZQdxoC8TXxxb51crS7QphEdncF1L2lq/9rFcQisRbkyR8nizeeU
         eXzP3YIM0k9y9KIEaFB7WHpdAWgdMUKZC75SzNxhoUiLQ7ypeQAUa3f4JT72BrhstOjq
         +oelTby5tGHDgqzF2FqYAHyJhGCBoyVrwE539xv51km4W0MXAf0OMKJwh+WI1FQQ187P
         ablw==
X-Forwarded-Encrypted: i=1; AL+hErEpkpUEVfOVHnqLVmTRVN6iEZ/bztyFJ7/AjnzLqyQMWPCoqhBzwYTB1njb/aC7TXkTDpcAco1Vww==@kvack.org
X-Gm-Message-State: AB4q+uF4w6uGiBd23hgaQF8ADOTlZA4GTcPQLkHB2JrgIgryltnQi5cx
	iut/qe1EtpRbzhZ6kKNemt1DCUKtEDZnwG/08iJlIsILiPNhTvmTLyFooQR4XxAU8N3tCL5aQq7
	Py9QH+c0a7UEs4Fk/q+HklCGeOpiMR8k=
X-Gm-Gg: AZFdTZeEwksNq+XjACA92Ez4aDOTmmrv6UHvCKmZU1DwFZGqhLAQ6dsEtfpeossrVJ8
	K+T6mduEG5vmD1UoXI3+w1cjBPgnRbzhE5KM6ElO7crAPfJzRbBblRV0kUrxUQ57XcxI1qxy//h
	hWtJKYGqN5Mi/INHlney3HLD/0lPNew7nGU7d4pNdDMjrlpmGWDT2GqXp9tXjA+Srbtff9cVEUt
	Pg2ELCsr84cwtvAaWPg04/kjYIXhMbW9rpEfjtx9f+N9gGTGrkPNvxRjtc9CFJfMUYz59GFoDSs
	BgcHcPQ8guw1Iwl/0B5IloM3gyXtIE4Cl100AXy14IhJbk7HlFygG8lE+G+ZYZqKm5IeB911lEN
	aeIXw64wz96iqqEJLg+2PGI5yA+hHe2If+kMq
X-Received: by 2002:a05:6512:33d3:b0:5c3:9d88:4741 with SMTP id
 2adb3069b0e04-5c39d88481cmr1475294e87.54.1796709749518; Mon, 07 Dec 2026
 22:02:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-8-kanchanapsridhar2026@gmail.com> <sashiko-outbox-244915@kernel.org>
In-Reply-To: <sashiko-outbox-244915@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:02:16 -0800
X-Gm-Features: Aa3M54prt--IRI1tJFbsOPW3Iy5kJOmQERWoG3fr98BxEoC7QvlZS2ISnLdNX_g
Message-ID: <CACpmpocUQNdPt4UpFBVLEG0PEAOxQ-stUpg34qRfnvZBXKTz6g@mail.gmail.com>
Subject: Re: [PATCH v5 7/9] mm: zswap: Store large folios in batches.
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: jb5bjksfahg9eqgtraukpdegywjjbgak
X-Rspam-User:
X-Rspamd-Queue-Id: 33B42C000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796709751-547098
X-HE-Meta: U2FsdGVkX1/17Q79qF/B9eOmyp5YGy5fKtao8IU3jJBZBuDHV9vAS6S13QFTMZ6vm8qYK7uLGSaPkXsaMgA49g6PsXNSuVjkOg1txmT4zZHIM8yLLaL/qEYsKrnHzTpQ5LpRL9pYbN8L77PU8toPnhR15J6KNWrh+ZJN4q9EW1nIBJz1vWk7Ag0Y5NiqbgmW41HQ3nBwZGLLBSIKiJE1wuAhD279PrI3RZmmtiqE48B8bs0w7aaI2iRkNSGbPRt4E9vWl9f/nOHHLlIq6D8+2rxKmAtVxId/gOu/rFV0dvg68Z65C8Se/XJHrF1/1dDUh+wGaqUBRn8tcpATWPf2ODLeJQHTtuEalr5zG2H7nFZdt4pdmN2e6RX9kC1G26vMESmz9f5agUeNhPOny0PYFb8h5rqyVGPprpkTUcq2cAphdsJ2aeyvtUH3/BURO4Shy6RytBgmIAHU0w+rkQE4B9kuhNzhHJ+dlHB8lEiO82FlYeVJWqIRYqZw4oo+u2TOh8lVfpSfkwshBu9eVwUydL3peqJrHnS8wKqLgHQTV9fWZdbXE14GLHdHxyv8SSLKByGfdEtU6ohqwk2vtwrmrFDJ51T/IgmwjGT8MQ1wYQmfvrrdboJh4I+M0XMvKwNdmVVdWDdAtUBRBKe/CEmpbRVbz6bwlzlYB3LpKRnoCWYd8n2TtXAcX8rIP0+0fovIWtPaAb9KoPNdq/0rBVbU23TtVHf00E+YZNxbX2rkE6WoVItB+ylor7VfJg8EdlAKo0C6IWtDla2VdBgr2gd2pUjYyzhXBQ5GNElR7MkS99Im5OJzTdREzJeZP0YyTblo9C4kSwhGL8K2GsutYebZomx6HKQzLUnP6l5UiO98tN7twNjNQrB+9BM0McdZgh9CFBxKxZWHPkhBpIgXUnh6J3/bQPQN5lS5wsMCIfUR7azkIKLAvOetYAoKUcQqOBvqEVwY2B54dRvZLOdU/Ul
 xilW9h1x
 0fN2BKY2BOJLe/5o12vPUvdmRGFKSz65vVDVeH8li5f+3t/Ak4QoH31PHHeWD2TzmW6ix4UWrsbPrNgneYq/qOxEN+OutLvQIlHsBLYfqk1luzax+eoj3LD6jEBG/iq8Nzt1L1At1Qg8G1HtRT0U8W1njfChku2lYTExqcXUxDZtWkoozR4AAJ4tqg35xR+0dKfMZThvZo9bZ/LHYmfnzdU/Yp8BzLG/BlNlA1+2JqYoCH0k2SFEIJS8QixTghwrjeBP4qRRrkHBiDp3lDLg+fJFFgfzlvHFBfx9HjPHfwKMJOjMba/UxQ5ehyiIG2fUz/jBjwB210Rgsb3wUbAKc0VkWWdivAQWoifTieHEq+vT7IdPW/Z4GGH1AupnsrRup/ENktXNwxCAXC/i+IiIiBIUwMG1uzdx11b3GaXJ3yD6wICuswJzyKbovDt/jyZWGoLysv2P/UZbApEI4FM0r4PFISn5+Q4h0gEvN6pu9pyg/b6GXD+n7KLI7h0B4GIXFqGdt3LLpAT6Mh9krxSgKZnVqacGGnClK+2x3AHe2krPMxBUG7dj5Wh98qUpZjG0qihIqaERvxrKm8MU8h8Qt3vD3xpupRi01OwMpD2agk9hd6Cu8ClLFm+gYVtkwa3HaVBdV7xOSnmzDEf19rZakwnKvbLUPfSMWP8kBLYonWtPxtvTDLQT5B7B6kq2pZMRCnbbWAkpPw7DfIUmrRRFmJpkNXkhLV67JmHrM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 9:38=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: zswap: signedness mismatch in min() in zswap_store() on
>   32-bit
> --
>
> commit 33d59deafe5bd8836dd31d0cfe74c0ce9f35c05c
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Store large folios in batches.
>
> This commit replaces single-page stores in zswap with batched stores of u=
p
> to ZSWAP_MAX_BATCH_SIZE pages, allocating per-CPU destination buffers and
> slab entries in batches.
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index c0c00696599b1..acfb29f3404b8 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> > @@ -85,6 +85,9 @@ static bool zswap_pool_reached_full;
> >
> >  #define ZSWAP_PARAM_UNSET ""
> >
> > +/* Limit the batch size to limit per-CPU memory usage for dst buffers.=
 */
> > +#define ZSWAP_MAX_BATCH_SIZE 4U
> > +
> >  static int zswap_setup(void);
>
> [ ... ]
>
> > @@ -1620,10 +1728,14 @@ bool zswap_store(struct folio *folio)
> >       swp_entry_t swp =3D folio->swap;
> >       struct obj_cgroup *objcg =3D NULL;
> >       struct mem_cgroup *memcg =3D NULL;
> > -     struct zswap_pool *pool;
> > +     int nid =3D folio_nid(folio);
> >       bool ret =3D false;
> > -     bool wb_enabled;
> > -     long index;
> > +     struct zswap_pool *pool;
> > +     long start, end;
> > +     struct zswap_store_context zc =3D {
> > +             .folio =3D folio,
> > +             .nid =3D nid,
> > +     };
>
> [ ... ]
>
> > @@ -1658,11 +1770,22 @@ bool zswap_store(struct folio *folio)
> >       }
> >
> >       rcu_read_lock();
> > -     wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(fol=
io));
> > +     zc.wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(=
folio));
> >       rcu_read_unlock();
> >
> > -     for (index =3D 0; index < nr_pages; ++index) {
> > -             if (!zswap_store_page(folio, index, objcg, pool, wb_enabl=
ed))
> > +     /*
> > +      * For batching and non-batching compressors, store the folio in
> > +      * batches of ZSWAP_MAX_BATCH_SIZE, where the pages in the batch
> > +      * are compressed in batches of the compressor's batch_size. This=
 gives
> > +      * better performance than invoking zswap_store_pages() per-page,
> > +      * due to cache locality of working set structures.
> > +      */
> > +     for (start =3D 0; start < nr_pages; start +=3D ZSWAP_MAX_BATCH_SI=
ZE) {
> > +             end =3D min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages);
>
> [Severity: Low]
> Can min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages) fail to build on 32-bit
> architectures?
>
> Because ZSWAP_MAX_BATCH_SIZE is unsigned int (4U) while start and nr_page=
s
> are signed long, start + ZSWAP_MAX_BATCH_SIZE promotes to unsigned long o=
n
> 32-bit builds, mixing unsigned long and signed long in min() and triggeri=
ng
> its signedness BUILD_BUG_ON_MSG when the compiler does not fold nr_pages =
>=3D 0.
> Dropping the U suffix on ZSWAP_MAX_BATCH_SIZE (or using unsigned types fo=
r
> start, end, and nr_pages) avoids the mismatch.

Addressed in v6 by using unsigned types for start, end and nr_pages. Thanks=
!


>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201053711.80=
90-1-kanchanapsridhar2026@gmail.com?part=3D7

