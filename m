Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3ADFD606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 18:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uoNHC196
Received: by kanga.kvack.org (Postfix)
	id 04F826B00EF; Sat, 12 Dec 2026 13:29:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 026926B05B3; Sat, 12 Dec 2026 13:29:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E2FD96B05B5; Sat, 12 Dec 2026 13:29:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A80FA6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 13:29:04 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E189EA8A28
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:29:03 +0000 (UTC)
X-FDA: 85536167766.02.0743B6A
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	by imf03.hostedemail.com (Postfix) with ESMTP id 105F82000C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:29:01 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uoNHC196;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797100142;
	b=jCKUClUxG6CgqglDPWKbobQMJ28obvxXpPIkjadLMEm6X74jIuXruL86WcxTtcpXdb6tWf
	2ncHn02AJZjwVNwXfKvSGg4BVZ7BW5ucimj12AwaHuosk5Tsv8SdvntLWCIilUrjrCuEjx
	7IthRJ9RiL8ox8cxM842Kp4jq1Op8CM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797100142;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oY1SnAbunp9NpjAycjodgaOIJWTPPt0twZvhh6qYCKo=;
	b=yWIEAhrrzGY0LvIgM7B7rt/u4nafbg87RFmlOXIkpZ2Q2Mm54RnkSeRu5WBu7lDh6YKpiS
	LOOpxj1dkXiiJotK64ZrpSAOUv76kB90XiSO4IzV+eSpm6R8uE9wZPleTMv2WVSWGIi8YH
	kuYMEAxlc59x53HincUpbzGVzFKNois=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uoNHC196;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-49412eb1474so1122852f8f.3
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797100140; x=1797704940; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oY1SnAbunp9NpjAycjodgaOIJWTPPt0twZvhh6qYCKo=;
        b=uoNHC196NNZh8kc4cELjHK58h0Xdbj43gV0Nffhzp8PkIulKSnuJLX2lVAqbAsTaYK
         mvT/YdhKrs09+L7IjkF4x+enxXcxsmzzv337pv6W7qre+m/LsQu1Qo3GqcGKuoOetBwo
         QmFIeiP4wJOboXXjzwgimaxUhNUqS/B9d8ZEvPUIhvoRvvtKf1VA+qYOjFK03gJxSJo3
         T3sqsMUIEDNwY37mOMeRfMCfR1QEzWmcX1BNok86bUTQDNfXHiqM1m0w9Hn96lZEmHvB
         0HKvCzx8LC9wRyt7UAT4Qcvk4iJCSBTlTKOC25M8iRrIiqF57ZIxtUNBvUeyi8uZ4WFU
         l6VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797100140; x=1797704940;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oY1SnAbunp9NpjAycjodgaOIJWTPPt0twZvhh6qYCKo=;
        b=OH22mDbUSzU/18Y2kel1cfgQqjcApZ555nchrI5nmliVvdvSI5cP845GnBQi+XvMSW
         M8i+3VxgaUCiqd+LVt7KN3XugegAMETRiPvMcZqj62LWWejoUv1yaK1TMzKQ5+93mnDs
         s4zwe9IWxCE3aPnFBw1sFuyR5aQzvmFcP3Tc4it9OIuCfjRvPV9yIhHHqf3Vpebk3kl9
         gBEJjEOS8+Fkmy7CUhaLGyFMrYYeNFfr6znceI+LcEBSdDxgfGGrTOJujGBN51DEMqc5
         PQEgdLvTxF+UKKK/91suQt53XqkTd3HZUrN51nITBbNc4GQEPhWk6+BPDrFmssQ3R88k
         cT6A==
X-Forwarded-Encrypted: i=1; AL+hErF3h5EC8ba4zhKQGEzb+LiFB4ilOmqYr7UrWQ3EYqWmhIPZ3weyiHtJdBXNbVkuOLlCGRFvV07MVg==@kvack.org
X-Gm-Message-State: AB4q+uFEn3KH+E4nR9iOUDiXFFyMPfBwBBqfWcXiRyTwRs2DNZDaqdVD
	F6Z9rKfeizfM6tCwWnleR4mRMpvmrMiwzBBnhvTIgboJT2dEwrz+bG6Z
X-Gm-Gg: AZFdTZedCV3wB+w/+cFLR/g5AfRxALpBhZ3bDq6enVI+oOQrZhbKRGmDl8k2zrbOcLS
	oN8rvLSZR58dIpo+RdCLD42Uc3SyVbzeMTqAZ9oWguuqSS7hogxCkX2vdA7vH2zOao5vfCMU59E
	J/BgGKcDmdFvQ6Wai2jJACbG+xvxgQ9NSNhxsgVs7Q0sXLocQ25rCn/+kA/rEyK/hvbEQ+qbgGT
	hXWRprz+CL1gU/v9VoGpgC4G1oulpTUyK09HQGJn7dgytwHRX3noOlvsi+foN+h6BU0XD7kWN4+
	309CD4OHctJ624LTzc0B57GZx0RnXx0Eaha6agxzO1qwu4d9DKwwpFumkg6ce7Ak46bWa0g2+nA
	xtjZl3Z12iem1RvmlJouvfUqFYcGukif2KcJn4NqU/J4lGhyf3AZQ6dpWAfJnJS6NrY9+57pzEI
	0V+pYnc/VpBg3vqaiWFLVx3QxldQAbcoxH8wIQSPRQiTehz/FKv25cr3Wa0899wJkDD4xvYwURE
	nv4tmyXbyh2ex+Xt5f4CDc2XE027PachJ4Or1gkouWVVCyBi70kTapgKPF0IuPpnQ9YRqioZh0+
	KcpeGMbjPCtdfZaXAkIbkHfmmJYzlP0rO1wTqSCNd9zePnPM516D6BbTalCcccWuXA==
X-Received: by 2002:a05:6000:45ca:b0:4e4:760f:5bac with SMTP id ffacd0b85a97d-4e4e5d305a4mr2421479f8f.43.1797100139532;
        Sat, 12 Dec 2026 10:28:59 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290baa3sm13469199f8f.46.2026.12.12.10.28.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:28:59 -0800 (PST)
Date: Sat, 12 Dec 2026 18:28:58 +0000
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
Message-ID: <20261212182858.6aec2fb8@pumpkin>
In-Reply-To: <20261212102422.3cbc31cc@pumpkin>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
	<20261210134202.1595683-2-nysal@linux.ibm.com>
	<sashiko-outbox-263549@kernel.org>
	<7eb47b74-a2ba-47ad-a092-6eba4c99b330@kernel.org>
	<20261212102422.3cbc31cc@pumpkin>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 3abqwjoah4oi6bmw7phwhkzto13ay5is
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 105F82000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1797100141-169613
X-HE-Meta: U2FsdGVkX194SSvfxaO/IrI1TZMcrR57XU/5Qg5/uyVd2WL1so/eWNohHcebiEdj1GObLoyQeY6NGzVB0tnW8umrzmiIofnV6byHmfuvoWXEpQgQlnzlsZEjkwqcMKJ5617HKsJEIYQOiRgldW7TMJ+3lTlC6VB2z53YuAGQc5JFPKGGjEvUvo8uERIYX7ScUtSV0oBOb1zoWKw1ZAltq+Yh3h93xcKfA447aDqvYSX4PzbZJFDkLoGi2SBy11enByAU8yo6iJUOPXCGvzqns7TC51cOI5DMcnv4DMW70fI7E415fZefoJjtlSRWNslmHrgANPGBvIKCu6iFQ2w98wdcCs4DTCGcy/ynMYRPWHmecCgv8lqylOys5ucX01DCneATNfLzIYiZBb8/EqoPnZDvGQNsSfsnG61zLsM4+XgEFrI/cUULaMD2rco/qleG8zjCB0tBzLT64NSIOLIMqtJWDEjRdeFhuyB+N468AXunYpYVpRPXk1fvcqoUwd/yeJjEc/eT0tQ9uCMlLY1buEV/ZTXUSG2n0UeKD+fVSP/PsPvXDZaSqmJup8HPQ9U9D9e683IcBpfdwVNjyNJ3gw91E4Uk6l3KzXWhZ5U5F0JRyb1ap0GLNC+AkjBxcbGVBjRYjFPTqxYciuUn2eEhUN8aktEgOd4dfQpoDoWUc4tisfOOjXP3qbwZJyadoLGBuD8A6C3/+X1WwyHFpQY3JPGQtuAuPeZE4XoLukhXQXCPt35jIGZc1r8wtHSgqOr1HP9gKniCG2f9AUZSaz9x2pqajviAn+4naT+YXgBUOe1lsDeLC3NyVW2DaRQLhklTCA8vd9saxZtYMSAKCUrTd3+NhjkAhTriKarnwTZaoVByKNqmC7WiuY/doFToDlUhCdwUYLyPZhsx51TvZJzrIe5qxwPLGdXhThmuHPMIPDLvRLuxo6FVlhp1huWjBBLSe+fxQpEyDSsqXF5JN/r
 3Af/E0YK
 LtBHv85qk+n96YgTtS2YCwqiWL1ProWx0xnnHVfvmQORwJPaXpvU+f89esPTFmeos/kWfY2uRP/U3fM9eCc9PzDOUmL0yV40R3fY91mUEnxzUsAPd7GZC+JCmJb11Wu/ujclQAPkodfSx+HTWxsGQV24xL3ds+jewVoGRfPHnioBy/rRgZo7+k/1GcloGX4iNDl0IiSEs0LulfszHj+JXBq5RA0Ao5jJ2FTfjdqpIEAEIcCnIKOzeIEY5ekdkmwTYJ9eeXiw5caDQ1Unjo9gBOBSxoU9bNyU9ElJf+8ZSM6WDM2PeUpplNmIqywONOUPF+i0LF/v3fh1NWQUGhOP3I5KQg/ZHn4UxtjFTuqUIamfWM1hxlnuaEnz55cABXyfErVGxzqoKqn/FbfQ+91jxot9L8vX3LaAvQg5bytBq2shI74dp01OLue5fi62y9Db67N/HBeGldpGBD1wpsh/Nvdt+T0ysHPbRezDo+mhYumBHPo8KRsW7m7U427pbif9yCuDdOmZIUJcg28iUnosdAy1lqV0+uFgpg5azWSqBIt+Jyf+j46GH2COssMOFPn7Lk0P8XJw8mA6W/j61BEtFWG2gz8b3msX1ogicx8aFpPApunQ1CfCbU26nHW1Ea3qVtqC2B02wdYJJIKerOqdzx6UGxFmz2fYrbaPCFYFysIV6YThFc8C8wsy/55LGA87Btyg6fICnrJ2SxxLOpUwMZsStji/g03fjYi6fyvoj9dPhSZE7rYdmL3NUFLHf/mHi9dYj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 10:24:22 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> On Sat, 12 Dec 2026 10:51:10 +0100
> "Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:
>=20
> > Le 11/12/2026 =C3=A0 14:44, sashiko-bot@kernel.org a =C3=A9crit=C2=A0: =
=20
> > >> @@ -163,12 +164,14 @@ config POWER8_CPU
> > >>   	select ARCH_HAS_FAST_MULTIPLIER
> > >>   	select PPC_64S_HASH_MMU
> > >>   	select PPC_HAS_LBARX_LHARX
> > >> +	select PPC_HAS_LQARX
> > >>  =20
> > >>   config POWER9_CPU
> > >>   	bool "POWER9"
> > >>   	depends on PPC_BOOK3S_64
> > >>   	select ARCH_HAS_FAST_MULTIPLIER
> > >>   	select PPC_HAS_LBARX_LHARX
> > >> +	select PPC_HAS_LQARX   =20
> > >=20
> > > [Severity: High]
> > > Will unconditionally selecting PPC_HAS_LQARX on POWER9_CPU and
> > > POWERPC64_CPU crash Microwatt systems during boot?
> > >=20
> > > microwatt_defconfig enables POWER9_CPU, CPU_LITTLE_ENDIAN, and
> > > PPC_MICROWATT, while Microwatt lacks the quadword-load-store feature
> > > (omitted from arch/powerpc/boot/dts/microwatt.dts) and does not imple=
ment
> > > lqarx or stqcx. instructions.   =20
> >=20
> > This is wrong.
> >=20
> > Microwatt _has_ lqarx and stqcx, see=20
> > https://github.com/OpenPOWERFoundation/microwatt/commit/4b2c23703c =20
>=20
> That (effectively) splits the opcode into two u-ops that get executed
> separately.
> I think that means that there are two separate 64bit bus operations
> done for the two halves.
> So neither lq nor stq are likely to be atomic w.r.t other cpu (etc).
> lqarx and stqrx can still be ok; a torn read might be problematic, and the
> first store would have to check the flag without clearing it.

Thinking more, I think the stores have to be done together (ie without
it being possible for the cache line to be stolen in the middle).
I didn't see a big comment about that, or anything obvious in the vdhl
(the commit didn't seem to contain anything major after replicating the
opcode in the pipeline).
The vhdl is tracking the arx/qcx flag, so I presume it acts on it later.

There is also a carefully documented bug in lq on LE.
While 'lq r10,0(r10)' is illegal, 'lq r10,0(r11)' is supposed to work
(that is the comments in the vhdl even say it should work).
But if r11 is 4k*n - 8 (in 64bit mode) then either of the two memory
reads can fault, so you have to read to r10 (high) before r11 (low)
so addr+8 has to be read first - which it doesn't do.
Instead it faults 8 byte aligned lq as invalid in LE (for any registers).
(lqarx requires 16 bytes alignment, I doubt it is possible to invalidate
the TLB between the reads).

(yes I can write vhdl...)

David

>=20
> OTOH if the cpu are never SMP it may not matter.
> (That may be true if the VHDL is intended for a low-spec cpu
> embedded in an fpga.)
>=20
> I didn't look at any release schedule - there might be implementations
> based on the 'code' before the above commit.
>=20
> David
>=20
> >=20
> > Christophe
> >  =20
> > >=20
> > > With system_has_cmpxchg128() hardcoded to 1, kmem_cache_open() sets
> > > __CMPXCHG_DOUBLE and SLUB executes lqarx via arch_cmpxchg128() during
> > > boot, triggering an unrecoverable kernel-mode Program Check exception
> > > because emulate_instruction() rejects kernel-mode traps.
> > >=20
> > > Checking a runtime CPU_FTR bit populated from quadword-load-store in
> > > dt_cpu_ftrs.c and POWER8+ cpu_specs in system_has_cmpxchg128(), or
> > > excluding PPC_MICROWATT from PPC_HAS_LQARX, would avoid this regressi=
on.
> > >    =20
> >  =20
>=20


