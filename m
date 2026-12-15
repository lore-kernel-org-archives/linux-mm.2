Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 560EC606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y48Opsxz
Received: by kanga.kvack.org (Postfix)
	id C29BE6B05B1; Tue, 15 Dec 2026 06:03:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B6BCE6B05B4; Tue, 15 Dec 2026 06:03:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A30146B05B5; Tue, 15 Dec 2026 06:03:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7FB556B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:03:12 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AC939404E6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:03:11 +0000 (UTC)
X-FDA: 85545930582.07.4D08A1E
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	by imf06.hostedemail.com (Postfix) with ESMTP id A8E9318000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:03:09 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y48Opsxz;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of miguel.ojeda.sandonis@gmail.com designates 209.85.167.46 as permitted sender) smtp.mailfrom=miguel.ojeda.sandonis@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797332589;
	b=f+VAruKtaMjME01Otwrks5bbwPIEP/+XLdW+ATx+hjf+ZxegbpLRbahlRbv78EiB7iHe5k
	N8TQa3n2aM+5QDds+Y2BZiVVp0WkPRm+wRHHbnF9a8e7PjVpuON3HsD7x3o4voIY087ta1
	gi1gDv6Zl3DG9d+RxSQIbWieRexN0WM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797332589;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EJyWDGNYdo7cgULd+I1Yh/74h+GmRmW1ywJZmFliQO8=;
	b=N48E/9e/hwZ1UayiULqqwVpIIuhdlhd6H6kKx8TMv042BHfyCnPb6lpHZOIIkYfxkPDXN3
	11/HmhaglI5GPM+B0600yfPbE3GNZ22v9/J2mborpADcZCq4anGdZaJn2HY8C2bjIdV19D
	XEUk9IIAD82jg4NCE5zCttsrp9KjD38=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y48Opsxz;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of miguel.ojeda.sandonis@gmail.com designates 209.85.167.46 as permitted sender) smtp.mailfrom=miguel.ojeda.sandonis@gmail.com
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so41176e87.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:03:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332588; cv=none;
        d=google.com; s=arc-20260327;
        b=p1O7RP7MoE2puEEI4Nyd705MY7IIFdIFobbXcEslOkIkHsKm0QD/MCeE0Gy0wjrh/W
         NsUs80pqWJrgpcedIcP0BRj798KgQaVSsb5dyGhU38tvgQ9eWQuQm7NUoFL7Ngj0hsoT
         NmJbUrGenV4rFrpGBC3gYGzQwBgs7MlC5i8R1izXf7CX0rNKBDif6yOtl2dshKsOef2k
         5iZuK0k5ZWOm5cmfEBpuf+MZdAFS/mrUW20AYz48vD81gFQlhjHg9Li2MdLLUs6+idBI
         oLPIbmA5OejqtbP7dm+eq9TM46eWoa5gaXaQJ0PtlSYp5K6GRTLjE6/rVZoQwN6z/YXk
         y+HA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EJyWDGNYdo7cgULd+I1Yh/74h+GmRmW1ywJZmFliQO8=;
        fh=7gMV/oCEsHfTNEUhr0DqJQ54Mqzxb+THn8wxouCDeLg=;
        b=TDU0s95ILvANOu50Q5P0ZhRVnV06pAO0bMzI9EEtjU7mFX39sovOv/xqQ9DdJDRozC
         GWRYoWBYj0ju86JqnYJ3DLVRiwSmMgVqm5x9y6UcKYA0cH1psV60RRqPy4RKekpEtf27
         N5ikbQP6kimM0778eyLZ9jk5/NpdejqWLMGXJdmfbEp7gF8Otqugu/k40ewDxJZXzHXp
         Spge9hn50B4WPygt9+T4SgqqklAJa2raEym06iB5eU9EWCkEfSjEQGprHZowuXsiJ/C1
         iEfhws0AgX2s9bcmWQnqtGcBoLw2BecoVjwkKltHETzEEum0kx27Q9yIePtCn5/AenQN
         rF8A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332588; x=1797937388; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EJyWDGNYdo7cgULd+I1Yh/74h+GmRmW1ywJZmFliQO8=;
        b=Y48OpsxzZ69oJA9tLgqIggO4aDJG2WX+usKRjRTsDmmidolKurCXh5LRVDATjrrCU9
         2Nv+Aiq6v30IjPgc6m5pNl/05aLdDYbJdRa69kFQAWx128Yv3WU05AuPUf6ILw5QIW9X
         /2BPqyAlZVMhk9NlWihHWIZc/L+as1ikUsizw9/1uc9o65kOd0hpmuhljHaPsSOroUEH
         yr/tSFRlucUAnz6xqydACMkg92BCORGe7cTmgueWS5wHisfphiYOzi9YChegXY5BHyla
         dCPSwRYGpTtnEnRxaJxROq8HDO3oeWDRe53lY7s86GFn0rLAtvIQN13GddfaXvrjQUC9
         20CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332588; x=1797937388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EJyWDGNYdo7cgULd+I1Yh/74h+GmRmW1ywJZmFliQO8=;
        b=p8x6/dVnlYne9jztQ602k+wd7OPmSvRcmr5BaHzoTpR3JPMXG0GWHkNoeA6MpFVYuD
         zVLw/cfPPds7vFBYt+4XYE/YftjttIohr3nbsU9Yg/fjSVdeLfvnP1slFhfJ9jn+E/VH
         jUxmuCyYfQuhDbLePEYZWZa7XYxsvskIrQYeCpqPjtqYdb2ipWFBMqm/Iu4mBl/TpW4N
         131/SUmgClTI62hbsp9ehb69hUn8ou/70Ez26uo05anEAmt0AlbmTyJ5Z2EsSVbs8cJb
         uEVEEeo+yuDMSmeXHTithw8QOgs2oankK1vliSs8w/F+9hzH9PfutekLpdK16Cov9los
         ERxg==
X-Forwarded-Encrypted: i=1; AL+hErGgTYzRNEpw6yG6ZCJFAQxsuGjRKMwSJokBsFWNuJxIYpyKUAxjDp1QVywgWo9qUm836/F/9Wc0Sw==@kvack.org
X-Gm-Message-State: AB4q+uHxTvCBz//u37CXeHhC9QsUOVGdrhfA/GoepIo5emgZFF19xZIR
	v4QZ1mciIykEYNDk14uV41LiHw8KrPj5V1GVsMEM/hBfzRZxFtUm+lRhq3N/D+ksUtfhCGYDMrB
	QBgnYcMqUJ0NPmw8A9gDfQj5Ob5dbKC8=
X-Gm-Gg: AZFdTZc+2HDfmw37UFBk8h7n3qMjs6Vl/o4Wms1rSY3VrdCZ5OzhepTWs3vIFhcUEDA
	q13ftcthvVihh+/jCAuCNAfFjXU0mMOPP3rwc91ai+ANdIgxcMzBU6M0fwNiZvUgzJY0WOTMR53
	UOwTm/brPQx2jN9wNND9faRM37JjA3Hmk31ln8G30+IqBEgj/xaYGfWYg7B3Tgq8SBQOV9qMP9Z
	TA3rZ0WgIJUHLvc56hoV+IFAdN2ZjAMtxk0rsjhDuXiplX5pUt4KKsSzZc2cImQekYO1tO2bXpy
	vRB3DI7tnSliiSedtUkMay6MoLnACnygTC4exGymygnyy5IMOvOw44INgQFBQG++UTc3OQzz3JZ
	fvvpGOBQpUuKiuLmkrJA6DDyCvqbzTXveA6LlY5WAr58Y0DTVX4TNuiPHdQXVnriQN+ajvg6cIB
	xrDjRWxFnOO+D2cYDyyUBrHQw3sJZcudRv44rwvSqlQgUE6P19STMqSxnb59PH3lbqrMJa9LwCs
	we6rtytjpJYrgG5LiIIDilUULwOScT4+CH8XKj2IrUdZkF85x9PE9/yKU1CHvmR6WhxE3+h
X-Received: by 2002:a05:6512:33cf:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c53f0681c7mr741004e87.2.1797332587407; Tue, 15 Dec 2026
 03:03:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112185748.8877-1-da.gomez@kernel.org>
In-Reply-To: <20261112185748.8877-1-da.gomez@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 12:02:54 +0100
X-Gm-Features: Aa3M54p91cuFJCKdRicSGXRWBPhGbXfTxItnC5SQpKqQBEHjSbjvitupSgvIOcw
Message-ID: <CANiq72=ZEva_UN6-1Yoi50i-g4=Db2Tfdwj3d3zWoTqHbH-v5w@mail.gmail.com>
Subject: Re: [GIT PULL] Rust XArray for v7.5
To: Daniel Gomez <da.gomez@kernel.org>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Julia Lawall <Julia.Lawall@inria.fr>, 
	Corinn Tiffany <corinn.tiffany@inria.fr>, "Liam R. Howlett" <liam@infradead.org>, 
	Philipp Stanner <pstanner@redhat.com>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Samsung GOST <gost.dev@samsung.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: A8E9318000E
X-Stat-Signature: n8bc1dhm7bmtja1siejhmcz8bawfx8at
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797332589-478256
X-HE-Meta: U2FsdGVkX18LZvADn/tL7lRuHwCsRzACSZJOC3lo1SndhnAzIjGV4v7X+yH7dBrFUA+XqsSJa3v6QRba7+JKORQzLkIWvcAMRe9RTxBviMVHzN6fwibw3LiLCiZDL1hPJJ6tEGtcl47aZFc993f1HYPHRZxXoAKZb3WyiI2ZUJpuL69QhzMeBKiaGA2k8lOvVHAt9jKjigWTmC3Q9yZLZzWqrI3CnQdIlRaol3/a0km4xKUMjnuzGNgYLruSv+FCtvJx0zFuY46UgTZ+q2hRCWzJQ2n3y7pxNCkRTPR5fkE48HreKCqS66lLktKLZrU5Cqz/USnj6P5zRPVdoBI/+5UYGak8XP6fnv8NZMBDR6xNyTaZhafJYtJWymNfp13au71kKmglSnoK3UC1rQombEMuWWh3A5zQmkJsxAtKXtyvR/ulBnAU6uoPxBp2J49caSJPF2WMK2EQNYpbjRQTfsjhbJqXH6hnfb7ZhMqHiA7ml/Fu7cy/LzkWa/1/xXOLhWAYQEs8zyLPv2c4O+NNlPLerG4uwAEXOjgAYFm03O4qqpSj2GBh6vRBghP29DyWx/LNSpobwGkdimFrY/czEfHWE+/ku7uKs/jCGiLc0v4QbauuVNoJCCRcIHCcUZr9gZV24jhRVIb/vvRWy6vHiLVC9r7uUHq666yiJdKVyz+QtGS8cx/XGPOBCR+TP/r0K1AVlcPH0u3S/VT+Esx87fqAUxiWCc23WdRK2XzXdCbjSKaZBts7FxTRWJrgyMS/J8oxXSNxr9iGTiCdHE4scr+BLpynz/uycqwJSAU7q+zeOga+LmjBjrkOgsCGPjF7JdDnzo7GWbXaMDfrJ0Lb49b2jJi1i7wOg8Bpd13pwVPIKWtf0qxAWaP2tTuY6s0CaYxMRGFpJjKjdNEqlcWKAAMbOU/gXZX+zVW5GAbbFLD+fathIDcDxyKBPxNWZ1JVWLvU4vH7//sFrgiNeEQ
 TigHxa7f
 RvCMu6MZz/48vgfpKnwkzEkLYkR9XTKZEgqDlU67jOOG3MkvRW5pIFlP1PDS1NckmVfhHMIoOCBlmxPSNjNQOw9+4QO9U9q38RGSqiG7G1YBdL8LQCbJpvOZjts18jKQ7YeLu7iQsa36u5s+uIXB2WJM3QMu+ejHNSaogAPHIfSs0AVyTOdiP6lQ6khKFKlPYR3PEBawhwGYHvAoeAwe4SliBY5uDCOIrKE3WfI5srPuiguELYfrSvAGbyQcXMlF4pzKItx9dVMghO+kXYN3f+Ug8SHVjSm5Y6Szti5Ra38cBvL51M5hRqpMVVob9f1MvC3foWOnHIAk7VVDnSTe3rsmpUbOMTrk6enX1JVPbHZZOzyjmwkhBQeWe1fBqdTF8douiVu2ni0P2nQtQQboH9MNsGUmo2yAJavf/iw8eDoF68SrtV2swqXgMz8G2YpvPGafPTJGj8AGrPCYBPqy8vnjKcSpVNsmvpIULhFNEWvaiD3rQ13qsA5vIGuDLukO6h+9LBCxTrcEfPd3IgkAOKypbaYGccgIeTrLp0DMqzpQF7wSSDQ9WFzU5EHe4UBervzl0Y3YrHiktg4uFX/L2yBduCevXPHPNWmEHgZy09QYCRFn+gOmJvwJLzyHQu7IRxLptTi9Q5JUHWjAnFInh/69Q1dSwDnrq8EeOFvLFIIVFwXo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 12, 2026 at 7:58=E2=80=AFPM Daniel Gomez <da.gomez@kernel.org> =
wrote:
>
> Hi Matthew,
>
> As mentioned in [1], this replaces the earlier v7.4 PULL, which missed
> the merge window. This PR is rebased onto v7.4-rc2 (no changes), for the
> next merge window (v7.5). It has been in linux-next since next-20261102.
>
> Could you let me know by v7.4-rc5 whether you can pick it up?
>
> [1] https://lore.kernel.org/all/20261030101626.0-da.gomez@kernel.org/
>
> Thanks
>
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   git://git.kernel.org/pub/scm/linux/kernel/git/da.gomez/linux.git tags/r=
xarray-v7.5
>
> for you to fetch changes up to 29f1617aa1dbd0803736403cd63c4965873fa621:
>
>   rust: rxarray: add rust xarray support (2026-11-12 10:14:36 +0100)

Merged into `rust-next` -- thanks!

Cheers,
Miguel

