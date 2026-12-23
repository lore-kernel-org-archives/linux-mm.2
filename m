Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A3D8606A334
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 08:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hco1fIAC
Received: by kanga.kvack.org (Postfix)
	id 82D306B00EF; Wed, 23 Dec 2026 03:28:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7DD3A6B05B0; Wed, 23 Dec 2026 03:28:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CEB66B05B2; Wed, 23 Dec 2026 03:28:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id F3CD16B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:28:49 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EECFCC198F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:28:48 +0000 (UTC)
X-FDA: 85574571936.03.8E19C4F
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf06.hostedemail.com (Postfix) with ESMTP id 8337C180004
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:28:45 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hco1fIAC;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798014526;
	b=Cw852XzlpsHABsrn/mKGJbYo75yn+om7iWyOcNd64YeXwh0DxKu0CmATN7cWtbjKz3mEjd
	j+LJXMOfgytaK5A6klkff/2aVX8E4j6t026RTssb06DCL9HUhvOWkpp9rNIHTLKfwOzGlh
	/MkssIRGZ0lFH6m+BjsKihyL0ZdlRoI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798014526;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EkecIJPZYn4fAce/pnJUgKl5MZHJdff87twBWJBH+w8=;
	b=lQ6oq5IHZ0QxcR2eaz3QGPO89ArafYgvuzbUKVPnwgHCT37D9spd0kjIdIEJmSKhRpPii1
	yKUbZkGDnMtTpsEMaKO6L9qlPRVoXSsQ6WawSPVYzkWNRLHGm7K+lhrggp4mxpGDPw7dWh
	0YMXhQPHD0D/EN5LjFNwpvn5JXwNFpA=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hco1fIAC;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so12830865e9.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 00:28:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798014524; cv=none;
        d=google.com; s=arc-20260327;
        b=jXTCo4L0Zj3u8C6TC8w2zHdsgiJkSthMXewZD2YKP+mSaTkHkYbSJNsnW35wVUx8Hc
         O56C7oXlO3G3baETBfI77pwMWMIb/6mlrHa9ftXhb5P3vQUVPPdaHb5X0h4WOcC2NUm4
         StbIZ1I8oqln8+wDPzuNkb0KfNoLBsvQ1mWbkGQOVPPS6lYPg7A1UqlKNbvAt7cNl/bn
         VmijJb4XKZ5PW76MOut9COvLztjtuarhkEsJiq16qdUBTHbWapTiZB6hJUPLBVKS/lja
         NGxYhCc/9Q2e6FTsIck+LsSleqmX8U286Wn0Qyx4VaOl8LbrzRnYkS189HN2QGixLz4f
         dp+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EkecIJPZYn4fAce/pnJUgKl5MZHJdff87twBWJBH+w8=;
        fh=wxQAIEXtBvf/3X3OJe6RVKIB0I5Eznbf4fg8UcBEkeY=;
        b=Xh/UbMcmc92M4kLF0zDWzqDM8JlLA+g/M7JxIBCBc+Ej5rkmvlWOHb3UUYXEs61j4i
         vAGrg5WMp3VnbYrlTOt3rAtlytIid5rqslUZyo3xAKjVXvOxGpgJH72yrBgaG67B/NOJ
         67O9vO0KbWCirD6eOP1n8ek7SHuycYzF0whnUjgyjsw2PHuv4LKpXYLCoTpg43KCLx2k
         L/am9rdjlE6RpVQeazvQVfacYLMAblCt3n3J6Klveo6XZqU1Z40lzL9rPjxMepu8p90n
         p3RGPEGJTaGa3EDw0wLCXlCOGrLs4gLSNcB5AGuxCRqd6zs6Hqno4ukmmYmDNoNdHlvj
         gC7g==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014524; x=1798619324; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EkecIJPZYn4fAce/pnJUgKl5MZHJdff87twBWJBH+w8=;
        b=hco1fIACG2LU21f0ryZ/gjildbXJmhfcGBb67s1p4qnb5mik/3kG0Tk75cBeZ95COM
         FKxAcoXc4cOSppRsjPWUmHmRZmXxVQrDSNkRhRBg2H2ji3x0tJ+DyoivIVKl6LE7rbH0
         wXbA3EtNjBbe67VxOHnopBC0Dfv+a6Lwrx04yCnakhfmtw/NVYcmGMsJxH1GCL3rChnJ
         lTRj4X8eSVlyoaTSjrGB13Q+YSAcSzorwU2N+Cb6sgJhWkPRZPu2XMy+OCsG+fXf+Fc/
         T5/yB7FyOlrwlkIdy24uKpMMycsmIYafPJx43Xg7xkhmE7/oe4rjrSSOhFzi1inohRjI
         v8LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014524; x=1798619324;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EkecIJPZYn4fAce/pnJUgKl5MZHJdff87twBWJBH+w8=;
        b=C6NSCkB1SUIcdrBqKhU7k80g7RTp/zUDDUVzDKoQ970aBiBqTiSues5xJaBlYACr7N
         DKqjFnEb30Finf3rBuzBnBbtMOqXdoexXgQBnlIsprTxEYUU6Omsd0k8gqDHekKCU747
         UHOzsXaAfOBWT9kIYvd9hY5xdLhcWrjz12s3Cn2Ht75XpYGaLUWA3sTpewHiWhjV8vaZ
         z9YX2DU42Pt722KBFQnzzgBkvvIC6+uxMcWqz7AcI3WjeUGgIix01aePBk4G+YYDnBEZ
         v4NrDlDgHE2m4NPUZNmajp2x5BZyve0L7sxm4fFHdQG9NxjgmQpMiRIzLxEQPEcgtW23
         Z+Gw==
X-Forwarded-Encrypted: i=1; AL+hErHCTHyKHuTvu88zyEIx70/7Fwa6hCkczPakPnlaI29LtvM6whgG+10end+ucj8jbS9jiSlysS3j/w==@kvack.org
X-Gm-Message-State: AB4q+uEkzTPsISb5zylGu/iMB3LEJZAOE/VosnNNJ+bXys5UT6w7KakT
	t5CrCqZdh6uz/ef7/l7+4g4r7pvSCG3ampFS0TIyaSpGG55ULXo0gG0V1W0jFXgX/kqYQZIUy1Q
	QqT5ID2TLCI4uIftdmCaIfvOXl8N/hIo=
X-Gm-Gg: AZFdTZdMldozU6jmXG/8GHHhrPuvV+PAOgJ3H4ahfm9EPpwM8W48T+qRRlXsBGWi+BO
	VtD7atON141f4TKYQ+dnsYnqEskfDuhqFut9N9NhLQzUP2Cn/5w9LNL8gbpz2YndMMO2hFiPPjR
	qVIMtp2lSCzdcv5Qax1A6suwEFjNLFaWTZM/7HqyusPe1VYhbaCIgxh2+kEnRMQSSF3aCW+Yqpa
	fyWuuq7mimemDwYLJ5wrQz/X1XWvVhAlAHQjs+SaY4JP6tfkdVZdE3akEijRtjmKknJOVgUycPk
	rMHXuTm+NrM7gKAKBqjhH6fdTLLk6zXM4a1fPIlzio4dCUySRqW1MtYsClZJiXjKeOiyw81rr57
	Ms+7RgM4fBpU/4m53booB7wlSC2PI55KSXiGr3S+53aafhmCAbiOi6pcA1MAbz281Ojg2XFqWTN
	3pSZ9E0NpkI5CFl/x9I6Gin1qKBrNtKOfj6g89xoqT6DRpKByhCxtDGnHrmThdeNf+wwrkhtPeM
	t/o
X-Received: by 2002:a05:600c:3e11:b0:4bd:c5d1:e11f with SMTP id
 5b1f17b1804b1-4bdcf8ed148mr87400045e9.34.1798014524391; Wed, 23 Dec 2026
 00:28:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev> <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
 <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev> <CAO9r8zP6ibRdzndW5HFm+i48Jekskh8rcQ1aDMG+J9bqQXTNRw@mail.gmail.com>
 <347652fc-1c80-46a3-b9b3-06e98a2bd865@linux.dev> <CAMgjq7CBsA5U7tvnpNHwa+FAjiDTQY7mtuigACsgdKW9wPzoag@mail.gmail.com>
In-Reply-To: <CAMgjq7CBsA5U7tvnpNHwa+FAjiDTQY7mtuigACsgdKW9wPzoag@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Wed, 23 Dec 2026 15:28:32 +0700
X-Gm-Features: Aa3M54rXYyzOFrG9xdeZY882G8olSBq5Pfc5uzXljxC7DxRvD6q-2cvJnypIeYQ
Message-ID: <CAKEwX=PhUvwHYv0_Zhy5GWoSgPmKK7cHgTGbYsvHKQFV6NGw7Q@mail.gmail.com>
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
To: Kairui Song <ryncsn@gmail.com>
Cc: Usama Arif <usama.arif@linux.dev>, Yosry Ahmed <yosry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, shikemeng@huaweicloud.com, 
	baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, 
	hannes@cmpxchg.org, chengming.zhou@linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 8337C180004
X-Stat-Signature: 9czkfcjbcksxo18a77szypuf3n3bmkjm
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798014525-182251
X-HE-Meta: U2FsdGVkX1/AcVyFgdZU1VoY62IgZ9dgxWrllSl60/ZZ/rLqfqvz1qjhwoVhJ3s3jZJVStcJL7NZafPYq/OjML6pSfsqYaUpBDB6/v6yNbsZiC3mTsH75jfRIlLCwufVe2YO1MdHlTeKkM92vx+OU3iP2P3d8bWMinlHOLame20lKrNbr3TDyY1AuRL2DLvOZayc7h6lHhWPCugYQ/Bh5/42dPyhNZJU9J+TZosdIoXa86NFOhg6IhCpi5vASKeRyvrW0hCHdcW4SpUVVlVi4V1c34+2/CBKjA/to1EMYuvzi07agXKKk6V/Qv1PhUj54AQxhs3Jagei8mLKwdNAuOq7Bze4LNEbzyVWyoiDNlT1eVzFN+WHRmI8H80IHTjOYvk28yR+32TdlAbYtRDSt7ijp4R34XiJP+SGS0k8ReQ3nrRl8HXH3nu7OqtvY0lK15bHFFwLMuRT/ngprUqyR20sXlMWYa6/2klajEVTl5XzMs0KfbZlHu3gP4HwlVnKocFdYU07QKG+RTU7okezyXMOH/5u2yMwhxSjUYTiN9ExXWghDfGRtt6BzVyzm5bNB8CMvN5djBMM1QBYS/86kPCvPEfxXPq+nSNLUTO5brUbRmqQnpMTK+Un4dBH52M2sGAzHcmQ9AmZkThInjYzajcj0ih0PV3BRXvB9/dJhI+xNDRmLP3FAtVchV94pqojtA0XfzovqfRTcNKJsLKcVEAxzEzMCz288gBfJFiJhJK9eLuDoKLY0JJJvPvzN7YfwlOTnYqWb1HUS2VlVzEMfr6IdgfGKsE+RHDUZOPu8wRrhzSPEzpuoFXjFVUkr2esBUY6cqyKBhBsc5LWwE/I4VWlCnOmCfJfV5mtwnOAsC/JYKofoj2rXtWbg4kLDruV7EGak4a09tiDoPX9Q0L7ughRbrQWo0TVNaWJMFcZMGK+asiCuK66HtBkUcRubzB/BI+sy+NVxCqDmu+CBSW
 fQtjsVoA
 x+FS6BUQHjl4OtKq4DX1k6HrDR0Kc9xrsbF134P9QzihCy4KnqcGV/Az7unvst6BofxWvrUrbG+HbOZvhVRKxDEAylVxxSvoWj2j3LZCpXc/cWtQwnkYrVcUeZlnMOP+WhmLUSKKMFKKVQHPKJfc/Gxho1k8uLH9GhUrEz478Th3Byxn3dzWuezLryTIQCUUtTggqoXTGGCDx8Ptb6cjSslibVpBpZDCGEpTEKF0jPn3Sk1SQYxnLTvojEI1J4ZKFrcjiGmrxG/66NKm0kEQSSe85uQvi+xJB2RH9c9jBL1LOss/FPNRF3Ey9pkX7OQECfY6BtRiQh0+H3JWpqnngsLwXxkWbCTTj2galw5xjYjkIcaacA6fDzoTEZq4imhSDAFBZsNX33gJsQaTwp5iw8zibvEpUqJcr6VY//cg1DockiYjvA8xAC4dn1g2/83CCswPmymKB2X42CHynfSrj34PPc8M4uagfKyCKo4k6zP2SApyQ5zEwDgkEMLGeJ7HYWhOojUvjeBqE0iQSgilRwwG2Ss1drwZbE5Pi/5FoNcS6y/1OZ2FNOLD0M/pIyfLUM9gqpQOkYTpPo+HSUXmjifEdX/EU8Jp8ZjoxFWOEd0Ctpp1ciRsnTXowaeeUmokYnRK6fI9hCSCB4VI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 1:07=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wrot=
e:
>
> On Wed, Dec 23, 2026 at 1:49=E2=80=AFAM Usama Arif <usama.arif@linux.dev>=
 wrote:
> > On 18/12/2026 07:56, Yosry Ahmed wrote:
> > >>>>> zswap_pool_reached_full is transient, unlike the rest of the item=
s we
> > >>>>> check here. It could be a sign that zswap is heavily used, and ev=
en if
> > >>>>> it goes below the limit it may hit it again soon, but it's all ve=
ry
> > >>>>> hand wavy tbh.
> > >>>>>
> > >>>>
> > >>>> It's transient, but while it's set zswap_store() rejects every fol=
io
> > >>>> until usage drops to the accept threshold, so those folios go to t=
he
> > >>>> device at swapout, and shrink_worker writes back stored entries at=
 the
> > >>>> same time. The flag can stay set after usage drops, but only until=
 the
> > >>>> next store rechecks it. In a VM with the pool always full, a cgrou=
p
> > >>>> writing 192M to swap needed 244 write requests with free-first and
> > >>>> 19,623 without this check. With a small pool that fills and drains=
,
> > >>>> the check removed a third to a half of the extra requests.
> > >>>
> > >>> But do we often hit the pool limit in practice? I wonder if we shou=
ld
> > >>> just only check the shrinker.
> > >>>
> > >>
> > >> Not often: on a given day about 0.4% of our zswap hosts hit it. But
> > >> the ones that do usually hit it thousands of times a day, across a m=
ix
> > >> of workloads, and about half of their device swap writes happen whil=
e
> > >> the pool is full. They run with the shrinker off, so a shrinker-only
> > >> check would put those writes in nonfull clusters, which is what
> > >> 2ec6ad932675 avoids. That's the 244 vs 19,623 write requests case fr=
om
> > >> my last mail, so I'd rather keep it, but I can drop it if you feel
> > >> strongly.
> > >
> > > Yeah let's keep it if we have data to back it up. I thought you just
> > > included that check for completeness.
> > >
> > >>>>> I am generally not a big fan of this heuristic, but IIUC this is =
just
> > >>>>> temporary until vswap lands, so it's probably fine, as long as we=
 come
> > >>>>> up with something reasonable and not too tailed for a specific
> > >>>>> situation.
> > >>>>
> > >>>> Yes, it's meant to hold until vswap. Once that lands, we won't nee=
d
> > >>>> this.
> > >>>>
> > >>>> Until then, hosts that only use zswap regress memory usage as soon=
 as
> > >>>> they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result i=
n
> > >>>> increased memory usage of ~180M without this patch within 2 hours
> > >>>> of running one of Meta's big workloads.
> > >>>
> > >>> I was gonna say let's revert 2ec6ad932675 instead, but apparently t=
hat
> > >>> fixes a regression from 9a42aed48421, so we'd need to revert both. =
Not
> > >>> sure how people would feel about that.
> > >>
> > >> Yes, as Alex said, reverting both wouldn't help zswap: before 9a42ae=
d48421
> > >> every device was free-first, which is what 2ec6ad932675 gives non-sy=
nchronous
> > >> devices now, and it would bring back the zram mTHP swapout fallbacks
> > >> that 9a42aed48421 reduced. Reverting only 2ec6ad932675 brings back
> > >> Alexandre's regression for disk swap. zswap needs nonfull-first for
> > >> the folios it keeps, on a device that stays free-first for the ones =
it
> > >> writes.
> > >
> > > Yeah, it seems like we are stuck between a rock and a hard place, and
> > > the heuristic is probably the easiest way out of it. So I am not
> > > objecting to that.
> > >
> > > I am curious though, when did all of this start? The swap table
> > > rework? Or were we always doing something similar and it's just that
> > > new workloads started hitting that problem?
> >
> > The swap table rework. Before 6.18, swap_map and the swap cgroup array
> > were allocated for the whole device at swapon, so slot placement
> > didn't matter. Now the tables are per cluster and freed only when the
> > cluster is empty, so spreading slots costs memory: a fully populated
> > 256G swapfile needs 640M of tables, against 192M for the old arrays.
> >
> > 9a42aed48421 made allocation nonfull-first in the same release, so
> > free-first and per-cluster tables didn't meet until 2ec6ad932675.

Just to be clear, before swap table rework, it's *always bad*, i.e
either way we're paying the full metadata cost, which is statically
allocated.

After the swap table rework, we get to be smart with the allocation strateg=
y :)

>
> Hmm so if we shrink the metadata down to ~1 byte per slot then we are
> also good? I have a series for that (discussed about that many
> times... plus the recent objcg_map) but considering the load of
> ongoing works in swap I deferred that swap table shrinking series on
> propose to avoid more conflict, and pushed on other parts first.

Always good to reduce metadata overhead (to save it for something else
*hint hint*).

>
> But anyway, having a smarter swap_prefer_free_cluster looks good to me
> at the moment, we can always simplify it later.

But yeah I agree. I think this patch is small, works out of the box,
and is backportable. This will unblock real deployments.

Let's just land this now? :)

