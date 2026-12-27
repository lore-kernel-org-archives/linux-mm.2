Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C07E8606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=drFjuh1+
Received: by kanga.kvack.org (Postfix)
	id A98946B05B3; Sun, 27 Dec 2026 06:20:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A49136B05B6; Sun, 27 Dec 2026 06:20:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 937F46B05B7; Sun, 27 Dec 2026 06:20:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 741A86B05B3
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:20:06 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E36D4C0456
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:20:05 +0000 (UTC)
X-FDA: 85589518770.29.3CEF2E5
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	by imf01.hostedemail.com (Postfix) with ESMTP id EB7C44000E
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:20:03 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=drFjuh1+;
	spf=pass (imf01.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.178 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798370404;
	b=NZv8tn0gUnfuNnqQmN2UiU4hWMf9bWx9YNvjfbp8Yp5Ygo33WdfiSGXvvqbmC/4fiThEOx
	oUvZZXzqzABCu0JYfvBmTPAGoaKsFljhRwbltuTDUP120aCXTNUCGEGX0ncTWNEjMetAcG
	kz82mlDaZvbRTyLTz68lym2XhhnsF0o=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798370404;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aGFDw4KyYdhQuxmvE61EOZkM7GsJjAB8DHzAJKsgJAM=;
	b=GJAB2oZ9jFkrDPP0rVQSHYJNCd4OMJSZIgye/lSS18o2uMW4bYFBmoKXPA4VnDKAMeakYT
	Q5rbl+KMgHTzIup3ArBW0upGeNfjs8PZeB77w0V45CYM0kZ5y5m+x3zvtgQXM0U99hNnBh
	yJAh6cWxbh/EtCc/ga4CCceX3Fn9EwM=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=drFjuh1+;
	spf=pass (imf01.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.178 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3c33e7716b3so29962091fa.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 03:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798370402; cv=none;
        d=google.com; s=arc-20260327;
        b=CVLulBrag2glIlAcq7eHwtmtrmQ6FlK5+Db1TYSPRtAHXd8316GD8PkRtZ+4xSKjzH
         zmWxRz/2fItyy/JPZSe1B7RB+/iuqlm5tDEvvcRuULDbuA+boGOTomNgXGiwRGLxR80J
         P3nqEUSzfiPikpBwIhz6hJaZqO0urGNoV3qdjYW9i+BSbGo4fMzorjRyuXAWDlbvTZFq
         aMtkvivG9uU+71xgP9Vd0gJnt5NpPfePVRrfTvHVjrop+lENufq1siJ4B90+qWbZLPk8
         rMqihA98adUQe2B47EY3YCdCL5GiVylKr9tmBMfB2vul7RzqKIsQ7+WDLg03jViBOVyz
         JzEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aGFDw4KyYdhQuxmvE61EOZkM7GsJjAB8DHzAJKsgJAM=;
        fh=FVFKMsxgb7ieXhJPP1Vz/GDBk/X4FdmMjw5+r16akh0=;
        b=SyZZieTGxoYiSU/GTxtxGE/K/0CX4CAFpywNZHbXBvsFP765ku+cr1lx/LyfRftdVJ
         WWYYHfVL8siNB9OdyI0g9xXxcU+PHVvRUOcQOsmd4gzQ6VPYVAsE18tOX72YYOpBntPi
         xO/S16OpcgXJHQQhK1nC8ZrWi+4ScRiXzvYoyZJSCborc2AYxP7i0UEyiLm63tg6qr9W
         MZWBg09gISONNVU+WBx43qu9MkvtT8SwmmDkjGeU64/eICNKd9tyIUmAr+1ZmARFEGtr
         UDr8UF/iolncFV+/S/o8Oj0MDkoBoy2bF4+C9EiZNFOFs2EAVgw/IXIwo/5Oz4kHnDMS
         3eaw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370402; x=1798975202; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aGFDw4KyYdhQuxmvE61EOZkM7GsJjAB8DHzAJKsgJAM=;
        b=drFjuh1+xUFx1Hb+AWnbngDp6aPv8J7I23JLYgpEf3dFZJjtwdGHqtUKzStGm7lCn1
         Rq+fEI5C6Lr/KsqRuR6MevNSlQMywo4XDPtv2vVw4NSawLQpWKa3vWyTcSkQT0eV1bIf
         7Dwdcici+QqvCtQBcYORfT1yABCGXuhCZCyDLchvMqkQG3gkMmq0Zc9qV0G7zBPVpkth
         G0weyhyESG575ExE5cgTopk3oRvtyfJuAcOlmUbAkuu4IeRF9v4eWmdETP3lwXRVnZ66
         YbnIK4nM+YdJNiryZ0qvDORk2hOzagX/4mcWD1cYamA9yr1RH7Vdl6J8sY+swsxxOnDM
         iScg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370402; x=1798975202;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGFDw4KyYdhQuxmvE61EOZkM7GsJjAB8DHzAJKsgJAM=;
        b=2HvVNt+zhI2x6LTzhbWs4oC0uQAxjQ42sMENqAf7aLfLlK4REsW3SRXeoP5tonxObl
         DjjjvMXyxJNXV9K7kQIfAB37z0rwEJ/rnSUtZduFZfX31bJA0t6/aVWS1OE6lwJPqyU3
         3cNgInhmo047Z6lQqnTmc9rYrnri1K/4IjOch16Dj8dyNQzWNXrRSdprls6tOhsFcRYG
         02mGKOnmH9KZ71a2OrgVlejf4ITfoqDONgFkVPYzlwfsTdSd77lih3VXKKUgdr+zQD0m
         Ex9pgYtFbq63/AodYQ7ZxgSK9MK0HSkDng7U29drqosH3OB+b/n5DT0eqbyxK8vK74RK
         mRpA==
X-Forwarded-Encrypted: i=1; AL+hErHc8aBbL+UHD0Li00emPHxMlsbetceLB3hlAVxqWg+VI6oRdeXGwKGkWdqTO15irdhZ1VHGFf2vZw==@kvack.org
X-Gm-Message-State: AB4q+uEJiLOGDs98opJBiXQ+364p5xDcFNowgRK8wCB0crbLkWVR6NfJ
	Gmk1NSfXTMNKnHvWHWaW8voj0KycEUhrK/+ughhJECjOKKnu22NopnKzwFIrM+eajYqox9giKgI
	kxQkdK2qVMynD6EKHyGlPwx8GmpQMp/M=
X-Gm-Gg: AZFdTZcb8y3RY1lTmbMb8N5kdJXueMvmref2YL/CB6RkGz/sQtpaXn/yTXh1vIfLsuc
	14l+QswXjnSToQpSid80VqQV/TGdq7aH1dtObCxpGDnciwjBNFYNR99WnnbxoyrCSfJ9VkbaeG/
	nqWuDVFg813Cp7JhWP3PAxciC8Q90HeFdXmQa5VAqS1gqluLHjD5LdCViU/q3i5DbnyJe4zA7p3
	c3VwhjMsci0BlCS6PVHGB/Yr9ZOejQoX7D8gmuZ5qE+X/tVUyX7EixLIjDNNecknbsc66p6pEbZ
	PCas7sCYi22WJuSDxBpPI519vjaL+yf1UQ/UdFCTK3rzDoE/HFWcwZGccQZVV653kP34vbJorwO
	abE/PMrFogwvJo2typZig6UnzcY0f8bBUhSpVpZc6/LT5gbf7KqvhCbzcjA==
X-Received: by 2002:a2e:bc1e:0:b0:3c7:c3ee:f199 with SMTP id
 38308e7fff4ca-3c7c3eef2e2mr8731211fa.7.1798370401926; Sun, 27 Dec 2026
 03:20:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-4-kanchanapsridhar2026@gmail.com> <sashiko-outbox-283875@kernel.org>
In-Reply-To: <sashiko-outbox-283875@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:19:48 -0800
X-Gm-Features: Aa3M54oMBDGEEtGUnKkp2HxeGjIVgOhCl8_EhFX37vDNUUS3f1ksLUTKJN5iSN4
Message-ID: <CACpmpodZbMeXzUo5h9BkpCDX69s19q-s5t_jep=BJ=kne7bBYg@mail.gmail.com>
Subject: Re: [PATCH v8 03/10] mm: zswap: Store large folios in batches
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: EB7C44000E
X-Rspam-User:
X-Stat-Signature: gte6mhdg3wri693c7zr57zf7ube4k7kc
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798370403-858003
X-HE-Meta: U2FsdGVkX19HCgI0cUZxeS5z/gKlSxpiBIKTHBYiWPnwOkK4WE2NZkECYGl5XQGWCS8IXZ4apZ6RAAxBPTvfYiXX8m0XxZ3rnfnjy/AogCWIub+4PyFaT3TGeIvYQ5nAjaRm5Xir82UwC/finEfIisMRncoHXOy7XSYkmUOuunXQQIN+NOdqiDotGXZif0WWwf+t3kgssorDMU/HgTyLXOqCOUH939VsRrR7PpHHvQz0Aj7e8AwgHKFPaEM0fGlpIfPgtr8sgcSVo6rkM7b9Ur7zhwz7IDMRFFdGJ2FdxB0OZkHm7osvsIoMtyHQ+Z7cHCk7ELhC8T6sbWb4vh4ekgymXCE8O0JLkwQ7frArgAI7lW9lQ0u93Ak2nQ2Tyxf8iyRpp/tRxqfE7tuEklSnkdU5DLpFPAegcDAhFFvIHc/QZHyK2cLR/nnGAho1ylrkhoy+6wKKl2QyoFfWoP5wl84VZDyFWSyf6aeOyaj0Pb4kHhS1j3g5WgYbHWOPAaFvWnhp3zuIwAdDOBDzk6zI6VXCzCXOr/6O85PB3nMbH403wnyjg+IfcFCM0J3LHoDrIB3JEZxBgW8zAZx9NwgJfUg3Dlw0ODy1K176A0a6xmH21+WBTC/q/FGL4z0VL+RciuVcK3qvRoYuLio6UGPNX2CvxvrRcYvtjsT/wvUeLd0C6rJziNzskHz/D47FUGDX+5vSAsnjNScOqn59EkZJmfZwAmc9eMvoUkuvf1B6Vvh/qOZJ5Q4/3VTL59gicLlBuaUZXbTSODhwqe4k41U6qKRx7PSHjLlEQyEZbwC0IbfydRN/WIuEQ2hmxYQecIgG0sqTdBMlU27m2kjZ8DdgGHnHwqoxyMEkXx3AUW9lrY3R2xQO25V744VxVvQ/KHkKHZoCFTRSG/EJK+Invhc8uGjpLBVEefWIqN993f9psm2D6HFuoJNwbWt8975hLYgSjX0zTuNAX+5J8Q0yIG1
 BVYhaUQB
 RjJqU0F6av2Ar8Sl6mSLkVdd5ZeNHDRmbgrhSyFOd5iQ9dnrfPhmYXgxfADM/jEQf5DWOxIt2OHXYAsrDZ4zAkN4u1jOKPYf3O9yacsD9ihl5twd9GcwP/T7YB1J9G1+gfmHHKl+aYMtSTVVjWAeqsomy5mXA/LDHm1g+rI9fPM+Twt2fuUYGPXCFqU8R65yRX9JMTed8ZxhsaoEItbjDMYnAYssecbMcD75m8mwGXzCx/mil1Fk6YcQgLoWVTeiiIE0v3TXjbOO2yqAh02E6qwsEtbbk8Emzlo/XAPG7wmag39tAMItgLGa0Arl99Rc1tK7uSn/Y7wHM3SwHU+NNE3SmHoHazNIlTCahlJVmnODLVe6b8Cmy21r2I2j9PDHrVuHYPUzkSxifVuTuHCUD7pzp4ag1biYPyXlv3QuaXjlaoBcULhfy1Cf57vsUMW0G5gsNDP5MenRTQzVMghn34LYi5KB6eOOlrYotcJaAdrk7FrFX7gmRum/C5yFveZQ7+4/Rx0aVQjS2J2izF2cQdyDf1h3HneCQJWWcpU9n4gadXS4Em2e1dVO5o9W0Mu0Hfyhft9AyMOTRJODQ2FgIsOoYAsFlQezBHravqNpsGz+tdpvgGUdTm7k0y9c2K5mlv9M++mglSny+TVfzL+yVsH957R8+fRbAx4Fyl5sTnq2tcXAatn+y6HwStgkGzn3b2bcbWrgWmTTHWbQt3KmB6bblbA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 10:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: zswap: drop or fix struct zswap_store_context in
>   zswap_store()
> --
>
> commit 88eb352381b6dc22b532ed96116f60ef055281be
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Store large folios in batches
>
> This commit replaces zswap_store_page() with zswap_store_pages() to store
> large folios in batches of up to 4 pages, and introduces struct
> zswap_store_context to hold store state across batches.
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index b3d83b932caa4..87613267985b6 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
>
> [ ... ]
>
> > @@ -225,9 +230,17 @@ struct zswap_entry {
> >
> >  static_assert(MAX_NUMNODES <=3D S16_MAX);
> >
> > +struct zswap_store_context {
> > +     struct folio *folio;
> > +     unsigned long folio_start;
> > +     int nid;
> > +     u8 nr_pages;
> > +     struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
> > +};
>
> [Severity: Low]
> As reported by Yosry Ahmed on v5 [1], can struct zswap_store_context be
> dropped?  The commit message says it caches batch-invariant state and
> keeps parameter lists concise, but it mixes two folio-wide fields
> (folio, nid) with three per-batch fields (folio_start, nr_pages, entries[=
]).
>
> Batch-invariant pool and objcg are still passed separately, giving
> zswap_store_pages() five parameters instead of four.  Declaring and
> zero-initializing zc at the top of zswap_store() also keeps the 56-byte
> struct live on the reclaim stack across shrink_memcg() writeback I/O.

Resolved, as suggested.


>
> [1] https://lore.kernel.org/r/axb-okm7HaiQK6N2@google.com
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.73=
33-1-kanchanapsridhar2026@gmail.com?part=3D3

