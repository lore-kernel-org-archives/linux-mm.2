Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E9BE606A32D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 10:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TATMBhLD
Received: by kanga.kvack.org (Postfix)
	id 314C46B00EF; Sat, 12 Dec 2026 05:24:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C5DA6B05B1; Sat, 12 Dec 2026 05:24:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B4A46B05B2; Sat, 12 Dec 2026 05:24:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DC1456B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 05:24:32 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 55786120BB2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:24:32 +0000 (UTC)
X-FDA: 85534946784.15.EDF8B06
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	by imf25.hostedemail.com (Postfix) with ESMTP id 6E659A000A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:24:30 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TATMBhLD;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797071070;
	b=y+nkPrzMvlbbJvg163WN/VmGzxgPGCEs9RUNyi+gdA6GmYdYqQVp1iSrGpdcVQMWpN+0KW
	yg5GhAHZ5/WwTbCYJeXlEhZA5Jh46P4Hll/TRzZkWDIqDSfYx+TPYw6587RGyILXlVXutc
	VgIWPEDD3v4nYyE4Y5FdU0GNWXeoXE0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797071070;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4hYDgYXC1exBraC7LExANjehlyT+I5zWuC/1E74QvYs=;
	b=RHy9gwEkIEv+tGc3/Fb21dzxkxKcKmlbaYU5NQ9bi3glDVoJHpRPudn6r5fZ3gr0UGqsJf
	22v+jLmu4SrLvZqRpq+CuNhkjbiLU0CJe2WWjyUt46qy+I8Xb8w69e225nLzJq1evw6UCV
	pTJbdT2u7X6GdUSf+Q4Q0hHDxl77GNI=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TATMBhLD;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1098051f8f.0
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797071069; x=1797675869; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4hYDgYXC1exBraC7LExANjehlyT+I5zWuC/1E74QvYs=;
        b=TATMBhLDalQlE+O8TcBw25y8NSIG9hBCBs3SGOxsIZ1Tg+DZhU6b2t4Grv1QPA9+hu
         MHROdQ3QEvaHIPPIakkYX4RqF5h0mu5EZSH57o1QU4Z75RteVhqZyMCR2JJ+59kS2b87
         X1S+wkSNo4i422HQJeiG0tfiSG+ttFxuTY7kkevR+XAevLgkn0hOpMfcSSMrOWavF2ZE
         zAbfB2NzfuWlVVyiJPSgBsWzRQeZTaehgQVcwxREumQsqYnvnZU7NG2LK/fhOUdHWJI0
         H13EV6hfKKlA6Z7MPC33dFwuooNrtWfuWWZxgTlZ1bMKxypMSFQPoAuGm81l2C9WAhUZ
         dcFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071069; x=1797675869;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hYDgYXC1exBraC7LExANjehlyT+I5zWuC/1E74QvYs=;
        b=opFTs18S6RWv5ooQrnfvWqwsFu58NZo5mWj4IqJjY/Nc3W4N00DLg7ztYIS+UlZtmN
         AlwQAfAjfkwoKc3rEry3CbibScAGWfmoYZMRvWrlTkDQLT/iVySTb6Y4WTHc+eeNsXyf
         yyPYxXe5Qlb7yCQN4k0Ej+RIJTT3f6CG7rv0jaaswFhPY9aaOW5AUn5oyDED0x+OI8kU
         HJA5gXrzIzJHqLfwsdPqfaFqUQhuwCp5vqMUIq4B1d6W6ctHOGJ4ERy//fCdmw7a0RUo
         xvwh1sp5DMXEybbzwyq63JXBrYPcISUByu/qhT3L69wxGPJ+CpqFp3BQJEX/bRPbVchW
         7IfA==
X-Forwarded-Encrypted: i=1; AL+hErEF9T5O5BZljSDn5yiO4Unx4Gukzhu7Irmn+VVmTWtdIAyooKkRmgP/L7h6BqXbLP3rJor3HruAsw==@kvack.org
X-Gm-Message-State: APuU4Z8hZd+Bgn/JRbYtrUidjRKNpcZGSNz8lUyJ+/r4DQtA+NKWYufi
	K7b7ABsAhcakFVTUfhMlyTgFJuAWmEGwk+l+y66IENhJWEVXSJ2RBD/c
X-Gm-Gg: AZFdTZcP5aZ4XZrUwuKOpubCmXHfnkt5pem5Yf6V0GfOGHZ9Z21ZYexg12LrNDXIcx9
	c+1jfYTO3THoGH+mWlT0dFe79ETmAhxgRilTX3/C2mJhdZie3Kur2mq/yFu+WOe1cxtDAy5A7tv
	KFpqSmwt56GSrHNv0VlzHKI9H5ccjVPabQDqze/nxV4mm/bUQMHbeO36fzP4utqf0kZXAqRPhLU
	I/wsuPT0O3WNONZiMuQRggMl7Qjpm6/BFb9VGBd1sVehFxXtGK4d0jxZx3ZUL9ySpfvm2WueicE
	2wkWfsDs4ESRlzqjkQiXwEGSkkK4cs6ahIrtZJL+NOWBM6cNXDjp6H98khNPeDhBR5PQ0Gb96jM
	CmZPDCbZFE/PZEwY77tcbdZIzdYlLcqYm81ubJ+Gmo8L30+khd0QQH1wo5EeK1vgMh+8YP/MH9w
	2FeHqE/9sdoP6kqo3dzkDwp9MpxZNv2B++mAm+iteZ5GQCYo4lnBC0ZUuHLWkF8tzhKja5sEIqG
	vMaKRg8wCvG4Ms+fxmWaG0AVGpcS4NA28faugR+gx9yjEZ8YDAF9UxuQJGO/KJYaM6y3XUv1g/X
	dV22C/CKA5k1j864e9ejThDYDkGxYs6wDgPFQ/QkKbz1G+YbBcK6KfpOYNNo40p5Ww==
X-Received: by 2002:a05:600c:b90:b0:4bb:d8f0:2088 with SMTP id 5b1f17b1804b1-4bc3681ea4cmr13683105e9.4.1797071068495;
        Sat, 12 Dec 2026 02:24:28 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a178sm11685692f8f.22.2026.12.12.02.24.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:24:28 -0800 (PST)
Date: Sat, 12 Dec 2026 10:24:22 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, "Nysal Jan K.A." <nysal@linux.ibm.com>,
 Jeevitha Palanisamy <jeevitha@linux.ibm.com>, Samir Mulani
 <samir@linux.ibm.com>, linux-mm@kvack.org, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas
 Piggin <npiggin@gmail.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan Chancellor
 <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill
 Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Andrew
 Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Zi Yan <ziy@nvidia.com>, "Kiryl Shutsemau (Meta)"
 <kas@kernel.org>, Kevin Brodsky <kevin.brodsky@arm.com>, Usama Arif
 <usama.arif@linux.dev>
Subject: Re: [PATCH v2 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261212102422.3cbc31cc@pumpkin>
In-Reply-To: <7eb47b74-a2ba-47ad-a092-6eba4c99b330@kernel.org>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
	<20261210134202.1595683-2-nysal@linux.ibm.com>
	<sashiko-outbox-263549@kernel.org>
	<7eb47b74-a2ba-47ad-a092-6eba4c99b330@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: toi8gxqbmswnjy8b3i33njg37d39gfqq
X-Rspamd-Queue-Id: 6E659A000A
X-HE-Tag: 1797071070-827644
X-HE-Meta: U2FsdGVkX18e4mfKxSTbmRaJrPvt307mnBEiOXcZ+FdC3svnqnSKoGBIJKTQt0JSwpEcWNe7Sbo1XSh9yEhn9D+R5y4oJ+DpBg5RzPmXZUh6Y1J1KT4+QiyMHQru1vrbzVia4nuGWy8L/+GX/+THVod6+UWaxsfXTANc0owluDpajsHzE1len/gBEa8pHBMu2DAYGf6CzP78zoFMFe8cMCI2kB/IydFAvvyC7IAEYAh3leFf9fK33SfQSKUQUDbuUoP2a7JuGXUQNB9DlFVSmwohd+pvbjLo1eaZKX+yOJMaepkOopoVNlk8rCGoHYgEFyf7yamaYJz1CO7i/NHomthLmxYO0Id8VQk+kLYGAN5ebq7edh9T/1BWQd8ev9uqJ/CiGEd/PX6LXuydjy2GfaV/ZjH7IAhECo0nKi4+Hiap47+rAIb2uEqvD12b8k6FgpKyD2c9CfdtZ4HO/j2Elu69YHoeV0HH4fvLrCfGtrhX0KeJ4ACFyMhMJbo6zb8OncPsbhx84JyJ2oQG6PGZbEfEU1ChxczUwB1H8wOQu521m1bhNwuIirHHvmNdKQDncI33wGtKiNEkwF6VBjKZFfNM216R8DR/hfp3/xwkvaPUl9RE6eyjXXu95W2DAAekCdGQWU9mfDayiPR9JYNQ9AngkgQ04Eg4iBFoNQQl7lhC1QShcNyEisIY+vN6C77jgwM5LcamLmnrjrqMahEOoRT9pYrLlU60cftdrCjHBB7kVUD7+hz0J/+LCKMLX1tgEDXH9MRtm6Z4BC7jtT7YxBYY1y5HVXGIEIeVd/2uUpTprHz7W2JEWU112jRK4t5OPyG2tLOpYiPj7EY9KrhKUO60GvH1shM9xv/8ACawovZrmtE564jTfnUhSEe3YySJsA5s7+pyX6utUrUGW0QdkLOM/Y+NyuwW2q/0DplvZFaDl3pewPVBqqUT/V36RjMP+pFiJl4oGSyFu4T74+m
 4DACzum2
 yNQsOWbqbPRfYMJTWnUtHu0h+nAErz/uH9riNhuBGinbpdb20r3uXLvN58oPZa65kavGMvYlxzOzlc0AQFp/9SOVDRZMdxZP0y4W64Mrztpnk5Ty6cAa61PrgdRS5rNVha6sDKhQL+3PEObSo1LgBlEzRSZvWHejeD8swfZ8+TyHVTEBijXFDEEryBoZP5uwn2eiUCLdRucL2Zw38+z7d5WcvG/1Y6k8P9pb8+Blj7UthMtQ/8r+6FoXYpWQBQqyjua2CAWthS8Ji/BiOizB3RaPJPj02P+cQ9EC4ZveBqhhLZigFwaE+lkay/f21yAHUmB3KZ3PhW/Pv5sTa1Nl/OtGwqCLESLaHA5SDH1EbO/T7zs/GKfqL8pd6R/yl/7YeGkKps2QISTK7DEe/r74ICqHSBkbXH63oSo0KHTFnQ7wSedOM0IRAofR0sQowl5CmGdOcZRRkr2u9OlfcGbSkhPm/EuxAbl+cIrqE1kVGdKJyHgOApz4y/b25ZIhfffVxSwqrtQfi5T9YonPEY0M5RqSeiuCgbC75/40dJ5dNHPLFUeHWy6+d/Q3dCRFO4oMRrVPqkHx/nCtM9Mk9NcoUZ43m2oVP2Dj30BpSoZdr4nYLspqtjy6e2hYCX1U/EuLHGwv6r9WxSNJ7D05Exmh1NpZWNkG0M0LYpYh6V3goWTqisGVkfc/LK29jt3/3fWjdYZWKlFiOsaIKDZV1H0fp1pZmsvL+S41Vvxew3I0UrCh/NUk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 10:51:10 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 11/12/2026 =C3=A0 14:44, sashiko-bot@kernel.org a =C3=A9crit=C2=A0:
> >> @@ -163,12 +164,14 @@ config POWER8_CPU
> >>   	select ARCH_HAS_FAST_MULTIPLIER
> >>   	select PPC_64S_HASH_MMU
> >>   	select PPC_HAS_LBARX_LHARX
> >> +	select PPC_HAS_LQARX
> >>  =20
> >>   config POWER9_CPU
> >>   	bool "POWER9"
> >>   	depends on PPC_BOOK3S_64
> >>   	select ARCH_HAS_FAST_MULTIPLIER
> >>   	select PPC_HAS_LBARX_LHARX
> >> +	select PPC_HAS_LQARX =20
> >=20
> > [Severity: High]
> > Will unconditionally selecting PPC_HAS_LQARX on POWER9_CPU and
> > POWERPC64_CPU crash Microwatt systems during boot?
> >=20
> > microwatt_defconfig enables POWER9_CPU, CPU_LITTLE_ENDIAN, and
> > PPC_MICROWATT, while Microwatt lacks the quadword-load-store feature
> > (omitted from arch/powerpc/boot/dts/microwatt.dts) and does not impleme=
nt
> > lqarx or stqcx. instructions. =20
>=20
> This is wrong.
>=20
> Microwatt _has_ lqarx and stqcx, see=20
> https://github.com/OpenPOWERFoundation/microwatt/commit/4b2c23703c

That (effectively) splits the opcode into two u-ops that get executed
separately.
I think that means that there are two separate 64bit bus operations
done for the two halves.
So neither lq nor stq are likely to be atomic w.r.t other cpu (etc).
lqarx and stqrx can still be ok; a torn read might be problematic, and the
first store would have to check the flag without clearing it.

OTOH if the cpu are never SMP it may not matter.
(That may be true if the VHDL/verilog is intended for a low-spec cpu
embedded in an fpga.)

I didn't look at any release schedule - there might be implementations
based on the 'code' before the above commit.

David

>=20
> Christophe
>=20
> >=20
> > With system_has_cmpxchg128() hardcoded to 1, kmem_cache_open() sets
> > __CMPXCHG_DOUBLE and SLUB executes lqarx via arch_cmpxchg128() during
> > boot, triggering an unrecoverable kernel-mode Program Check exception
> > because emulate_instruction() rejects kernel-mode traps.
> >=20
> > Checking a runtime CPU_FTR bit populated from quadword-load-store in
> > dt_cpu_ftrs.c and POWER8+ cpu_specs in system_has_cmpxchg128(), or
> > excluding PPC_MICROWATT from PPC_HAS_LQARX, would avoid this regression.
> >  =20
>=20


