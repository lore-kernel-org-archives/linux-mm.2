Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6D4C606A327
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 09:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syE35LVn
Received: by kanga.kvack.org (Postfix)
	id CEB406B05B2; Sun, 13 Dec 2026 04:31:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C9D9B6B05B3; Sun, 13 Dec 2026 04:31:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB3326B05B4; Sun, 13 Dec 2026 04:31:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 85C356B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:31:37 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EC90C1A0CEC
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:31:36 +0000 (UTC)
X-FDA: 85538442192.07.6813C8F
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	by imf12.hostedemail.com (Postfix) with ESMTP id EC36D4000E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:31:34 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=syE35LVn;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf12.hostedemail.com: domain of 21cnbao@gmail.com designates 209.85.219.42 as permitted sender) smtp.mailfrom=21cnbao@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797154295;
	b=ThaWB3WauA7fpIC8yQit5+msQn4ciUx3Gdb+HlG/ruqu4xOLtmcuGH8r3RM6fYhF5IAVuP
	zn7IwKt5HcY13ljnJgDhVwsatGfWYB0KoqfJeH5OfEnzkOSqmFCe04FJj+0EnRlI16oNHB
	3+THrhcF3axFqVhMp4ilfKAoj2SRoWo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797154295;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eKMI5QetGpY6XPNmijNRGSf4bbGNT1CRXo2Sl7scVZ0=;
	b=RfRcd2DqRRhq1QM9gv8TblEiiRlOXu3LculCwYEFBmsj9ApbaoPwo4qMGjMi4Xs2DEmX+8
	Yk8zeCCt0zmBUSOe7BlYWTKxSJbptHyxM6lQ9N5KHPAKD8DrsTCYPEpWu/NNHPmYpv23gg
	t6hD84kgz7w6Z28WkSdTSSKIksdvEF4=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=syE35LVn;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf12.hostedemail.com: domain of 21cnbao@gmail.com designates 209.85.219.42 as permitted sender) smtp.mailfrom=21cnbao@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921e822b7f1so29431906d6.3
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:31:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797154294; cv=none;
        d=google.com; s=arc-20260327;
        b=VW49QdQT4b+8ufufp3snff84KdajILUynQjM7zuty2mp4LKxn1eER90tRMYKXABkG0
         Gdl6AEiYJsUmijTX2z03zuMk+3AHvKDJpKLFYEdNLOeyVME0ycORabcxwxQmwenByneT
         6CDrzZ1pG7r9lfNVzfBYOHxoeKB0k7WAtZzGHhSkyYqNRI8rAKqq1NOag7EZhPC3pYGC
         mdGHaogmw098kaUnUvPa7kTDUWxFTMx3o73F7ZDPYzasfPEwqsLQrYdrM5KhENFFf11V
         d1CbhuXH8f2xTDpzSJ9/XTGk99X0AMQO22zFDbA9ZMxEXz67THZrL52yAeATf/WEgG3R
         aoeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eKMI5QetGpY6XPNmijNRGSf4bbGNT1CRXo2Sl7scVZ0=;
        fh=0ABcG+tem4FLlwkhiKTLDe2mYGoGA09YWg6cordbXrM=;
        b=ddoprSppAEvBh0inNwUdDzqOjh87kwAD8iLNLiR1w/PGYoUrIB59dQGVdW4W+LJMZo
         TzvLXY35HDuM95BhhCX/3LpFHKn9WbKHFbprZUTIaSthPSboHs5uuUyt6XcSdKIjQPXU
         jV20BIiOC+ZVj+fRkBc8OV6ouS5/5AGSWrdij9odtWVyfjsvUYyMB/cDFgokDw2r7Ixv
         Xv4EnyW8RoOWk8HiGyQiGSarq/Qj95TDqJ8cJgTfHAoulqFUyOQzz6Q1TdLCRlFCmI/R
         /qXuHfGQPpypcF21LRc0tvGa6eFY7cZMU2Bk7YEyrGrC9bdjTiTft9MvOgBMiLCMd5XC
         IZNg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154294; x=1797759094; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eKMI5QetGpY6XPNmijNRGSf4bbGNT1CRXo2Sl7scVZ0=;
        b=syE35LVnTzshfv/F2a9Lwl39bIQnAu2vdXWO+g93mwxf1Q1VFt26EnLJdPsDfqm4Tb
         Sc4kbaqhmyAoLpngIi8+rx95cZHJf8OWmSR7rrbt7qnDDiiHGNToHSM1XsZ7hpO50qXR
         2q5apG+VjmwEeS/upV09eVKqfN5FFBzfRy4oaRY7KD/0uwbGyLa+hCTurMmISPas1Yhq
         5BLfe1zqGy/VvPK79awxzp6XhzK6J4kAULZTU+s2Ejqo8ju2+2NRmVUxHzcmzdyZQfkp
         MRgFoortJOA2wHOZyEejRdhXTNgXctN67Ponu73halNIUek/69GJ7gosBze6WmxDfL7h
         iUQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154294; x=1797759094;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eKMI5QetGpY6XPNmijNRGSf4bbGNT1CRXo2Sl7scVZ0=;
        b=md00IkSbHasyPVlipYVgVsR4endxrP4VVhKgYF2JObsxs9TBnHBKTnfPYhgookmVti
         K8TKYj1D1YUUcCOLE9V13QOsOqjA6AKNBU5i1GO+0kLVQvbUNWUquth+0X31O/6Z2ND/
         Ab0XmfnnFRzBAkktiDUkl+L+B4XnqsfO2fOiWWEsLVsnFc8EhXegEK5Gk07OqLDbZQLQ
         FIPjQZNIwocZz7ZEkeAYkNirRbGVcaMCpzMF8rAcUlUKkQbzy+Hp8Ec3xmPcCtk3TAXr
         2kNci/FJH76kLrK88W9sATL5gBPdwxT9pN4ARc0tKPz7sDnsx0nABK6352JGo/6KmXBL
         xtfQ==
X-Forwarded-Encrypted: i=1; AL+hErHXsciCJxqN0K/fMziI8iQWenpdDHbr59JrqUH2REgJl89ZxcIy0apkO0wX5PUFATlULHzvidjCyQ==@kvack.org
X-Gm-Message-State: APuU4Z8Hh/xrIffGmCSWECsX3oDuapgeFSX1AN6xAB8X61upYJShQJyK
	wTJ86yfsKZ0Kbo+2p+QZ9QfMG69sdRVcC8urLwGvQTnvea4TFKsWEK9VE5GQHL2WMlSMms7PJ8X
	QXQjozWVgSenNq2sJxibjInRjtai9GVc=
X-Gm-Gg: AZFdTZfpkDZCi9ZxpouVUUwIIj/sSKeHcnIWEouX3gRQAFtTQVljdYRpNAzVe3huYW4
	1FiP0AhlGattx+fQM2zwyQajZSN+0PDXGnSKl4m/bnnfYZbR5WgOWdXsLr6riHN7P1vefzcQ7pe
	6MS+/2sL8/Txz560XOlHEjRDx75fkSM4Fq0gF4xS/J+LE8vbCgrreMmsZDZOG9TtswNK+XStGt2
	D+LRLPQ1eOPXtl7KcJ/Ermoci96MpaM+MDjFsDLr2VvtoxNUR9ftTQW9hqOguel4oASzclawyXv
	bCsnaRgxzbZ3w25s0OiLpBmZuRAHXjquiq/MAk/mHDIFNNzfGYTKB7osXWlid4rOBIhEujdNKYw
	TEsOAmPo/U+gh/pbJ/9GU9O1O5KSb0kyWZ47naNK+s5dTUqbqiLt0wocyU7ooFQRJ1k8CWYyIfK
	WkxWtvHT4kFa1uzyF79JNT7+O40nWvLwzN+M39ee9mfF1fMvBVGIuALG643L/HET4YYFN2439/E
	3KSwFvJdGzrsEF7roalW0gmYRKRBy7zCoTk
X-Received: by 2002:a05:620a:288e:b0:949:8119:6702 with SMTP id
 af79cd13be357-94afdcfd58bmr668722885a.10.1797154294022; Sun, 13 Dec 2026
 01:31:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAAFOosa2WLf--T17cujJu5CUsN12NNjgTitOvno2LY7jAr1gfw@mail.gmail.com>
In-Reply-To: <CAAFOosa2WLf--T17cujJu5CUsN12NNjgTitOvno2LY7jAr1gfw@mail.gmail.com>
From: Barry Song <21cnbao@gmail.com>
Date: Sun, 13 Dec 2026 17:31:23 +0800
X-Gm-Features: Aa3M54qy6jKXMKoxodK5LZqqKEc9p9s0CNhEKcZrd6thc51s0YBnNUhTGAku9vw
Message-ID: <CAGsJ_4zMbunpn8XbqvNSr5zfM2i23eAZMQX-e9aO6xNhu3Ps8Q@mail.gmail.com>
Subject: Re: [RFC] seqlz: a compressor for zram, between lz4 and zstd
To: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Minchan Kim <minchan@kernel.org>, linux-mm@kvack.org, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: EC36D4000E
X-Rspam-User:
X-Stat-Signature: 7fo6ky6b9fj3on6w4u83ntqfxqqh8o9w
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797154294-442384
X-HE-Meta: U2FsdGVkX18E8GKjq1lIbX+1CjJgZqC6H5hX0G7Xi/ft9OYP3eN3zmNpMq60qbnXkbnMrksJaxy0HVCYZ2z3OS/aZnfr8SAzSdG45d2yjbVShReIhLWs4s8tmFhwPzxRMa7sXi9yZ1sqAUs55RlSfW5FRiy8/a94YgVTHp67BM0QpnzpUNjms5YFDc+XoeWtOmH91RRLvXCFdffca8t85evM5m6+bW8q+wVpWztVrg62ZLA8i8iyJ1HcoR6QD01ShaHfbWTfIVLNnmvB2fwIG8Jgu4DLA3l1rdj1SeWhVeSgy94F7Nr21EYHNnQQB5MOas+rYzGKDUSxnMMoDigB68zi3WSlU8wfJI4Wexx/QPRAhvQgdHSMTEd4CSefxX34VEk0D8Yr9Tl9wgTqUt9cNcOSQFuswMD9LtyxJYGTM1Q9FOtlw2SfxbENwMMWtjyVk5Weyxo9VZyM3x/ex6vP7CMSS61B8T0DlJgz5tIah9oFBsICBgp7BV6E2wZ+s5RyO8i0cEeZBRh7nyp5Ht9ARf60FZIt/Lj1hFfSNKKSkWSHiEm3mRH8P9R+JQQVWfwjb56qioAvl81wECaWm+xJxvo3u+EoVw8qP6o594mrVrP6Vt8CPSiDO5+k6Y6/8sR4piDShAFinIbwcwMkRAMrjmnOtyRqe60zMHOtTBF/DCMt77G0Q2cimivW6fdrxxWBzP0wKnTO1DgsxpXbmax33q+KzQxlIod6d8GDUqAU656b6SXMvvuGxeYx4DXftcwCZXt5YjaAbnq6ImbA+UyQnbRulMmoDnHqLXTBb5ML6MKW2ADtHYpyc0yMxV714EcuLnEhDYLIB8jrFoqdulpR39QJiVsnGegqQOHl16dbYDlm3hL/Amzrzd7P649MFoGoJgcHvSSoJWdVwmKZrRlMOMOi8TqF/fL22C226ZA5AConhKBZsWtcQAGu19jVMMUMy0QeCtAaMbSsv2Ric37
 HcdY00cW
 Y3h9TZBV4r23tmDuLUmKMQbDGUNGerVMKgEeMJMN7w0Ux+BkSLTGKIfD6JJ7PzHgxHlB2aPIVpgMCFEY7UfsXyq0KTr7jlPLxj2+ceVKC50IZNI1lHSAwd772cZehWh7Boa1HlnmEYURFU12r9SEZ7z++kqRUnzDFdXYdFsB7OkrmfCOuXoSdrK115y++/LF6j9xBVcnFcJRiKmnVJrIx4VLBGglSyGu7dAMwyZJK/pSPpbhwDoC7UL5nlrLZ03EAt8O0BCOi/xmYcgQStPMXOZFcw11rrqmm2bpdARdGUiQov2bisCswxMRXlYJzN9elx1jHf0n51r8ZIlvPpMzEC8dM2sjvOjxM8AycGtuSimdSnzw01HxM3eiOS5WVNFklxCalCfH4ljMpkw0Y/iEBaJOhA+XLzN2TGPydzUiuPrG0pTWFo9pXHG5wX2ewJYtG2zfBGEGIyPN8UgMe41TAkOH8XIfOQ6W5poJ1bYAGDRBCPD8rLwFh0+uRocMovdWBKMnKLqZc5kHnaRh7f1oxZQYu1pREnYhJY65E/llL24wRdW+D6selgVTU2Po5dUK7Ev1wUCoFPons9v+bAx1z8ILoceJAULiKBbmO9kDHLu3QlBRcsBwR1NT2HQgrfDE/BAx9kHLzcmGzAyW1fe3bAXcuYPRah21en1W2mB3UscxkEI4PlRMBi+j24EoAMvq3pX1H/wQiHinRXOw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 9, 2026 at 10:33=E2=80=AFPM Martin Leitner-Ankerl
<martin.ankerl@gmail.com> wrote:
>
> Hi Sergey, Minchan,
>
> I wrote a compressor only for zram's pages, as a personal project of
> mine. Before I send patches I'd like to know if you would consider a new
> algorithm for zram at all. Much of the code was written with an AI
> coding assistant, with me deciding the design and checking the results.
>
> seqlz stores pages almost as small as zstd and swaps them in close to
> lz4. On a Xiaomi Mi 9T with its own Linux 4.14, seqlz as a module,
> 20 000 pages from the phone's zram, the whole page fault per page:
>
>           bytes/page   swap-in warm, A76 / A55   swap-out, A76 / A55
>   lz4        1300          5.3 / 16.2 us        10.3 /  31.2 us
>   lzo        1216          6.4 / 17.4           11.2 /  33.9
>   zstd 3      898         16.9 / 47.5           34.7 / 133
>   seqlz       935          6.0 / 17.9           12.4 /  38.8
>
> So 28% fewer bytes than lz4 and 4% more than zstd. Swap-in is 11% to
> 13% slower than lz4 warm and 17% to 25% cold, swap-out 20% to 24%
> slower. With 25 apps launched in turn, 1.5 GiB locked away and the same
> disksize for all, seqlz had 3 cold launches in 3 runs, lz4 24 and zstd
> 6. With the disksize scaled so that each algorithm gets the same RAM,
> lz4 had 54 cold launches in 3 runs and seqlz none.
>

Hi Martin,

Nice results! Has this algorithm been evaluated or deployed in any
commercial products yet?

I'm also curious about how extensively the correctness and robustness
of the algorithm have been tested. Have you done any fuzz testing
or long-term stress testing with data integrity checks?

Thanks,
Barry

