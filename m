Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF0F1606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 21:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQREMAyc
Received: by kanga.kvack.org (Postfix)
	id 8693F6B00EF; Tue, 22 Dec 2026 16:18:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 841086B05B0; Tue, 22 Dec 2026 16:18:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 730AA6B05B2; Tue, 22 Dec 2026 16:18:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 448E76B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:18:51 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B490780424
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:18:50 +0000 (UTC)
X-FDA: 85572883620.12.13C439F
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	by imf02.hostedemail.com (Postfix) with ESMTP id 93D4B80016
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:18:48 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AQREMAyc;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.45 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797974328;
	b=sM2sertFZ8zox8IJvxi6CyxJ3o2ROvjaTY458encd/NtSCTDZ80FJ0QuII1hyxwmrPNFZS
	/5X/MvCINyHMS/1Ob5GiIOY65xQWdsvxN1nheFPDugrI5vT2FvC8BRCWRqF/r7JpntYmtz
	eLmS7CPagkgKWqkNosnsLdshc2swgks=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797974328;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o3QFVEuX1inJ7fOOJz3mRoIhKFZL54reNklw4fgl5nE=;
	b=3fcW6CxiPVG1Dom3odNKTsAl84UfeU9u1gmkIECR86sHnziP66sq4EPDB+S8mqrZmqGg/V
	Shg7FNPH50iSEXD0DVzYymDzR3ZQ/QCuhMPOQAs0S5e22DnLZ2MbMzmjhF8OsiezdFl1VT
	dpeb6OEMQlz7rZ2EoUMg1pvpWOcYCfI=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AQREMAyc;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.45 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c5c22a44d7so237300e87.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:18:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797974327; cv=none;
        d=google.com; s=arc-20260327;
        b=iMfH2y0qt4455SC5SMv9ZMYif/pYL+P+70fn05++bmnyw2+GevXJ0E9jZs2yevWzLu
         Jap+f498B3fdyMjkAHY0Ed1yCcrTN3+jDaneH1VAyKqpO8CldKGNa4+j966g3zZNtdb6
         355ya1Oqgfrv2MkEaWuUruYRmL2cJ/0JdAucfaZToH4F1rHcifarPdLuKPSvE6mDoa8d
         qZvDJU0eZ8rtZobQNDCphfVkvnrTI4E+aTW5SzkhccuXtifY6ibTHEtttMSlZ6wmfkur
         /Lyf6grCmEOznRcKXKVuNzQ8IH0OOzKjqBx2EGLaVWIiapjZ6V1Uz+F9FZ8JypdU65b2
         vvsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o3QFVEuX1inJ7fOOJz3mRoIhKFZL54reNklw4fgl5nE=;
        fh=6UL38H//vMBXEsyLjCaOxts+yhsMnptZBwW9ORFOYg0=;
        b=CTNWIaO9x1eD5PwWTQigrYe7HxlGe4xiM7KRjveK09OKbIaLrqqg6sY1M8JoX8IcP2
         QPDzYLHywYL9BRHCKFb5O/BUEeIFSjOAc1i+lf0vaX9OqI7an6tWX6ePp2ujZhozU/9j
         0Bwz5EhUB9AU6aYsbHE3TI5e8AKQxEJtZdN502KXCj1GHJYZzrX/GajEWqaH2U+OQcJP
         gkTUeOeboqkWRhJ+xRhY72r8GqUWn6KJ0Zqb10b6aBMDbW+iVFX/OR6+Bzevql7TAkP/
         7/TqyNBTqk34xZvDVxYKOytYm20KcYf2fkNr6pYFedmdwYicTTS/aLIrmDkTfPfb1Mb3
         t1CA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974327; x=1798579127; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o3QFVEuX1inJ7fOOJz3mRoIhKFZL54reNklw4fgl5nE=;
        b=AQREMAycErrkEVrgTi4Sh950fhONM2NQX0YoCTKs+eUUGdOe9WA5qmJ2fOKggrsYG8
         wAGvAF1sA0Pi2o3oAYEVWwHDRb1MctQViixDCPDHfsmH8XkgDwegPOVq8IiTSBXTazCn
         yT/PVoCLqrx/nxPV4UwEIl2qYqCvEIeXxT7qnEmiime/Yj8JTBu63SGT9t/y9KWYux/U
         GdfvJlh3KDaw59KdAU1YCjYdaahitCV70FlosHSYpvPCqf6MW4+L6Y3FFaPwA91q/xTm
         boyfBC1PSFCjQkQBLSl2dn++RIOY2xoMFxX2i9vzLhf2X5uu4S5o1+CIxow0fc25g+XO
         zwsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974327; x=1798579127;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o3QFVEuX1inJ7fOOJz3mRoIhKFZL54reNklw4fgl5nE=;
        b=BPy3hfvK/6fGFhG/3e7OVErMVZOjSuZ31y8e3Cc99P3cbXfiUyvuPPT0BuAu4zgJeY
         YEbs58AUrE4y6OBG1b1l1FQ4MxCGfl7CpLYXJuU0+4LYH3jDG4nG93C3UKgsG7OJMufk
         O+/MHDjNilNT+CKJwUcOw1CnynUYOlg9BRZ993LEO78YVPOBiHV1OVJvreCaVRnbF01J
         8VlBrFc0ekJz1GVMfNd0e3kG3YjxI5DHe0a8w/wxPFrs8YXL+ip7KWoxJ5N0ErEIAH30
         pO9yVSwdNhp8QbwfatcpoD+B/kuEXdbyag9RubZX9+UKFwvx6mCUYgNJsPl2Ii1t/5cb
         VnjQ==
X-Forwarded-Encrypted: i=1; AL+hErE3hnkEO5WCEpM5Ltf9ab8xuTzR0lAziYVeDsvZPKpxvSCYAcIo+jc9SzHVIWiLKcQ6P8gK8R7iKg==@kvack.org
X-Gm-Message-State: AB4q+uFxQl+64YLXsDa9b+qhoO+2IA0PvXiq4FDX54X3slIF1g4oxc4B
	2E9RTV6Uu2taPzJpgC3iTeP4NJkgZSNPkAHKK9tAxdGZt2/gFsOPA3TGM2rNHg65XU8cWXm7Ayd
	T4yp/C+zcmIJ0KHZn5eGVuK82s+IDIZ0=
X-Gm-Gg: AZFdTZdqAvquaC2LSR8iLppmTw8YZPmqAcFRW65sPZX40PC+a+CeiN2fH8sSDYyEXXE
	uag9auPXp2DQml+Hq73nyTp45AnQzcaDiT+k87+BMUkEZ0edgM6L4dytH+1dDWpbp33mnad88BF
	/TbrUAOjp/+KqwPDHxoft5rGu2Y/STHDhB/AlE46fpNGb2usqkyH2VdhzbZpN3DzWdQkOQLV7UX
	DwTzQSkjrl8Oui3VB/U53/mFQvZQkoIoR1ixU5Kc+mdCKmQhItEFG43Dhbtladz8vG7qUssUIH9
	rkbA/W2Y4Se6ZU7EAkToT6ROCcwVSxjBWS/7qxqrOBHCMOSHFv7GcRlkZ2Gy5JdYeYlbAZpQFdg
	5xJEAz4LZZcjMaF0J6FpTTT6Gr67MU+CtALf9Aaw1jLUVPF4K7R3OYYRaXg==
X-Received: by 2002:a05:6512:2522:b0:5c5:7623:b74b with SMTP id
 2adb3069b0e04-5c5a3d09d37mr938099e87.24.1797974326600; Tue, 22 Dec 2026
 13:18:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <ayq3lrKLGJKSF6eq@google.com> <CACpmpofnM+VO8U6XbusUmezbbW7hi4Qz1TQnmTGPMbu1OTpRrw@mail.gmail.com>
 <CACpmpof3GSNBFZm03wOGsPh16cspDrTmqq1tt0XNgiC+Cf-EAA@mail.gmail.com> <CAO9r8zPnMrOodssRw2vw6DLW5R1S6sKOxan3g-ms3SOR=fEXyg@mail.gmail.com>
In-Reply-To: <CAO9r8zPnMrOodssRw2vw6DLW5R1S6sKOxan3g-ms3SOR=fEXyg@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 22 Dec 2026 13:18:33 -0800
X-Gm-Features: Aa3M54q2uNoaONxeYp4LI3-mnqIN_vrarlRDqnt8wtpE0q0hSKwv0F8NX5SvG0g
Message-ID: <CACpmpoewrx1gjBJCJXk9-cYCuuUAZhKKcz_qGAzX3D6NaQ6ODA@mail.gmail.com>
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 93D4B80016
X-Stat-Signature: kxkgzfwkb5ph6ucc8jjgsips7jxt3yor
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797974328-684934
X-HE-Meta: U2FsdGVkX190v0WW2uikg0Il8EDcU0/5zZCRtnjlqvuHRigUkTzlXyJqHb+9EEmq4OfFu7rKpwlvMIVoE/Kiw8nNqgTnNMoVIJs49vCCLRhcGhgxUuRyhK68npIszCexC/vmiPbrqt4gneVvrpZ/ZrOnndjzbjLGeQkcgb+33csyEfOG03eedWNS6fhw8F0lmgibzJVEKbq+K52+LU1aIz044but3mbvHEMlGEql4z2CTlTVpXrDyJLqtiqkrcVwfQFcODMgW0yWv/y5VRPrOE4oYqGx6vM7m7KEaafsK5oItTfv3u0t2iWTCagKn9eFnbxU2JaT4fyxbRvCQeEVq9g62Z1K76gMvga+DBpzPbocPsoiv83ogSqmmvWdViGApjoNfrpJZoQMp9MGPr6MFf5it5BzLxaOe+UQpSxbvrm3v3z5XdIutI7hWTjxmAzrRKmsiDCyOXYY67+GAvltNnrSoHFDnFccxhw9aSuJYPS7NUORw8JMRe3H8D9Yteu6VyVU2MDJtyJTtWHYx2HK8wiIjQm+CMh5/5R0OOyFzZtiXLwU/N946H6UCT1y8GJMEMSMh+nYZSlNvP1NmsAClTClbKTngXD+0dSaDGRyGNw6XyPY24tVAnXVfS5uJozTqq1KBS031lWAfjAk0HKcrCFeoNhlL5+C/GiQ/JvL4xQtmnw8sn07Ltqm9MNG+Qrb9gG0VC5m0VTL2DTBU5Am1K3TW5uYRCvYWRRiH1S48gHRcJalc0I9bqkbGa7tZ9cNK/DHzfRQfpgLDYHp9ZbV8a5cVgjUUhOxp9Rs8yf9FgUeEyWMMAK32qNrhyubSEusku2v/vzWNENNhKxwzOderd4KGOizGHLVAm7rF6+FCY/bxdW01DzPeHYW3A9P53kVVna9nJ7lGvKy7YmbTjyvj3LfRi+6LtUHHNZwh7jd/YLCxeFYxJ4nbTaELgXykdDilPOsOqAU6Vyj8UPjR2z
 664D1TGe
 ht49FO78hKegcPne1CR+FZHWDr5zUz1UYY6n5k0MY70GA0UzNgDYjd1G14+nW1r5czEJU5IAtnUor5Ay1U9emEWBuI2yLjmGviGEfMobo0Y4OV09uWoDz7HUpQCP0fxB3RCEH8wXcEE9vfqapDNnFDFLBsyivuw63k1YfvKywKN3/JhNEosfnKfQsRBeuBxai5+zdaoH148Vr2JidztmgvxatP+5YGWchNTchia6hXtNkP9TnTmsncsc9+dRHDHl7h6rye5yHeUPERTaYfkBaL+EpaPKjU3wszyDmbRRW7SEHLNkpE1hkMxhPp8ZA4Xvq1Jtc07Acoh/gyY0OQ08y5JqaUqb5OG05lq6DcbqpbZLicI2wuoaRyZ8jv+er3HaEXhP9j1Ts9Q/7c3xMSkskPv31cHRbTsC3OLLUgToNMzuymxrpPahJhX9pYOiuouJQ/kgGJXrjiYQ4qbQxW4F4mlcloS6cPcH6ms/bpcRQyhL9Im1FvbnyQiQJQ9Xalwuhx8T62Z74eJWlhmnduzG/vIe23cZnOoMYy4XpbfUk2syIjURBUf3eLmK2URc3c2npaEI9MII7gdddhZAesmhRDEWRIgdFneiP3I/QFUTqRI1Zn2wXH3FKjbysc89VyZ4dgQNSZdHoKGlbP3Ah3n8ufBFJUeoYRsSX5mzncDzMb87DAy+jgaa7y5yaAQsq+wPk/Xu/wx0mRL4mgqyMAQON6cz/YQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 12:38=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> On Tue, Dec 22, 2026 at 12:15=E2=80=AFPM Kanchana P. Sridhar
> <kanchanapsridhar2026@gmail.com> wrote:
> >
> > On Tue, Dec 22, 2026 at 12:11=E2=80=AFPM Kanchana P. Sridhar
> > <kanchanapsridhar2026@gmail.com> wrote:
> > >
> > > On Tue, Dec 22, 2026 at 9:53=E2=80=AFAM Yosry Ahmed <yosry@kernel.org=
> wrote:
> > > >
> > > > On Sun, Dec 20, 2026 at 10:42:28PM -0800, Kanchana P. Sridhar wrote=
:
> > > > >
> > > > > v8: Batched zswap_store() framework with compression batching
> > > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >
> > > > [..]
> > > >
> > > > > (B) Kernel build benchmark, ZSTD, on 94 CPUs with cgroup memory.h=
igh=3D 7G, tmpfs:
> > > > >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> > > > >     32kB, 64kB, 128kB, 2048kB mTHP sizes enabled:
> > > > >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > >
> > > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > >  Kernel build            mm-unstable    v8 zswap compress        =
Gain
> > > > >  allmodconfig, -j 94      12-17-2026         batching            =
 v8
> > > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > >  real_s                       792.40             786.93         -=
0.69%
> > > > >  user_s                    45,218.93          45,223.00         +=
0.01%
> > > > >  sys_s                     19,609.18          19,056.00         -=
2.82%
> > > > >  zswpout                 308,609,490        302,862,583         -=
1.86%
> > > > >  zswpin                  149,674,096        146,199,176         -=
2.32%
> > > > >  pgmajfault              147,704,752        144,205,190         -=
2.37%
> > > > >  zswpwb                            0                  0
> > > > >  m32_zswpout                 770,122            779,214         +=
1.18%
> > > > >  m64_zswpout                 527,230            532,531         +=
1.01%
> > > > >  m128_zswpout                567,832            577,849         +=
1.76%
> > > > >  m2048_zswpout               238,916            233,277         -=
2.36%
> > > > >  mthp_swpout_fb                    0                  0
> > > > >  mthp_zswp_pct                50.26%             50.41%
> > > > >  high_events               1,509,536          1,476,912         -=
2.16%
> > > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > >
> > > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
> > > > >  Kernel build, 94 processes: vmstats & zswap stats:
> > > > >
> > > > >                                mm-unstable      v8 zswap compress
> > > > >                                 12-17-2026               batching
> > > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
> > > > >  pswpin                                  0                      0
> > > > >  pswpout                                 0                      0
> > > > >  zswpin                        149,674,096            146,199,176
> > > > >  zswpout                       308,609,490            302,862,583
> > > > >  zswpwb                                  0                      0
> > > > >  pgmajfault                    147,836,759            144,337,101
> > > > >  32kB-alloc                      3,132,638              3,131,813
> > > > >  32kB-zswpout                      770,122                779,214
> > > > >  32kB-swpout                             0                      0
> > > > >  32kB-swpout-fallback                    0                      0
> > > > >  64kB-alloc                      2,908,235              2,909,640
> > > > >  64kB-zswpout                      527,230                532,531
> > > > >  64kB-swpout                             0                      0
> > > > >  64kB-swpout-fallback                    0                      0
> > > > >  128kB-alloc                     2,581,200              2,581,140
> > > > >  128kB-zswpout                     567,832                577,849
> > > > >  128kB-swpout                            0                      0
> > > > >  128kB-swpout-fallback                   0                      0
> > > > >  2048kB-alloc                    1,564,567              1,564,578
> > > > >  2048kB-zswpout                    238,916                233,277
> > > > >  2048kB-swpout                           0                      0
> > > > >  2048kB-swpout-fallback                  0                      0
> > > > >  zswap_pool_total_size                   0                      0
> > > > >  zswap_pool_limit_hit                    0                      0
> > > > >  zswap_written_back_pages                0                      0
> > > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
> > > >
> > > > I had my LLM try to reproduce these results and do a deep dive on t=
he
> > > > source of improvements, please see the report below, which makes se=
nse
> > > > to me and is inline with what I have been saying.
> > > >
> > > > TL;DR: Most kernel build improvement (which is minor, but still an
> > > > improvement) comes from patch 2, and there are minor improvements f=
rom
> > > > patch 4 that are observable via perf, but do not really move the ne=
edle
> > > > on kernel builds.
> > > >
> > > > Please send patches 1-4 (and address prior feedback on them) and dr=
op
> > > > the rest, otherwise my NAK stands. I don't plan to spend more time
> > > > discussing, reviewing or testing this series until that happens. I =
asked
> > > > for this too many times at this point.
> > > >
> > > > LLM report:
> > > >
> > > > I tried to reproduce the v8 kernel build results on Sapphire Rapids
> > > > (pinned to 96 CPUs on one NUMA node), matching the setup in the cov=
er
> > > > letter (linux-7.4-rc6 allmodconfig, make -j 94 on tmpfs, memory.hig=
h=3D7G,
> > > > ZSTD, shrinker disabled, mTHP 32/64/128/2048kB).
> > > >
> > > > 1) Base vs full series (means across 8 runs each, with CoV%):
> > > >
> > > > metric        base (CoV)        full (CoV)       delta
> > > > --------------------------------------------------------
> > > > real (s)      1372.3 (6.1%)     1390.8 (1.6%)    +1.35%
> > > > user (s)     51440.6 (0.1%)    51468.1 (0.1%)    +0.05%
> > > > sys (s)      29278.8 (2.0%)    29147.9 (2.3%)    -0.45%
> > > > zswpout       374.1M (1.9%)     377.1M (1.8%)    +0.80%
> > > > zswpin        172.9M (3.7%)     177.4M (3.9%)    +2.61%
> > > > pgmajfault    174.1M (3.9%)     178.8M (3.8%)    +2.71%
> > > > high events    2.00M (6.9%)      2.06M (2.4%)    +3.44%
> > > >
> > >
> > > Hi Yosry,
> > >
> > > Thanks for sharing this. A quick observation: there is a significant
> > > slowdown in base metrics, as compared to what I see. Are you fixing
> > > the CPU frequency, if so, can you share the frequency at which the
> > > cores are running?
>
> CPU frequency was not fixed. I am not sure I have access to change CPU
> frequency on the host, it appears to be firmware-managed. I am not
> sure if fixing CPU frequency would be representative of real setups.

That explains it. For performance benchmarking, the gold standard** is
to do all the following to generate reliable apples-to-apples data
comparisons
I automate this in the performance validation scripts used to generate
the data I have posted in v8 and all earlier versions:

1) Build the kernel with this added to the GRUB_CMDLINE_LINUX_DEFAULT
in /etc/default/grub:

GRUB_CMDLINE_LINUX_DEFAULT=3D"intel_idle.max_cstate=3D1 processor.max_cstat=
e=3D1"

intel_idle.max_cstate=3D1 caps intel_idle at C1 (keeping deep C-states
like C1E/C6 disabled to eliminate wake-up latency jitter, without
falling back to idle=3Dpoll, which would waste power and risk thermal
throttling on 32-cores / 94-cores runs).

processor.max_cstate=3D1 acts as the fallback cap for acpi_idle in case
intel_idle does not bind.

2) Build 'cpupower' from source (you may have to install libpci-dev):

cd ~/gh/mm-unstable/tools/power/cpupower
make
sudo make install
cpupower frequency-info

3) I have a script "cpusetup.sh" that does this:

# Turn off Turbo boost:
echo "1" | sudo tee /sys/devices/system/cpu/intel_pstate/no_turbo > /dev/nu=
ll
echo -e "\n/sys/devices/system/cpu/intel_pstate/no_turbo =3D $(cat
/sys/devices/system/cpu/intel_pstate/no_turbo)"
# Use the "performance" scaling governor:
sudo cpupower frequency-set -g performance > /dev/null
echo -e "\n/sys/devices/system/cpu/cpu0/cpufreq/scaling_governor =3D
$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor)"
# Fix the min/max frequency for all cores at 2.4GHz:
sudo cpupower frequency-set -d 2400000 &> /dev/null
sudo cpupower frequency-set -u 2400000 &> /dev/null

source cpusetup.sh:
/sys/devices/system/cpu/intel_pstate/no_turbo =3D 1
/sys/devices/system/cpu/cpu0/cpufreq/scaling_governor =3D performance

I fix the CPU frequency for my runs at 2.4 GHz. The command I run for
benchmarking is:

source cpusetup.sh; sleep 60; 'cpupower frequency-info'; echo; cd
~/gh/mm-unstable; JOBS=3D94 MEMORY_HIGH=3D7G kbuild.sh

'cpupower frequency-info' should report:

analyzing CPU 70:
  driver: intel_pstate
  CPUs which run at the same hardware frequency: 70
  CPUs which need to have their frequency coordinated by software: 70
  energy performance preference: performance
  hardware limits: 800 MHz - 2.40 GHz
  available cpufreq governors: performance powersave
  current policy: frequency should be within 2.40 GHz and 2.40 GHz.
                  The governor "performance" may decide which speed to use
                  within this range.
  current CPU frequency: Unable to call hardware
  current CPU frequency: 2.40 GHz (asserted by call to kernel)
  boost state support:
    Supported: yes
    Active: no

**The LLM's recommendations:
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
Disabling Turbo Boost and locking all cores to the nominal base
frequency (2.4 GHz) eliminates clock-speed drift so that changes in
Sys Time, throughput, and bpftrace nanosecond latency reflect real
kernel differences rather than hardware power-management noise.

Why Disable Turbo Boost (no_turbo=3D1)
Eliminates thermal and power-budget (PL1/PL2) drift: Turbo frequencies
depend on package temperature and moving-window power budgets. Early
iterations run on a cooler chip and boost higher; later iterations
throttle down, inflating your CoV above 1% and skewing A/B comparisons
depending on which kernel ran first.

Prevents A/B frequency feedback loops: Turbo bins shift dynamically
with active core count and instantaneous power draw. If your patched
kernel improves concurrency or reduces lock stalls (keeping more cores
active simultaneously), the CPU can actually downclock relative to the
baseline=E2=80=94hiding real gains or making a slower kernel look artificia=
lly
faster.

Avoids SIMD/AVX frequency downclocking: Vectorized paths (e.g.,
AVX2/AVX-512 in zstd/lz4 or memory copies) trigger lower turbo
frequency licenses than scalar code, adding unpredictable per-core
clock swings during compression bursts.

Keeps time-based metrics proportional to work: Both bash Sys Time and
bpftrace @store_ns measure wall/kernel nanoseconds, not CPU cycles. If
clocks wander between 2.4 GHz and 3.5+ GHz, identical instruction
counts produce wildly different latency histograms.

Why Fix the Clock Specifically at Base Frequency (2.4 GHz)
Highest sustainable all-core clock: The rated base frequency (2.4 GHz)
is the maximum frequency the processor is guaranteed to hold
indefinitely across all cores within TDP=E2=80=94meaning even a 94-vCPU
saturation run won't hit power or thermal throttling.

Removes DVFS ramp-up lag: Even with Turbo off, letting the governor
scale between scaling_min_freq (e.g., 800 MHz) and 2.4 GHz introduces
ramp-up delays after idle gaps (between usemem phases, drop_caches
sleeps, or kbuild link bottlenecks). Setting performance (or min =3D=3D
max =3D=3D 2.4 GHz) keeps every cycle a constant 0.417 ns.

Matches intel_idle.max_cstate=3D1: Capping C-states prevents deep-sleep
wake latency, while locking the P-state prevents frequency-transition
latency.

One Caveat Worth Noting for LKML Cover Letters
CPU-to-uncore/memory ratio: Running at base clock instead of Turbo
makes cores slightly slower relative to fixed-clock subsystems (DRAM,
uncore/mesh, NVMe swap, or offloaded crypto accelerators). For pure
CPU-bound compression (zstd/lz4), relative percentage improvements
translate cleanly; for memory- or I/O-bound paths, relative CPU
speedups are slightly conservative (or slightly amplified if CPU was
the bottleneck). Stating "Turbo disabled, cores locked at 2.4 GHz base
frequency, C-states capped at C1" in your methodology section is
standard LKML best practice and gives reviewers immediate confidence
in the numbers.

