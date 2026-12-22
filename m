Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2EDE606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 20:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3ZodjW7
Received: by kanga.kvack.org (Postfix)
	id A0B546B05B4; Tue, 22 Dec 2026 15:38:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E4586B05B5; Tue, 22 Dec 2026 15:38:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F8806B05B6; Tue, 22 Dec 2026 15:38:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 63EDA6B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:38:57 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C9BEF403B8
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:38:56 +0000 (UTC)
X-FDA: 85572783072.06.A40A309
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id B27C2C0019
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:38:54 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=o3ZodjW7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797971934;
	b=Eqj2MRj2lzsXkO4gdtcgukmiL6YUjBZzVFxYK4wAdfQGfxOpI/UvsCqvsjbLTrBDCsv7VY
	nRqRvYgMDbl/i+jRfLzfJGw6+0R/9Rvxdnhu4fWJJxO1vaK0qdkcuer1nWvITapi5aAya7
	MKIzQNL07ktwimeZyZGTO2ilPT5sJ2Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797971934;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F/lwbbvPUnYJNDyIbkPcEFQ5zrnhUHs7S6B36oHIBTk=;
	b=E2VL8l6XhRMBE1woJmWfHrR/p3s29+UPn1QUkBi7SKR4GPu5MbhJnj0emsOhXgCU9KEhR2
	wDGOJqqPWha2/cPJQg5ewtaYd7Zq74MiW06XQ4OYt705wVwGBhKJwNEoKvF0FQ9Aa8T+I8
	wAPHr6lmuLnxy4GXln0H8CYE9V2YOnk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=o3ZodjW7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AB0FD453F2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:38:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F9E61F008B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797971933;
	bh=F/lwbbvPUnYJNDyIbkPcEFQ5zrnhUHs7S6B36oHIBTk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=o3ZodjW7vEawZDZ0v2UgWVXMwgXG1sOMs9Q0moOwR4XHQ9n7wrIZAursznCMSjz/u
	 EfCvyRWDvKNk3cTA5qmKucriATHo0XZEhw9f/q18EKuvS56e0eKXg2KL+1TabUoVPN
	 ZpTvGisxaIG3UGkwOrPIp65atwMHyQe4/4MApgHq16B21oZVkT06O3L43EgftWMXrH
	 9S7JBzIhlYrRRvARrpnuPZzBablmlJ/B2t5RPdxtBULHz0kWVDQUxUnw/etqAevHeF
	 4bEwBZMknFx/jMAk0mz029R8apuKEs22bQJFHM/J+/wMKR/dAOS0n6Jh9G9uwdfCzC
	 PUQtzI+hwfUVA==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c566cf8359cso200621966b.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 12:38:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHuVJv/xJvhyYDBGW3oi6L15ZbSRkiQWuZJY7DBpIcBgCdKjU1huINWtSvl78qv+WnNZPWN9mWmGw==@kvack.org
X-Gm-Message-State: AB4q+uE7dSa7XsPa4CGo4/4t3Z9gr42LV8YYPpABQ3e+99ya1zakZG6I
	9FToYJ3SUW9WLOUoB1vXhJd52pt5IUIA+NOdN4hVt+XlLk6eFNvVLBk6hxzS/+59vFWW7HRiR8C
	Tx5Ksu8ENC2bGZdSI2LAgM1yGABw7nTw=
X-Received: by 2002:a17:907:9411:b0:c56:7fdc:e36c with SMTP id
 a640c23a62f3a-c59ea7f8d24mr240146066b.25.1797971932380; Tue, 22 Dec 2026
 12:38:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <ayq3lrKLGJKSF6eq@google.com> <CACpmpofnM+VO8U6XbusUmezbbW7hi4Qz1TQnmTGPMbu1OTpRrw@mail.gmail.com>
 <CACpmpof3GSNBFZm03wOGsPh16cspDrTmqq1tt0XNgiC+Cf-EAA@mail.gmail.com>
In-Reply-To: <CACpmpof3GSNBFZm03wOGsPh16cspDrTmqq1tt0XNgiC+Cf-EAA@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 22 Dec 2026 12:38:40 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPnMrOodssRw2vw6DLW5R1S6sKOxan3g-ms3SOR=fEXyg@mail.gmail.com>
X-Gm-Features: Aa3M54rN_5U5v5-bLyE-_3aEszzhuetns7y0fzY5STDZ8nIF0Tt9_rGrDRfEITU
Message-ID: <CAO9r8zPnMrOodssRw2vw6DLW5R1S6sKOxan3g-ms3SOR=fEXyg@mail.gmail.com>
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: B27C2C0019
X-Stat-Signature: hci8it5u6zpbyhcbi7ekadfw1dazk7gj
X-Rspam-User:
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797971934-325127
X-HE-Meta: U2FsdGVkX1/U29zOOdpgLo8i+Kz2KNvUU478YJYWrzgOMY65NoVK8nsX7wXqI0pYp0//Sa21I9Ewfxpr4d4qHHn9c2rWPZYGK1vLIi1GDX0xWT7QcgnmyiD/iIIhelrq4csR8uPvFQrAxsamvgYtDtwQ/ZQBTVDtTrqJBE0xupegoszp5nT0JtlQaPU9boaybYNTe0dQTSaK1Ngrgq8wJsiPQzPMAr0BNEYpbTABvYCQJQW0sv23lN6RiBQimpkD6c8VWp3X7t1GWCL39Wq/aHzWPn5dRXh6/TpgW13swmk1SH6opPchzEjzImbMBLdiswm4z4pk5Xqaqtq6oaoX8Y5BMkW0FPMIYLBoKztev1CWehDGnku9184iKwCs+wwiyTyK4cv46HPxDMpihAKSuR5iRraEiwDrmUYUQEAz5nSVdM/E3e7FGkC2iDnDEB9W88ikirNRCERJUFT8ojTCqbLsyo4zA4aNrtsvX2ep/Cej+omBRozE0QNWMq+bQqAFQfznLlOgRkNCrqkGsgBTOHlShUbMhuGSHasmSo21sm3aqDnJUXUGVq1uBsUYSm6pKhymfwoQip9ynrqaJ/QHMBXNR2cbYWGOLUkjgIUD/PZKKKn0newKijamASpof2rU32ulJhsecMcFHa2yv2+344nBDE57WUY/N+Npep69psmLb6JEFpTfig9NDJUvvgHVfSN2q1Qh0w/BxoR9qfIvAUK0Zva3IpYdW15Km929EVWNrmLUBA2Nu01hK+CabxAt4awvSis8XNSlL3zvdVR+71vkr2lpmJ3V96y4GmPXkN/IUj7loD+B5nbJl322G8AuEnRqYCleTXItGnmNoXWkI5tuufWLnBaL+qHOpkZGxiSoDelYxNil0A8wNXdy4ACIRw0t9mpWkMe7mKbBWpPG7IdPDUT27aG6UF+xFgfDa9ZnJwt7oWaOiYI3jU8Hw1Dq/VKISG0ih8DUhg9F/CR
 5SktBmUQ
 raRwEZv+++WhDLnfWasSDVh1/c1cgdx+aOwriVs5NYWvSEx18WBNtXSTM3AqfbxkHvT/lxeRSVcrFCjbL0AurMxeVyssI/yyemuQReJNQJPN3f0NCLKinxm6/PG9eKON8L7tzXGXLJnP6+JqFmOgN9ozot4WxlJLnSM+XNX6fMG/p2CfdBCuSslMPWSEgH113q1CBtmCW6C7koIktwQGpLnutO8gumDIlUVPqpcEpyz8NSy84WQJiFV4b3OTk5rXBnMOkgPOLFyx1lc2/TI37s6lSI1E6HzfgHOrjJaFfDHSIin/MpdAp1cWhm7GsccdakZ+Atq8P5BYHvhcZUS1LEgFv3Zi/6+RSqIUnwrmsrTwRcy9cSVBZgbbLQn1b+cdEmXv0OBjWo1CS5Gj1EG50eIt2dVNAMzaYCCCsio/gIX2/aJ4nxlcn7tubRTFxopElGmr+7FCBXs7durq8UmjtvytjKEw0Bar2q/2/EQ2G3JEu1X8hLcTUg1yCr0fpfY0occraf+RZdzxeM9hMsO/nqoG8PLjZQWkAQ4lBILlw6tT6N0iCw6OBcbp3v/BJcFSkCZvHbu08SKxzgxwSvm1FvL+WpthLWSnn1bA8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 12:15=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
> On Tue, Dec 22, 2026 at 12:11=E2=80=AFPM Kanchana P. Sridhar
> <kanchanapsridhar2026@gmail.com> wrote:
> >
> > On Tue, Dec 22, 2026 at 9:53=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> =
wrote:
> > >
> > > On Sun, Dec 20, 2026 at 10:42:28PM -0800, Kanchana P. Sridhar wrote:
> > > >
> > > > v8: Batched zswap_store() framework with compression batching
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > > [..]
> > >
> > > > (B) Kernel build benchmark, ZSTD, on 94 CPUs with cgroup memory.hig=
h=3D 7G, tmpfs:
> > > >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
> > > >     32kB, 64kB, 128kB, 2048kB mTHP sizes enabled:
> > > >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >
> > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >  Kernel build            mm-unstable    v8 zswap compress        Ga=
in
> > > >  allmodconfig, -j 94      12-17-2026         batching             v=
8
> > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >  real_s                       792.40             786.93         -0.=
69%
> > > >  user_s                    45,218.93          45,223.00         +0.=
01%
> > > >  sys_s                     19,609.18          19,056.00         -2.=
82%
> > > >  zswpout                 308,609,490        302,862,583         -1.=
86%
> > > >  zswpin                  149,674,096        146,199,176         -2.=
32%
> > > >  pgmajfault              147,704,752        144,205,190         -2.=
37%
> > > >  zswpwb                            0                  0
> > > >  m32_zswpout                 770,122            779,214         +1.=
18%
> > > >  m64_zswpout                 527,230            532,531         +1.=
01%
> > > >  m128_zswpout                567,832            577,849         +1.=
76%
> > > >  m2048_zswpout               238,916            233,277         -2.=
36%
> > > >  mthp_swpout_fb                    0                  0
> > > >  mthp_zswp_pct                50.26%             50.41%
> > > >  high_events               1,509,536          1,476,912         -2.=
16%
> > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >
> > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
> > > >  Kernel build, 94 processes: vmstats & zswap stats:
> > > >
> > > >                                mm-unstable      v8 zswap compress
> > > >                                 12-17-2026               batching
> > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
> > > >  pswpin                                  0                      0
> > > >  pswpout                                 0                      0
> > > >  zswpin                        149,674,096            146,199,176
> > > >  zswpout                       308,609,490            302,862,583
> > > >  zswpwb                                  0                      0
> > > >  pgmajfault                    147,836,759            144,337,101
> > > >  32kB-alloc                      3,132,638              3,131,813
> > > >  32kB-zswpout                      770,122                779,214
> > > >  32kB-swpout                             0                      0
> > > >  32kB-swpout-fallback                    0                      0
> > > >  64kB-alloc                      2,908,235              2,909,640
> > > >  64kB-zswpout                      527,230                532,531
> > > >  64kB-swpout                             0                      0
> > > >  64kB-swpout-fallback                    0                      0
> > > >  128kB-alloc                     2,581,200              2,581,140
> > > >  128kB-zswpout                     567,832                577,849
> > > >  128kB-swpout                            0                      0
> > > >  128kB-swpout-fallback                   0                      0
> > > >  2048kB-alloc                    1,564,567              1,564,578
> > > >  2048kB-zswpout                    238,916                233,277
> > > >  2048kB-swpout                           0                      0
> > > >  2048kB-swpout-fallback                  0                      0
> > > >  zswap_pool_total_size                   0                      0
> > > >  zswap_pool_limit_hit                    0                      0
> > > >  zswap_written_back_pages                0                      0
> > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
> > >
> > > I had my LLM try to reproduce these results and do a deep dive on the
> > > source of improvements, please see the report below, which makes sens=
e
> > > to me and is inline with what I have been saying.
> > >
> > > TL;DR: Most kernel build improvement (which is minor, but still an
> > > improvement) comes from patch 2, and there are minor improvements fro=
m
> > > patch 4 that are observable via perf, but do not really move the need=
le
> > > on kernel builds.
> > >
> > > Please send patches 1-4 (and address prior feedback on them) and drop
> > > the rest, otherwise my NAK stands. I don't plan to spend more time
> > > discussing, reviewing or testing this series until that happens. I as=
ked
> > > for this too many times at this point.
> > >
> > > LLM report:
> > >
> > > I tried to reproduce the v8 kernel build results on Sapphire Rapids
> > > (pinned to 96 CPUs on one NUMA node), matching the setup in the cover
> > > letter (linux-7.4-rc6 allmodconfig, make -j 94 on tmpfs, memory.high=
=3D7G,
> > > ZSTD, shrinker disabled, mTHP 32/64/128/2048kB).
> > >
> > > 1) Base vs full series (means across 8 runs each, with CoV%):
> > >
> > > metric        base (CoV)        full (CoV)       delta
> > > --------------------------------------------------------
> > > real (s)      1372.3 (6.1%)     1390.8 (1.6%)    +1.35%
> > > user (s)     51440.6 (0.1%)    51468.1 (0.1%)    +0.05%
> > > sys (s)      29278.8 (2.0%)    29147.9 (2.3%)    -0.45%
> > > zswpout       374.1M (1.9%)     377.1M (1.8%)    +0.80%
> > > zswpin        172.9M (3.7%)     177.4M (3.9%)    +2.61%
> > > pgmajfault    174.1M (3.9%)     178.8M (3.8%)    +2.71%
> > > high events    2.00M (6.9%)      2.06M (2.4%)    +3.44%
> > >
> >
> > Hi Yosry,
> >
> > Thanks for sharing this. A quick observation: there is a significant
> > slowdown in base metrics, as compared to what I see. Are you fixing
> > the CPU frequency, if so, can you share the frequency at which the
> > cores are running?

CPU frequency was not fixed. I am not sure I have access to change CPU
frequency on the host, it appears to be firmware-managed. I am not
sure if fixing CPU frequency would be representative of real setups.

