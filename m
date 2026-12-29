Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E83E606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 16:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ini1vH0B
Received: by kanga.kvack.org (Postfix)
	id 113886B05B4; Tue, 29 Dec 2026 11:45:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0EAF56B05B5; Tue, 29 Dec 2026 11:45:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 000506B05B6; Tue, 29 Dec 2026 11:45:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BD1AC6B05B4
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:45:49 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C37FF140915
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:45:48 +0000 (UTC)
X-FDA: 85597597176.13.A1A3430
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id BCF8040002
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:45:46 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ini1vH0B;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798562747;
	b=IYo41vbYgnuVt/22vC6D8cImHqG2LdqLgBDMkwiSht9PjB3ocx/1NLhLrTSSYkmTH6rNAW
	m1e34h3K4QCOhmgwxLmoVCtVpY3UIf7fA3dW259xpktCFHt8xfGk2869gCHCjy+xzSrCR9
	FXWuGiI/hImY2A7KSfjgO2p36lIWcUk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798562747;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LVg4eJa8757YCCGcegCzHAge0LY2joPZZclzu3JBryo=;
	b=8Vg6fTVhFYrcaTIvNQcI2o7M8RWODe+lNF6HObTBqGzpRM42mk7QKjt/sBPH8XsnbKV4B5
	k49gjY0Mo5aLMAdMg6UVbkaosNgD9CSlnwCoK9Thj8OLeCmb1KwEzyuhBhY1TxyKaOszuy
	LLNtttol21WpA7MkxIQkADb6hwNfWqU=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ini1vH0B;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E27DC4455D
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:45:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D6171F008B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:45:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798562745;
	bh=LVg4eJa8757YCCGcegCzHAge0LY2joPZZclzu3JBryo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Ini1vH0B7ThZperK3rYWmM6QpxoSFLEMv3YImj6sU3ELi/Y9Jxfc28V+7LF/T6+VY
	 S7IaFAhn8/zLjgksUYPHdNRd4B0iJ6devv4VHAoJe+vNmbfmrQ6swOwVnIcs6OKHGc
	 wUK42yaxV/JK8SQSVL3nRdIVBaKHjc70OjSHNq0oHAqe3wHwgAz3pB9sTbgbQRtpJe
	 /S6E6iFelbEe7vPSKW+TnOCMBHNUKM9eFKr1cxHYDrzc0ApkgHcA27Obp01u1yhAAA
	 JMfNKBPEyTewjdPZVZDrBbcD+WkpphgZukwtJuiwcxIkRwoSdbtXG5F9YDXoG2/3qM
	 qYSzY6IM3+gKg==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5552e47aa3so850790866b.3
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:45:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFlm/J1rzrwvBROYdMB5Rd8baMYI6TIrYqgxX3sS8gGjzu+IMsr+wlc1RjAXTtXAo58qH/fLj2dRQ==@kvack.org
X-Gm-Message-State: AB4q+uECsk1NHDvFpYH2gR1taO0ls5zBwrka/qHT0UGzV9GjtbyDfNVR
	L3fhCxsL4wIHYKBEh/CFN8AH/bJcRb6RopfbtcfNXfSM4KHYQTy5qWz2WR1+J2NOe1aP+5Csk7c
	Y3plXAjWNtzb/OX3hxu/PA/2Py0PlFNg=
X-Received: by 2002:a17:907:60ce:b0:c56:4e60:6165 with SMTP id
 a640c23a62f3a-c59ea5fd53bmr1161534366b.1.1798562744351; Tue, 29 Dec 2026
 08:45:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com>
 <20261223-zswap-max-recheck-v1-1-4303ee403756@samsung.com>
 <CAO9r8zNX9XKBkMfLoL3o-wnCt_F1hdcEutauzyLXsNg88JV-kA@mail.gmail.com> <20261229033633.1515190-1-pdaejun@gmail.com>
In-Reply-To: <20261229033633.1515190-1-pdaejun@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 29 Dec 2026 08:45:30 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOu+uOfPXjuERjL-TAQ=LUUYHLwi9=Zhc0C065NpgpfwA@mail.gmail.com>
X-Gm-Features: Aa3M54r788XhRIDcr88ZOXADmvwizIbcVmWQt6T0I-Gcy_zcf4lCSzjO4D0sU90
Message-ID: <CAO9r8zOu+uOfPXjuERjL-TAQ=LUUYHLwi9=Zhc0C065NpgpfwA@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm: zswap: check memory.zswap.max again after writeback
To: Daejun Park <pdaejun@gmail.com>
Cc: daejun7.park@samsung.com, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <shuah@kernel.org>, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, Joanne Koong <joannelkoong@gmail.com>, 
	=?UTF-8?Q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>, 
	Hao Jia <jiahao.kernel@gmail.com>, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 9kqiuwp3cbo8wkmy511xoi15wrut139a
X-Rspamd-Queue-Id: BCF8040002
X-HE-Tag: 1798562746-739152
X-HE-Meta: U2FsdGVkX18CpMmqu4qOhKBFVO/Uvib3rG2IMAZr7QOW7f9lpISTlCNt5sbI32LpgYT3hyPmLyl6Rk3YYhp0/nct1/cCJt5DNo+H84KrgDRbDBNRFM6gVWvNj2iK/ma5KhXnw8dGfvybaPuZO+2hxHu/TsgoGF5DaN47cgu6YRQ6G4uT8D2AlK3A1RCUHkQGHsl+cEoa282cvmNN8ARwjcMpKP5oAlEYOXsZa65zTsEiYxm1ZheNovKEUKKKrJ7/BEV2jysuen9CNkBBaw4MVu1jAU6VPcgzbjXOx5Dv7VIYpSi7pVnbdKP+xK6fUzQqp47TLXT+j+6lEmhDlbXth3mDYOURfmMz5Z5YwCsBbNBdRaIkXQBnxOsvvDvmDVbo33vHAvKB6beGAz7UV1J/A5TtCGCkp7gxFmdakYkb9YjHO7fzJGmKzmjaU+GUp6iBfXxMmOd5DsQZTUGDkhcuLRP9wMNFbCm+jIC0GqV9ZysGr0XbP5Lv8ZkQVHuk1hgzFhuIYGft+Sgyp3CGGlJPvRWzs4W15kb4vNe8rxt6japXfXPCwj1c4T1QKD+c247j9ApwbVaHnPYKCggUjW9AEpgjPn2UTC9eOnPby4mRxLY7XPlmw7xAvRMdnhHRpOoW4jZOQcB2HpzDknUGVNYYFhtb86C34v8bInpJyY5YTd2m1lbFDQyLY9HTI1ZAJQjrcJGYMTAspmA7UB1Vd6VgW/3+6WuQwd6l0/7Ed6GNHYVzfNcWhi4mlfNULdsK34CnV9zZTeTNtP6CBteS+0hgJn2Ufh6poMCnyFD2mb5cqAFz1X5tCXwOpC8tT3WJww5xMur1u0oJhAXSFIbu7JBxPPxZ4PuU3VrhpTGYRdO5b4Kyn834t3vqk6FAvnS8+0dJ934B1aAj8EJtCMLXm4gmWzz7yp8DkPOC2LK3CZZYVgKNS+D5pyc73lHdPXK0yoZFXCl1W+Hd9D1PPaX5mop
 vmbzd98o
 sw5vxBoxYFn3HnxIiJOaDsYXX40nwGcj5KTlgYPsaOa+oJu+h2vSXUJR4tDZCcQq4oOtI0J3U0Or3GNKbwnOCkKEOF5brhCu2Hmt+x0rJsqyq8V00gsZ5uEdRdM6SaoN9cJvnAr/GYgo3WXdX0KYTdgeVHqv91ndBpLVyy312F1cGl1QMixHuQG4SNMjIJj5wK8ruZvNoZW2gfmnqVDs9WNCF3s2zy64TovTgCM9OO6p9PQo6wn+KW2jH8GBrDYR2MWFl/kAlq+8hXkWKIWZZ/oaUicQUux8BwG8aORGfBQzGAxRTuAuCGh9YE7mcn4WmOKp9n526EGA2qoVFfGwYu9pRxCcC39TFyf1V9niZA5cON2Zb1LbMsQBeNWYkXxRq4LqzHBLI2/pXHxcTRzGKOgKfDTKSqdAXrlw7+oCfXjt1tnNUTouGvzuFPuuIfVHW4f9RZ3bM/N73UQrI/QzVx+AhuKXlXP/s80X639NQvPJ6cAUqtKWbOqe2IcRT3dcbfrd3OYf5CrxuONrBATzpgB9tyQkhwJ/C1EaW4dGLefDLahf3cSlT+WkTgIdPiI+SIWQLjNfSLttAIiN3RjbSOm7GlZZXOgzWADIji7sIngWPE6k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 7:36=E2=80=AFPM Daejun Park <pdaejun@gmail.com> wro=
te:
>
> On Wed, Dec 23, 2026 at 09:34:11AM -0800, Yosry Ahmed wrote:
> > What if shrink_memcg() just returned the number of freed entries? We
> > can compare that to the number of pages in the folio to that, and only
> > proceed if shrink_memcg() >=3D nr_pages. This should be much cheaper
> > than checking the limit again. WDYT?
>
> Thanks, that is simpler. v2 will do that. It avoids the second flush,
> and single pages behave as they do today.
>
> I had measured the same rule on this base before v1. With a limit of 16M
> and pages that all compress about the same, the peaks match v1: 17.1M
> for 2M folios and 16.1M for 128K folios.
>
> > It is possible that the written back pages were more compressible than
> > the incoming folio, but that was also the case with order-0 folios
> > before. We can revisit if large folios exacerbate that problem. We can
> > also try to shrink more than what shrink_memcg() does by default, but
> > that would add synchronous work to this path which I am also skeptical
> > about. So let's just do the simple thing for now.
>
> Large folios do make that worse, mainly at 128K. With one node, one call
> writes back at most 32 entries, which is what a 128K folio adds. So
> storing one never lowers the number of entries, and usage grows when the
> new pages compress worse.
>
> I swapped out 2G with a limit of 16M. The first 1G has 128 random bytes
> per page, the second 1G is all random. Peak usage, where "entry count"
> is your suggestion:
>
>                  base   entry count      v1
>   128K folios    379M          379M   16.1M
>   64K folios     190M          189M   16.1M
>   4K pages      16.0M         16.0M   16.0M
>
> The 64K case comes back to the limit. The 128K case is still at 379M at
> the end. Usage also stays high after the limit is lowered from 256M to
> 64M, even when all pages compress about the same. After another 1G of
> reclaim with 128K folios it is still 256M, as on base, while v1 brings
> it down to 64M.
>
> These are single runs of synthetic tests. I will do the simple thing in
> v2 as you suggest and mention both cases there.

Yeah I hope/assume we can get away with the simple thing because
realistic workloads shouldn't run into these scenarios, at least not
consistently.

One thing we can do, that should still be simple(ish), is to have the
synchronous shrinking reclaim the full uncompressed size, or until the
memcg usage reaches the acceptance threshold (similar to the global
limit handling). We'd need to keep track of the total compressed size
of written back pages and keep it going until we reclaim enough. This
will reclaim more than needed, but that's probably fine as we'll
likely hit the limit again. I am hesitant to introduce the complexity
and extra work though unless it's needed in practice.

This still won't close the race completely. Even with reclaiming the
full uncompressed size, it is possible for multiple threads to then
concurrently observe obj_cgroup_may_zswap() =3D=3D true and store beyond
the limit. The same race is possible with your flushing change. So we
can tighten the race window/conditions, but we can't fully close it
unless we introduce heavy locking/synchronization which will probably
make things even worse.

So let's keep it simple (and hope for the best).

