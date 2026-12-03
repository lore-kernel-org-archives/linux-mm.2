Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 855F4606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bn3BLjGX
Received: by kanga.kvack.org (Postfix)
	id 8018F6B05B1; Thu,  3 Dec 2026 09:23:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D92B6B05C1; Thu,  3 Dec 2026 09:23:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 717606B05C2; Thu,  3 Dec 2026 09:23:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3CBAB6B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:23:45 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 330A01606E8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:23:44 +0000 (UTC)
X-FDA: 85502890368.22.04B9D0E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 915EE40006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:23:42 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bn3BLjGX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796307822;
	b=xoMIQHzVzfYvhl6I5U3pQ3eryMCnU+/M2J9yroqbDUa/YHHKs8ewtSR4TklwMY8kJuobRV
	T2eJKbZ2C4Jt/G2no7y0yviBdy/G9bin7uggJr4urbDofuoFmImPTvtq/wR9L/mLleBVzR
	5xOYiLtb9ew+2u5iyIn1aRavj+j9Wyk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307822;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I2q1255cZMmCC4sXzdG7ag/c1qyYGJNQz/0coal8svQ=;
	b=Lu9kn7CzIj1F3ZCTygRT2g6GPVzPeV8yXP9Wmq8wmg21MH5FgIYCc2p6KEEyDxziqmNlVz
	pC1y3AvTy8olheQMK14unhCFfsE+QKBqWEv2gt1Kj1cRo/tsoU5sKusMLKfnCTQ37dWws7
	nT92g/PokFRilzAUarArOKYyH2mbslI=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bn3BLjGX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0737F60E96;
	Thu,  3 Dec 2026 14:23:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 931FF1F00896;
	Thu,  3 Dec 2026 14:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307821;
	bh=I2q1255cZMmCC4sXzdG7ag/c1qyYGJNQz/0coal8svQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bn3BLjGXVbRayPyssbESNBiwuCeihdsx41zEnPrBX3W7lW3BhcCE9pjOnpusF2UVb
	 /fh5XUpBH//H1oAhnQxacqkXgUOJiqSf3Ps74gNZNFtmJMVD4vGRgDpLvdmg0POBly
	 PBOHq+QPTixcdmPchIqKZi2BI+dQUk6/7FKxOkv1lvJ9z4ygTGNLCCg917u5Q7lTih
	 PaB7ARZJ58GJhQXPd6+GCvcTNB667giY914oCrvC8bhBcf/d8yMtfIHKpwkIdEEQUz
	 cnwhMm/dAdq1FtEfkCPnU4Y/+hDLs5lGCZXP6DO9x/ddaR/LCSYmk6KuC/hfryOKXM
	 5OLNX+iZlPOeA==
Message-ID: <sashiko-outbox-247952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 04/10] riscv: implement preemptible this_cpu read
 and write operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunhui Cui" <cuiyunhui@bytedance.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, david.laight.linux@gmail.com, jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, nathan@kernel.org, nick.desaulniers+lkml@gma
 il.com, 
 morbo@google.com, justinstitt@google.com, qingfang.deng@siflower.com.cn, linux-mm@kvack.org, bpf@vger.kernel.org
In-Reply-To: <20261203135328.32990-5-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
 <20261203135328.32990-5-cuiyunhui@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 14:23:39 +0000
X-Stat-Signature: oszemcsfo9ojbaaas49qt5ii4kdugrb8
X-Rspamd-Queue-Id: 915EE40006
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796307822-906695
X-HE-Meta: U2FsdGVkX19SDvvDwW7j9Lo/FVOM32zSDvIivP+Tlus4zmA4pQT4OIMAK/KfLy03DMqB+fmoMxkm7NP2LXiZFpwYv9nm+4iwBsq2+PtZ/FUIL7nYSw/tzWU9rDa/XpIG8dyzOXVA7KVdyAzj9XzbysP0gBQ6hur9Emunt6hNzmBCISe/+/3OGroYEh2bkSn/yyNapL2djAAXYBkKp1B1IUDB+zItFr2A2EwSoKhcEb+XMgiqcQMyvLvyViYGdxk+N9nmts/tTIqk4TdteTXStaeB8NAnuYmuf1yB2MUz2eiug75MV558x4nu7AgFzTl+UAwxaTwFxjkXu0RRyHMh+4PAsXTX2O+VQ+lSet7XHuQLRmBeRGsEJaAmRJ27DnnQvZJssW3lmvnfd9asMmcGgO1PkdXNGz9P4lsmj9PJYVhpzsOe9lwADJ6QKNu/3rmboEAxGP+2za4Nw7h3qblKT3I9Z9XygdDscAf3gG+z13nbvbYpSMR8V6SHsG7rhBZlcBQyGil66aI075TnhGtPwIopVNl1rX9wvJNrGUjzu8r0ttmIXqCY0q+i9waZFoiyCa6Jwb9KNgO25MXR3nuDdQKzPRgN/stBJO2em134zxbWFFipeoeq6TOWSGDDgONzXnbHaHAgFOnHfbdgAx7cqEP+sc/8MZZtaN/h8kZAEJDy3JK3WziOB0cq4nVXxDt9MSkERSL6tt5OD/OMO0Csmdp1V5+zPSvvxRmYcHfXOIjzgBu1HylLwG3sIaY0piQJKWzbNJ+qxkB2k+TtMC2t2gsUgahBdK4HzQaYYoBhs80B6yjFarHVO1RrQs7fj1nkowwuCvXZhbBWEenr+Q7KX9czqlzq0HhO7duK/k4Zsbiw+LoI/gSo7JhZT8qoXKuSJ5ojvFUOBPnBGkaTnl4dOCuiGj7cPYyV7+Zv9VICe3+Now7LF5BVrzNdxXYBRs8qAZ4cfKnDmAEYs2aPnjV
 zWA32oip
 eVB5hyjJk7Vc6s0V0KCJV54YoUgjq5mEr30faX1AwQxj3bCCWP4pxxogtvdHuDskRpR2AH2LaowcWcS165VB4M6R0aT70fNz6B7LJqNhkkwNUU3GcxAni+Pyc3uvexaqalSSz/+iih9AXI/4O+qEgqulUzDpxDyk8GIzXYPjbTNikgsR8k7dXLocqglYfDGMR1GMMFvDP8Ot8cDGSHk20HfOSnP4L87YHDooZwmWjlyTI0FZhZ07YReTcZL4XseE1c7g4luBCdLlL39TnSNGqMRf7lDaXcQKOQbycROCpGCakNi4e9KLqqQkvvSBPI4PPfRLgclNsQoHAPeiWCpVpyJvlr3FTxvIUo3/qOG024n3LnnqebJrHA/8QA1TSDv3v4lscg2wcnX+Pcysd1P9rt9XZq5kDgk4YCLmXpSOCxpTOHYlY6Qk/UEBcuAwbG4UZt9HIkSsV+fHUkJ3FLm2I3uMpE0pGwnZ/P2QKDMBM2vXbsWhj2g3rUddLOU1SlcVKtNEjViR/CvyoPhC6Pa0lj2YRlvon07pgQTKBZaJA9950pexzlDh454ptnvhM7XtSZgn3FJcrdVS2kRP0BOZVOGY374OHegmnSnzx4NTzo0Ij8ZqUlV7leuQ1zQXyozihblIo9OvLC6/JqCh6yafrSCWss+i3NC7MFzIQtYD/24iUt+YrJyEQvmLswghz8VPkyH/xYlbMUemHINt4eOwSsDodLdEZMZuz9Yfj1hsHnpSEFWuF8k87wuq06KMreKH5eI9eW587fVSrAJKvJEOF2V5W5FNYHJBwO8dM3tth8mEhEFGBnZ/najjHqds/tzK9qxr4/LouV09YYnevEosGDO9zjMG6vLvEhciMjxrLbGti9TDaocnzhvCh0EwVnYv14UtdhtHTXAP8GDcEdlPZOHC5ggtF5nXtQNHy9XVveiX4JgtIC2NWDjI0KWpt+kKre7utXsMJNZiZdw1PN0syLbNySQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] riscv: missing __force casts in percpu read/write cause sparse
  warnings
--

commit 2b76c184196d497191f80e585d202ed8e0dcab37
Author: Yunhui Cui <cuiyunhui@bytedance.com>

riscv: implement preemptible this_cpu read and write operations

This commit implements preemptible RISC-V this_cpu_read_{1,2,4,8} and
this_cpu_write_{1,2,4,8} operations using the recoverable per-CPU
address handling instead of the generic fallbacks.

> diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/per=
cpu.h
> index a5ceedc934b54..cd88618889494 100644
> --- a/arch/riscv/include/asm/percpu.h
> +++ b/arch/riscv/include/asm/percpu.h
> @@ -176,7 +176,73 @@ __percpu_##name##_amo_case_##sz(void __percpu *pcp, =
unsigned long val)	\
>  	(TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);		\
>  })
> =20
[ ... ]
> +#define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
> +#define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
> +#define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
> +
> +#ifdef CONFIG_64BIT
> +#define this_cpu_read_8(pcp)	_pcp_wrap_return(__percpu_read_64, pcp)
> +#endif
> +
> +#define this_cpu_write_1(pcp, val)					\
> +	_pcp_wrap(__percpu_write_8, pcp, (unsigned long)(val))
> +#define this_cpu_write_2(pcp, val)					\
> +	_pcp_wrap(__percpu_write_16, pcp, (unsigned long)(val))
> +#define this_cpu_write_4(pcp, val)					\
> +	_pcp_wrap(__percpu_write_32, pcp, (unsigned long)(val))
> +
> +#ifdef CONFIG_64BIT
> +#define this_cpu_write_8(pcp, val)					\
> +	_pcp_wrap(__percpu_write_64, pcp, (unsigned long)(val))
> +#endif

[Severity: Low]
Do the casts in _pcp_wrap_return() and this_cpu_write_{1,2,4,8}() need
__force to avoid sparse warnings?

_pcp_wrap_return() casts the unsigned long from __percpu_read_*() to
TYPEOF_UNQUAL(*__pcp_ptr) without __force.  Under sparse, this warns on
address-space or __bitwise per-CPU variables, such as this_cpu_read()
on void __iomem * sswi_cpu_regs in aclint_sswi_ipi_clear().

Similarly, this_cpu_write_{1,2,4,8}() cast val to unsigned long without
__force, stripping address-space or __bitwise qualifiers under sparse.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203135328.3299=
0-1-cuiyunhui@bytedance.com?part=3D4

