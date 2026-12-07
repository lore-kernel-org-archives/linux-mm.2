Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A99BD606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=g9tABVB1
Received: by kanga.kvack.org (Postfix)
	id 285826B00EF; Sun,  6 Dec 2026 21:20:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 236E06B05B4; Sun,  6 Dec 2026 21:20:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FFC46B05B5; Sun,  6 Dec 2026 21:20:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DBE496B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:20:23 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AFA468088D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:20:22 +0000 (UTC)
X-FDA: 85515582684.20.C17B3F9
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	by imf11.hostedemail.com (Postfix) with ESMTP id 9867240002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:20:19 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=g9tABVB1;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf11.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.161.42 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796610020;
	b=SmwMbAswtP1VEI1KgNdqmqRVNipURYy1+ODIsirF+jZm3in1XzUoEBLKDoCmhqvOJJtl6s
	LHo41ZaY4hTSip4VaiJkir3YhjynEVKavU4aTmgcFDswBiAAbhmY+3TLBWDubGk0EK7RBi
	Oa7mXGIFgy7eXBD8+K8YgNKATgLRDN8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796610020;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dGM+4p7jUfo8CgpVEAMzenQYwKHf0UE/49NTPK1Z6Kc=;
	b=16e9expIi2xyy7/iKrWEYABXY5x4+Im0yB0ggunT4Vv4rEmOqUBxTivEbqwb4+gXYMGfUP
	MOusaXAgA97A7LwmB1YDawH87N23CiDp11ZwTw5io4dh/Kjq47qESL9KidSqZmtebiff3a
	UcEgBJvIeoHOq4hRM7N4ngDIlW0vKmA=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=g9tABVB1;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf11.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.161.42 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71b7b706946so1184231eaf.3
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:20:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796610018; cv=none;
        d=google.com; s=arc-20260327;
        b=P2XciW9vVpl5Svsd3aW0qDr4EzcCtbQSZsfDBegv5aVRJwvpOjUMC2pzlaqUnHwk0b
         xbQP58rkX5xZ5iAPHDaIjNn9oGBCcKCKdHOCIkxgXai2ldCpEPfg1NGg2Q5iT0q3+L8U
         pxI68HDMYDPks1iVi1k+W89wTiwbTibyyA3epVp9/+v3yIizf2av4PCC8eYAPmGqeS/j
         OQp/Ismu0Oo5saVjoymopdnyJ3M9v/lvdM7Wrox3i/Rf9DjrARIlZWryBcfCXFsCL1u1
         JgUBaz5PPods6Ely9oTGRRntahzilxXgxZjW9pEMqFfW87gtFhJbYCXOfqKd83oUIsT/
         td/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dGM+4p7jUfo8CgpVEAMzenQYwKHf0UE/49NTPK1Z6Kc=;
        fh=oixKwTP8owtpgm7TjL+1OQyedRiSs0se8SIJCtJdz3k=;
        b=O9gBRqw4FyfLjHcXKrBhU10FpQ5ygXHgzsZ1rTj6MSoyDwBtnvqtE8S/oxOEWDtZKT
         5YDD/frT7CVO0HA6rTOyaujBDnM73gPpRDd4Hu8OE/XFKbYVsyVMZOJe4xQ38Od3eJ8B
         50hufsh1JFCXxUqBMhwd0hJI8OgrfaGYZ75Ab70Qu84T0KC/+/KZA6pVSiky2EMFJ9Hx
         7V86r08+5y+iUKzbs+RNbY1AJKBlisn/zO0/aJnNdlHa4zZKfNDkkGqHaialw83fd/AP
         +IZyZy+BAaliEHgfvkgSRf8ij01pR42XdOK9g07RTJNo3AbEzEh4ZJYNtDs8tzVag0su
         VMng==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796610018; x=1797214818; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dGM+4p7jUfo8CgpVEAMzenQYwKHf0UE/49NTPK1Z6Kc=;
        b=g9tABVB1p5G83R2D7uAY1V+JaAM8w2a/rOLStUyvLjmVox9uzWJtQknrbpAnv05wUC
         yaYwXPUOw9aI5Rndo9qO+DEDyMV83DSAdDd6dzpCpaaR8bxQlZjfRhq0o7QHzFL9J1nP
         Wv18ICgFq9stKF6Lntkinqe0s8gwUWhSpttaO/HQZbVGeAMKR5o9YPLqm81LEfLfof7Y
         8dypr8vC+2Yb6MYZ3lxgQItY7bnr0Mg27eWEnKyy2K3M5RyZUvbRQyJBPQy+ZPMMTrxN
         WFfehftfctYoi5zIrhFbzy26eh9bdhKJUqEWDSQSVevufkwnx0IKNbO/Br0OAztg/ZFb
         xSxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610018; x=1797214818;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dGM+4p7jUfo8CgpVEAMzenQYwKHf0UE/49NTPK1Z6Kc=;
        b=z9Ra5LwZd7K+LwDT26YYYyP8M2CQpZOalmyPl5ep6Fl5rWDyvZVl//fj/+iiSzWCON
         JuMSMbFFxrq+/N8v7XA89VxliI+VyT5MiWYUluMgo0KdzvjDxktCRMFPaiHWjZA1FMkE
         OAZzd8DINZTckeP2+b0wT+/cHnVyiMWyG77wzjCInKTk22TUp41iazXmEw2gy0MV0ylH
         F765v6qP3/PzMy7Z2bc7EElUpK3XS2H4sUvqimWyLw08FDSR/bpyrWQ4BC7OI/ZmdDGF
         SGjAbP7qAP/zp8tED4iZtCT1yI28D8j5STBGLd8HtaWsa5+A8sb0uHL1enqjY+lw2dpw
         QOGQ==
X-Forwarded-Encrypted: i=1; AL+hErHg1hVhIt+yILwdmzNMvxAAJsoecKTNOcLOlpXJZ0O4+PnAf6wzjLQ5U04pxQ9LlzBZ8wNuzXemKQ==@kvack.org
X-Gm-Message-State: APuU4Z+kXHnJ3ftnCfGMBpXvSm1JfUsBVcw/sGtmjiyLghbrvUNwQmW3
	1hFWawduQik8meNYksfJzPPO8RMTrb1oH6X4t8CepWwpK3MIB7WkyB1Kdq4IbxDhrMdKMynsg7/
	hym83xgq/8u6TmdFGn5wDImiQKlcH0jZA+y2PPLRgzA==
X-Gm-Gg: AZFdTZdLPo4JKNCoxu1DGcFU/tS1He9XAPV5EQr3KIMm+S7bfF8p48Jw44PuIIbiROb
	SJV8o7sUrXk6Q1xXo1w+x+ZZ1/38u7M1/goO9wZ/a7c8slVtDX6gKRmj1Zf2SF3+n/srlZ52pFN
	wtAJopX+HOWPBuM+fzeoOtYTwspABG527q3cKIOj5KuJG9HwKeKeCLrHlggpHWFKw7Fgg8+z/rq
	7gtruduJDsJNL+prZ1J5waU/Kz5mhj5acCY5Fbj6Yss4bAWdrcPGccrUa7FqzdvULabmdodgAUv
	PRdO0+pGaT5sAXLaRlz4RfuWIFrkRVbKqh0PVY+DSmfo53cvYllccNwbpiYEVjN17HdR/Nv8Svq
	EfVWxKH8739AoR8RPEgIkCVyj2mNa/zR357lDRMc=
X-Received: by 2002:a05:6820:821:b0:71b:79df:90c with SMTP id
 006d021491bc7-71bf20a3726mr7149571eaf.79.1796610018195; Sun, 06 Dec 2026
 18:20:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
 <20261204085859.42277-3-cuiyunhui@bytedance.com> <20261204100934.41d214ff@pumpkin>
In-Reply-To: <20261204100934.41d214ff@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 7 Dec 2026 10:20:06 +0800
X-Gm-Features: Aa3M54p68VILgoO9QnsB9po3ggMmNF4TNh7-jftxQAvrBmCLmfl_zx09HEHt5xA
Message-ID: <CAEEQ3w=+mRwnqw+grEvzJe_WVoF7uG_4w67Hy35eBFTz4MBCDA@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v12 02/10] riscv: add infrastructure for
 preemptible this_cpu operations
To: David Laight <david.laight.linux@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: dejm57kg63myiapwizuq5t37uyceroa3
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9867240002
X-HE-Tag: 1796610019-764936
X-HE-Meta: U2FsdGVkX18+26WoqAoZ1ERtiyN04fL3cF8UgELAqGykBz5inft1cKnDs2Xpg7gv4uo9WF9QuYLCM+rv6Box72lnDFxZXogUAPJR04WBJZeND4GUuepso2GPF3iLNjkzVbdzxEfyegseut6mCbdVz6DNR/iTYDjb/uT3HYqt2F3B11Px0Po0K9juVRIbVrj7WeNGo7Z14Wxx1i8ItQINNqfZGxZz3DU2mfe7WwNDVlUtp1XDWibsDHxIOn9HPaRw+voMdcnRdejs24bfVA8Qu28JsNXPBl8lUpflrWYpwm1P8zjZ9Q/3RKBl6x4XhROA16CqPm192LfW2bohHvdWTs8E+YF185cF4x4SZaaC0iitCmiNehSqtsT4cL4A0X6EkVwkJe+Zjj3qwRur856iAXxgaPtlP/QKoxyS/JQPpe1qCXP1luelZ/NsQi6YIMHrti1zbMoli/bLV6Uny9O96ljYIQSADFxd5sQR4q3JFG1nVKR0erc0Vsl5quwUoTTGPJWwu7tSLcTiGS2dTW3SXcr7T61kk4viwYBcUl8Ks7VrBkER2jrfS19UjJHljHZ1HhT+uWo6+V2xMJvwRdCsHPsP1J3ih3Fnz2J0vcFvmH+JYsXjT/Ahh40v2tg7dLhka+UhRyq9uVZElviiAv8Ul/1Id5R2HMZ9Bl5xYuy4TkAxEGbCIWLmpOzIJYGbO9NfRYt7/TgHc1qnR/jwq2tAzQiQTn4GCquQ0M0qz3WMLVT0hV0jRfGqwADxtSwYxyeBl1YWOFX/lwyKgT/vzSiuHIwb1omktDGZnt3iWINt+BjIQPvaunV9ZePp0rFaBN2SCIsNBF3htWvvqo9wTMR6NVdHtfIR7AI3T9Tzl0/INOBOwLb4HX515Ijo/9Vpts1XiDD6oOf4eANdrDYHKDwbAOpynpD2zA8nAEPPJxjA/cgtyxduaNIUKHnI3edv0dwH/z7YUpyP6P9Zp9M4alw
 p6GLEnkd
 M0WJoJH6MV+GFSB1PUd6kckAgrC79EslH9G5RE79Od3Lk1PsVW+87YwArVCUQlyXUEa6T4CHl1/v5O/KVoYaPCOziFR8I1xxq3V1VVSpdtWYznNyLGtox5smHHK6MzBZhOhwf1/1lUaC7J3JXYadq1UL+eTj81zqC1EUF5XEc77yfvz7zIVb9/i2FsjoBSZBSCNY7DTgyfc5gGDO6Safi6LXZRoHvXemBeyMc0FacmznLgm6sYN9h/Fss26D2mxqbirZBLxBWHTlGFsfsp9OJsaprFIUTtoVQRmaKW8GBGVKyWFd/f+w7Kdbyiqeg149753OwzExDnbnjZ3uMKvfnZU4TjfnOoEAqwJaE9Ckv/gT87seQpsxiTMwGqpJIvebTQ+YTWtDpyTz7tU5su3I8CKRhJv97uhHJVgcAYKK1jY1KaA+ZYASiM5gGF97cHY/T6LurPApBKC2BhLGYa9z0I/askksNjKG+vxMKFBLwnr/Bnn/lK9ERehLeQlCyBjJJYFFubCdK5VATcoFRzB5Dy+AVtxCGxLMdB4e7buGPGfjdhA+SCCr7DeDHz/ibVi6zW5IQwePjmb5lVScVdjPln2htpR5f7cymYhwnFTq6jt9d9UYU4Hp9HL1fOV4DCg+DOqgOySA6jn+7LO09WI6Z9rgcw6b6EmI3fW1tSkeyRHcXG8lJtCSA50DUIHlHQB0jR4IhybF2wr3U0zw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On Fri, Dec 4, 2026 at 6:09=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Fri,  4 Dec 2026 16:58:50 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > Generic this_cpu operations disable preemption or local interrupts to
> > keep per-CPU accesses on the current CPU. Provide infrastructure for
> > RISC-V operations to remain preemptible.
> >
> > Track the registers used for per-CPU address generation so exception
> > return can repair an interrupted operation after CPU migration.
> >
> > Preserve this state across exception handlers so handlers can use
> > per-CPU operations independently. Make the entry/exit protocol availabl=
e
> > to NMI-like paths, including SBI Supervisor Software Events.
> >
> > Suggested-by: David Laight <david.laight.linux@gmail.com>
> > Link: https://lore.kernel.org/r/20261108213254.67805ef0@pumpkin
> > Suggested-by: Jisheng Zhang <jszhang@kernel.org>
> > Link: https://lore.kernel.org/r/avG07pmpcLGkq5i-@xhacker
> > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > ---
> >  arch/riscv/include/asm/asm.h         | 21 ++++++++++++
> >  arch/riscv/include/asm/percpu.h      | 50 +++++++++++++++++++++++++++-
> >  arch/riscv/include/asm/ptrace.h      | 26 +++++++++++++++
> >  arch/riscv/include/asm/thread_info.h |  3 ++
> >  arch/riscv/kernel/Makefile           |  6 ++++
> >  arch/riscv/kernel/asm-offsets.c      |  4 +++
> >  arch/riscv/kernel/entry-common.c     | 30 +++++++++++++++++
> >  arch/riscv/kernel/entry.S            | 17 ++++++++++
> >  arch/riscv/mm/extable.c              | 18 ----------
> >  9 files changed, 156 insertions(+), 19 deletions(-)
> >  create mode 100644 arch/riscv/kernel/entry-common.c
> >
> > diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/asm.=
h
> > index 06ac38f733b0a..6515adb29dc60 100644
> > --- a/arch/riscv/include/asm/asm.h
> > +++ b/arch/riscv/include/asm/asm.h
> > @@ -81,6 +81,27 @@
> >
> >  /* Common assembly source macros */
> >
> > +#ifdef CONFIG_SMP
> > +/*
> > + * Save and clear the active per-CPU GPR state on exception entry. Ent=
ry
> > + * paths which bypass handle_exception, such as SBI Supervisor Softwar=
e
> > + * Events (SSE), must pair this with pcpu_gprs_exit around their handl=
ers.
> > + */
> > +.macro pcpu_gprs_entry tsk regs tmp
> > +     lhu \tmp, TASK_TI_PCPU_GPRS(\tsk)
> > +     REG_S \tmp, PT_PCPU_GPRS(\regs)
> > +     sh zero, TASK_TI_PCPU_GPRS(\tsk)
> > +.endm
> > +
> > +/*
> > + * Restore the saved state before resuming the interrupted context. tm=
p must
> > + * contain PT_PCPU_GPRS from the interrupted frame.
> > + */
> > +.macro pcpu_gprs_exit tsk tmp
> > +     sh \tmp, TASK_TI_PCPU_GPRS(\tsk)
> > +.endm
> > +#endif
> > +
> >  /*
> >   * NOP sequence
> >   */
> > diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/p=
ercpu.h
> > index bbb88a42b48f8..4d88c6830a7e5 100644
> > --- a/arch/riscv/include/asm/percpu.h
> > +++ b/arch/riscv/include/asm/percpu.h
> > @@ -3,13 +3,61 @@
> >  #ifndef __ASM_PERCPU_H
> >  #define __ASM_PERCPU_H
> >
> > +#include <linux/bits.h>
> > +#include <linux/stringify.h>
> >  #include <linux/thread_info.h>
> >
> > +#include <asm/asm.h>
> >  #include <asm/current.h>
> > +#include <asm/gpr-num.h>
> >
> >  #ifdef CONFIG_SMP
> >  #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
> > -#endif
> > +
> > +#define PCPU_GPR_PCP_SHIFT   0
> > +#define PCPU_GPR_PCP         GENMASK(4, 0)
> > +#define PCPU_GPR_OFF_SHIFT   5
> > +#define PCPU_GPR_OFF         GENMASK(9, 5)
> > +#define PCPU_GPR_ADDR_SHIFT  10
> > +#define PCPU_GPR_ADDR                GENMASK(14, 10)
> > +
> > +#define __PCPU_GPR_NUM(gpr)  ".L__gpr_num_%[" __stringify(gpr) "]"
> > +
> > +#define __PCPU_GPRS_VALUE                                            \
> > +     "("                                                             \
> > +             "(.L__pcpu_gpr_pcp << " __stringify(PCPU_GPR_PCP_SHIFT) "=
) | " \
> > +             "(.L__pcpu_gpr_off << " __stringify(PCPU_GPR_OFF_SHIFT) "=
) | " \
> > +             "(.L__pcpu_gpr_addr << " __stringify(PCPU_GPR_ADDR_SHIFT)=
 ")" \
> > +     ")"
> > +
> > +#define __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)                  \
> > +     ".set .L__pcpu_gpr_pcp, " __PCPU_GPR_NUM(pcp) "\n" \
> > +     ".set .L__pcpu_gpr_off, " __PCPU_GPR_NUM(off) "\n" \
> > +     ".set .L__pcpu_gpr_addr, " __PCPU_GPR_NUM(addr) "\n" \
> > +     ".if ((.L__pcpu_gpr_pcp =3D=3D .L__pcpu_gpr_off) || " \
> > +           "(.L__pcpu_gpr_pcp =3D=3D .L__pcpu_gpr_addr) || " \
> > +           "(.L__pcpu_gpr_off =3D=3D .L__pcpu_gpr_addr))\n" \
> > +     ".error \"PCPU GPRs overlap\"\n" \
> > +     ".endif\n"
> > +
> > +/*
> > + * Mark a region where the per-CPU offset and address registers may ne=
ed to
> > + * be rewritten by exception return after migration.  The three regist=
ers
> > + * must remain distinct for the whole region.
> > + */
> > +#define __PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)         \
> > +     __DEFINE_ASM_GPR_NUMS                                           \
> > +     __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)                     \
> > +     "li %[" __stringify(off) "], " __PCPU_GPRS_VALUE "\n"   \
> > +     "sh %[" __stringify(off) "], %[" __stringify(gprs) "]\n"        \
> > +     REG_L " %[" __stringify(off) "], %[" __stringify(pcpu_offset) "]\=
n" \
> > +     "add %[" __stringify(addr) "], %[" __stringify(pcp) "], "       \
> > +          "%[" __stringify(off) "]\n"
> > +
> > +#define __PCPU_GPRS_END(gprs)                                         =
       \
> > +     "sh zero, %[" __stringify(gprs) "]\n"
> > +
> > +#endif /* CONFIG_SMP */
> >
> >  #include <asm-generic/percpu.h>
> >
> > diff --git a/arch/riscv/include/asm/ptrace.h b/arch/riscv/include/asm/p=
trace.h
> > index addc8188152f7..338612cb5d28d 100644
> > --- a/arch/riscv/include/asm/ptrace.h
> > +++ b/arch/riscv/include/asm/ptrace.h
> > @@ -53,6 +53,10 @@ struct pt_regs {
> >       unsigned long cause;
> >       /* a0 value before the syscall */
> >       unsigned long orig_a0;
> > +#ifdef CONFIG_SMP
> > +     /* Active preemptible per-CPU operation, if any. */
> > +     unsigned long pcpu_gprs;
> > +#endif
> >  };
> >
> >  #define PTRACE_SYSEMU                        0x1f
> > @@ -145,6 +149,28 @@ static inline unsigned long regs_get_register(stru=
ct pt_regs *regs,
> >       return *(unsigned long *)((unsigned long)regs + offset);
> >  }
> >
> > +static __always_inline unsigned long
> > +regs_get_gpr(struct pt_regs *regs, unsigned int offset)
> > +{
> > +     if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
> > +             return 0;
> > +
> > +     return *(unsigned long *)((unsigned long)regs + offset);
> > +}
> > +
> > +static __always_inline void regs_set_gpr(struct pt_regs *regs,
> > +                                      unsigned int offset, unsigned lo=
ng val)
> > +{
> > +     if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
> > +             return;
> > +
> > +     *(unsigned long *)((unsigned long)regs + offset) =3D val;
> > +}
> > +
> > +#ifdef CONFIG_SMP
> > +void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs);
> > +#endif
> > +
> >  /**
> >   * regs_get_kernel_argument() - get Nth function argument in kernel
> >   * @regs:       pt_regs of that context
> > diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/=
asm/thread_info.h
> > index 523e95c1eedb8..4a123d40fbf4d 100644
> > --- a/arch/riscv/include/asm/thread_info.h
> > +++ b/arch/riscv/include/asm/thread_info.h
> > @@ -79,6 +79,9 @@ struct thread_info {
> >  #ifdef CONFIG_RISCV_USER_CFI
> >       struct cfi_state        user_cfi_state;
> >  #endif
> > +#ifdef CONFIG_SMP
> > +     unsigned short          pcpu_gprs;
> > +#endif
>
> While the value is only 16 bits, making this 'short' starts looking like
> a 'recipe for disaster', especially since the field name is the same as
> 64bit fields in other structures and the local variables are 'long'
> not even 'int'.
> It isn't as though you've dropped into some padding.

Okay. In v13, I'll use unsigned long for pcpu_gprs with matching assembly
accesses, and place it next to pcpu_offset in the first cacheline.

Thanks,
Yunhui

>
> David
>
> >  };
> >
> >  #ifdef CONFIG_SHADOW_CALL_STACK
> > diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
> > index f54c336bf547c..1f0639d807f1a 100644
> > --- a/arch/riscv/kernel/Makefile
> > +++ b/arch/riscv/kernel/Makefile
> > @@ -3,6 +3,11 @@
> >  # Makefile for the RISC-V Linux kernel
> >  #
> >
> > +KASAN_SANITIZE_entry-common.o :=3D n
> > +UBSAN_SANITIZE_entry-common.o :=3D n
> > +KCOV_INSTRUMENT_entry-common.o :=3D n
> > +CFLAGS_entry-common.o +=3D -DDISABLE_BRANCH_PROFILING
> > +
> >  CFLAGS_syscall_table.o       +=3D $(call cc-disable-warning, override-=
init)
> >  CFLAGS_compat_syscall_table.o +=3D $(call cc-disable-warning, override=
-init)
> >
> > @@ -52,6 +57,7 @@ obj-y       +=3D alternative.o
> >  obj-y        +=3D cpu.o
> >  obj-y        +=3D cpufeature.o
> >  obj-y        +=3D entry.o
> > +obj-$(CONFIG_SMP) +=3D entry-common.o
> >  obj-y        +=3D irq.o
> >  obj-y        +=3D process.o
> >  obj-y        +=3D ptrace.o
> > diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-of=
fsets.c
> > index 50fdfe75eaf78..9cfd0ee8e6316 100644
> > --- a/arch/riscv/kernel/asm-offsets.c
> > +++ b/arch/riscv/kernel/asm-offsets.c
> > @@ -40,6 +40,7 @@ void asm_offsets(void)
> >       OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
> >  #ifdef CONFIG_SMP
> >       OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offset)=
;
> > +     OFFSET(TASK_TI_PCPU_GPRS, task_struct, thread_info.pcpu_gprs);
> >  #endif
> >       OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_co=
unt);
> >       OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
> > @@ -132,6 +133,9 @@ void asm_offsets(void)
> >       OFFSET(PT_STATUS, pt_regs, status);
> >       OFFSET(PT_BADADDR, pt_regs, badaddr);
> >       OFFSET(PT_CAUSE, pt_regs, cause);
> > +#ifdef CONFIG_SMP
> > +     OFFSET(PT_PCPU_GPRS, pt_regs, pcpu_gprs);
> > +#endif
> >
> >       OFFSET(SUSPEND_CONTEXT_REGS, suspend_context, regs);
> >
> > diff --git a/arch/riscv/kernel/entry-common.c b/arch/riscv/kernel/entry=
-common.c
> > new file mode 100644
> > index 0000000000000..164505962d131
> > --- /dev/null
> > +++ b/arch/riscv/kernel/entry-common.c
> > @@ -0,0 +1,30 @@
> > +// SPDX-License-Identifier: GPL-2.0-only
> > +
> > +#include <linux/bitfield.h>
> > +#include <linux/compiler.h>
> > +#include <linux/percpu.h>
> > +
> > +#include <asm/current.h>
> > +#include <asm/ptrace.h>
> > +
> > +/*
> > + * If the interrupted context had an active per-CPU operation, rewrite=
 its
> > + * saved offset and address registers for the CPU on which it will res=
ume.
> > + */
> > +void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs)
> > +{
> > +     unsigned long pcpu_offset =3D __my_cpu_offset;
> > +     unsigned long gprs =3D regs->pcpu_gprs;
> > +     unsigned long pcp;
> > +     unsigned int reg_pcp;
> > +     unsigned int reg_off;
> > +     unsigned int reg_addr;
> > +
> > +     reg_pcp =3D FIELD_GET(PCPU_GPR_PCP, gprs);
> > +     reg_off =3D FIELD_GET(PCPU_GPR_OFF, gprs);
> > +     reg_addr =3D FIELD_GET(PCPU_GPR_ADDR, gprs);
> > +
> > +     pcp =3D regs_get_gpr(regs, reg_pcp * sizeof(unsigned long));
> > +     regs_set_gpr(regs, reg_off * sizeof(unsigned long), pcpu_offset);
> > +     regs_set_gpr(regs, reg_addr * sizeof(unsigned long), pcp + pcpu_o=
ffset);
> > +}
> > diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
> > index 628b85e3915a7..bb50317deecc5 100644
> > --- a/arch/riscv/kernel/entry.S
> > +++ b/arch/riscv/kernel/entry.S
> > @@ -198,6 +198,10 @@ SYM_CODE_START(handle_exception)
> >       REG_S s4, PT_CAUSE(sp)
> >       REG_S s5, PT_TP(sp)
> >
> > +#ifdef CONFIG_SMP
> > +     pcpu_gprs_entry tp sp s0
> > +#endif
> > +
> >       /*
> >        * Set the scratch register to 0, so that if a recursive exceptio=
n
> >        * occurs, the exception vector knows it came from the kernel
> > @@ -281,6 +285,16 @@ SYM_CODE_START_NOALIGN(ret_from_exception)
> >       move a0, sp
> >       call riscv_v_context_nesting_end
> >  #endif
> > +#ifdef CONFIG_SMP
> > +     REG_L t0, PT_PCPU_GPRS(sp)
> > +     beqz t0, .Lpcpu_regs_restored
> > +     move a0, sp
> > +     call riscv_pcpu_regs_fixup
> > +     REG_L t0, PT_PCPU_GPRS(sp)
> > +     pcpu_gprs_exit tp t0
> > +.Lpcpu_regs_restored:
> > +#endif
> > +
> >       REG_L a0, PT_STATUS(sp)
> >       restore_userssp s3, a0
> >       /*
> > @@ -341,6 +355,9 @@ SYM_CODE_START_LOCAL(handle_kernel_stack_overflow)
> >       REG_S x3,  PT_GP(sp)
> >       REG_S x5,  PT_T0(sp)
> >       save_from_x6_to_x31
> > +#ifdef CONFIG_SMP
> > +     pcpu_gprs_entry tp sp s0
> > +#endif
> >
> >       REG_L s0, TASK_TI_KERNEL_SP(tp)
> >       csrr s1, CSR_STATUS
> > diff --git a/arch/riscv/mm/extable.c b/arch/riscv/mm/extable.c
> > index e252eba55edec..cb64c58148a83 100644
> > --- a/arch/riscv/mm/extable.c
> > +++ b/arch/riscv/mm/extable.c
> > @@ -27,24 +27,6 @@ static bool ex_handler_fixup(const struct exception_=
table_entry *ex,
> >       return true;
> >  }
> >
> > -static inline unsigned long regs_get_gpr(struct pt_regs *regs, unsigne=
d int offset)
> > -{
> > -     if (unlikely(!offset || offset > MAX_REG_OFFSET))
> > -             return 0;
> > -
> > -     return *(unsigned long *)((unsigned long)regs + offset);
> > -}
> > -
> > -static inline void regs_set_gpr(struct pt_regs *regs, unsigned int off=
set,
> > -                             unsigned long val)
> > -{
> > -     if (unlikely(offset > MAX_REG_OFFSET))
> > -             return;
> > -
> > -     if (offset)
> > -             *(unsigned long *)((unsigned long)regs + offset) =3D val;
> > -}
> > -
> >  static bool ex_handler_uaccess_err_zero(const struct exception_table_e=
ntry *ex,
> >                                       struct pt_regs *regs)
> >  {
>
>

