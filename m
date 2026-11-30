Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1ACF606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TEVXxXdf
Received: by kanga.kvack.org (Postfix)
	id D4D6B6B05B0; Mon, 30 Nov 2026 05:31:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CFE366B05B1; Mon, 30 Nov 2026 05:31:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BED266B05B2; Mon, 30 Nov 2026 05:31:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 923566B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:31:51 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7AF11809DE
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:31:50 +0000 (UTC)
X-FDA: 85491419580.19.0AB68D8
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf17.hostedemail.com (Postfix) with ESMTP id 827494000B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:31:48 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TEVXxXdf;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of vitorhg20080@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=vitorhg20080@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796034708;
	b=FWUOC3fBGrOHTymRs4Uxgx/vudlCmZeX1TH/929AFlUY5O1yWM40sLuhEELDPxZ6myZY24
	o0r4EIYv9DBrVvkXId2/67O+gQcL7UMwy+2xkP6mu0Pbsqgv+EAUB33NmD/nFyxIsCJhFe
	kB/M0vky0HZN0uj7E0U/9+iLosTtNqc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796034708;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b+qKZCRz9UpNg0RjJVmXvKzXjGo6KAppN+gfjA0Cmzw=;
	b=5UP2KIjPZqfZWJKg1Tr0TXhQ4/HnYIuPYOoPZfa/cECcvUnQTB2K3TAjts0Hr9ZofAvsux
	EVuNM4Rcpui/sQLpoNF9F+8DRYbIXUPgp+SshDx+SJtmiyqJ+xqclYEKTvXzPgCerF8IBa
	h7gnAEpoIvYMxcNqwlBBRaaEjXH0e9o=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TEVXxXdf;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of vitorhg20080@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=vitorhg20080@gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso127041015e9.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796034707; x=1796639507; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b+qKZCRz9UpNg0RjJVmXvKzXjGo6KAppN+gfjA0Cmzw=;
        b=TEVXxXdfNdLv0VZH0P14p3DJjBVCBpQ6s0F/T8PV7ME4Y7qoP0MvJM+pRXLbyok3jP
         KW0khxFEJvQPUrWKoM0pJ5TOVrr56lltIRjcKH/C3wFodzTpysvh39V8eg8RkuL7QM+2
         RlK8MvSz6FtpYBbtrdCESnpEN3laPHN0T3VrfJvAq0fvQ2b+bKo6+EiQkab9Z6p/FOdK
         +dnjLIL7KY+uF9XcQHBJr9skckgCZL9XinQDslxXh3yZnK6vuKne15hqkTSTOB5kuSeP
         Kagneb6zY/xDpPPWeFcmlkz97REj+CeRwpMBXag/+IkjqkxOXSMxUYZ2oCsvROuBkBgH
         1y2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796034707; x=1796639507;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b+qKZCRz9UpNg0RjJVmXvKzXjGo6KAppN+gfjA0Cmzw=;
        b=tmv8GIDr4uOI9M9l72ydPIXQrh3xnxuQcORe4eb5+qTRE7jo5QrnaA6LGkHEGTbnX9
         jNTGu9Bzr3ysIEFxBxe8tsPfZhtACks5ekuVsSTMxtJr/EhWs+hNrTYK5J/ERbqThTCO
         +CiIjunwupYEDTYmLYZbrgUb4efEQPHXDGPE4CdYytl8QSytIml6tpfnK/toLOWsOUvE
         TuEzHNtOznRdH2Wm9RKWOFmvyyKMXqfTjr9NvJSCOwrM8SL1eIh6hrUEkn1AIccBr02z
         ZbK0n2kgJbl1bt6G24/ozhMdWp4Ajv1Yu3PPwPL5SojOqioBrLlmHv4i67TRkkypiMYS
         P81w==
X-Gm-Message-State: APuU4Z/+VuSH1TgIWvYLnjhgeZIFPcP3ooV+O+SjnVRRYI+b/KnKoH+a
	QWlmJVCpdl/mnxlz7BfA7DTWJ65FUVEU1mhpD6jufW0+gKwq739mX6ti
X-Gm-Gg: AZFdTZczEoH6OqwTRJWuT3fQNrpQK4Hw/Ub9IqZq9iyRzLrimP3I3yu6JPRS7rxNO96
	fQOUZix3Xu28YuFDqMs1h5oUkBitp1Ab/iQBlqufcTuP8N+ilTSNN6Y+MTu22Z7iDnCCh4fvReH
	8aKU4PHQJdPgcFHOWgvMykrrR2mtyTF/H5Pm7FSHqhSYiDME+OAucxn9EU6ARbR6P8AOEuU/0K2
	1prUYrVeOKkbAJoGlj2Zz9LZy4zweyxV+tPP9SdUsxUxRVntg9Ol8vAlHfllRxBB4ZXf6VoUcVt
	6N+8MWf2A+YyGSpdMdqk57h9Jtc/axhuBAOn+GUoDSqAeA/nYPLBlwrbQDe5C2ousokgc9G8zZI
	GSUTzWIpHARjZskIgTP3h9bkUSnLwV6LJlpPEULGIJINYlNip5nOqvZamNpI7xE2aqdLGTAYv8F
	l1yHGqb43KzFQGcpCw+l5AcIgakpaudNw7ibYCsUbOlVP3m0IDJQWfx/1LqhYoOBPfjqpa3nUeW
	jpTN/HT28tRTXaSeirguxAZsTscwvapKPkq7m8wgPaGNgQIvbeTpDdzVW03MbdG2/72rspE9MuJ
	fyVMSkJu/AunLsz3ZCdk4Yn7N6X+oNQ6Up9nlf4tgn2aO1PmDJ2Ca9LkKk7QnAmeUCkKhZP4Gqq
	c
X-Received: by 2002:a05:600c:6219:b0:4a1:d087:f6ab with SMTP id 5b1f17b1804b1-4bb8880badfmr634609975e9.18.1796034706659;
        Mon, 30 Nov 2026 02:31:46 -0800 (PST)
Received: from dom0 (bl20-90-91.dsl.telepac.pt. [2.81.90.91])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1026759855e9.3.2026.11.30.02.31.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:31:46 -0800 (PST)
Date: Mon, 30 Nov 2026 10:31:43 +0000
From: =?utf-8?B?VsOtdG9y?= Hugo Silva <vitorhg20080@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-mm@kvack.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	jack@suse.cz, kees@kernel.org, david@kernel.org
Subject: Re: [PATCH RFC v2] riscv: Synchronize instructions written to
 ESP32-P4 PSRAM
Message-ID: <aw1P3YCtUN13aiRy@dom0>
References: <20261125233020.1380594-15-vitorhg20080@gmail.com>
 <20261127221346.197911-1-vitorhg20080@gmail.com>
 <sashiko-outbox-239081@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-239081@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 827494000B
X-Stat-Signature: idxcrbay5ff61iexx9bu33a84m6y1b97
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796034708-936150
X-HE-Meta: U2FsdGVkX18C/NAqjNHUbdnnpQTF7757NCIVNV+cTqxj4UOdDdKYNPq8Jr+6YxseuZVe4A/0+muHXAuKJCUtVb6Inib38E1IYfCjOfiSasi54gKgIqjxmKcf+GdzA8Tcfd/nyk9ty76FYMEDWdQMl8HNAFMrPrDNbgYlwjF4z969LFsYGKbIVJnX4Rk5sgQ8faEKnUFx7on1q6wqrnoT3lo43aHMB14Ahy+l0ZSF/VSBHADMCRamU1fixbkA2PIvCzw9Uh09EcJQEhiRbZlt+LzjD8Xhe+7afnPCRqQFJ386RmQ8fDzI33sixzAcu2YH+r0JlXR1OxmEcsudTTNIPK0uactAQ8IUIMZ7w6XLWRLtyFn21yNzH+0BYgafSXdSqH9/3ttkMtJwR/kLgXcmIrKOYvc+N2lQh0M7QUJyPNOt6LyHraTpoawP7PjBsRKKvzx7ne0pSPULOzOdlN9l3mkt1B6ck/mBO/Ra2vmAVEROGjeSE+gqhl/kdd1A4/aAHWz0XHzretVN7DDuig1b2INQWx9/6/MbjEfvbsDSPRsmkMDUZd4LS8/h0hingA8DGCU7UMP4uvkwBIkKHCzpaPNZKmkaXBV6thwC0j4rgRXJEPNeUEiK6JCoAP4iYx8wFEnSsCcdd6Xmc9sJlH1cIF/y+lEeFPZF/ijhMut+PdAwr4ko19uFXJWd6peLRMRt8hGHftZP1V0S2iczEtrv1f9z7Fa06ikbFe1DZ8tzLloGx7vBr6GgkrmSrA6J88ybNGDwAFtASmnB+uN8gZW229Ajz+tFXpw9bfbxyKZTUTbS3HstN3P4rwFTQDyXd57BXznAY2anhDlxKciygklEklTgK5JrU/TOmgRlNSEgTjtrTXB+9vtXdMbQmClR1jAl4DLnNtdSWIitMtqDWTqzFy58szMorYbEq5X8aPpu/WS3xoVgvruTFiNDR5L/hl0ju9HR1noTLUgDJ8X4Zyf
 +GHYpIRM
 BJwQhf+hlht/HfAVpJoWe+2T6Mg1ER6MfX25yjJGK4gyUUTX5RmheuGRJwrbXXKzWmOECwafYOb9T4npgiVVmElYqSrR5Xtso8lm0WVGTULJbH++xhq0drMDvuVNfxi7eKkAdu96xOvUvhsMEPjM5pul6RHB1YF4HL5Z/rZ2wtMwe4OG81Gm++QKVGSAZH5DP7Y7a56qudAcI8u43TzLHm8qEg9sjU1ux0fTxqJS0Ec+4NYR715X00fQ/AS8RkK/C3oGSVveAiStjtAboCGm4aUX1AXZzd+snxdnANa5ylq4NgcCz5kqPizKvfawL9+p/JTilo8VGrebXITabns6hEEv8fsRuAKEDrWFXa/dS3tMpG/PD6ZxB7dfIgWxkAjOs6E8q0v08vSCT6m4+hkKAXPSniWKLtKvZRSsukrP8QhiRejG6Yl+DNCDRdkeXn8+DhLHDV7yrpw2mgs9/PF88nswVLCU7Y21iR3OfSh/7dtThk+Uf5D7B5YiJUFaUOMFylb23AJsO5uHR8a0xxNwdgOwtTnbWCnyYlGF8Jd97iuXFeflvdC4D3pDD26CevHLMp7FyTe2Tx40ADbaRjfqq92LZlXl3DbSJ6DAubdaO7kSRyhzyENFW1D+1l1EKuCTsn6/WebJ6d6FEJWfINOYGXaxqz3TmKLGP0bSrlyOu/JcQl+ExPHmMhap+zGv78OcgtCivrSYkzZt5nVT51wVMVrK526DNJAodi26JbAVkxD3nkofX8bGOAcUeIScPkpK6buXdAkBLj7M1sepv+qY2KCv7hmwf/swD+Jz/+1O/IwL++hO3y+DJBlTHJ8LzR8yjR9f/zlaIV9UIMvft7EmVcNhMCeC+eLMJ6YLq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 10:16:31PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] riscv: unconditional compile-time ESP32-P4 MMIO access in
>   esp32p4_sync_text()
> - [High] riscv: missing ESP32-P4 PSRAM cache sync in
>   flush_icache_range()
Preparing a v3 of 14/19.
> - [Medium] riscv: CONFIG_MMU guard mismatch for esp32p4_sync_text() in
>   patch.c
Nope. bot got this wrong. Patch 1 of the RFC defines
CONFIG_RISCV_ESP32P4_CLIC. This depends on RISCV_M_MODE on which in
turn depends on !MMU. I have checked this with olddefconfig on the full series.
When CONFIG_MMU=y is set, the Kconfig drops both RISCV_M_MODE and
RISCV_ESP32P4_CLIC, so the reported combination cannot happen.
> --
> 
> commit e405e543af82d7fb854ccf2765af90d8953d2261
> Author: Vítor Hugo Silva <vitorhg20080@gmail.com>
> 
> riscv: Synchronize instructions written to ESP32-P4 PSRAM
> 
> This commit adds ESP32-P4 PSRAM L1D/L2 writeback and L1I invalidation
> helpers for patched kernel text, executable loading, signal trampolines,
> NOMMU mappings, and the riscv_flush_icache() syscall.
> 
> Link: https://docs.espressif.com/projects/esp-idf/en/stable/esp32p4/api-reference/system/mm_sync.html
> 
> > diff --git a/arch/riscv/include/asm/cacheflush.h b/arch/riscv/include/asm/cacheflush.h
> > index c2b0a2928f067..a5c20d7d1c9d8 100644
> > --- a/arch/riscv/include/asm/cacheflush.h
> > +++ b/arch/riscv/include/asm/cacheflush.h
> > @@ -85,6 +85,12 @@ static inline void flush_icache_range(unsigned long start, unsigned long end)
> >  	flush_icache_all();
> >  }
> >  
> > +#ifdef CONFIG_RISCV_ESP32P4_CLIC
> > +int esp32p4_sync_user_text(unsigned long start, unsigned long end);
> > +
> > +#define flush_icache_user_range_checked esp32p4_sync_user_text
> > +#endif
> > +
> 
> [Severity: High]
> Does leaving flush_icache_range() as a fence.i-only operation miss kernel
> paths that write executable text to PSRAM without going through
> __patch_insn_write() or flush_icache_user_range_checked()?
> 
> For example, loadable kernel modules copy and relocate text directly in
> memory and rely on flush_module_icache() -> flush_icache_range(), and kgdb
> single-step breakpoints write opcodes via copy_to_kernel_nofault() followed
> by flush_icache_range().  On ESP32-P4, those paths will not write back
> L1D/L2 or invalidate L1I, leaving stale instructions in the instruction
> cache.  Conversely, __runtime_fixup_32() calls patch_insn_write() twice on
> adjacent 4-byte instructions before calling flush_icache_range(), so
> hooking __patch_insn_write() runs the five-command MMIO cache sync sequence
> twice on the same 128-byte cache line for every 32-bit runtime constant.
> 
> > diff --git a/arch/riscv/kernel/patch.c b/arch/riscv/kernel/patch.c
> > index 2b5adf01c5502..7ef5565765e63 100644
> > --- a/arch/riscv/kernel/patch.c
> > +++ b/arch/riscv/kernel/patch.c
> [ ... ]
> > @@ -173,9 +180,136 @@ static int __patch_insn_set(void *addr, u8 c, size_t len)
> >  }
> >  NOKPROBE_SYMBOL(__patch_insn_set);
> >  
> > +#ifdef CONFIG_RISCV_ESP32P4_CLIC
> > +#define ESP32P4_CACHE_BASE		0x3ff10000
> > +#define ESP32P4_CACHE_SYNC_CTRL		0x98
> > +#define ESP32P4_CACHE_SYNC_MAP		0x9c
> > +#define ESP32P4_CACHE_SYNC_ADDR		0xa0
> > +#define ESP32P4_CACHE_SYNC_SIZE		0xa4
> > +
> > +#define ESP32P4_CACHE_INVALIDATE	BIT(0)
> > +#define ESP32P4_CACHE_WRITEBACK		BIT(2)
> > +#define ESP32P4_CACHE_SYNC_DONE		BIT(4)
> > +#define ESP32P4_CACHE_SYNC_MAX_POLLS	1000000
> > +
> > +#define ESP32P4_CACHE_L1_I0		BIT(0)
> > +#define ESP32P4_CACHE_L1_D		BIT(4)
> > +#define ESP32P4_CACHE_L2		BIT(5)
> > +
> > +#define ESP32P4_PSRAM_START		0x48000000UL
> > +#define ESP32P4_PSRAM_END		0x4c000000UL
> > +#define ESP32P4_CACHE_MAX_LINE		128
> [ ... ]
> > +static int esp32p4_sync_text(void *addr, size_t len, bool fatal)
> > +{
> > +	unsigned long start = (unsigned long)addr;
> > +	unsigned long first, end, flags;
> > +
> > +	if (start < ESP32P4_PSRAM_START || start >= ESP32P4_PSRAM_END ||
> > +	    !len || len > ESP32P4_PSRAM_END - start)
> > +		return 0;
> > +
> > +	first = ALIGN_DOWN(start, ESP32P4_CACHE_MAX_LINE);
> > +	end = ALIGN(start + len, ESP32P4_CACHE_MAX_LINE);
> > +
> > +	/* Allow interrupts between chunks if they were enabled on entry. */
> > +	while (first < end) {
> > +		u32 size = min_t(u32, end - first, SZ_32K);
> > +		int ret;
> > +
> > +		local_irq_save(flags);
> > +		ret = esp32p4_cache_writeback(first, size);
> > +		if (!ret)
> > +			ret = esp32p4_cache_sync(ESP32P4_CACHE_L1_I0, first, size,
> > +						 ESP32P4_CACHE_INVALIDATE, 1);
> > +		if (ret) {
> > +			if (fatal)
> > +				panic("ESP32-P4 text cache sync failed: %d\n", ret);
> > +			local_irq_restore(flags);
> > +			return ret;
> > +		}
> 
> [Severity: High]
> Will a kernel built with CONFIG_RISCV_ESP32P4_CLIC=y poke hardcoded MMIO
> address 0x3ff10000 when booted on any other RISC-V machine whose memory
> overlaps 0x48000000..0x4c000000?
> 
> esp32p4_sync_text() only checks whether the target address falls within
> ESP32P4_PSRAM_START..ESP32P4_PSRAM_END before accessing
> ESP32P4_CACHE_BASE, without verifying at runtime that the running platform
> is an ESP32-P4.  On any other platform or QEMU machine with RAM in that
> range, boot-time text patching will fault on 0x3ff10000 or time out and
> panic().  SYSCALL_DEFINE3(riscv_flush_icache) in
> arch/riscv/kernel/sys_riscv.c also changes its behavior at compile time
> under CONFIG_RISCV_ESP32P4_CLIC rather than gating on the running platform,
> and flush_icache_user_range_checked() adds SoC-specific hooks across
> generic fs/ and mm/ code instead of using standard architectural cacheflush
> callbacks.
> 
> [ ... ]
> 
> > @@ -208,10 +342,14 @@ int patch_text_set_nosync(void *addr, u8 c, size_t len)
> >  	int ret;
> >  
> >  	ret = patch_insn_set(addr, c, len);
> > -	if (!ret)
> > -		flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
> > +	if (ret)
> > +		return ret;
> >  
> > -	return ret;
> > +#ifdef CONFIG_RISCV_ESP32P4_CLIC
> > +	esp32p4_sync_text(addr, len, true);
> > +#endif
> > +	flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
> > +	return 0;
> >  }
> >  NOKPROBE_SYMBOL(patch_text_set_nosync);
> 
> [Severity: Medium]
> Does this fail to build if CONFIG_RISCV_ESP32P4_CLIC is enabled alongside
> CONFIG_MMU=y?
> 
> esp32p4_sync_text() and esp32p4_sync_user_text() are defined inside the
> #else (!CONFIG_MMU) branch of #ifdef CONFIG_MMU in
> arch/riscv/kernel/patch.c, whereas patch_text_set_nosync(),
> arch/riscv/include/asm/cacheflush.h, and arch/riscv/kernel/sys_riscv.c
> reference them outside #ifndef CONFIG_MMU.  In addition,
> CONFIG_RISCV_ESP32P4_CLIC is not defined in any Kconfig file in the tree.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261127221346.197911-1-vitorhg20080@gmail.com?part=1

Thanks,
Vítor

