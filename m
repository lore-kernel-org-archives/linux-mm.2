Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F3F1606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bi99y0rL
Received: by kanga.kvack.org (Postfix)
	id 7CC566B05B1; Mon, 30 Nov 2026 08:24:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 77D4B6B05B2; Mon, 30 Nov 2026 08:24:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6458E6B05B3; Mon, 30 Nov 2026 08:24:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E7C9E6B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:24:23 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7A45F1A09C2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:24:23 +0000 (UTC)
X-FDA: 85491854406.20.9731586
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	by imf07.hostedemail.com (Postfix) with ESMTP id 7DF8940009
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:24:21 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Bi99y0rL;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf07.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.201 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796045061;
	b=gz9sLepneANETyzbry4+hrql71mPxDrZ32vx547TMta7LD9UIBWES6wOzDUa3gWsnYb5qO
	iyJgbBIhQzQYkFClkCxQSt/m4gNZXHBmZy1PQv1+ip7xyVEWvtgId+iGnnU439Tdra7fW7
	9tlYfelGDCCMeqC9u6zFnnzPlSS5shY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796045061;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dVLv3WLnSmiGh1o9KTM5PLH4Q/1u6/uHPem0PcOiD0Y=;
	b=xEh/yz9N0NnuFcMTbmkHRYoB4qfEw88s5HomUMEF1gkEt5z1CeeOn6P5GPBin2l+FcaCjt
	YIRHxp5X/mHZU/tjkaRT0BtnooQ6WHdX/ALeDBEgQ1g/b1Lf4rE8gvUvv3aZ++EYsSpM53
	JzGJI/bACdE00lEBBYZkTEtQz3BqIJo=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Bi99y0rL;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf07.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.201 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57ec8937737so262578b6e.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:24:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045060; cv=none;
        d=google.com; s=arc-20260327;
        b=ax5k7sOdIFnT7YCiII4ifz4kRdkUhSMkfZ1N/PZxV1d9/m25QrYSOaPIt8e5JUzZ8/
         VNEOIqCjXPrvtdIWJTnGl9BPwUTsiZh1KDe/shFNC424ukrGVwA9AsoaKFv10GNgx7RX
         H5p/oxbIrb6pMAXoIbtOfV/tFofT0PLCV4SnOkYwjGNa4NWFVZgFKO+6k4WHArNDdSWB
         bUL8p3J1NY1ILb3PKvQK5Oep9WduhZLjXutPlFGLWqk/NeNc40jYuj22Df9fpuor9Smo
         y+brkoZ9t2UdCpCCDnypgKXllc7zP0+yuDy0J5/DKSBEDVSixe49jmIVlWdBk0xhsjAr
         VQ6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=dVLv3WLnSmiGh1o9KTM5PLH4Q/1u6/uHPem0PcOiD0Y=;
        fh=hs/jr7MPh5HwtIBviOaMBgDw0vORBpPq39YTtkt5z7A=;
        b=YMWJVWCowtUx+I/hykrcmVUFK9TZRd1pfRJQnfnQoUz7nUv3pVBtZwc+4779YH8qWi
         l72guele3rR4jgkzdGsAXUmrNbbGlVOLeFs6ftakgOiaPEkoiHgc6TVUxmN86kIDGbLm
         RdqnU2hw54cfN3im4cGTU6xgwlE1pObTBPbBWIRx+z05P7qKtFZFQ3SgozUyBW0RzgWz
         rzEeAOroNJN0sbwUbRxinSD5vFiGKmeXaxwn55kd+c13EAul9UT4tdzl586ipnTGJuhq
         59dAewB1gIFDs4OGwgTZgljiWqYxQC87InwNPEvDmR3sjK78291YPyNTd/NrSvWkqfl7
         xxPg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796045060; x=1796649860; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dVLv3WLnSmiGh1o9KTM5PLH4Q/1u6/uHPem0PcOiD0Y=;
        b=Bi99y0rLvlZqjPXYxFCbuVXUR7Yh9IvchRfF4gejVTK8omyzE3X8NalD53+NcIxWfg
         FDGMCqnhvoreaaxa5Lt4yFaeio+nziKgAFshnqVMgblz2DT3RFe/0EHEcY7R0fficKG3
         nGxch0LJEMNcnfPAa7Vf5+s4Pt/w6I6478m4RI1Qpki3rR7KghLsrAnsBDF1RPe1UojH
         DK9hOfvxtyyc99Aqoq5tNykgovwmiisbUxbZHmOucBpN70Pgktx/Ru7yPuMVtfReJ74y
         UG3Txw+NW3azWIH1HbfNhdyrRz4Gw6OAjtTrjFkITNm+9uo4NK3yJNmL/FvXtpK6fC75
         INbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045060; x=1796649860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dVLv3WLnSmiGh1o9KTM5PLH4Q/1u6/uHPem0PcOiD0Y=;
        b=SULq3cTQ/TCjeHGNY/T8wc2C5mHJmAG2umNoDoKbSVHU5C8R9gOr1wKBSlcg2RBGma
         AMISsUjeRidTjNsdNHChGOjM4XTTN1fXtZJ8crBekZpIHS1q6CrUCw7dCD/psZBO5X9z
         DH8ZmUBd+uQnNYs1bFPEVz4Yi7Ht3MLq7jmBvgrmKhkFlWRl+vVL84mjUOXp0Ln/ych9
         9+zOYtQMuNjmgbsxCz6r87AMnUDAsoqa7lnZ9xcSTm13IVYpOvLmUUflEJOdfdZwCWA8
         ZHzwU1FNLYmmAL5kmorOduk6xyjbEA8WaJ8KoI4orImPeIHortMGXyLWAiXn25uYTTuU
         2ivQ==
X-Forwarded-Encrypted: i=1; AL+hErE/Ps9uyxYDDTSV3O1MBAu/1mbg0H2lgj1fTRp2kTyIUEbSx+JKR4Ore/HX7TiTY5AO4SVYMXKgyg==@kvack.org
X-Gm-Message-State: APuU4Z9qULgl9N9ZwSX6qGLiJ5qf7Z0QW/QJptWFyPCc0/sIcDph8WMz
	6thN0syFvTvp/vYPyhm5/DXDbvs7J3GTKgeM4QTMilXQs5nQHpe5s+AUQ7y1NqzUSHpAUpJ+otA
	G7TMpd//4Aob4reFnddGfcx0srerlRV8=
X-Gm-Gg: AZFdTZf0PaeydVEi685WZE36EG5hV4XGLbfB6/xWRKBL4m9QI7CWqz1qqIrunr/P/mQ
	cgCjKjQxr69FS/4u/dG9TbwFw8NfHghNqVYQ25urE0yn19196HNnkCO70tnxjnU4pkMNbIF0FG7
	t67G0RCQpdWFsz4AGabsZu1URVNGfRFXCl5W9cnxG2TD9WccUwLiWafbgGVxbAKtEE+qKstb9Wx
	PG0yk9ABDok6vD/xOTT9XjZrwVOgEvQ64sGjGQZJi4iPOrIBjdDZm9WzJqF5fqmASms9PqKrtwY
	0+Nid+2tvTI8ONN5d0YqJMZF6ovi9qeshOwy1Kyns4BN1wrqERQTJWd3JWTRaNzTe9MXyLyF1y3
	rrJ/rdw5dJmFIxy1s3Jufb/EFwwoXC+3zz5HES8gZljw9QhvuRbtJD1BKkBmjyS/FxKPXSqhN4T
	GmW0PZg0UqCwjCYKPbLSEA05SXl3o=
X-Received: by 2002:a05:6808:1985:b0:576:68e:26f8 with SMTP id
 5614622812f47-57a06c1b11dmr35520778b6e.8.1796045060489; Mon, 30 Nov 2026
 05:24:20 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 08:24:19 -0500
In-Reply-To: <sashiko-outbox-241159@kernel.org>
References: <20261130-damon-preserve-region-age-v1-1-8701093ad356@gmail.com> <sashiko-outbox-241159@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 30 Nov 2026 08:24:19 -0500
X-Gm-Features: Aa3M54p_XtwkgLws9kGiOllUKp-SU8kw1iDUSt8_aPzcNHiky6gZsUSHwtR4V2M
Message-ID: <CANOyQmE=9sksbrGi+Mtv-f0yS=Wm-nuYt2XqYXvf=EFhvDrsUg@mail.gmail.com>
Subject: Re: [PATCH RFC] mm/damon/core: preserve region age differences during merging
To: sashiko-reviews@lists.linux.dev, sj@kernel.org, akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: fnocwoxpin44okrudpqcm3j5zitrwbmd
X-Rspamd-Queue-Id: 7DF8940009
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796045061-77580
X-HE-Meta: U2FsdGVkX1/3UxDVAWbJNzj2NydZ1jhUGQXpmc2DUKO4hYUD++H3Vxuq72htFaexHq3IZ7UZFqwioqWtkNkQIZ+UzltDvEXms5zm4j9Ktx4P3DUDBswk7I+92TSmVw27kOETlXDn+XWO6WC+L6N3F5Et9G/SVraeZB6drYJArxKQdNxxDuT5fMprXZnEOKhgbjgECZ4TGB0+KCHytLSOaRHkiotskIRs0/wfx154zZImPhSdGiwxVZQ8UAsP96YHMZkCQoYjw6Gl+pzja5CAljp83Htj7a5cNFqBIYg6KdjBpUeSKdgq2eSLj7DAGYuwJVsvAvUHZG+tctZpmUeBewgqfjJE7lz+OqnBUvHbAvIIuM0RoY0DkgGn+eX9/QPqtl5nFRA6/JgUBTT99jhs88VJ0BbqNEpdlGCgznCQ+K9T4+WZl3SJ3SxSjLYK36+977DyYLvTKi008Tkvs3cfJkqd8rpIUD0abTXz0WKS7ZFukIdBV5gm92p3heKuj3SpNfyHs40O8T2/bs1SEtwR02t8tHTVZlWgeG+XyPDS0pF7w+A1WfwlUEqE1BVihG19Hmn1br+DM992u1HXHhLYe2t7OmgjSndOrbltM6ikLoUzm9qCMRToufb0/XnyE7opByF0dGpaRQ171Z6fBiHUBUWAhrR27xHDt+DkqJc7p2FZAD7Fj3YyUrS9RRVUvZAh8QvmJBiBQv46AQHiFaXzjScU58SPAEk7S0Ofm0Oy6etjw6liA4sSJW0dEcJ+p6vvZxZQZ9x5W9HLCz588rYDXwVgMD5jTNVre4uEpwnz+F9uzFVt49AKNlG+LqcYBs+IbAuAA8vqb+zWcYbwGU7kPsO8YL7wRMJhFLetzAKssvWKO+fjhYSj7Fw53J1XJmOHnt4w1N1J9DBVeauXNS6O8rDg/Wgj01MgKWSQPySQB3O1SssOdUB89REbEijaaWJyOSSfJNy06Nh+Kzw5eVz
 zpEqSKaz
 0Sy+2LCinEVnNXqnS9tqd00pi5Bd2ID9GtfQILfJxYGvqLGeCeIpiBNUnY6oP99J0uci6OJw036b/S6ble12oeprMfXm2K0ZZyWF8aXbtfz6M9Re1xJdE2kX88vSEy5ew1lAlAfR+Bugsz7PfjTPiibP2aHcZWcZDvg+FqTKlNq7mB7GR8bAMbVlJdpTbY3gO7xCbaCVUydZH/iHVHJuIXNbT0DT5Z8gzYTBYhZ811W7LrDiPLGzYq+1oi5ojct1AlrMOQySZI4D8cIeglgxEUI4ea/dCFY/gHhmfaiuQTN+erbxouBYAXZr3J3LyPDRaDKig06G4szOLgxICafnLPvtZ2fFzoa45opLDhnA73nUWftW41JKM/wIDhU3W0QtXvBeIty4NkjS5VWyJXxyURduKdeM08AGVt21hqS7j/A90LYBEo/tHp1zv7QkeAX2fabFQPj7tmo/f7vjX56WPw++BZEbFYzpE4F7lmjq+5ICoBqHo2N5mCJeD5osQ/4u3fGg91S7b9JWEdvDpzJf76shpk/q0L2RTstHZCAoq7kXrMBQ3vKVPAzQE+pAyOlQ0U78+aT9h9csk3GpiFuuo9/h0xihU4rEiFdisJFRtQ7gkDqrUejQvfSuaO1GmVLvifoheOhulayCBHimlzOayazmWVsXfJ1kOURbLCuSfDG0sq7VX+/PA8O/9DI0jyrG4+OhZYe5avdk++0deRYskZIpdpjrlkFGvZkQxmi3MBwkezJo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:08:37PM +0000, sashiko-bot@kernel.org wrote:
> Should this check score and damon_merge_score(prev, false, ctx,
> use_probe_hits) instead of r->nr_accesses and prev->nr_accesses?

Makes sense. I'll address this in the next revision.

Thanks,
Aveline

On Mon, 30 Nov 2026 13:08:37 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/damon/core: raw nr_accesses check in
> damon_merge_regions_of()
> --
>
> commit 31ad98d8e8cfd0d1ff1566fceab291b4a0aa0418
> Author: Aveline Noir <jm5905938@gmail.com>
>
> mm/damon/core: preserve region age differences during merging
>
> This commit skips merging adjacent regions on the first merge pass in
> damon_merge_regions_of() if either region has no accesses and their age
> difference exceeds both 10 aggregation intervals and the younger region's
> age.
>
> > diff --git a/mm/damon/core.c b/mm/damon/core.c
> > index b791a2621bd62..70545b3e16ff3 100644
> > --- a/mm/damon/core.c
> > +++ b/mm/damon/core.c
> > @@ -3745,6 +3745,11 @@ static void damon_merge_regions_of(struct damon_=
target *t, unsigned int thres,
> > goto set_prev_continue;
> > if (damon_sz_region(prev) + damon_sz_region(r) > sz_limit)
> > goto set_prev_continue;
> > + /* Preserve age differences for DAMOS on the first pass. */
> > + if (count_age && (!r->nr_accesses || !prev->nr_accesses) &&
> > + abs_diff(prev->age, r->age) >
> > + max(10U, min(prev->age, r->age)))
> > + goto set_prev_continue;
>
> [Severity: Medium]
> Should this check score and damon_merge_score(prev, false, ctx,
> use_probe_hits) instead of r->nr_accesses and prev->nr_accesses?
>
> When damon_has_probe_weights(ctx) is true, kdamond_fn() skips
> ctx->ops.check_accesses(ctx) and leaves nr_accesses at 0 for all regions.
> As a result, (!r->nr_accesses || !prev->nr_accesses) is always true when
> probe weights are configured, preventing adjacent actively accessed
> regions with non-zero probe-hit scores from merging whenever their ages
> differ.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-damon-pr=
eserve-region-age-v1-1-8701093ad356@gmail.com?part=3D1

