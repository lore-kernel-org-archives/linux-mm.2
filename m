Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1C42606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 12:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LpjRnWUE
Received: by kanga.kvack.org (Postfix)
	id BECDA6B05B3; Sat,  5 Dec 2026 07:53:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC4DF6B05B4; Sat,  5 Dec 2026 07:53:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB4276B05B5; Sat,  5 Dec 2026 07:53:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7D5B76B05B3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:53:49 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C42E8A81CD
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:53:48 +0000 (UTC)
X-FDA: 85509921336.29.7FDC7A1
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	by imf16.hostedemail.com (Postfix) with ESMTP id D2A3918000E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:53:46 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LpjRnWUE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of daspreetam4@gmail.com designates 209.85.128.169 as permitted sender) smtp.mailfrom=daspreetam4@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796475227;
	b=ActlIJFnLVhL+NQrpsEoorG+8LGzn3v7juoyVqgNk3zne02cTJcmju6DSpDac5wLMFd2kP
	hX69ZAMP0WbcFhh4EDFiJZSxV18NsWw8q83O2tZhe8HbTiKp7f+PI+Ayg/wK2Y8lPpLZbP
	P1KJYfPFa5osWvHE7vLjqIyaZ1bucao=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796475227;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NrXSg3urYP8jGMaK5rwn6j9qBbYNVakaUQVe0TC26+I=;
	b=E9Lb21AgDLJNJc0trxeYyd/A3it2jF3Osoz/hQGaFeW2G3jGHrn4TG87Ol3+WPwTSWJ7tS
	yrP9v7Zv4FS7ZiT4I2I5/q/bEsqitV+FuaP8LIaCCTYrNrHQtnXey9XqJeaJ+iNHQ9rlaf
	cjbGf3Upj+x3AYhn7KI7U4tPMD1P4hQ=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LpjRnWUE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of daspreetam4@gmail.com designates 209.85.128.169 as permitted sender) smtp.mailfrom=daspreetam4@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b0d126f631so15611357b3.2
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 04:53:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796475226; cv=none;
        d=google.com; s=arc-20260327;
        b=XJl1f0gG082DZT06oie8rraAbPuinU3fOyZWGpFk5MN5GBt61Zc+4uSWe+1KBnu/E+
         e6eBCZylAP6tzy1xLnonb+S2hFdz+rNIZUqakYVNZmOGiyj7Sm1+z9WUH5yMTfrLsEPF
         D519OcWdKe++gYS/TlvNP0T25U85Er0P644Ctps3CRUuK8feaQwyu8ukvQ9zccT37tgS
         ru46t3X8lJVAZnkyVecUpZRuOxrz3c3jOxcdsBoTipMiWiJh4p4dLektvA+6/D/rvZIx
         5bkbjuV1+yeckCrI2v7jry2SEEXUfN1TQ1a8a2v3+13l9DD/iatC03Y2papMvYm/5oeZ
         YXjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NrXSg3urYP8jGMaK5rwn6j9qBbYNVakaUQVe0TC26+I=;
        fh=gYhQNP3aa27rx2Hd/P+L166t2Dxj6gswIWFIa5lnEMc=;
        b=p0XS1NIRgh/lhL49nkoRh/9yXVWlvPdKLd4BPGwu1mpMF8EnBEQHAyAqbE63SObpmd
         EoyNVKTX0pbSzHFVVsAyRp6kUwB7k9DUc5y2Jocq7eO15XZw4oACgHZP00ddH7ZYuX5F
         8c/fmAGgVG0/6Dz6cIZgUEFm6PTCXMrso8bzu0RHi0wpIfsZgFgqUE1gZEJR0FCftout
         eaXim35lzIXkQJ22LhdBY9uvGoBcXZT1J45pLd4O2Hyf5llcYTdN585zcBte3+H7mHBu
         OGKYAXEFTDKfLXyGB0KD2VkdcXdglKE+j4QgMgEjRDKjoRaEwYoYYSVUHjfa7FDuHA3e
         8iXw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796475226; x=1797080026; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NrXSg3urYP8jGMaK5rwn6j9qBbYNVakaUQVe0TC26+I=;
        b=LpjRnWUEaeSKTqT3FNkBAQc65XpbAtzduEYUirAr5oTG13Y94nNkrSRuWBLNUFjntJ
         kCyGmy5Ls6/cLYjJypOkV8ZLOwr3Jlqy9e9xyGJ2GW6fdsYeWWzHHSSsHe0LM2kk3yT/
         2dx/+M8T91QcskkaTNv3DX4dFzSY4iQNv69DjGJuZApIsNGnfdRXCkNyQ3CRX94lcB8n
         ayMQbFlPC07dUKHcUgI9X2ELcGy/wZA6OQm3YZ2Y0wHZj5FCk3rbPz+UXRyztMZwaj7R
         ZH7XKyf1s1tW9zBG4xyqpa1TYiJatqmdtpKKqD4PXDEz/yoavv8TSD2CLP0VuKaU7r7a
         hjSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796475226; x=1797080026;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NrXSg3urYP8jGMaK5rwn6j9qBbYNVakaUQVe0TC26+I=;
        b=YJoeJ/XMYjlj9VbO4GvPAn0QQvyl2Bgy4QG8IcM+ma0xK41CN8uS5IGdch+bU17nEq
         lLLujQkv2s0llLhj2wtu/vdxjRlKqsHf3Am/HITh/IT8hjo/XibINJNlNG6zS3O08OVZ
         gOSI5DXngWzW0K6l/BekezB/RylQIV5rJe6AfrOYPL6aj9G28YJ+8VSf+Bx2EyU7799n
         K0j94jvu8rnh7qa52G7znjNV/2yWCtVzRbZY9oW3zGo6CEJBnrjDWbtu9LzdRh8wPI+h
         3PW4IKxPhSDDz9G05B+hQjevyY7ELFQCnlKTIrbvsB+09yEPWEshN2lPiy3hYUWTCm6j
         QPqw==
X-Forwarded-Encrypted: i=1; AL+hErHfWdglbkOxwH3Z2f2HCc93Q5P9LBTb+1b1K0JCHKFSFvXvMNJB5qLcHPCkdYvw8HtJ8c/WJdV+Ng==@kvack.org
X-Gm-Message-State: AB4q+uEUc/iKW9XIXnaMSwEi8LfqwMRVeYdnfNaWxh2zHVDUzcBscFuf
	XvKKWYY5+iwuR7xapg523LSAGrDsvU9dMl12vWcrQt+uX8qh70ql2z0J6JG8x939aBSYQrp8NY7
	SL33bZV+HlL72mFwMIw4JqQfdcs4W7s0=
X-Gm-Gg: AZFdTZfAFnneQeKu42kXnoefY6p66UI6NPRld46GVHsobWAI8POkwaC21lxJ4FSp6TS
	p6p/c1ps7yu0NPCRx7G9cA5sAxKPlQzAAni48NXKtBUPI9NhYxUFwQLGA+ZS/k5hXaOYa2MjG7/
	4HMlzVn670iXfC7Ji4XaUvPWde/hd0RwahlMbkfNRrYxyH5R9ccG3qGMYVJZYQm46T5FoFzTC69
	zNBjwiSJxs1d2cifLek7xusvxiRkl7LwI7WxxOXJZwUy1417xkRRuBkpzU5qfZyywLmDDoXU74f
	kpX085VFY4F+PeR4PkT7D6vYwmoJFZg7E6x/qx0kUdUT2DtZDsSBmiazFvQS+/C2fvTqG0yEIly
	HG2e9XJj7oYBMPWjSohxzMIwlPAl3d6OFP3LCa4Wie3jPSkf5f8FWmAwStMy7nsPUK+6zbwTLlA
	/YWPhsCDevOHP9kfojYqRHsrhPAA==
X-Received: by 2002:a05:690c:22c1:b0:8b3:2b8:856 with SMTP id
 00721157ae682-8b660e0678fmr26660347b3.68.1796475225809; Sat, 05 Dec 2026
 04:53:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204222623.50735-1-daspreetam4@gmail.com> <CAKEwX=NnvDFiLr+EDKiuTUTCC5T3G02aoSue-Kiq9tNFkiB1wg@mail.gmail.com>
In-Reply-To: <CAKEwX=NnvDFiLr+EDKiuTUTCC5T3G02aoSue-Kiq9tNFkiB1wg@mail.gmail.com>
From: Preetam Sundar Das <daspreetam4@gmail.com>
Date: Sat, 5 Dec 2026 18:23:34 +0530
X-Gm-Features: Aa3M54qb7E9KwRaZ98eCi1VdXL2ehJAkgM8VZwRWWHyKE1sskdoYRAQ6oZTHmTY
Message-ID: <CAJK7woNs6zP2=uUBpO8YW145q8p+eGD_pV_GWmNw9S1Gg4a8CQ@mail.gmail.com>
Subject: Re: [PATCH] selftests/cachestat: test unaligned and zero-length ranges
To: Nhat Pham <nphamcs@gmail.com>
Cc: hannes@cmpxchg.org, shuah@kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: multipart/alternative; boundary="000000000000aea6310661e27b2a"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 37eh6t4parby6ydt79fq7cjpdgycm8ci
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D2A3918000E
X-HE-Tag: 1796475226-720743
X-HE-Meta: U2FsdGVkX1+WKjXwCt5J3OYHrgJIArABaykNX7YblV5OWL6q6uqwLFM6NfisXMAclwpyxzFOPG/Q3BTHgRplpYm4npZW+VpncQC+OHINB+/ohwHmu/FuphjgQr09QCw8vwG/JlFJ5MRUJN0vMZFAoz1cSE/br2mrqdRc+VdZJhErpgTn73DKgTDI7Xy3adR4s7jw83XgpbgwnaKGIAYohwor3rGQWd3K1pjdJ1YMTcREqrhP27uVJ+0yghbl0IUjg8Wu3R095zPT+dYE3+xokpq2a1irkSJynAkQfBYRRitQHAOhhZ1nIi294XUzZiQ6M89y0CPL7JgWM81YuTCz9Ar+qAIiJcZ0syP87duX9X+kqoyoIUlDNumR9XqeBKuhvMxSM8hScV2taD3dltnwssxhp3pYLe7oOjcuyXLvZLbRLzxyGlVlr2NM3arPc8+SARVsoXIztEbv1rHunZ0G9xIH05sVrjZPxwgk4ry/yIK+sqOso9Gpv3ilp9q24IkpI1xlSyDNofr2kDU1E8FbNxDYZXV/Iud9Gd5pHKn9mQKdivbhNAymUK2fZpxlQYsUl8t9VzPdoY43xrtkHRPyGkTFu2pgGCbEvEdy3TqXVrK1wO1mvMqupecp2vOgbLGSbFmFg2x3A4scz/pHC4U0kdvdi82r4ETpWokV+acXxTAgYUWvS7QMMIulCFg1non/HLv6DUXdbQqYDJepDxyBCPVoxS1qHVytpBfwTo5Jkg4IVO0eeVZgCRU2Sf1mBn+rRqdy8UHHTOTMQM2QTdsl8G2jwEHyUrX7EGC/zhI3qkBxbsILebvZ1xL08/UZEYtxq+RPtC5WJ1ddv/p5jmJETj4JrPggm6X97WQfngtz7C35WGviYpRCLJa1ej7Pmq1VK6WHruYSC0W88qkkD0TJqcng1Kxmwx9ooLw+WpSjmksOrODXa7ZRZrN859BAPUe17DdtoR+hSOkeE9aEA9Q
 D7mNn9J8
 aqQJpjWO0eIO9nzHSXcfo5MxTA8Hx2Vr51uNgnJINEXdhB8oSU6aGDg9bM2ppPxu7y5R/aH+ml87qF9jSR+i9GX/j+k1L9sV2FD2jUHA2NBE1mMRTIu6N6OVBiTek8TT/dzCDFgEqU6mJUfigeVxwYEMNJl/i9iw06zcGWIEixAUzXAQKYpiobNeKAL+XzfLOQQqGX8hM+Vgh4RaqvD7bSFyP/HvAbGv/bRxyEDBvG1chM2KaNzJ2F9id50GkEhELTFBV2iJWWOgCkJJDYk94Q3quKcJJ078ik0OkEv5UhwwNxSldfUsHr9qq2SdmV7QONGQJssTNQMZ2DbywiulbicQO5XPmioeVZDK745L8E/zEH+aSJB8FLblXpq7AJt8TEup44aIyqgvC5BKqe0/qH/p0wsINbiykxBO56RlFXv8UR7NIXPNooMRxXNhO+OGIGk57KfEhsYA9Z28nO0OOf+GC4Yi/8dFx9y2tWM5vYbHyzOfCEe52d2FfImKYzAXpKtUSHYocHdKcvQqStr5PO4kdlScjuBJ/zyNe0Gg2GKsRalrEhOJiOnmVATDn/CHlvrgsXTa5+o/+EYJ5JhLyXY8/MWy9NY189DBIqiIqSUYFylfxKOkA5f7rKDzoGzFJ6xJvtFDiORQKqvyt5PsZa1shLpkOOSnCZFhjPq3HSGbcSqqRRD9tRqwDocsduYwN62tDkLozbH3hhogjY23cBxivRDxICTR0rHLtONZ5zAuSOMm3IXZ0+cUU0w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000aea6310661e27b2a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the reply. Let me elaborate.

The patch adds coverage for the following boundary cases:

First test: Unaligned range =E2=80=93 Queries a two-byte range spanning a p=
age
boundary and verifies that both pages are accounted for.

Second test: Zero-length range =E2=80=93 The cachestat API explicitly defin=
es len
=3D=3D 0 as querying from off to the end of the file. Here, we verify that
querying from the beginning of page 1 to EOF in a four-page file accounts
for the remaining three pages.

Permission handling =E2=80=93 The existing device-file tests treated all
cachestat() errors as failures, including EPERM caused by permission checks
on certain devices. This change allows expected EPERM responses for
selected device cases (the last two entries) while continuing to fail on
other unexpected syscall errors. The regular-file tests still treat EPERM
as a failure.

On Sat, Dec 5, 2026 at 4:09=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote:

> On Fri, Dec 4, 2026 at 3:26=E2=80=AFPM Preetam Sundar Das <daspreetam4@gm=
ail.com>
> wrote:
> >
>
> Seems a bit terse? Why is this test case interesting? What's the
> intended effect/output?
>

--000000000000aea6310661e27b2a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">Thanks for the reply. Let me elaborate.<b=
r><br>The patch adds coverage for the following boundary cases:<br><br>Firs=
t test: Unaligned range =E2=80=93 Queries a two-byte range spanning a page =
boundary and verifies that both pages are accounted for.<br><br>Second test=
: Zero-length range =E2=80=93 The cachestat API explicitly defines len =3D=
=3D 0 as querying from off to the end of the file. Here, we verify that que=
rying from the beginning of page 1 to EOF in a four-page file accounts for =
the remaining three pages.<br><br>Permission handling =E2=80=93 The existin=
g device-file tests treated all cachestat() errors as failures, including E=
PERM caused by permission checks on certain devices. This change allows exp=
ected EPERM responses for selected device cases (the last two entries) whil=
e continuing to fail on other unexpected syscall errors. The regular-file t=
ests still treat EPERM as a failure.</div><br><div class=3D"gmail_quote gma=
il_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Dec 5, 20=
26 at 4:09=E2=80=AFAM Nhat Pham &lt;<a href=3D"mailto:nphamcs@gmail.com">np=
hamcs@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pad=
ding-left:1ex">On Fri, Dec 4, 2026 at 3:26=E2=80=AFPM Preetam Sundar Das &l=
t;<a href=3D"mailto:daspreetam4@gmail.com" target=3D"_blank">daspreetam4@gm=
ail.com</a>&gt; wrote:<br>
&gt;<br>
<br>
Seems a bit terse? Why is this test case interesting? What&#39;s the<br>
intended effect/output?<br>
</blockquote></div></div>

--000000000000aea6310661e27b2a--

