Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18B23606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLBgXzfi
Received: by kanga.kvack.org (Postfix)
	id 29E1E6B00EF; Tue,  8 Dec 2026 01:02:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 24FF96B05B0; Tue,  8 Dec 2026 01:02:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 13EA26B05B1; Tue,  8 Dec 2026 01:02:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D50B36B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:02:28 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CA9E31608A7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:02:27 +0000 (UTC)
X-FDA: 85519771134.18.0BD3448
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	by imf19.hostedemail.com (Postfix) with ESMTP id D9F991A000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:02:25 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oLBgXzfi;
	spf=pass (imf19.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.179 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796709746;
	b=hZgGWzavrlJFEP6yOyD058xkvEprPbdr5engDRtc3+t+lbyEgKrkw6QZ7Zw43JkbtPU/Jq
	qzmRJSs2gDQIOhLOq30YXXTwKuV/0+wyrphbdNoKV5W5Bbvyha2JqM4cTtgqNCqYSKumD7
	jHk1uoT55O9538FreEnGXSi9Y2U10cI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796709746;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gqw8/HOemVBS9GomXrl7iAj7k3riBdy0sCH5nfAv+Fw=;
	b=nhzOAW1i+gLibHENAygN82yRHX05KTVv3PaogvFxX2TgCIIqOK9TvWspaginUvnYVKwh+R
	fVZbSwukULhktL2cnjXrX2uv+zmhmBRV5joiMaCBZJ+aVg5p+xKgdEvBdjnKyiGAzeUPml
	OsKiQp/agqzcGVzWCMx3UQRYrJlJWxs=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oLBgXzfi;
	spf=pass (imf19.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.179 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b01deb6c53so5160831fa.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:02:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796709744; cv=none;
        d=google.com; s=arc-20260327;
        b=C42/a1Rs6McC6yASgBJ1EGpJMa1+qsWumagJyhWsUDV3hfDVt+6WQssyVnETVvulXl
         svo52QSVSrK8/9lG3cL7wzfzLUfbpINM2CdzagCrJguz6UVxzKpwRgw+BuHJzGGo874H
         4pmv0F2gKGhqtIYhJFEOfzXb+eKpjUKOCsbt6ouqb/u6Bej/ur6ldoa0C46asNdP+4hT
         YqYMhQRa/yVePaOTJdynfSpt9Hyj9x4s4g8OMKDraD+d4kWFDfnH1SdtnAk18695Mv7v
         ppeotG3Apfy69bJts6KWk81NExFamQbvwiWJFnyNxOV6nRXfKQMhMBmmoR6xOlS0IKpO
         rXbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gqw8/HOemVBS9GomXrl7iAj7k3riBdy0sCH5nfAv+Fw=;
        fh=tyPL/a6t4h+BmpLMFphooxqlpQB+YoaZ6R4LxdcphNk=;
        b=fxxxatNrNGP3Uf+l9FENaMO/tpCbD1JGxtc3Q8Rmmy8E/ZjV3ENHv7qoPSFRNItbIG
         vwCzEUJaGL3xQCExv6UKOIrTpTMrBgTJCPfQzd0oJ+1DcOxXTTznLitP6Q3WRz4tWUO3
         Q4bFF17BDScbYFBPoeEqUxAHG6w5ef1RolQLFzj5YlmArwhjHNvKp3H0/8O14MpHQEzh
         M+jzl+1eivu2ML1P9STrYBQQ9nsSBdSl7LIfRrPGjRImFmhkmq1ZgTph1R5DKZ0uzCfr
         HuwAT3hU78ox2oBIeejBIvQHxe9Dy460NHx3TjKbjAztes38O+/RReI71Shh/8ANReoS
         2jXw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796709744; x=1797314544; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gqw8/HOemVBS9GomXrl7iAj7k3riBdy0sCH5nfAv+Fw=;
        b=oLBgXzfi7OJ0z7Ik667efH6kvXTVhCVzPCiialzZz7OiUFjYpDdaQGXcJKECha1Guw
         QvW8J64dWOryNXIQTES46yS93g5q+EJgqLAZ1/YOmed3nmT+XgZu6fM1HVkamRZ7Ro4V
         TjxGFNNB/cahsbdbks9wTYX+t10Gvm6Xs2S5bZ007y2KQdATaFnMZ0QxBEZE3XrFOJZ/
         mieEuQlPuus8KquPt4tpZBXOmMAdLH5f94yIYI6xVU9fJkQjytotzr5a0MPdcYwIeo+/
         nuaZUVJTEnbaStbO4vjEe8tjWhjyHCC0Ds6f5yndScKFNKX5OXm6ez/IoHYIQowgpzsR
         HTEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709744; x=1797314544;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gqw8/HOemVBS9GomXrl7iAj7k3riBdy0sCH5nfAv+Fw=;
        b=eqMXETPqMeciZNt9SjFS4I4zKPtIx5eA3jvVhtk+6ZhNpuQz9xZdV5/N/VAq8hFRYc
         Tfva+3V3BCyq6dkb13Xm1ut28WlCUV7YC5kZVH8fw2rGQtZ6jQS0WB+10l4RkSMefcgm
         qjEOTTLUe7O2D591OmdPhu6h26bmQ191kdT2E0mR29Xodb0sUMMMMfuYO9eM3PdXAQ6e
         45lV2tZeG6F9r2JVhRIwphoooCBy20QO3K+FNDo0HLvgzrTJZlNsre3Ikx4LfCDHGuvm
         Ke2mXQMWa3TTsGaCDgls80ety+kSeMYb5GZt/+Ody0rK92sAq4JMeHiEENsPcd6ME32p
         wT1w==
X-Forwarded-Encrypted: i=1; AL+hErGSTjXhnZSED70spqiqX1m0o/e1hMS/AZEdArNex634lLJz/Qb6/iVCqS+9z3OnnVd78Zfzhs9JFQ==@kvack.org
X-Gm-Message-State: AB4q+uFvB6K/rH2PEH3JojgUzeROlM3yIJ5ooCYdbXDzJ55GBvYfuItA
	7n7gX4TDl1CtpqtE2v+neg7xE8ooJ7E9v9AyM24rLuwJw6IY9zH1L6kRDkpDBoGAv4z3UubPMmk
	p03NghFNM5QxvymX9/MC4+A7f8B8f7zA=
X-Gm-Gg: AZFdTZebMEv3m0BM7W5y0x/9nPJXiIpdeyYpWWxWD+EejG/qD9rWzixmrJBjhcZMC6u
	a+eRgS4NaL7rigppCwbGbGUWGL3RbLIugxdzvsAFCvTIuQMZlE7ajbrTFClrJtcNXLuWYmHfK2x
	+2heUXtBk0K3LlOJHCLzk2Vm+XI6vWe11krgxX2OG9KX7PwlypL+813/iKgp/IAY8NKBhJah3oZ
	15zXCIfIOY/TWUSbGapXvQ2IJfRmSI/Pyc2D/Hj7yo9VSfEMc4m+eDdV+Wr6XgWwqnWtAG7YQgZ
	MAzA7IOEaulm1hr63hoyxIi6OTwo1wQPf4PgksKQ1kqiNgTdv6/a3wdHUzqDWuE8NZZOE7qen6O
	BOO2wM+6xtw4aGpazVxK6ki2NaFE8Mu89fcYO
X-Received: by 2002:a05:6512:1587:b0:5c3:9c32:696a with SMTP id
 2adb3069b0e04-5c3a9000fe7mr307945e87.32.1796709743740; Mon, 07 Dec 2026
 22:02:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-7-kanchanapsridhar2026@gmail.com> <sashiko-outbox-244914@kernel.org>
In-Reply-To: <sashiko-outbox-244914@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:02:11 -0800
X-Gm-Features: Aa3M54rSQINrK_PQeDS1c7CgphRHnr-mT-XS5AfeIpY0j0sP2z25d_-gLvDE4gU
Message-ID: <CACpmpofMgYc6_ziwUM_iccVPYyK+Ubf98Kd3qVXX=By=FqBY1A@mail.gmail.com>
Subject: Re: [PATCH v5 6/9] mm: zswap: Obtain folio's wb_enabled status once
 in zswap_store().
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D9F991A000B
X-Stat-Signature: koekyc7wqyq1cmh9y7md9zpu4nm639sz
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796709745-119511
X-HE-Meta: U2FsdGVkX1/G+2oYUJvl+yahX6Xezu24ZBI2yV2W37eHTiol8qNZ9VLUOqyjS/sZ+b9Qgozn5sVIHHRQ8fZYtasXFSTRj2JVKdEgq/Yw1anS1aicP1uvXfdsrx5IHtkXl6DoLHeNfBpRL/cRwJ+Zx06+bA3Zp6Y78Xau5O8wjCBvceoATyChroYZd5j+KFcOSUqciQyYxwTZuIAffWPKy7izOM9coXuceHIQqPlqbS5b8T/waMC3qEXC0nRXZTZjQA7HcXdEHjG2IroCa092+PUXSu7LGrK/j0W0nORKli5AxqCUJ3oFhF7tQknZV71UtFVf3tR5FEiO5G8Vq3kMsutvY816cILQ9uYxKkyEObYH//BEbmO0lksiFn2VJeN2vBADcMLs/yJLyyhiOS35dzzsfqPFE1HzRljdQJPRxCrhbJrYlIvRE78sJUVWwzKHpKKNXnMvR1PKgiK1tS4YKgHC6fCL83fu/KeuUgMaNlcSthUsb/pyECVVB9nh0NvwWwBIXnpH6X/Mv3rzF34x+NGT+vRVp25uuBJhMG1yzsxn4Aio+sV9ehBrbkP2skUHsaoNjdYwjRsUCL+IUmZiHxqayPH4+Q4bOmacQicMITxnBj78qScsMGu3+ovDiw+w3MPp19uZ3X4qgdP6vibl3lLCgr9q6zpfPuCx4WIqqOD5WvGyioWjDPk36VCJFOZrmzi+0BBPzzKupUsnTVkLOHkvYpR87Th93clG06jBmU3VWb+XC09r9IGvreGlQPKLewkAIA956+U1+y4o2xWLlapxVe0/QZa7EfpVteL+TaK6w1IcKKRBM3Ik4dg5Ut6G5LSfQwFXQsn3Uu17jTrMzVZml7WgBqlQn64CIu80Q+b4Li8fVf4OAPSvvZyoK2zzTdt9waN3opVeAV6HqoHWMXpLjn5zEWj85emEEFAerW/X822/nkxL1wSybcQuArM7U20PR1oMsHS0g2nl6Bz
 7cWl8sZT
 E4hImOIcQECwm1MHi3jBi8VZbyInEDI7z1pvyzlxTcPxrN+nrv0ncaohHIyY/8rQFAaO5jeUyEuVVE5UIIyB1RvmntD73qhCeIfubgbzZjnPOjSM0fbCvlV72i7jxtZaChS/nKkfEYy80+YWFtAmkvACzSNzf6Cw5Ue2wXhwEZqBIP+oJaX0vUO0YJHGpoEUe0vPFnWQ17pVTOi+fRX6NJBh3Zlfnv7fIXkqGRerKEQdNmZC7VWY5oqM/oH3GVjtSYnc8+boP3dw/yLtqc/jc/mMSgk3XRpOjjxg/BZwADZvF2lwitWM4D6FbVYK4jNqopKyUzxEznqkBAiMLD7xmGgXvLfnw6NhtkvxFevqEfcPjwGQixRsvY2WpkEeKV/TIVvERJAcEanQtbw6Bd5ArB7Uajfy8hbtutB4EHZCGB9n5H7JrykulhSPCZF5H9VkxOpxG/coyCBID4uuwoz+hykU5GgcGX0DYMogerd+Q8caNVmnKjMUS6LDC+niEPpNZW97udQc/4iaqjsH+d2lNClthBgCrh9y1wgUabf1tTytl9oAHUthjxgp8w/XvtJoMLey8Dmo8QNoTD/5wMmxWycKw1YMqdGKLNJM16+bd7NVuMGfP7ad+/rhrYiCACytAlhNXGIGydw5BVHiv8hkRSXYIxp9ngQmTDWxjE/CIp6PEoC1NGUVgdQXbypIu4HRRG8MEgVePka2Uho7ndrH04pyEjbrikUxoJxa3qFbbYdlJO1S/wTOmyo+/mUG2qStwi+PQWuFH6idRze4=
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
> - [Medium] mm: zswap: unconditional memcg walk in zswap_store() on
>   compressible folios
> --
>
> commit b0a698a16636e6d780852601de469cf0d0c4e0bf
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Obtain folio's wb_enabled status once in zswap_store().
>
> This commit queries mem_cgroup_zswap_writeback_enabled() once in
> zswap_store() and passes the result down through zswap_store_page() to
> zswap_compress().
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index cdca497ef8dbb..c0c00696599b1 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
>
> [ ... ]
>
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
>
> [ ... ]
>
> > @@ -1658,8 +1657,12 @@ bool zswap_store(struct folio *folio)
> >               mem_cgroup_put(memcg);
> >       }
> >
> > +     rcu_read_lock();
> > +     wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(fol=
io));
> > +     rcu_read_unlock();
> > +
> >       for (index =3D 0; index < nr_pages; ++index) {
> > -             if (!zswap_store_page(folio, index, objcg, pool))
> > +             if (!zswap_store_page(folio, index, objcg, pool, wb_enabl=
ed))
> >                       goto put_pool;
> >       }
>
> [Severity: Medium]
> Does hoisting mem_cgroup_zswap_writeback_enabled() into zswap_store()
> add an unconditional cgroup hierarchy walk on the hot swap-out path for
> compressible folios?
>
> In zswap_compress(), wb_enabled is only checked inside the if (comp_ret)
> fallback when a page fails to compress below PAGE_SIZE.  On the common
> fast path where all pages in the folio compress normally (comp_ret =3D=3D=
 0),
> mem_cgroup_zswap_writeback_enabled() was previously not called at all,
> whereas zswap_store() now walks parent_mem_cgroup(memcg) up to the root
> memcg on every folio store even when wb_enabled is never used.

Thanks for this suggestion; I have incorporated it in v6.


>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201053711.80=
90-1-kanchanapsridhar2026@gmail.com?part=3D6

