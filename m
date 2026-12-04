Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9419606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqCrnKp1
Received: by kanga.kvack.org (Postfix)
	id F29DF6B05B5; Fri,  4 Dec 2026 04:28:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F009D6B05B8; Fri,  4 Dec 2026 04:28:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E43CE6B05B5; Fri,  4 Dec 2026 04:28:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C000E6B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:28:08 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 689171C3520
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:28:08 +0000 (UTC)
X-FDA: 85505774256.19.E396570
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id CEE8A1C000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:28:06 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UqCrnKp1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796376487;
	b=BMD+76Mco3tDxpduMxTyZGEK0qAm/D+ZC26x/ngTzIBE3bHZvrzE1Ni8oS6U3dWWytdoem
	Lda7xLN1pK7VE5Sk4HDHpzn7v7wVSKPfOdHCkVXQhqZRk/o5F4O1Skk79evxvf3pHyE//F
	toB/dqiskypvt/ZW3KXCVGq3isC310Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796376487;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KcdIWG81GO6mbkn/glDt7BK8VVtviDFkWB+V95fjqWM=;
	b=6FNobqe4P3ZtBAm7A7GD0akDLQ+HIzBLVN5LRF8GVdgDWyRlx7lsmCt0HVDwxv8QiVP9Sl
	iYG2Chxp2KN/UUfjWFFsmWqzq1ysUvD+cihw8Vub1YEXKBapz4FU8REwFP+Vx+Ls2TNpF0
	xBbjTeKVoo3ME5QB1SJRKFoCsQfXdOw=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UqCrnKp1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4264961EFB;
	Fri,  4 Dec 2026 09:28:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE1841F00897;
	Fri,  4 Dec 2026 09:28:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796376486;
	bh=KcdIWG81GO6mbkn/glDt7BK8VVtviDFkWB+V95fjqWM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UqCrnKp1rSBtqEVxvMI1HOK0W+eo+/CDCL75NASQwQUmjXaP3eKgGfvXHa+uZkjuk
	 IwhrJ10oVRzi2F1WH6xIRjB9pwvu9V1g3l4v2X2uNchagIGRBRbm+DNLp6dtCUkXAx
	 c4T2V4vMa4xXTbMOlvfou/UoAbS3OYkeUIjRlr2XuoVrp7Agy15NPDDSaY86A6dQlb
	 hWEBrEVTqn3tJzTTtvHZbnGF3n54QCxjf8judEXKTTFWYWsvdXxeTWq06IT88LmoD9
	 hxT1sDango+80MVe6Pm4j2zTLtLYnyoNFyb3vXpg46tnRANN20dLFfpmcyCf6vpZjA
	 IXby7hvWQWqCQ==
Message-ID: <sashiko-outbox-249504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 05/10] riscv: implement preemptible this_cpu void
 RMW operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunhui Cui" <cuiyunhui@bytedance.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, david.laight.linux@gmail.com, jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, nathan@kernel.org, nick.desaulniers+lkml@gma
 il.com, 
 morbo@google.com, justinstitt@google.com, qingfang.deng@siflower.com.cn, linux-mm@kvack.org, bpf@vger.kernel.org
In-Reply-To: <20261204085859.42277-6-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
 <20261204085859.42277-6-cuiyunhui@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 09:28:03 +0000
X-Rspamd-Queue-Id: CEE8A1C000B
X-Stat-Signature: efqacsabazcwn3zqqb4wo5gq5bfxifwd
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796376486-301466
X-HE-Meta: U2FsdGVkX1/wO+k1IEcUcnX2dTTrj+YHT0sIFyXgkKtSr4OCx/1pfkZR4LYVFfAEw4Hm/cBjPYbnqA2vXzPJFr7U9+J0YXbRekPNDmKlA8jZhp6zFi6201MOTKAJFSBC2QaqSkNlxl7Z/eExgKlTd/xrdpsHSFrRh2lTT1ebcAqvYV57ArJYNZAVepZK1Nga6r1DFPIqPZxBiuQ+SznlfxwgZ30IpSDNpXZGVSYq3IhQ+L8jBbD34pcn+tH6EJe9389C2yMW05P+VN3P9fXDTpkziYUFRxkQR2K553+MuQWuNY7dQ01FLH8OMyPuDcjewQv/OC47WywvT3l+pFGlagmV0PbVdUTP0mP4XsYZKFSxm1MfI1n0UcqoreOb4WhNVj+0c/W8ud3PWfLzJV84Nq4XXiLIXVerlPD/I7pVjS5+YSI4iHYHcuQxIfTh7CGomLRPQ+Akr6hPX8Dv+vSsYOqZW20N3Qjyp1HQhLul1TH0jTdR5qftgxRE2MqJSQHiHmUyFx58ZwaLzAtnwnzmYpfRfTXCL2/DiLl6c+B8rRYtTccDw8xTU2t/aIAsArYGAXF7N1/jpw6PecWZbpHtEErKaG2SGSFjnhls3zHQbHLStOSDmOzr5C/jmcVDmkqHWRGLbNr3ZMZ3mZZH1Au1A7DnWPOdu98neQ1W5sowsW+unt4Z1eaf6zls9/GEou+fEkY7OHmuJn9RAyKUsmx6VFspNCI/pz+2ioOkIy2cNyzudl4OrUn6JIwRX3D4i/RquwmWp18zUTG3rlCkTMHqdnn6HE3/yT4Vd9psBvI5vp87zhuJYLjm/XQQwD0W4tFynhjNw64hyR/UvAc/nppisoC14vWTvEQTBpY01mXUOoYMkbENIqSQUVDGJGDOB95oqb9VuHuPQKgOJueadmA+3GXAAwZU2/U/trxDd0OGYOeNoczzJuL+KcL8YB/qp9IEjVrVH1m8+VaH41taLD7
 7Dy7Lkb+
 LzED9xLHe9XMdshFwuyUpRepkzM+atBgIzGuHALEeGj2y683Ba3DDzzrW1wl6RgfhgkbCDi18ti6DxxW2386hpXvaLQKEpkShvsXUTxW5iwo8yF9+0luarXcNJEAXA7KjCvj7GCc50DPVTCNHTFrcZLh1PcBGHOuTuFdpwdc8hmpXzkO0ZjuLc4yIpm7bCyi5um6KAUHADUi+tY7HGKPfRU1OtauLU58LWZdjun6ZPhzfOvaVMRZgZvFAB+w0G4XQ3oU7M2UsWgUTcE4+7EE6VIvQdZR4dEy86XGBBuio0/13EGuRsCsZQrKXYGFX9uDKFslpv/eQYo0OCh+ZpPM9yonJBAuOXSjEEAzYlUoMNZZ0tgbS/EmK94nMC5lRGvQQ6IaTsX14fnPLDsUjDnDhH629NsJuxQqWqFvkJBiNtv5kmQb+qAWIVzk1iyMBOO22oXGRX1BlVMWVgqpD0J+pPRSxkSnlaOV4hI9sJeq0pIrWOEV1iNMzobOSzpjT1uSryDRZbylSGwHA/PwaIHHNxb7DK7mT65g84/682C0YvzikSMCgnCnwBO9qwTrcvimqGtEvt2w9gwcwC4VYHhs+LKlkxiLASXrRlsgvlKZU8WfLgFYmFT9cozzZJ6jw1QC50NvLgFUpUKXrpXvan+sl7IOQnIf8WRsaK3BOdvanKR+okvlAjVn0MCaAThQrUtZhgxN4jT1ep651CiSgDeTeVse2wfyLbNZSWsT5uxeQMUKTSiQpUeV/a/GkngQjF8qFwEu79VTQnlWz4xUQ6SQOJVOqOM8NUfkj77dDhEu7ezO43OL+TAyHpwPRyY47PHzMrTQBLU+bxHGo64EzcYCM7sA8+dKNCtrp9iCfE+QJvl2GeTVsJ7mAJAyxHePxF0+UbA/9K63eDIYC/zdMW4V7ky0CEMt/h2/iKHFgNVXQfQFJ8ZJrqruXuBc98SomzbbJ6/3uRxbaOf8GVBBTlrm/+mhZRWTm
 wH6vm0nV
 ZpkKRm4DWNc//uh+nvibHw==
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
- [Medium] riscv: pcpu_gprs false-shares task_struct cache line in
  this_cpu RMWs
--

commit fcc4ea085ec85e941f656b028f16ce10e5de0a9f
Author: Yunhui Cui <cuiyunhui@bytedance.com>

riscv: implement preemptible this_cpu void RMW operations

This commit wires the RISC-V this_cpu_{add,and,or}_{1,2,4,8} operations to
the preemptible per-CPU AMO helpers instead of falling back to the generic
implementations.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld

> diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/per=
cpu.h
> index d46a32c78c5dc..6d0a11b49563f 100644
> --- a/arch/riscv/include/asm/percpu.h
> +++ b/arch/riscv/include/asm/percpu.h

[ ... ]

> @@ -243,6 +260,27 @@ PERCPU_RW_OPS("lw", "sw", 32)
>  	_pcp_wrap(__percpu_write_64, pcp, (__force unsigned long)(val))
>  #endif
> =20
> +#define this_cpu_add_1(pcp, val)	_pcp_wrap(__percpu_add_amo_case_8, pcp,=
 val)
> +#define this_cpu_add_2(pcp, val)	_pcp_wrap(__percpu_add_amo_case_16, pcp=
, val)
> +#define this_cpu_add_4(pcp, val)	_pcp_wrap(__percpu_add_amo_case_32, pcp=
, val)
> +#ifdef CONFIG_64BIT
> +#define this_cpu_add_8(pcp, val)	_pcp_wrap(__percpu_add_amo_case_64, pcp=
, val)
> +#endif
> +
> +#define this_cpu_and_1(pcp, val)	_pcp_wrap(__percpu_and_amo_case_8, pcp,=
 val)
> +#define this_cpu_and_2(pcp, val)	_pcp_wrap(__percpu_and_amo_case_16, pcp=
, val)
> +#define this_cpu_and_4(pcp, val)	_pcp_wrap(__percpu_and_amo_case_32, pcp=
, val)
> +#ifdef CONFIG_64BIT
> +#define this_cpu_and_8(pcp, val)	_pcp_wrap(__percpu_and_amo_case_64, pcp=
, val)
> +#endif
> +
> +#define this_cpu_or_1(pcp, val)		_pcp_wrap(__percpu_or_amo_case_8, pcp, =
val)
> +#define this_cpu_or_2(pcp, val)		_pcp_wrap(__percpu_or_amo_case_16, pcp,=
 val)
> +#define this_cpu_or_4(pcp, val)		_pcp_wrap(__percpu_or_amo_case_32, pcp,=
 val)
> +#ifdef CONFIG_64BIT
> +#define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_amo_case_64, pcp,=
 val)
> +#endif

[Severity: Medium]
Does placing pcpu_gprs at the end of struct thread_info cause split-line
accesses and false sharing with task_struct on every this_cpu RMW?

On RV64 SMP (L1_CACHE_BYTES =3D=3D 64 with CONFIG_THREAD_INFO_IN_TASK),
pcpu_offset is at offset 40 (cache line 0), while pcpu_gprs follows a0,
a1, and a2 at offset 72 (cache line 1).  Remotely accessed task_struct
fields (__state, usage, on_cpu, wake_entry) share the rest of that line.

Because these helpers read pcpu_offset and write pcpu_gprs twice on every
call, hot paths like percpu_ref_get() now touch two cache lines of current
and continuously dirty cache line 1, causing cross-CPU cacheline bouncing
whenever another CPU wakes or takes a reference on the running task.

Moving pcpu_gprs right after pcpu_offset (ahead of a0, a1, and a2) would
keep both fields in cache line 0 and avoid false sharing with task_struct.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204085859.4227=
7-1-cuiyunhui@bytedance.com?part=3D5

