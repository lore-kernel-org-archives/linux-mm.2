Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2BE23606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfgEWB82
Received: by kanga.kvack.org (Postfix)
	id EF48F6B05B4; Sun, 13 Dec 2026 21:33:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA7AD6B05B6; Sun, 13 Dec 2026 21:33:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D93986B05BA; Sun, 13 Dec 2026 21:33:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 67E156B05B4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:33:58 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E0D9A1A01FB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:33:57 +0000 (UTC)
X-FDA: 85541018514.03.4DD32ED
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	by imf24.hostedemail.com (Postfix) with ESMTP id EA990180002
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:33:55 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yfgEWB82;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.52 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797215636;
	b=Mk3Izazq6VDTXNXTYSiUJrDD2l0oQh7UEz2gluUreuIAj5MZaIkIBJSAHrqUZaSnQxESCN
	JHWOHPojfQBDnejAwaUhqhdNESvBriHKSxH1XXdUdrCTQCXw0QP/bHFIdlZt96TJl0D0rb
	IkQl03ZZPgpTfnXwCQ0rj5jBKq9K2K4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797215636;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3TyfIg4H/6/0/sTxtqBubH4K6Ij4sodYKLCyqcKXvQM=;
	b=Fc3NKWuU/y9f19LKex5aKIcB3wYREw3NxFmgWiBUFl5yjfhmCBtvU3/U2dX0PYmOWp9zkN
	g/BID4VP+UP1WmVgiPnCc5uG1HGUaiOrDRLTFvGIFxZAzdSxrCoOFjuTFy/zb5IwZ3KPcR
	tprnpmS0p8Q23U2ntqQkEQrncPYnrks=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yfgEWB82;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.52 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c1ad0d0b72so250330e87.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:33:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797215634; cv=none;
        d=google.com; s=arc-20260327;
        b=fD+cjTTvy412BQFiA+KLAG9mlmo8qW+yDWjVutt55Nb1To6wLpy3C6nyFie3QaAuvZ
         ck1BmxHOn9wDUBpAUkfbkw6Jxd/ZUJ/zTgjrLtTyWcJ1YeZYCcC61bT5IJ3rfEeNNS+O
         X6wsrsvuag/NfrP0+1Hzd+mS9StXV/FRojp5kqk7J0iXnspHtkzwrfkl0n2gKuGE1k1t
         a6YagMDYzIpFdSlE4It5Cl/PwwRSSNUUZ2mR4CruYNT5sovbBqVUdyKRzfDUnSct9ace
         hYmuiMokQu6RLPbQajD7AtMFckCwmOrraMK0l25KkGWq292ia81zCVmNpxwjaT7oyr1z
         U7sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3TyfIg4H/6/0/sTxtqBubH4K6Ij4sodYKLCyqcKXvQM=;
        fh=rGbaOUZ/88vkSW8+TCpHVn1BQlghK54hBOHHnYbyPt8=;
        b=WPdeBv+tPMUjebP2rwRyXCr8ChWErMVjcJrA5nRLQmwRvJKgvOUmvn1ll/DcJUEb/K
         oA+GrqDZTXgBXstFe+xkxkqyYp46oi5mJRiZ5r2J8IR5+dKy/60UmCkJIaQRmop7hDQQ
         1BzzIrXD2kneTpSl+LRWsA43vpiqk1zfLnsJdPD8l9g+ELYGws8tTEeSWcpDvHR/eh+4
         HHaWY39FC5b7qkx/h/mxUYXtWc/YsOSLb9Zp19RBQfYcoVn3T0+HRlrxeoE+h88/qybE
         nbmpJVnY6G7fnSaUDdQU0WR7LpRXVVVkQhXv2xqHolttFuD+/6tu1Oud6U9K1ZuDfNJv
         KRng==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215634; x=1797820434; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3TyfIg4H/6/0/sTxtqBubH4K6Ij4sodYKLCyqcKXvQM=;
        b=yfgEWB824OWfHUDbSW01Z4Y3x7B67QFoE4hIFXZPW8zR2Oyualsbd6SGoJRJJJnIYT
         Smq65UNsyrjQsGK2x/r4cfgAHz+JQnjrAOR1wvRMd0jo19t7VK3oAJoRxTvg8qqWVFWT
         ATndMK1HuL9eU4Y7nrkMESmLVg15ExSMrUFPzu/Cve81/UzVmpyAJDt7yGCfO5o0bAZu
         vW+ssUOo6zjKXcOUBP3ABFphQJxh7rUCB8Gtn+ibeFDp/yNNCkYB6bfasdJHzFf2qsTX
         3wzRlIlCX7SiGcchZ1V6zqKV8RUZLdWJ0T5P5Zo+7I/AWp9l/O3fU5fwP1e5B7hfiH9P
         Z7JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215634; x=1797820434;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3TyfIg4H/6/0/sTxtqBubH4K6Ij4sodYKLCyqcKXvQM=;
        b=klSqC7m2hokGrShK+EsUD7BBs100vJs2qAP1f3xBVozQT/QhJz0pZWnzB+n7tkr92l
         /OSA3W4vSWIi3Kex8Xk1x//qpRq6VvSUIQz+prgJhdSW0uA+K/bYXKtYmfDaFMyUy92D
         2JIDKHj1wLyl7kYw92V3eWAqrnc3UcHCsm8VRwOydsFHNpsjZ3BaF40QuvhFYQbinYa1
         ++WFRtYFsOHURGzvC2BdesVw/4J/rNb+xyLtEOdzaWpLNZRCRdUcPYmm1XSglWQjZ1CA
         CfPYFWBBmhU6YQl5ix9e6QzyDhQFUNeydCdqvQCZu38aVWEsmZ/RCcUTqk9ztMX7teF/
         yG/Q==
X-Forwarded-Encrypted: i=1; AL+hErGrIbUs709hVUUyqhviMMovWdDypfRQpGYo6G+vT9kEz+fTy39kYqF5BnCBQXnP0a63HHvWboQlAQ==@kvack.org
X-Gm-Message-State: AB4q+uGVWPZZ/vCP5MIF74gullQOvAsylV1qGnx6fl0LkXAc8Zv0Fgxw
	dGqnQH9SFTZ+yZ7pWDleQ/0npUpYWrQceYPSWGiKSdqXEY1ZmWpMu0sgJYXIUx4Xu0U63YjFHje
	Fi1Euym+ECPohD2vVWzARasRaEW25Q9E=
X-Gm-Gg: AZFdTZd03GCGGFsCrwTsbMDA39qRkPIqF1yZbnzHG3GhqSHfUgynbkzj9fyDMpG23So
	6U5nyqfJoC52yRwuoyZv/MbCg3+cSSaIv/b0h+8rlLZjsLBW/p4bZp5+dtFvwyInTKLOdw6fu9f
	93dZCD30/Zp4ZS311VvVl0EVCrv+feiIJ4rI3fZaEGXsK6pNTXDZd8zXgu1RiZHEANYtToPiNFM
	GySzU3R39/9YrKMBI9Xz690LTHOt5qXju6Mi76a1CN3S6hi3rgw3+9IUkfmzO4G1uOpg3h5keff
	fuxAKz6wAk0ecs19TYWyQb5NLN2XPhuBxunT2bIc4TgsAJyqTWK3tkuKxyQMA9vabmea30kJHR0
	VlAfF0O47P6GjIq3b6fiBpc/qNNdMkd0uThA4vg==
X-Received: by 2002:a05:6512:31cf:b0:5bf:cf6d:ef1 with SMTP id
 2adb3069b0e04-5c5120068d0mr1640352e87.0.1797215633928; Sun, 13 Dec 2026
 18:33:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
 <CAJuCfpFJszXAKgoHiAVRGrfC5A1Gi3f-OqgqSdepgpArX3vqJw@mail.gmail.com>
 <CAD0eUra-8mHoKF3H1EsKZfisyGN_4UvGpK0_twJXfCsmDkMsbQ@mail.gmail.com> <CAJuCfpECdVhtnyqXmKmWqYB1pxiiVL7qSV6ZgbMKwk45HY=agg@mail.gmail.com>
In-Reply-To: <CAJuCfpECdVhtnyqXmKmWqYB1pxiiVL7qSV6ZgbMKwk45HY=agg@mail.gmail.com>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Mon, 14 Dec 2026 10:33:42 +0800
X-Gm-Features: Aa3M54rkekpE5zNlQy1q9J-T0J5p3kN3FyUz3ebC0mfo-P9cCuXpkom9Ao39mbI
Message-ID: <CAD0eUrbiU6JV8=VG1OsoxSQYUr0oT7wPMy6PUyw6b23tNAtmDQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: add try_lock_next_vma() and use it in the BPF
 task_vma iterator
To: Suren Baghdasaryan <surenb@google.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Chuanhua Han <hanchuanhua@xiaomi.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 6pj67asgaf6hywm9gq3zqsumurc3ian1
X-Rspamd-Queue-Id: EA990180002
X-HE-Tag: 1797215635-664950
X-HE-Meta: U2FsdGVkX199A4FatvveuYYu9sqPTBYL+3f5HLbdQ+MQKJV54p7ruq5itWtsTZmukRO1p/FYOuUIJHR1HkMf0n2OLOUyRkQD7HMBpr2SdeBejga/7PntxECdt6CMC1jkZp67iPTgi+Sq+RlLAXq60dOMLkQgTJdlbFhik6TYMgjI2n1W2pJxmYKyN9CgkOq4jxrCRQtQT2o3iKkIa9AQzgXsLhOEajsyF9xEu+2YWn1kKeQJ1aeL0SO/0WGy7s+Bh0hoCRMpETjMOn7WpRpetpU8SmhtZa0GLoqfw3psrAOBp9H7goLNpMPCUWUrZeILd1jCWELy8AXNBj91Bu7SzS+U/yHGlvy5aCDjT/3N/8QKpSCdvxyFZX708wfDw9+tQvH42pIYVNqcZqmWMTmF/fdcYQhYwYwzC/Zy9TItpO5s8N3OqgSnpwBKeQRifRen3Y8HnISy+OmjODxGmC+2btUHQb7+WuP4MFvqXwHTL+tyTLKChE7HOPaNDFaTXhZX6a1pcmczq/9sDskF4IQLoBYedvGJjPGuEGd5gGjJdJPpbvYio+JR5K6MMmMYgVgvSt4O1ibEzF/ws4ia822PtoteMoKjDJ9ERbcu5QkBtC9G0AKRsMqFJv8p4qMfFJVV7SWcmXGVGUzMwijIZTmQa6Yv3JLVlMhC9PuVwj5VEbxc79whv7XBGO+LaN0z1gVzau5qnZxpwlbQ0ncPsjAV7Dv8ywYkJiXCkWOD7Ahz4tUbX/MC8E8z0XNvP/cx6NewcmA8NisTQ4My07aAzTPtjCeGk3x9IV5+9PQ8iguaoQA9zibeozhLwYUb81iKViHRWw2BWmpi7tHslPcjyPTVZ9ZlE/NDanhJnlTjOlnbmTXaPPka0Z5NMS5qnxBs5ykgq6QswlE9j69u0853LfSUWtxvKmK4algvv7pWqsDtC8DJR27H43ovmD/3LkH8SAFRd0VyLVMX+FEoAsMs8x7
 vyb+5in8
 UYPzodPmSYFkNE74jplwviEgPpW6LtnVTWjKw0tDFzlFBxbuawuZDg7Fz7aiFANkFm/wAdVdii4YGEVFy/R119EVJxrfKNvm0uiCF38O2r6/2qs7kXdjeciyTpbDYtbneHHyaA3Vlh4LwKTfjx9jpwImRjdcDXVmzb9yhwGJ8UkZtH4vWDpo1DFYntvIOcD97g8kIICbEog2VV7VgybWBEhz8nFcFUVz9Sln03pzzzRybB9LyB8qTJQ++mYPMP9pU91ZrPJgZv8oWT6O5K7HqqRqldWZnMJa++6vaDMTrmVAqW97fPR7ZB0/ikS+XSeKgII8T+LQElEb64zJu/EWgiAJxPhU2gNhAH4MRfeGJZwV/To9FmkMLkbYti8MNLFIUCbqK6yZh4RTEM4iJZPMjCrAZIIuLttFZx9g50ggGp/xmcoIkQVnkSQigdTQ34jkxBhHNBUXuxcNqKUeYGGuUEuWWS08Zy3HUTRR+Ugxwwla7RjmeYUb153ujhog9gTeGUDYLOs2WxZCxltq0VtJ8Lxkj5PLH+APz8hP1WUld6KeGBf53Je7Ks2pAGDVy1Rozl0IFcoRK+zqUOU97BLu5tapdl/C3jNEfBOpC4zbVCOl19G1y9FMy543JUZ0YVnDSwyFv/R2NDhAnyM/WvLOLlpNdDSiGaEB3Nj5TGwvD3YO/kMgqWNeWCxWVZME5DohJHk34NOzDTSu2P6OhR/l6nTP0iFgD83Fxy3e+H0/GJeUulrnsMK9/DX+JIxGhycydlDnJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:24=E2=80=AFAM Suren Baghdasaryan <surenb@google.=
com> wrote:
>
> On Mon, Dec 7, 2026 at 10:14=E2=80=AFPM chuanhua han <hanchuanhua802@gmai=
l.com> wrote:
> >
> > On Tue, Dec 8, 2026 at 11:20=E2=80=AFAM Suren Baghdasaryan <surenb@goog=
le.com> wrote:
> > >
> > > Hi Chuanhua,
> > > This is very much in line with my planned refactoring but there are a
> > > couple of changes I want to get in first, which I think should make
> > > these later changes cleaner. I started the refactoring over the
> > > weekend and I think they've come out quite nicely. Let me clean them
> > > up this week and I'll post the first version either late this week or
> > > early next week. It will include try_lock_next_vma() function which I
> > > think you will be able to use as is.
> >
> > Thanks, Suren, that's great to hear. I'll hold off on a v2 and wait
> > for your series, and I'm happy to review and test it :)
>
> Hi Chuanhua,
> I posted the cleanup at
> https://lore.kernel.org/all/20261214022125.150073-1-surenb@google.com/
> Please take a look. I think you can use trylock_next_vma() as is.

Thanks a lot, Suren, that's great! I'll take a look.

--=20
Thanks,
Chuanhua

