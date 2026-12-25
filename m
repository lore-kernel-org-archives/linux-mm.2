Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61401606A320
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 02:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9rOJnI9
Received: by kanga.kvack.org (Postfix)
	id F02286B05B0; Thu, 24 Dec 2026 21:06:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB1F46B05B2; Thu, 24 Dec 2026 21:06:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D7A3A6B05B3; Thu, 24 Dec 2026 21:06:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8CC7C6B05B0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 21:06:05 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 814E280CF3
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 02:06:04 +0000 (UTC)
X-FDA: 85580865048.23.DDABB29
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id E0D1740003
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 02:06:02 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I9rOJnI9;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798164363;
	b=a/qOyGIFf2SbmnLfPDEMzES/pozP0DqfRorQpFVaO0PhfV24hBd6h41aMoEkI/wJ2UaqoP
	/o7NarWQfv9S/l7SlP7sLGPVOz/WWpDiRDap1XDHimBCekjdibhwYcuuHm+OZmqhIW0GUu
	o6V0cHHTa1OF17/vrnpZpF9ykquij7g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798164363;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lQZiussDREt/WARAWRaI6jYHe1D1IO4qFEMjGCXxa6M=;
	b=rh2zPKJG3UyCP89VAymP3w0mXnOPMBS5BA4OQQmepnR7IOzFEw7b6TUqDSVwfDwZdai7C4
	VavnYzTf/kTynOQbWSaqGCuhjZA6nTffuZxSyUNCvcDBhPsPy+m36q1AguvXd/+J+4/08R
	kX8ywkhw941hoFOfVbkn3EpRTahM1+o=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I9rOJnI9;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 83BB461193;
	Fri, 25 Dec 2026 02:06:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A78491F000D9;
	Fri, 25 Dec 2026 02:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164362;
	bh=lQZiussDREt/WARAWRaI6jYHe1D1IO4qFEMjGCXxa6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I9rOJnI9I/acmCZ+xUwF54fTRPE7f7M80LLqG8CJRCS76mQWCNO7ebEwoIIiUW4Hm
	 JrNQOA20zKJBIC4rDjLbjNcDTpaYLNuJv3dT4Bcn2Lr2T/s7DYoLKtrII8MVEz+7Fg
	 3PXIrpzRhgzRjJM9u7FAM2jWb9dw5dhpkLlNDolH+ywWAcZqNftvbhLNcm73/Gi988
	 8korJd/1dWTJk8vei/DhcAJ96SQD0g5+Np+UrOui0mR1n4afmFfMZ02VvyGhQAZWHN
	 FzoKFIrPxjio5Q0TyIREbGuR2ZB8rUnTUj2pqbcUxvDET8P6sd48ZxnJUDOpjR1f2h
	 DkY2FTzpgYp2Q==
Message-ID: <sashiko-outbox-287845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/3] mm/memblock: use get_unaligned() for kho memory
 reservations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261224222938.811248-3-tatashin@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-3-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 02:06:01 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E0D1740003
X-Rspam-User:
X-Stat-Signature: tz4dojjswijuefaaqmtfetde9q94dmc8
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1798164362-692770
X-HE-Meta: U2FsdGVkX184CyCLqR5ead+bpV+KlYsoduviR8/alE8XQmbR17wKQ2qah76SkIB9eKf16n7KXH0VDLI2fd+a5OgJMMwDNaKSuiQ5mDaHnCtbe1hG+SaKahMk+Vh0+QxNXbLp15kiDCP9DgGR0ZNDqNlVVe2m73BK30ejN+h6r/xp4ja7pgjJzjI9KqhIPpRrqrJgycao2fA61Gjx08FzfZE4xOf+2nGuL0lxpNTEB+dayDaYXVOTAlq6Yxu4DcubK2z9D63jVojAmrDZfolpNYDeMPaxe2Z0GYFqaNBgagA9NayTHI7pKFoXQ6jykoNKaCob4AbsYRlmSrMxEHmhbpxJWOi2TO8TbsjKnY93zgSdZMoLKrpV9dVxsvJvCLBq//evbcj3NNF/HKv8EBevCg6RF6fEIcWOCv6BvECLsbjA44yVsAX9W8l23YfXCJ3Hm+ndmOAcJa8xACBFb1zJF6B+/MJHx6JmxDVK1v8X4P6/tRrDNDhQ+1ftBjiskeftsJ6klRsR+JWGl7VM3i8TgvAPcDxCiZzka2sbk9Ct4A/dZ7IfQ43zIzW3q4H9L5yBVvzi/6DTfAopd6GxCuKeg5Y3zvqmus3p66arFg8wemrD3iex1n5TRKQDEaiCKrR3aJOMei1xRd4sXK5X4b4X8x4InC2NRIXVRqDH+vFGMLKahIX9aoPDK/uXvPtPIdKWv+hQfIYnZmHzvPJZjmFBFAKo/nhstVY3WHywa6WzPna0F6P46ujrlxrE5NSDK1OBRPO9+hr7FcMVAC3eqjgSsmOz48GDpBsVQgaD3DsoUjsBX68C8deom/tIoUv39iFGIwZBYryEDvEH6VOlmdBgU4ob6/wsAEQslxIiS5eOaYBZlw0c5GiXEnxkm4p0sMHd8ir3gssjf+jj4hRQdo+DTio7uVJ2YO4ytKXA/Z6GJyEUjCndbaOPTkupAdtKPJLTo2IXjEKzkaOfVyIrmkC
 Mn0m5JoU
 I5f6OYendkooC55HOolgwf1i2jTPgjCOlzfrizZnHbrVDc0nUCfbEh/xxjUGYo7gnybO6E4WyW26Crx+NErWJxM98VkwiHXxuVVtHwO3Qhg7PdmH6WV2G1/UBoVIczMUSkbGIy3b/6lJzDSoRaz0y4U881qgFdOz6BgGjMuLEQoyYlxRp0XSoLhK1uAXEH4Ds/jvBzSxhqvhjmGqP95SDdkx31Ocnvo6V+SX/T8pHzOXkuYmtKTVkNo88F/GbSHfCss9ApLJR+IFuYGh46k5tAQL+M4KhqVjEGDN2RYroubs2Fq2aEQbh0B6BqlxjgsJ+wyMFDgjMjmVtooX/sXQGWPPIIg7ulUFUjocpmqZIyorOkmkuvuLcLv5oEPUQKEEe6MeblpW2CvqgOvFAzYzH8Cekzff3P9pVM3B4upAkXcM9igpW9TnVGWoQnes5tLNInaVMHFQEEvXvFetkej7bGIdWzjWR2s2y6G22Xr3bfAsU6owsGv8LYWCr9k2Cb6CjHqUFWfv3Bgok4EjCiy+pATsMf64J5SSrt5v37AAXyMN4IGwe84TZFTunLUqD2KRsPwgMhHuJbi5XtK9za2SD/vrijvgCVFOicRxUMqBnPZ0Bc51nPfSZpQx1HK9BsDxwHmoHEfZkEfaM2kbEe+Mc0lVdqzJgMcaeFFAlAM2DReFOdF6iW/hnudS/Uq3lIjPyqpSg88qKJYeKO9GK0JR5b0tDDckPv4+k606MlPhw+FRVx5GoWqv3ZKdcaSRAODnCB/WlPHsyMZufb4Q20lPDsL6twe0LTfsSOMa98BKfHcQy8/w0jKOYazpx1XxUow8UmiEoo6L2cetp2FRLUQzgkDUCSbwrJLceC43BFrEE3cX0sRmr/KgXu7I6VltjJ1JapZ3f+TO48HTLUssdU3/Vd+o3CSkH31Metn+NKotIkP1Z0b8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/memblock: missing Fixes trailer for reserve_mem_kho_revive()
  bug fix
--

commit 91741e4c39872eeb3c4b835e0eb9f76eff268378
Author: Pasha Tatashin <tatashin@kernel.org>

> mm/memblock: use get_unaligned() for kho memory reservations
>
> reserve_mem_kho_revive() reads the start and size of a reservation
> through phys_addr_t pointers. The two FDT properties are only
> four-byte aligned, even when the reserved memory is page aligned.
>
> With CONFIG_UBSAN_ALIGNMENT=3Dy, a kexec with reserve_mem=3D12M:4096:oops
> reports a misaligned load of start. With reserve_mem=3D4M:4096:log the
> shorter node name changes the layout and the load of size is
> misaligned instead.
>
> Read both values with get_unaligned() after checking the property
> lengths. Use the local copies for validation, diagnostics and
> reservation.
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

[Severity: Low]
This fixes misaligned loads introduced when KHO support for reserve_mem
was added in reserve_mem_kho_revive().  Should this include:

  Fixes: f99230780211 ("memblock: add KHO support for reserve_mem")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224222938.8112=
48-1-tatashin@kernel.org?part=3D2

