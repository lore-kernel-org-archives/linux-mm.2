Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8F6B606A682
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMZvRgyZ
Received: by kanga.kvack.org (Postfix)
	id 8837B6B05B2; Fri,  4 Dec 2026 05:09:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 833F66B05B3; Fri,  4 Dec 2026 05:09:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D5BD6B05B4; Fri,  4 Dec 2026 05:09:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C9A7F6B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:09:40 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1EAA8A0314
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:09:40 +0000 (UTC)
X-FDA: 85505878920.10.672A946
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	by imf15.hostedemail.com (Postfix) with ESMTP id 3434DA0013
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:09:38 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pMZvRgyZ;
	spf=pass (imf15.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796378978;
	b=XYcMOVCBT33LDFoKEauYeAaarFkleoF0HAvAs3hrWVwSjYIxX4KKchRNwD3R+hPJ8IysbA
	/ilhU9uULmDpGaqsAOvXlemkjqxNthM7U/WYdN/w0MzQEVI1iVJ/sqtYx3hCTOVUXR85EK
	1+4Iff41vg9cwRrUmG4ORG6EmjODdYE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796378978;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=arFeq5olFKG1QZueVG4cBqwNVKf2XvXGu366c1xBUgs=;
	b=Iz0xrNHh4wjSbHEVE0esDv0iz32utm5ZWNZ0ECV6Hr8FchbegJ2k1TcXIGqr6zjyz4ULKj
	uk5DPSiVBSNmE/oxKr9pttA9MLgRTnv3fizAF/HwsZMl1nyK+jjFdxXQFOY/qatXs9CaoB
	/3aB+296yxtuuqGMaJu+/2MgXcGKJ8A=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pMZvRgyZ;
	spf=pass (imf15.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso7027705e9.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 02:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378977; x=1796983777; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=arFeq5olFKG1QZueVG4cBqwNVKf2XvXGu366c1xBUgs=;
        b=pMZvRgyZ0X0R1A7Pzm96cPkc78yVP9zwrcA0sZWRbnrvDa2h05Qo7shCnYiH+p9Lu1
         aKQSg0QSQr+eYtbEXdIr6dB6r+gxd07pxuZ2amnr6mqbX/frI2VVvZlBis/64Kz1wH7z
         TeWe9av2Olazgi9R+ESMMuzste7DA/vxPNS0O/GshmFUwilZOPKDOsRVszrf7gNSD1t8
         OtkyNKLO20cPwZgwItmiPJmD68Y+uVfYAIYejp7nwzLhnn7F/sEEAubkskUI2xPJLJg8
         fKP9O0o8GvcAG8RTR1PwAymuNS/jbbSKP09idNCB6KkX18y3x7P1g6tQ2opf6ui6jd7Q
         372g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378977; x=1796983777;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=arFeq5olFKG1QZueVG4cBqwNVKf2XvXGu366c1xBUgs=;
        b=W0mZ+5XfevIgfvowK0EaWsNgFHu6hpuUI0uxgSPZKJP5TYPM94se1eRVTma+KofDVM
         fOutPr1T9JMk4kZpegZKfXp1XmHKa5UWYSmsKPIZNFJlCQfCSGH4ae17x1BvcTST9lBW
         XwzNmokSTYBygNIv/5l8AdJWho84UJcWQgiHT7tY59rTyS5Fa2paM/VcFOTO6aadcfb9
         OkLjVwzR1E5pLWHEdeCSWBUIRnKQa+dzUWSpxDwmOYON8boQCMKWVzPXe7prSrINggFc
         k4TRlSKxAw7k/bFLW+xjeGB/ZvrjOfcL1OAxVOvipKs0SqD82+24d/VVkOw7GVuuDdCz
         n/cQ==
X-Forwarded-Encrypted: i=1; AL+hErF0xB87pEvEN0D0cQ1H+Vjj3P/SFOy/9+xVHyKD8tpYmPOGhDG7FkfsRTRU/iUJpulweLU8K+fBig==@kvack.org
X-Gm-Message-State: APuU4Z/XUD+H0sc2l2yT2pIcuBdrBJ+4zGVsUbg2lbJ/cqzv6+HrifGn
	0aV/QOd+9smEXXZ6/uEwfcsc+V+xSWvCdnqkbuhtyPsZbaKCL/562L6I
X-Gm-Gg: AZFdTZd5mBjEoDmUgrq95Nghzb6zUQzZ+iTq2Pj/qGyzZzqRqV+7HJ/Jo8m7fRKXM15
	BT0g8FJUQKUxSmQtGF5aJahK9NDBsMzPlkERiZLgckyRqJiGrN1wh91y0tPysNlTxJkARyEg7GL
	V91H3zdxOa2ix+wSenP6eViZZ91y8vfuf0tyLs8vv5/qMY4O+5mNWY+XIjXfhU4DffiQAc61IXn
	OJ+yC835g0UTOxQaABOdLfGb9UvQyyxDXMVKwEqHW5F8xB8M2WQbe3B4JDydV7kiNn7vqpMyPm9
	UvD6iHUsJ5S7vCrveRpkKXebZrWdYmzwTEqPXLQoq57lUhIQ6LcweTyxZYYbrc8LQFVEB1JUGGx
	9dYyObzeTcHpmr/lc8L2BX4c8qbsnAAi66Svyacq8j9BGJ8UgzbUQsa8zkSN0wyzVx1hvrNw8mI
	SqGIYvLZkJtWfPtWSGgSUNM02J+Da8SKwY69CjAf7j5bDakSfUOtO4X00yxa9JRDdOU7YNUzq51
	q38kbcELz1EBH3M9A+4ovpnVBvDfZp5wwm3e/yCKNDH+pcQt+LAExmPSG5ytkU2DhXzOw/TYlTm
	eqtdwIhbliGpTcyDAYTebXHq0JIgnCm5Ih/yH9nSOpDgRG3Q5EkzbXDHJjQsIl5W
X-Received: by 2002:a05:600c:8b34:b0:4bb:8143:e182 with SMTP id 5b1f17b1804b1-4bbeb8512c9mr26276195e9.5.1796378976571;
        Fri, 04 Dec 2026 02:09:36 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm40630425e9.7.2026.12.04.02.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:09:36 -0800 (PST)
Date: Fri, 4 Dec 2026 10:09:34 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Yunhui Cui <cuiyunhui@bytedance.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
 alex@ghiti.fr, dennis@kernel.org, tj@kernel.org, cl@gentwo.org,
 oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com,
 puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net,
 jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com,
 thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk,
 rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com,
 debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com,
 menglong8.dong@gmail.com, cyrilbur@tenstorrent.com,
 wangruikang@iscas.ac.cn, atishp@rivosinc.com, apatel@ventanamicro.com,
 arnd@arndb.de, nathan@kernel.org, nick.desaulniers+lkml@gmail.com,
 morbo@google.com, justinstitt@google.com, qingfang.deng@siflower.com.cn,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org,
 llvm@lists.linux.dev
Subject: Re: [PATCH v12 02/10] riscv: add infrastructure for preemptible
 this_cpu operations
Message-ID: <20261204100934.41d214ff@pumpkin>
In-Reply-To: <20261204085859.42277-3-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
	<20261204085859.42277-3-cuiyunhui@bytedance.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3434DA0013
X-Rspam-User:
X-Stat-Signature: ydxgp58dwp56chom6gm5c57b7ox7rmqm
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796378978-34595
X-HE-Meta: U2FsdGVkX19McuVo0FRsuosx8w/Ra4lVephEQFcQVAu8KxKVAAYqehO5JIJVv+9DuX7eh54J2N5vfp/o+EThC8IIhE1RvD9snKJuFiIVruoACCzuv2VLOyj4kSyHQtFkUmI7+JMTF3Nb79EX6Z7aK/jTWlvq/xdgt5/1jlHUKgR7Qcm28/n8F9zzv8DSzZexVJCeSa0MJh7a+u6rtnNcQ4XzZzm439N3R7RfYigtD5mrLN0E/dRgO2sc3DbipScLZ4+vI8esTYg/8mVWtEBkr58RBP9/RgBl86Kux2vTLkzSjzQYto7jYBheAsFjjwDtaHJW03r0offN1xWD+Ota3u3Dxyo8udQXV591pGjj1Yyn4VzkIg4Lz5VwRVnCM2B7HcMGhYSpsP3kkfO+CRUHtSWUQ4pHAiklWkrxmtxFbBVbJbJZ4BlI4wILwQ864Mck9f0r+ljHFx2XpyCRRKRKENIYQI8H3cLFEJEdR1eWWk2I6PjeberOAyY4VLVjj65Eo1mssh85sqXDSHoUuL7fjr/pwvXUBxOQYZyMFMLSbGaBcJcdlhTrcyKqGnSm1yJJ/tsdJ1jcIfqTN7NoWvVq8qm5s+/r/rpv0+grKxUvdPgDvloamfAYsNAuHUpVt3HGN8gsZ8fD2iKoekfYS2/VS5HW3xxRU7UqmX/iBtTfVzdorvMI4lEd+nxasyulbFbN1Mygl3vzu8QTZkCDVq5eS6d5CU7IMdWKwkyf+f51tafxdnzKaC8ip/KYbJsj+emvmVbd0chuKZm2T4edrvxAZZ4ijuWXmd+XzBYJ7UVh7ZXJJrmY8kIoMc6uGB8Hk1NhMVOYo7kctNeW8wdCNC612n517uSdHOJwdxe2zHoDwfPVdeyTWlRY4GkE+rv7G2oLEJqfjnUzHZJCf8PKzNDBiR+3Mhz4/BZyM9BcmX7N48IRo6XRL2kNaJAJpwzvaeMHrZab4+6F1jvNUxbX/C/
 2rxa/tnP
 lgQqPzb4wwL1dHMufQcJB3CJkh0goHsvZc6NQEw1kEnZ+RmmPN5DXSQnH5dL0JUspjin67PubCq2fwngVRVTuB1u/G4LInz/Blbx9k26Rz0pnZMmTcqijGFCJq2d5W484XJ7B7GDEC2icAIycppxbfBZUbp8++fcdB7bwaeE4VWUmbSk71E+zhBib1zlY+THG1oqRRuGqC9g503RWcguPVkzrFKZqp8wlHfsaptawRSvi8x02kw0peoT040AsfFyc1T4yo0ppr3dQ8UUSJSbEdFBe4KQw0wA6qY/lxRXOdzBaGk/1SP6cjoSParsGO+7V8Fs6RpRnUcJQzyeNH9tNPocinTwH5HPz3M2I3EdxbZjdQpWEZvwrk+Pb96iJSLZtKM+z+jbbQmtBDUQP0NdY0xqA/t7W3HyyipPpy4eh26ZY25WFtAefJ0xx6sQxwWN02hOIYEG4GjgxPazXPucFO3d50KCkSFWRcKmQ5Tcd+SQpe9ENKP6DxRn4/SYdGw59h34LrGDvKn7w709wlNoO6K+/Ygj9Cge1y0lyjoigpt/FKeWjEnsLjC/xvavBGw0s7QUJrOjwr6mFzPJ4UIaBt8/e8IzX87YAiT0xuVG/4WYMgHBVCbMSptKavonoWSdkuqYS70PEX/MVqPMx0YXn3FyPL5AOVZAuli2ZliHlF6eLjCLLhDhieaIYMZYRHkn/qYrHuR4Aw09CYa3Uxrjj5TYEB4q+Jt3gOCnYn8ZO3Sa6eBYUk9jQW0eLuPGU8jCsttNlX5t5+UPorPgX2ec5KFDycZXPVWeA/tZj0toRvXaw/hDv8UuI3ZV69w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri,  4 Dec 2026 16:58:50 +0800
Yunhui Cui <cuiyunhui@bytedance.com> wrote:

> Generic this_cpu operations disable preemption or local interrupts to
> keep per-CPU accesses on the current CPU. Provide infrastructure for
> RISC-V operations to remain preemptible.
> 
> Track the registers used for per-CPU address generation so exception
> return can repair an interrupted operation after CPU migration.
> 
> Preserve this state across exception handlers so handlers can use
> per-CPU operations independently. Make the entry/exit protocol available
> to NMI-like paths, including SBI Supervisor Software Events.
> 
> Suggested-by: David Laight <david.laight.linux@gmail.com>
> Link: https://lore.kernel.org/r/20261108213254.67805ef0@pumpkin
> Suggested-by: Jisheng Zhang <jszhang@kernel.org>
> Link: https://lore.kernel.org/r/avG07pmpcLGkq5i-@xhacker
> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> ---
>  arch/riscv/include/asm/asm.h         | 21 ++++++++++++
>  arch/riscv/include/asm/percpu.h      | 50 +++++++++++++++++++++++++++-
>  arch/riscv/include/asm/ptrace.h      | 26 +++++++++++++++
>  arch/riscv/include/asm/thread_info.h |  3 ++
>  arch/riscv/kernel/Makefile           |  6 ++++
>  arch/riscv/kernel/asm-offsets.c      |  4 +++
>  arch/riscv/kernel/entry-common.c     | 30 +++++++++++++++++
>  arch/riscv/kernel/entry.S            | 17 ++++++++++
>  arch/riscv/mm/extable.c              | 18 ----------
>  9 files changed, 156 insertions(+), 19 deletions(-)
>  create mode 100644 arch/riscv/kernel/entry-common.c
> 
> diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/asm.h
> index 06ac38f733b0a..6515adb29dc60 100644
> --- a/arch/riscv/include/asm/asm.h
> +++ b/arch/riscv/include/asm/asm.h
> @@ -81,6 +81,27 @@
>  
>  /* Common assembly source macros */
>  
> +#ifdef CONFIG_SMP
> +/*
> + * Save and clear the active per-CPU GPR state on exception entry. Entry
> + * paths which bypass handle_exception, such as SBI Supervisor Software
> + * Events (SSE), must pair this with pcpu_gprs_exit around their handlers.
> + */
> +.macro pcpu_gprs_entry tsk regs tmp
> +	lhu \tmp, TASK_TI_PCPU_GPRS(\tsk)
> +	REG_S \tmp, PT_PCPU_GPRS(\regs)
> +	sh zero, TASK_TI_PCPU_GPRS(\tsk)
> +.endm
> +
> +/*
> + * Restore the saved state before resuming the interrupted context. tmp must
> + * contain PT_PCPU_GPRS from the interrupted frame.
> + */
> +.macro pcpu_gprs_exit tsk tmp
> +	sh \tmp, TASK_TI_PCPU_GPRS(\tsk)
> +.endm
> +#endif
> +
>  /*
>   * NOP sequence
>   */
> diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
> index bbb88a42b48f8..4d88c6830a7e5 100644
> --- a/arch/riscv/include/asm/percpu.h
> +++ b/arch/riscv/include/asm/percpu.h
> @@ -3,13 +3,61 @@
>  #ifndef __ASM_PERCPU_H
>  #define __ASM_PERCPU_H
>  
> +#include <linux/bits.h>
> +#include <linux/stringify.h>
>  #include <linux/thread_info.h>
>  
> +#include <asm/asm.h>
>  #include <asm/current.h>
> +#include <asm/gpr-num.h>
>  
>  #ifdef CONFIG_SMP
>  #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
> -#endif
> +
> +#define PCPU_GPR_PCP_SHIFT	0
> +#define PCPU_GPR_PCP		GENMASK(4, 0)
> +#define PCPU_GPR_OFF_SHIFT	5
> +#define PCPU_GPR_OFF		GENMASK(9, 5)
> +#define PCPU_GPR_ADDR_SHIFT	10
> +#define PCPU_GPR_ADDR		GENMASK(14, 10)
> +
> +#define __PCPU_GPR_NUM(gpr)	".L__gpr_num_%[" __stringify(gpr) "]"
> +
> +#define __PCPU_GPRS_VALUE						\
> +	"("								\
> +		"(.L__pcpu_gpr_pcp << " __stringify(PCPU_GPR_PCP_SHIFT) ") | " \
> +		"(.L__pcpu_gpr_off << " __stringify(PCPU_GPR_OFF_SHIFT) ") | " \
> +		"(.L__pcpu_gpr_addr << " __stringify(PCPU_GPR_ADDR_SHIFT) ")" \
> +	")"
> +
> +#define __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)			\
> +	".set .L__pcpu_gpr_pcp, " __PCPU_GPR_NUM(pcp) "\n" \
> +	".set .L__pcpu_gpr_off, " __PCPU_GPR_NUM(off) "\n" \
> +	".set .L__pcpu_gpr_addr, " __PCPU_GPR_NUM(addr) "\n" \
> +	".if ((.L__pcpu_gpr_pcp == .L__pcpu_gpr_off) || " \
> +	      "(.L__pcpu_gpr_pcp == .L__pcpu_gpr_addr) || " \
> +	      "(.L__pcpu_gpr_off == .L__pcpu_gpr_addr))\n" \
> +	".error \"PCPU GPRs overlap\"\n" \
> +	".endif\n"
> +
> +/*
> + * Mark a region where the per-CPU offset and address registers may need to
> + * be rewritten by exception return after migration.  The three registers
> + * must remain distinct for the whole region.
> + */
> +#define __PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
> +	__DEFINE_ASM_GPR_NUMS						\
> +	__PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)			\
> +	"li %[" __stringify(off) "], " __PCPU_GPRS_VALUE "\n"	\
> +	"sh %[" __stringify(off) "], %[" __stringify(gprs) "]\n"	\
> +	REG_L " %[" __stringify(off) "], %[" __stringify(pcpu_offset) "]\n" \
> +	"add %[" __stringify(addr) "], %[" __stringify(pcp) "], "	\
> +	     "%[" __stringify(off) "]\n"
> +
> +#define __PCPU_GPRS_END(gprs)						\
> +	"sh zero, %[" __stringify(gprs) "]\n"
> +
> +#endif /* CONFIG_SMP */
>  
>  #include <asm-generic/percpu.h>
>  
> diff --git a/arch/riscv/include/asm/ptrace.h b/arch/riscv/include/asm/ptrace.h
> index addc8188152f7..338612cb5d28d 100644
> --- a/arch/riscv/include/asm/ptrace.h
> +++ b/arch/riscv/include/asm/ptrace.h
> @@ -53,6 +53,10 @@ struct pt_regs {
>  	unsigned long cause;
>  	/* a0 value before the syscall */
>  	unsigned long orig_a0;
> +#ifdef CONFIG_SMP
> +	/* Active preemptible per-CPU operation, if any. */
> +	unsigned long pcpu_gprs;
> +#endif
>  };
>  
>  #define PTRACE_SYSEMU			0x1f
> @@ -145,6 +149,28 @@ static inline unsigned long regs_get_register(struct pt_regs *regs,
>  	return *(unsigned long *)((unsigned long)regs + offset);
>  }
>  
> +static __always_inline unsigned long
> +regs_get_gpr(struct pt_regs *regs, unsigned int offset)
> +{
> +	if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
> +		return 0;
> +
> +	return *(unsigned long *)((unsigned long)regs + offset);
> +}
> +
> +static __always_inline void regs_set_gpr(struct pt_regs *regs,
> +					 unsigned int offset, unsigned long val)
> +{
> +	if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
> +		return;
> +
> +	*(unsigned long *)((unsigned long)regs + offset) = val;
> +}
> +
> +#ifdef CONFIG_SMP
> +void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs);
> +#endif
> +
>  /**
>   * regs_get_kernel_argument() - get Nth function argument in kernel
>   * @regs:       pt_regs of that context
> diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/asm/thread_info.h
> index 523e95c1eedb8..4a123d40fbf4d 100644
> --- a/arch/riscv/include/asm/thread_info.h
> +++ b/arch/riscv/include/asm/thread_info.h
> @@ -79,6 +79,9 @@ struct thread_info {
>  #ifdef CONFIG_RISCV_USER_CFI
>  	struct cfi_state	user_cfi_state;
>  #endif
> +#ifdef CONFIG_SMP
> +	unsigned short		pcpu_gprs;
> +#endif

While the value is only 16 bits, making this 'short' starts looking like
a 'recipe for disaster', especially since the field name is the same as
64bit fields in other structures and the local variables are 'long'
not even 'int'.
It isn't as though you've dropped into some padding.

David

>  };
>  
>  #ifdef CONFIG_SHADOW_CALL_STACK
> diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
> index f54c336bf547c..1f0639d807f1a 100644
> --- a/arch/riscv/kernel/Makefile
> +++ b/arch/riscv/kernel/Makefile
> @@ -3,6 +3,11 @@
>  # Makefile for the RISC-V Linux kernel
>  #
>  
> +KASAN_SANITIZE_entry-common.o := n
> +UBSAN_SANITIZE_entry-common.o := n
> +KCOV_INSTRUMENT_entry-common.o := n
> +CFLAGS_entry-common.o += -DDISABLE_BRANCH_PROFILING
> +
>  CFLAGS_syscall_table.o	+= $(call cc-disable-warning, override-init)
>  CFLAGS_compat_syscall_table.o += $(call cc-disable-warning, override-init)
>  
> @@ -52,6 +57,7 @@ obj-y	+= alternative.o
>  obj-y	+= cpu.o
>  obj-y	+= cpufeature.o
>  obj-y	+= entry.o
> +obj-$(CONFIG_SMP) += entry-common.o
>  obj-y	+= irq.o
>  obj-y	+= process.o
>  obj-y	+= ptrace.o
> diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-offsets.c
> index 50fdfe75eaf78..9cfd0ee8e6316 100644
> --- a/arch/riscv/kernel/asm-offsets.c
> +++ b/arch/riscv/kernel/asm-offsets.c
> @@ -40,6 +40,7 @@ void asm_offsets(void)
>  	OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
>  #ifdef CONFIG_SMP
>  	OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offset);
> +	OFFSET(TASK_TI_PCPU_GPRS, task_struct, thread_info.pcpu_gprs);
>  #endif
>  	OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_count);
>  	OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
> @@ -132,6 +133,9 @@ void asm_offsets(void)
>  	OFFSET(PT_STATUS, pt_regs, status);
>  	OFFSET(PT_BADADDR, pt_regs, badaddr);
>  	OFFSET(PT_CAUSE, pt_regs, cause);
> +#ifdef CONFIG_SMP
> +	OFFSET(PT_PCPU_GPRS, pt_regs, pcpu_gprs);
> +#endif
>  
>  	OFFSET(SUSPEND_CONTEXT_REGS, suspend_context, regs);
>  
> diff --git a/arch/riscv/kernel/entry-common.c b/arch/riscv/kernel/entry-common.c
> new file mode 100644
> index 0000000000000..164505962d131
> --- /dev/null
> +++ b/arch/riscv/kernel/entry-common.c
> @@ -0,0 +1,30 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +#include <linux/bitfield.h>
> +#include <linux/compiler.h>
> +#include <linux/percpu.h>
> +
> +#include <asm/current.h>
> +#include <asm/ptrace.h>
> +
> +/*
> + * If the interrupted context had an active per-CPU operation, rewrite its
> + * saved offset and address registers for the CPU on which it will resume.
> + */
> +void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs)
> +{
> +	unsigned long pcpu_offset = __my_cpu_offset;
> +	unsigned long gprs = regs->pcpu_gprs;
> +	unsigned long pcp;
> +	unsigned int reg_pcp;
> +	unsigned int reg_off;
> +	unsigned int reg_addr;
> +
> +	reg_pcp = FIELD_GET(PCPU_GPR_PCP, gprs);
> +	reg_off = FIELD_GET(PCPU_GPR_OFF, gprs);
> +	reg_addr = FIELD_GET(PCPU_GPR_ADDR, gprs);
> +
> +	pcp = regs_get_gpr(regs, reg_pcp * sizeof(unsigned long));
> +	regs_set_gpr(regs, reg_off * sizeof(unsigned long), pcpu_offset);
> +	regs_set_gpr(regs, reg_addr * sizeof(unsigned long), pcp + pcpu_offset);
> +}
> diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
> index 628b85e3915a7..bb50317deecc5 100644
> --- a/arch/riscv/kernel/entry.S
> +++ b/arch/riscv/kernel/entry.S
> @@ -198,6 +198,10 @@ SYM_CODE_START(handle_exception)
>  	REG_S s4, PT_CAUSE(sp)
>  	REG_S s5, PT_TP(sp)
>  
> +#ifdef CONFIG_SMP
> +	pcpu_gprs_entry tp sp s0
> +#endif
> +
>  	/*
>  	 * Set the scratch register to 0, so that if a recursive exception
>  	 * occurs, the exception vector knows it came from the kernel
> @@ -281,6 +285,16 @@ SYM_CODE_START_NOALIGN(ret_from_exception)
>  	move a0, sp
>  	call riscv_v_context_nesting_end
>  #endif
> +#ifdef CONFIG_SMP
> +	REG_L t0, PT_PCPU_GPRS(sp)
> +	beqz t0, .Lpcpu_regs_restored
> +	move a0, sp
> +	call riscv_pcpu_regs_fixup
> +	REG_L t0, PT_PCPU_GPRS(sp)
> +	pcpu_gprs_exit tp t0
> +.Lpcpu_regs_restored:
> +#endif
> +
>  	REG_L a0, PT_STATUS(sp)
>  	restore_userssp s3, a0
>  	/*
> @@ -341,6 +355,9 @@ SYM_CODE_START_LOCAL(handle_kernel_stack_overflow)
>  	REG_S x3,  PT_GP(sp)
>  	REG_S x5,  PT_T0(sp)
>  	save_from_x6_to_x31
> +#ifdef CONFIG_SMP
> +	pcpu_gprs_entry tp sp s0
> +#endif
>  
>  	REG_L s0, TASK_TI_KERNEL_SP(tp)
>  	csrr s1, CSR_STATUS
> diff --git a/arch/riscv/mm/extable.c b/arch/riscv/mm/extable.c
> index e252eba55edec..cb64c58148a83 100644
> --- a/arch/riscv/mm/extable.c
> +++ b/arch/riscv/mm/extable.c
> @@ -27,24 +27,6 @@ static bool ex_handler_fixup(const struct exception_table_entry *ex,
>  	return true;
>  }
>  
> -static inline unsigned long regs_get_gpr(struct pt_regs *regs, unsigned int offset)
> -{
> -	if (unlikely(!offset || offset > MAX_REG_OFFSET))
> -		return 0;
> -
> -	return *(unsigned long *)((unsigned long)regs + offset);
> -}
> -
> -static inline void regs_set_gpr(struct pt_regs *regs, unsigned int offset,
> -				unsigned long val)
> -{
> -	if (unlikely(offset > MAX_REG_OFFSET))
> -		return;
> -
> -	if (offset)
> -		*(unsigned long *)((unsigned long)regs + offset) = val;
> -}
> -
>  static bool ex_handler_uaccess_err_zero(const struct exception_table_entry *ex,
>  					struct pt_regs *regs)
>  {


