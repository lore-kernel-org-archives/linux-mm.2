Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E5A8606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bcttdw1G
Received: by kanga.kvack.org (Postfix)
	id 316D76B05B8; Thu,  3 Dec 2026 09:19:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C6E06B05BA; Thu,  3 Dec 2026 09:19:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1DD856B05BB; Thu,  3 Dec 2026 09:19:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B041D6B05B8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:19:35 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BD031120700
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:19:34 +0000 (UTC)
X-FDA: 85502879868.30.4C61020
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 37508C000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:19:33 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Bcttdw1G;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796307573;
	b=09UZdGVwHnXbUyYqVsVnu143eoks2h3ywvdU9Lg+GJaGPmOz/IRX/DjElUf7oPDsGpBLgR
	lnMk/3xwBfADW7muMTLYCpFdeEROpHc6J8Uv/diE7gNfKuo4XM1Pi36SoJCf7L2vzqZJJU
	0AOsYZgrgcirXtHOqK7f59+GGzNGYq8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307573;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q8ZyLAJJwE3SYyR7UivtH64AwYlKU1C1Fld57nIkNPw=;
	b=46ChD1fFthefGOOwbDGU9KRZj8vHPA5p4LjGBYbCb6UUgxJmn0dqeZRwPDHi7y2C5OWmu3
	55N0bJAYsRD45wvoOu5rbymtmGOdbwBU3WGv/rReWGMGUOsEEprWbG9JpUoUMYE5XqzzR/
	lVZprG+MmJh5LZMpsmoTnbKQxYwYH/M=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Bcttdw1G;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8E908605E8;
	Thu,  3 Dec 2026 14:19:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6FD21F0089A;
	Thu,  3 Dec 2026 14:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307571;
	bh=Q8ZyLAJJwE3SYyR7UivtH64AwYlKU1C1Fld57nIkNPw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Bcttdw1GuJ86IO/iyRmPwnYjw8mJuWcsSvgggrLbUV1xWB+OgL8wcteL6oWlc6PCt
	 1ZpfeMzq54XodD8M9qa79yhBs8S+PFU6/0zYXE7uPOTRZfBoAY4jjCZSVrM1xhBF0e
	 nscmHMykDNE1b3sr+gJC28/OvjosAWEqYEYs+P9glMDEl3GCEjhePAyVPY2iSb25Y7
	 4zbv6Mp51z88bwFrIa/htVy3F7az3XzPou9UdaqS5n6sdGlVIjUIaYYz/pivw2AxB5
	 eWV+xcj1j51/B7pYbZe4UFa5tBZ3hlb2IeqsqYEYsXUDOo82ZH2Arg2fFFxSg3n0xr
	 OCasuU2W13SCA==
Message-ID: <sashiko-outbox-247947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 03/10] riscv: add common primitives for preemptible
 this_cpu operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunhui Cui" <cuiyunhui@bytedance.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, david.laight.linux@gmail.com, jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, nathan@kernel.org, nick.desaulniers+lkml@gma
 il.com, 
 morbo@google.com, justinstitt@google.com, qingfang.deng@siflower.com.cn, linux-mm@kvack.org, bpf@vger.kernel.org
In-Reply-To: <20261203135328.32990-4-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
 <20261203135328.32990-4-cuiyunhui@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 14:19:29 +0000
X-Rspam-User:
X-Stat-Signature: wf5mys4bimys1w6u531eqsp5gdmqmja4
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 37508C000C
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796307573-159026
X-HE-Meta: U2FsdGVkX1/9PUtezz+oLLO79SDfHIeeFu5pWl3BN9OwIHX6xmQZgchZg0nnGNt304kD4/m5K8i9Ih526FNhnk6BNVFD1ac8rwDXS1Rcf29ZD/TdMPUao2JYj4GmSDG/SRJ6J4OWXU5MXvP165ro4fsiIti9YpgYD3hyGKhP0A9hmzspuEGgm1JcPh2u0k8QGp1Uy+a9L++l7hX9lkaI7MkxtEdVxkNHPYAM5aRbVC3EaezxH6LW8kEwfodEzFBiwAEHumUb2u6y0lg34LSV0MJNpPRgO+BaCUuoVoVRRXzrkLupxFmwfnxjExmzC2gnQ0bANXCLBkl8isP79km3WiUdZGC10NmAVmto8a3GdFQArHrxOVo3lQaI+LF9cOSarrgFUlANKUAvoMJOWkq3yAJ6ewqicynjD8XgFPB5qnmt4pMLxHZmaoL6L2RvcSlgc6FgmAyidZ45hNBvjZ9iQ5pBLsYkXJ7TVCMzbmGBOtgkh8SFALN0F8dh9mQjJPiGP28LKxC70dNAxwGjL13avswtSNpowgmPdqOY6ESem7+uhsyOtNumSzPRRwokN4livfWZlwMNSSWZCCUgm81amEuxo9/xS0q9euaeSYtK8rIBO8g1RbXzdhN4R8LTXjQKQGf3SzMJxtXXCRtfPO2/fNI3aF4mNaLgVD7Tg96QUGvaeLOd/RIo4H4cHY8HcIsiVJVnn3dvoEWp1kezr3FjK7jyha28zwFoM+z87YwPx/wRjUA5y1yN53v36Lw0MUCmsMWQgka2z/666Snvyrn2LifQL3NUXeCnSrBCOJvFpX0mYcI7DIgRw74b4paMgeVX+aAG/QsAKWEL0cktTcOkSwH8D3lsNHciz3drJQ34vH7EhOnja/+85LVyA94vR94WIaHWYzMnngsfsmyytqbQzqbY3uqJxE2/owTVNQNeMS226ZvO4pYCJTgVwt5fnBVgW0mdkVJdL1jj2zFFoSx
 9uH4cvN3
 MRXjwYxWs3Wa5O4wYdcTkyagWr6127YZrqle3Z+yc8N+ldYTMKDZ0yFfeI+dmk4bZFSK7q9ST918ZudOOu8gjdT9n8F2f1F/G/TmCAPTZvYwks45XZh/oC6FS8z0b8mH8EPnErX+maEzRJjVB4298kTB4FJ0/S/hPEA1+uuHObwi4SziANBfVCweK97V8aWddsSn6c1MzHbzCUDpvDnWIL3UyCWtZDHQAFFm2utumHoRmc2Xm65pFpVjy+OOzy5hyi3ht0SErCTox0/hdNMZOxtu1AiH3PRBKUBFAkNw+gQyEVpmMtvyvTv5wkcjuo7qjTC1IjYoptW7Ibhric1QYCHMtvGuelocG1QGEhXM/SX2KXljMZwgEdfymlfnSttqgstZFgQeZAan13pEW93EhYZIkUmwSOEbcC5MwXRw79uwSjugTIP0dYAW7KjYMGBfeaf2Z8eV7jb1t+2NpByZjMYC287IFg7gxGYjA9S+cMpxeRy6w/d84R6sMNDrlB3Rpn7GdAnMgT4Mca8rkjut0rfsajVjvOnYgEM6sFDhM5p0Xu2JvfGB783EJeEGAddUpihr5CwjIIbZbpORlr//szsv78ULC+WdXUU2RD18Yltb4WCloL11RkNDRnuCTFbxn9nGq6FrKqkJeoxDHRHi7ZPWOHfdsGsedzZBfKj5EV4q9e/ue9Ipbwx0mvyXLsWxfGMaBgnTKQQO4SifVgondRamUcjtW8S6I0qgPYGCifaSNxKQMNB7L9+SAucjtevhqQNczVkL/VbifCheprXK3Bk6aLEPGHyDCx+gINsmwcUP4tuYD17IejkBbVBuPNGLfK9WoiaUctT8G+3PtGtZVwEdsCGXkN7w+dFDc1rdu/uKvhoxFd8hCroEQ8uKNRxG84Gb3IQke69Du3jCCjAepWntl/yyCQgkht10r3TWNObHcmb0eYSXPq4uTibv0DqHHE2sJ8wPet28iaPBAQZOg2BM9AMGi
 EgNCANmn
 QIcW2mBycAYkFUUutyLJkQ==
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
- [Low] riscv: shadowed __ti, __off, and __addr in
  __PERCPU_8_16_OP_CASE()
--

commit cdee8dcf95e6f5bcb812df1069a67587cc2904b5
Author: Yunhui Cui <cuiyunhui@bytedance.com>

riscv: add common primitives for preemptible this_cpu operations

This commit adds shared macro primitives in asm/percpu.h for preemptible
per-CPU AMO and 8/16-bit LR/SC read-modify-write operations.

Link: https://lore.kernel.org/r/20261112120928.24145d44@pumpkin

> diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/per=
cpu.h
> index 3cd60ef18815e..a5ceedc934b54 100644
> --- a/arch/riscv/include/asm/percpu.h
> +++ b/arch/riscv/include/asm/percpu.h

[ ... ]

> @@ -55,6 +58,134 @@
>  #define __PCPU_GPRS_END(gprs)						\
>  	"sh zero, " gprs "\n"
> =20
> +#define __PCPU_OP_CONTEXT()						\
> +	struct thread_info *__ti =3D (struct thread_info *)current;	\
> +	unsigned long __off, __addr

[ ... ]

> +#define __PERCPU_AMO(insn, isa, ret_arg, pcp_arg, val_arg)		\
> +do {									\
> +	__PCPU_OP_CONTEXT();						\

[ ... ]

> +#define __PERCPU_8_16_OP_CASE(name, sz, sfx, op)			\
> +static __always_inline unsigned long					\
> +__percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
> +{									\
> +	__PCPU_OP_CONTEXT();						\
> +	const u32 field_mask =3D PERCPU_8_16_GET_MASK(sz);		\
> +	const unsigned long shift =3D PERCPU_8_16_GET_SHIFT(pcp);		\
> +	const u32 mask =3D field_mask << shift;				\
> +	const u32 val_trunc =3D val & field_mask;				\
> +	void __percpu *pcp32 =3D PERCPU_8_16_GET_PCP32(pcp);		\
> +	u32 old, new, field;						\
> +									\
> +	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
> +	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
> +		u##sz tmp;						\
> +									\
> +		__PERCPU_AMO("amo" #name #sfx, "zabha",			\
> +			     tmp, pcp, (u##sz)val);			\

[Severity: Low]
Does calling __PERCPU_AMO() inside __PERCPU_8_16_OP_CASE() shadow __ti,
__off, and __addr?

Both __PERCPU_8_16_OP_CASE() and __PERCPU_AMO() expand
__PCPU_OP_CONTEXT(), redeclaring those locals in the Zabha branch.  Once
instantiated, this triggers -Wshadow on W=3D2 builds (failing with
CONFIG_WERROR=3Dy) in every file including asm/percpu.h.

Moving __PCPU_OP_CONTEXT() and the LR/SC-only locals after the Zabha
early-return branch would avoid the shadowing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203135328.3299=
0-1-cuiyunhui@bytedance.com?part=3D3

