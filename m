Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58BD4606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 00:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqunE8Ff
Received: by kanga.kvack.org (Postfix)
	id 3CCF56B00EF; Tue, 15 Dec 2026 19:39:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3A4206B05B1; Tue, 15 Dec 2026 19:39:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2BA376B05B2; Tue, 15 Dec 2026 19:39:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E00916B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:39:15 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 52F904079B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:39:15 +0000 (UTC)
X-FDA: 85547987070.16.DD663D6
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	by imf12.hostedemail.com (Postfix) with ESMTP id 559254000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:39:13 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VqunE8Ff;
	spf=pass (imf12.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.41 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797381553;
	b=jdQ0Jmj0p56q7PFETCm2ikzd73RhN2EVhPtivuOXX7SlY2SimsDWiaqF6Ix9CE2gS+U+sm
	LnHtZQHmqQQO3jRKTeQOajh0iF1mkq19tvupZK627fPiuGEVHGWZGDeqRsQ0W9F3OQseBT
	9Vgtu4KbN6MbppmujjErm1i94h+xKOA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797381553;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Naw0QdjAI9WcE/R50routML9jGZs4w+R0GWN9zXD4no=;
	b=tcdNqgFr7nopR2TxbNS8TNFrbnd3pQwvFnqWagw1wkOiCnSAYjRpc80dB6sk+peqzPlbFu
	1VxHkEihjsyIL65hIgyoOaw4fgbvuE4eByei7qED7v7sj7qfIjckXoywkuhVGydTUKJkZn
	XJPZ1hjL9tz29/dsXVMDSYqbywlLtY4=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VqunE8Ff;
	spf=pass (imf12.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.41 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c344258d79so1801215e87.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:39:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797381551; cv=none;
        d=google.com; s=arc-20260327;
        b=BHhbEOqRL2uF+w01+eGTVKHaKq98BTbhVmVqD7fYolIBNFandaGU8ix7CgNwzGv609
         Y91sXXD+4YjUecY0gQgt4qJl5lIFFRinO5t/YUh1UXNKDAggkAhK+/SG9KuAW0XjLPZe
         O4z/qJ4j9kSCMq56K9xpfMFlLFD5WsBTTJKO1S4g/K4t2qCq2c8e5/lg4G2HUixUrv6j
         5oGzrMgcf30evpqKzZH1G1jMQ67Xrk948HiURK/JJRAWWjpVpW1ZiS8ldPjE4AOAr4fB
         XBeR2R3c8HAQ6dmVE99x7lDL04XgCimLEyI6QGoepuOEf+Gf4bGtEbC3hLPK8pjDpTv7
         DZ+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Naw0QdjAI9WcE/R50routML9jGZs4w+R0GWN9zXD4no=;
        fh=EATlk6iBjgqvw1BOSNLs1I36JfDrVuxC63jiV02Js5E=;
        b=lOVb9f5DSCa9A65Ow4ZwgAzgE7kYHSSs2sRQAl1DJ8bJQyKXx7HixuwDoKP8pq3Jyc
         R3/dwVPZAB3BZm50gs5Jt0kuA4//bz0S2rJtGruJzfIIKFxphnzbmi9ST0uQd9h8KNw6
         7MSFEQ4Bg3ODn4zODMq3JRg2qTLVlYzLHmNCFrtoi2qEjuiOcavvixmXtR8rqlkcD3jf
         f5x12TPrdOWuTMdAPCljVsD9GULL6mBQ4nKmcDoYv/sEg1PHaaZ0xoMgpSM45QoGmXYr
         OFvmKdAkQrFxJLM+z5fQkn6O30HB6mOQ1bgAAdBZSH8mmAmkFUq8bDFjlJiAbpFULk6g
         RHbQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797381551; x=1797986351; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Naw0QdjAI9WcE/R50routML9jGZs4w+R0GWN9zXD4no=;
        b=VqunE8Ff9evh0enFLfZLSejZAxUEefk7Mg9RbsELQgS79F65Dipfpsd8S5KhzO5tAQ
         xOOGftAHIDvED/oZBdcfGn383tKHG2qY8HGibCJ1arfjK2y/UlWX8JRZIFfTZsoKcAOA
         ogZT4GVovv2P1YIUpszWv1PSmH5sts/mrUPFjmr82vgfvCxfzgtrZphsvCGvB2J7OMQb
         7Tb/dPwWsY4h0XAxc7kEJ1MbHGFl2j2+QerdTCoKliv1HUeqeVSYUPr7nftsua+dKHMR
         r1mmV6BCu33N+4ZArMa2X5LbDOeL2gLDGgNcInp2uyCEdE35bGqDnBc0r2/obDKaC+lJ
         ukCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797381551; x=1797986351;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Naw0QdjAI9WcE/R50routML9jGZs4w+R0GWN9zXD4no=;
        b=CR/ntO6NzKeYBLbNOPzmNeK1w6Gf14zpNJL9YuxLrBY89HWRON7TVJTuFUAqDGGnMT
         yx/1oJXcJlhoH8QZ6qRHjMrGwP9MZ6pOeWRvUdFXiq7aOZjM9+iKFxKkYa+Mc+Jbfs3V
         V6XqkeNyI5bXuIQGUoFDgfAOXv/roj/+yVGXslOFWhNqj3cihNx5s2iJxuLtc4lxY/t6
         THbb3tJ7mYVuSS3Vguo/kK6P8rGb2lQ4mt7RezhpvRYq2yICh/a3XnN6ywl1iTS3c2u4
         EvRbNNEr91wa0p6Pez+iPHl58UojjkdTJVcWVaJhybI+tAFH+0JTonV2pt9PmkyQ3jnA
         fUWw==
X-Forwarded-Encrypted: i=1; AL+hErELKI9u27UdO7Rj2/C8AgXOtQZx8Bto54MohChGUBtSkiekSoECOowDU1asiPSrsHOyC7qDnJWcIQ==@kvack.org
X-Gm-Message-State: AB4q+uHiovbfSVtrxBpcGhea+CZ4HRCaY9ojPN3h4J3pMFLMPjJoEM+5
	PMFbYG5SVbb9p75fJvr2+69iQAIzLSlrB0u2mFzgEFqVS8AtSxbVzyR914VOanZGFu20Bh19I6n
	b3fa1IlFYzji4ziIgIEgszBESUtSA9tY=
X-Gm-Gg: AZFdTZedhsnj7nHWKnxt6vvhpLhJb+nXxR9m9RFDF5+YgVtCtlQh/OL+DJHTRcHeMsi
	4/wvRPsglakgVvtR+Xy83/kEeLFNc54pOgvXJ46SVnubAUkZ/7LkK/EJoZeuDN5wTr3r0thakCE
	fVSDdtDCLbveR+21fXSYIMQz+LCYp33KZbxZzfyW++FZk5NfedLPKkv/mqfFYUOBREIVmV0BL7v
	SJercE9FxqbkkVgue4wrpA2Paqvw8bfQM4iKCjTGyNkx3Kx1dQwHpLLcSLLr8ow9MFYhjJtjY4U
	snVb0/ykDafiPhyQT8aflZKNfH/KC//UY02+Li6M5WLG5kjLKTWwM8tQnkLoGuktDXmQHMcNeUX
	ADq2BcXLXJT5eDsZdHkYI63ZE/TLv8y1J8Stf6r53HSc4XXjL86IR9raJ3w==
X-Received: by 2002:a05:6512:4010:b0:5c3:a38e:cafb with SMTP id
 2adb3069b0e04-5c54dd50258mr103968e87.40.1797381551252; Tue, 15 Dec 2026
 16:39:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
 <CACpmpoeM0rzM4afEoJJAHdyuR6hZYzZtUASdSnVR8AvqcA3L0w@mail.gmail.com> <CAO9r8zPvOOobA-t3WRKTqi2oa=LAusUrShm5OuM5HUg-45cPNA@mail.gmail.com>
In-Reply-To: <CAO9r8zPvOOobA-t3WRKTqi2oa=LAusUrShm5OuM5HUg-45cPNA@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 15 Dec 2026 16:38:53 -0800
X-Gm-Features: Aa3M54ruv5djXACcZURNUDjKVZHwvZng43FN41VUWykC0bpr3XhUW5LCzFsRHOQ
Message-ID: <CACpmpoduz6hh-RH0VPdX7U=5sZZ3ZMv54UfnL1_8XZ4=Ls8rmA@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 559254000A
X-Stat-Signature: kdu6s7jaxmm7htrc33b581os17j1oue1
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797381553-778988
X-HE-Meta: U2FsdGVkX1+jaJ88vt2Sxnzq0ksQYXz4nR888MKHyL5I2Ptw+0sO0pwECW6u0XsgEr2MxWiPJa2q5YMu4nyYExmKf/fMoiaeRyrI8g+e/90tWdKveMQMICCIQP291IbTT1aBfBfebOznnpzYgxs3h1LEwc2bvJN+yv1W5wfEW4DYM3nRC1wG25+E9ahRica9ec6RhGucBlKM7qr3Uh2uDTZGjCCnIUhzLzFVtX4kYIJNRTG2H0lnrl7ki+nZmpikNYN1JwH1QgMBKGdVTvvkMmbnQxPIEL8vHwB26gXqXA6F8p7vBSE7arkV6F/EF8Nxrlnh01fnzLjXMFmSFIV41b5RkhRuWXuLbJwUPapkonD6fofH2P/A73Tv53Cjwra4+7vgEo/T+afQZL4QJZW2qD+LvN0dLp5yFQzZUdiEoTZLmMws1qW3kzej3XwUBhnbZFf9FrJ625QQvte8jzf0XjCF2PAVe4NQRLR7cJ91H0WLYNKDquSIhu1Pa6/3rBJIh1NfnhK3ROxlHQrDOb5kBHiGpoy7HpmR4/M9HoydDJiQG3m9Ej0WZ0X2ngB0MGhv8JWQkfK2diPeJtcXIWR9hdlMcPrr9scOKOQNI9L+3nUsWVwcdRPKQR2GsaRq567E5rhes4JpwJFPIzrO6GH2kCkYY+HCaPFSyX6C20qif36oyGvfV4QSuerXN/wbUYf5rSlE8xo67ywMotfh2U+Dzh5qKxUevoF5uzEcw8nmCftBnPDEUi4m3eJeUnVYYvxkmhNkFCxz5YWfPH2VSTHxEam8gAF4d7zU+i3kGSlZSqxZYUNKVocfdroUnQXZHaf7tqM+TYCAcB42kZ+37SKH/o+gj9gkAL6NdoJ8iFG4vz9bV00ldGDSPEBSqNSKHAhMYFEhW0hkCdvaFdE6O/vM8To2oSsFBtd7xLstDA2yJ5hgcY4JC/DQMsNLy9fPsh6X/ftJw8pSnF36N+Jmk/g
 TbRg4Q1U
 mNojORSCx5WA+liBuaA/5Pm+dOlPf0H0ihXjsBdqqAkaucCoJvFlwjTzZHtBtijG+ck6NeEG7Tet28bAOF+Vv04cJ+Vr9Nd7rtF1pjD4FAiV+pbb/okN/f6w3IaTRLAAjGPty/paNtVhdifNzcqU+RCx0gGI/UjKFAvVihpznCtx3GL2WbJnTngrIXIgMdgPsIYUst3phhocGEPEq0xMxhPERVra7JxLUiLUvr7p+MKImPXppPpPMZrIhHwW+FRcSCWqUVkPiGL9t4cloQIBjBsFB4qkz9djX9KFb6HH3wa0uurNSH2w3DZH6RJT16CtLWgkjT/zhDv8lUUasjsz+O8j7QRST47YlJ3eVEOSG3JbZZ1mY4d+n2zOAk2VvPESqyjrq/BZdtyb1f/zBNjCUANcw3OhrFSIf2zgauJtWixmjIaHmMhq8FNe5J4e3vTiiXX7TUirEqk6oL/k37+8YGWJPopCJYglNC/+y9WBVUgbzoJII6iyxYRxLd+Wbs6TaVJTaeEOipW+7gwxluRcw3GBvG0AjNv4omII7A26w03BG64/ftlmQyU50Plk7XVVhve7axkB7qFbT2BPTvG93TkuLYO2r3/nuovc1GsXeDwaYcFGdOjbrKGs6bEXgzydIT4VY8AwFns+I+GPb+8g670A9TNs2Hx9kFY3MDnULuD6gMWGqh1KyEudEirUYOheoC6+8UMhVoxTfut5SNIgVbhbcEg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:31=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> On Tue, Dec 15, 2026 at 12:24=E2=80=AFPM Kanchana P. Sridhar
> <kanchanapsridhar2026@gmail.com> wrote:
> >
> > On Tue, Dec 15, 2026 at 11:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org>=
 wrote:
> > >
> > > On Tue, Dec 15, 2026 at 12:42=E2=80=AFAM Kanchana P. Sridhar
> > > <kanchanapsridhar2026@gmail.com> wrote:
> > > >
> > > >
> > > > v7: Batched zswap_store() framework with compression batching
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > > In case it wasn't clear, my NACK still stands, and will remain
> > > standing until the feedback I have given in previous versions is
> > > properly addressed. Sending a new version after a NACK without a
> > > response or any attempt to actually address it is.. a choice.
> >
> > Hi Yosry,
> >
> > I have addressed all your comments, and Sashiko's. Please see the
> > "Changes since v6" section of v7. I have posted incremental data on
> > patches 3, 4, and 10 to clearly quantify the gains with the Silesia
> > dataset, where there is no ambiguity wrt zsmalloc page locality
> > because Silesia is an industry standard compression dataset.
> >
> > I realize you have objected to zswap_compress() batching that I have
> > included in the latter half of v7. However, I urge you to take a look
> > at incremental data on batch compression gains in zswap_store()
> > latency posted in patch 10 and reconsider.
> >
> > I hope we can agree that the data should guide your decision on Ack/Nac=
k.
> >
> > Thanks for providing the folio_memcg_zswap_writeback_enabled() API.
> > Based on Sashiko's suggestions, some of your other feedback was either
> > directly addressed, or covered/obviated by the v7 changes.
> >
> > Benchmarking data:
> >
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >     usemem30 with Silesia, ZSTD, PMD folios, 100% over-commit
> >                 Average across 10 iterations
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >                     mm-unstable            p3           p4
> > p6          p10    Gain
> >                      12-12-2026
> >                   v7
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >  Workload metrics:
> >  -----------------
> >  Sys time (sec)       3,737.9983   3,725.2198   3,731.5372
> > 3,710.4901   3,698.1512   -1.07%
> >  CoV Sys time              0.85%        0.85%        0.63%
> > 0.69%        0.67%
> >  Throughput (KB/s)        63,311       63,329       63,260
> > 63,705       63,815   +0.80%
> >  CoV Throughput            0.99%        0.88%        0.71%
> > 0.86%        0.80%
>
> The throughput improvement is within the noise, and the sys time
> reduction is barely beyond the noise. Please drop compression batching
> from the series. We can always revisit later, I really do not
> understand the logic behind insisting on keeping the changes together.

The rationale is simple: compression batching improves latency at
scale, under 100% over-commit.

The zswap_store() latency improvements for PMD/order-0 folios are
consistent: they are *not* noise.

The workload level Sys time and throughput metrics improvements are
consistent, they are *not* noise.

With a Sys time savings of 1.07% and throughput improvement of 0.8%
across 30 processes, allocating 180G under a 90G cgroup limit, these
kinds of metrics improvements should allow a CSP to increase their
over-commit without compromising performance -- IOW save ~4% memory.

You should also keep in mind this is with the Silesia compression
dataset: so I expect this savings to be a lower bound.

When this batching implementation of zswap_compress() is used to
reclaim a batch of folios from shrink_folio_list() -- I am working on
re-submitting this RFC -- this very same compression batching
infrastructure will likely give you ~double-digit latency improvements
with ZSTD.

Please see these improvements in workload metrics, baseline vs. v7,
across 10 runs -- there is no one-off outlier. There is a clear,
significant improvement in Sys time measured in *seconds*:

Baseline mm-unstable 12-12-2026:
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D

---------------------------------------------------------------------------=
-
[+] Starting benchmark suite: 10 runs of Usemem with Silesia Dataset
(Limit: 90G).
---------------------------------------------------------------------------=
-
[Run  1/10] Sys Time: 3767.160s
[Run  2/10] Sys Time: 3750.610s
[Run  3/10] Sys Time: 3689.163s
[Run  4/10] Sys Time: 3788.519s
[Run  5/10] Sys Time: 3732.073s
[Run  6/10] Sys Time: 3684.668s
[Run  7/10] Sys Time: 3740.717s
[Run  8/10] Sys Time: 3734.687s
[Run  9/10] Sys Time: 3742.932s
[Run 10/10] Sys Time: 3749.454s
---------------------------------------------------------------------------=
-

v7 zswap compression batching:
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D

---------------------------------------------------------------------------=
-
[+] Starting benchmark suite: 10 runs of Usemem with Silesia Dataset
(Limit: 90G).
---------------------------------------------------------------------------=
-
[Run  1/10] Sys Time: 3691.082s
[Run  2/10] Sys Time: 3694.933s
[Run  3/10] Sys Time: 3692.055s
[Run  4/10] Sys Time: 3693.599s
[Run  5/10] Sys Time: 3686.343s
[Run  6/10] Sys Time: 3694.257s
[Run  7/10] Sys Time: 3686.683s
[Run  8/10] Sys Time: 3691.270s
[Run  9/10] Sys Time: 3683.479s
[Run 10/10] Sys Time: 3767.811s
---------------------------------------------------------------------------=
-

>
> Same goes for other parts of the series that I mentioned dropping
> before, like the tree manipulation refactoring.

Same rationale: there is a latency improvement when combined with
compression batching. I verified this without/with patch 5, data is
posted in the commit log.
It is possible there is better object code alignment that contributes
to this. As I've observed, the focused working set and simd
architecture could be resulting in smaller stack sizes of the batched
and refactored functions.

My point is: these kinds of latency improvements at scale, under 100%
over-commit with the Silesia compression data corpus don't come
easily: the improvements are definitely not noise and I have proved
this with bpftrace of zswap_store() for large and 4K folios, and with
Sys time/throughput at the workload level, through 10 consecutive
runs.

The infrastructure being created through compression batching will
help build upon these gains, with vmscan reclaim batching, to begin
with.

Thanks,
Kanchana

