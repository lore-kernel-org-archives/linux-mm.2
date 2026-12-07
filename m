Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60393606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 03:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixnLCnmn
Received: by kanga.kvack.org (Postfix)
	id 794A86B05B0; Sun,  6 Dec 2026 22:13:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 76B8F6B05C2; Sun,  6 Dec 2026 22:13:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A8BE6B05C3; Sun,  6 Dec 2026 22:13:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 464B06B05B0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:13:56 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9DA12A088F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:13:55 +0000 (UTC)
X-FDA: 85515717630.02.C56E1DA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 18355A000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:13:53 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ixnLCnmn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796613234;
	b=41vMldavmlZ4kwsq9ErgjiFTnNnt3Q1fe+clAAhm5nXMyqyV2JcKyCWxexW6R3L6Goc8Tk
	QJjWfY7va2njt65HvkRpCDZnDgf+i/uNi7hzbvimeIlQinWw2yvA7GOn/mNy5dMQ47Rp+1
	Hw2471LUcKoCb918vR4S0IeSyL/6TW0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796613234;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wmrxwgwpUs5u6nrYL92vJqfv+Yn33Rym758qRNmrGMA=;
	b=Ep5r8vDWrCtbnoieK6zuwLwpKi/EpX1x9wByQxtO3uCjS4S0OFzh45Mr5wS1eugAMhq3GC
	DlCWjL3eDfZRikazgndpqOl69gjHwoyzjtcGt0HVfg04wjoGEFtmF06i463QhgB2C1kGi4
	b/LoJbNoQVER0uot8/KqvKvZhJx+iu0=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ixnLCnmn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6446F612B4;
	Mon,  7 Dec 2026 03:13:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 750F51F0093B;
	Mon,  7 Dec 2026 03:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613233;
	bh=wmrxwgwpUs5u6nrYL92vJqfv+Yn33Rym758qRNmrGMA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ixnLCnmnUByKgwb7dEFajVCL0LW4knHZl/1m5+Ye79TWvgRgyFjSO81UvvExL0zjb
	 N6XDy1hZrNv/b8QXa1zQfQ6M21D4Z9SWZn7NDIEm0B8SD0+BwnOQSpzpzU0YAnK5uZ
	 F7FLSKjHyxsb1cF3RFBDrojERy9c2p/h3zgb3JtBb8nM7705ePQGCWQbwlTtFSPWOK
	 kBU8p2Prb5sHQ4QoTKhF6sOoniRfjat8bRimVN8ay1w4I4MJJnc1LlObvHbXnP5qRb
	 27eYuYfyh8sX6CYpWflUEPDi0oETOdzrz9uE+l95moP/W9zGMO3tzc/ac7+7EhNbte
	 V2/Qs0ZxEg8yg==
Message-ID: <sashiko-outbox-253184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 08/10] riscv: implement preemptible this_cpu cmpxchg
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunhui Cui" <cuiyunhui@bytedance.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, david.laight.linux@gmail.com, jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, nathan@kernel.org, nick.desaulniers+lkml@gma
 il.com, 
 morbo@google.com, justinstitt@google.com, qingfang.deng@siflower.com.cn, linux-mm@kvack.org, bpf@vger.kernel.org
In-Reply-To: <20261207023553.4591-9-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
 <20261207023553.4591-9-cuiyunhui@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:13:50 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: trsrepodwhqasikaqtsmsz5m7183haoc
X-Rspamd-Queue-Id: 18355A000F
X-HE-Tag: 1796613233-329031
X-HE-Meta: U2FsdGVkX19K6nFzjMByclYFts+5chNZjDtAAIZs++uCFzityoRrL2pRmLXnGOSGtA70KTUoaUCckCAugBeRZOMqeRGJjuK5i1pdvku/wq+wzI5oGUfi6P0kK+AKkFVAOQQp9WYjmT4hAadxNhcs0g4GWmBuKvUM/84423dY4pOgQ9F4uI9MNIBvHuX7+0UeJcJa+5NINt0muJbMl1CITInuKY8AU9wYn8VCZuc5wrOOZeNHJ/FggaJhqKYDo9F4o6QTmLyR8/4AtVbnPh/RECpc7N7W6dlBF94/QLMGgpZ5no/XIGpHqPVTK2SGdebnin+jNDoA7TE6VEoHzu1I6QvcsMa0J35FvEp9gZVlweWw0JFwuqmt1xEMWEUT25wHHASLcEZvGDzL8zSTe3rizLsGgPAaQLKOMJN9r2Su7RNzQ8Jk2pigDhF5K+pdtpjGB6LqzKAyk4BAtIpelKE8ogRUtUahJ4GLjTw/k40XSmm2pv2S+12Q//XbIASOyQUSJWyMxp1qocfXm5qVGvgvgo8KldGFJTjtkWVUsAnLIib459f5IeLhZrVyHM+K2ydGvT3ROU9yIktlqsw1cfW0Dq415CrDfr12nHJGBuEGoyXjZBfBBrOFsDdlg+jI6QFmBXfuyhR842EyiV9h0pI+gDfLMZlGUIefWK57kLIDLjPW2Gw4i6bJE1yEGMqfhJ3U2R9IUCxESesu7xhDpsCWsvZHq0EVPEbxvlTikdDyxXs3nTMYzp3mVMxDwwfC1s/OL0T9uZVR9dl22/mtlro0fU3J24UfCXBqTpL+eG0qb8AArY9hUQrFsrkcRg48XH3YzqXlhnUTnEFqFVvgfsoIyw7+67h3ypr1vMqC9sZYmSkUtHVrw6yCb8F7ZneST/8Q3fyBn87BLzBLkDHfXaAduWUkyfTqJmZGjjD7hCDgkmn+RVorF3swMGc0Wl2ct0teIeg3Pz6snLqeoduXDs+
 AcWBzwfA
 SRN/vNHuIWd0AQo4KrtajEsqBVC8h+GQ2+iFArQGXGvXGzTRuYCJdidzWh9tMFAPzp+H5oKPk9jykMleWi1H5sCL0jWFwsXQFBP0otTp7U3cVSvesNs6vmD3cAqkO6cpIhjfGX1rNR7imYqrJcfZeDow2f3AWc7BsYL9mQPip/dfFogvnUmS4rAM884OWxp+rrqukLRUZjjz3LrcF0NO8bpZu4vmZUK+xiCmBJMO4nZm24v3jgtpCaTXNdlTIreyp3/Nk6f6pdiOBK9ZcWKNkuhzdX8mn1SElYnKTfbTRD6eIrmj+jKGcmlpoBX4Hd3Fh0TaKJ5pExHfegcolOmHQ9RvpMmGT0sUDpGk15QWLbxnyWrt4IPjna4Q3tJRxWJb3B46Ze/0fBmXIWqPMSnB5ueAQpQS68NFLmJufUAFB7caZSgyJ+iExCpSnM74cl18zNifepMIhN4Q3lA00W34W6pvcmCcX4eNJdZgXf+W+vrujak4tta3uWCAiLD8GYkbXCaupt0JoZP6lM4N0gYHKb+iWhPnKyjhGW/irP7aV0pTnkLvG7w4zMJuy9XoOSGJgxXuIWkf3JlnasJSJXbgRl8Q+IkIoVpnOfX+M+VZtTEfhi+YIxYjmQAeXSGZhy5paZZfSaKJOOFhp8Ku78BH7k03zgsTqtOBa4CYjeTjK94Xl2Qaz3Otq/gALK6cHMhSpydAl7G2uiErj7zuO+Dx1dzsgaRdFyg/7I5mB9es5/1+3fRmuk6aQR99/g/IHc/lqWHS+4Cs9YpIeFiMnDXRL9wmdlAdPxCRXAeNsgZLevlGAkGOoDfZNZnMx5EE0v3DHbvbe1PfJsDUA1/PiJXoNEKdm0bonA8nx7iQ1dSU5uOr3zK1657J2Mw/2NBlfDcE5hTeMFXIAhdBbS6dX/ZWcJn4yidMSvIU0V8+RJPEIiiE+3d7sfIHAjJ7QGjwZpdBhBas8ZimrU7sThVOkN98WcwhwRMuk
 Q0wj/Tiv
 CJkd1vEbWYDwDaaguneuBQ==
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
- [Low] riscv: duplicate AMOCAS inline asm in __PERCPU_CMPXCHG_CASE
  macros
--

commit 4c273506f60b0e87e8ed2bb084d417d3c01bd061
Author: Yunhui Cui <cuiyunhui@bytedance.com>

riscv: implement preemptible this_cpu cmpxchg operations

This commit implements preemptible this_cpu_cmpxchg operations for RISC-V
using recoverable per-CPU address handling, with amocas when Zacas is
available and an lr/sc loop otherwise.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld

> diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/per=
cpu.h
> index 18dcf921814cf..fc8b0c69e13f4 100644
> --- a/arch/riscv/include/asm/percpu.h
> +++ b/arch/riscv/include/asm/percpu.h

[ ... ]

> @@ -289,6 +290,113 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigne=
d long val)		\
>  __PERCPU_8_16_XCHG_CASE(8, .b)
>  __PERCPU_8_16_XCHG_CASE(16, .h)
> =20
> +#define __PERCPU_CMPXCHG_CASE(sz, sfx)					\
> +static __always_inline unsigned long					\
> +__percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
> +			   unsigned long new)				\
> +{									\
> +	__PCPU_OP_CONTEXT();						\
> +	u##sz ret =3D (u##sz)old;						\
> +									\
> +	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
> +	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
> +	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
> +		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
> +			".option push\n"				\
> +			".option arch, +zacas\n"			\
> +			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
> +			".option pop\n"					\
> +			__PCPU_GPRS_END(gprs)				\
> +			: [gprs] "=3Dm" (__ti->pcpu_gprs),		\
> +			  [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),	\
> +			  [ret] "+&r" (ret)				\
> +			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
> +			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
> +			: "memory");					\

[ ... ]

> +#define __PERCPU_8_16_CMPXCHG_CASE(sz, sfx)				\
> +static __always_inline unsigned long					\
> +__percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
> +			   unsigned long new)				\
> +{									\
> +	u##sz ret =3D (u##sz)old;						\
> +									\
> +	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
> +	    IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
> +	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
> +	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
> +	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
> +		__PCPU_OP_CONTEXT();					\
> +									\
> +		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
> +			".option push\n"				\
> +			".option arch, +zacas, +zabha\n"		\
> +			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
> +			".option pop\n"					\
> +			__PCPU_GPRS_END(gprs)				\
> +			: [gprs] "=3Dm" (__ti->pcpu_gprs),		\
> +			  [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),	\
> +			  [ret] "+&r" (ret)				\
> +			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
> +			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
> +			: "memory");					\

[Severity: Low]
This isn't a bug, but this amocas asm block duplicates the one in
__PERCPU_CMPXCHG_CASE, differing only in the .option arch extension list
(+zacas vs +zacas, +zabha).  Could this be factored into a shared helper
macro like __PERCPU_AMO so the recoverable per-CPU register constraints
only have to be maintained in one place?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207023553.4591=
-1-cuiyunhui@bytedance.com?part=3D8

