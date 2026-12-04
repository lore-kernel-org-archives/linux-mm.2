Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2074C606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 21:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/DU9Uog
Received: by kanga.kvack.org (Postfix)
	id 3243B6B00EF; Fri,  4 Dec 2026 16:27:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FBA56B05B1; Fri,  4 Dec 2026 16:27:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 238A46B05B2; Fri,  4 Dec 2026 16:27:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E53CC6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:27:57 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 744B614051C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:27:57 +0000 (UTC)
X-FDA: 85507588194.27.CA8B1CC
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf23.hostedemail.com (Postfix) with ESMTP id 940AF14000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:27:55 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="C/DU9Uog";
	spf=pass (imf23.hostedemail.com: domain of vitorhg20080@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=vitorhg20080@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796419675;
	b=snATUdVtjCWirvhU7gMLqHs/QXFZx16lyTLT1syzVu3IpihxaHi/ylnhkmrgeQeYpxA5Oh
	mBi+rY6dg4joDIsfCYPaQNQjJgFZKRcx82ovtg7efOM4n7TGJdNZ4EI5MFb358GKUTFIhW
	H6XT4dlcvEnJ2CoCx66SYQUzZ2r+i0s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796419675;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K6q6vAJI41WyHiWgBD34F+6PNlG/ECQ+be47XDLAmD0=;
	b=iwWBd87KYywFXIG1sI0BB3j0YZaM4ZmMDxxC1wNKVurWU6DTd8MhNljcH/sw5T8anFVh1S
	m2Ukm3FJXn5Mtgwz/6OjNa2RACQtNXYu3mwIWdOMNwSljvFnuxhg2ujGRZj0u3aI6pYDrD
	bs639QsXCa1/8Qf6RVOkXBb0JrD9aOc=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="C/DU9Uog";
	spf=pass (imf23.hostedemail.com: domain of vitorhg20080@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=vitorhg20080@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso21511645e9.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 13:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419674; x=1797024474; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K6q6vAJI41WyHiWgBD34F+6PNlG/ECQ+be47XDLAmD0=;
        b=C/DU9UogxcqN73DCcwNKI0X5HmCT06xwweC8nOJ30/UZyaGKeobigrTcmT2CBsfl9N
         1y2C4VChIk6BUoIWAQ6auYKmKXdJdWJzOdLiXmq1+U75FNu4dxZgyKW42jb1oW8tfLYN
         HPePZifLFLuAgL7ryTHXEf5a4YRRjlBZzQrjwpn+1v0X6PymFFFetFphYHeOm7iofCvm
         RBxFJw3lysBNVHkTiy4wjRXBPXimSa5teJluSWyt4t8ghsHIzKCMJ5xIpNULSOEmlkg1
         hgmk1cW7V9vnUzdJqK9srPz8892w8ThHpUXHtRXKvtlLMZpYZiS8VpImN/37i/26YQIr
         WdUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419674; x=1797024474;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K6q6vAJI41WyHiWgBD34F+6PNlG/ECQ+be47XDLAmD0=;
        b=gaham78i97CpOxvKCw81G9QarR0YHmhCT5Lbc5wmS88vs1eBQyTqNnYrDsSJehZkEY
         n48mcQmHs+iLenUXNoxfr10JR6S8dqYWPIMIb99fNIJF4WmgEzt/ydXJORBzLqx5xZnI
         8PNuJ0zZT1atnPSBYm1nnAEa+XVWF34SeTiCdGbYXtiSbRJYPSSXmUJ+yKUACv5mI43j
         uWDljqb10O3Ty+bpQi5Kp0KMLjSdlLbXZedga34e7MsqT9olmZ3yXzZ+W0MBhdbmUqtM
         oV8FBXIM1V2Tay1nLbcokbdWVpGj/qzIgHdAY/rx/UyQBi874jsTEQY0A/oLCZwJbW7Y
         SVDw==
X-Forwarded-Encrypted: i=1; AL+hErF0qb7fqVWR8HTx8GxRF3UPXFS+IjkJDVzjPJWYwUETg2NYVeAOfOmnsVVKeBb+t3i7O7O/v9zhsg==@kvack.org
X-Gm-Message-State: APuU4Z9xrU+EDR5u3iIA7kABXxsgeo5T1Z6AC3UEr9D87NU9UPLcQZwr
	gV50Lq4tnh720arEiJwsRWfdxNe+zD990dDucyWZPnpt4ojYLNr/SX7D
X-Gm-Gg: AZFdTZdkuxZmfhA+UKdYPZGvIjhRhDuwvKKdsUNvpE8pSXh6FshXQ/4oSTvD62O2yRf
	9C9sCLXQRbAKzw0bZdUH1M0sb4clryP9zvS3emUMIul1eSG9ZJYK0amW9oAfqT03sITD2Qy7rC4
	5mgosMQXWg3gn9RG2n9KhB5y0nou06ifBmz2EEVmb7/ml/PVb7Y94CxCeaS+KZ64PNhJPQ2jqy+
	FVqHtaIYuRU4WLnsTySNccECraTJpN6Xj8IsH0STJzk2nJ6FwKC5FitA1BYlQTchv27OKmO7JQI
	Jwk0L3f8OTSaCpTBduKOwTMnmAG6iL9FTsWFB2GboKkBhbhhuGIYsNfZ8jdQIe0BvU4+LXB4HcW
	EHnyGg3UqRy5ghJIB+IVqZlo4yixOrSuJAQ5nDcbWitUEzWQiXqX8mS/a3kG2YuQDkefwmPtoXY
	jmvX+NCAyGnqJfn8E9T73Xb9h/xUv2c7hhGXCwyKiyw5WKxeB6TLBShdDX+MppTKvPhJIa06hzp
	I+o/HdmLPta4NJs2Pr7oeeakThXP4M3h0vF6/RvbnRC+mZgEPJ42t92sJGku6l4tko33Q2wo4Pq
	9C6hpqm2KuftIBoCMVQ/BtMgP79FZViI3okPiFNUmaEUzZud1pbjUrmQiOEIOjJBbmK/RUNosSU
	=
X-Received: by 2002:a05:600c:1f8c:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bbeb8ae8cemr68360135e9.13.1796419673984;
        Fri, 04 Dec 2026 13:27:53 -0800 (PST)
Received: from dom0 (bl20-90-91.dsl.telepac.pt. [2.81.90.91])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm152934795e9.1.2026.12.04.13.27.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:27:53 -0800 (PST)
Date: Fri, 4 Dec 2026 21:27:51 +0000
From: =?utf-8?B?VsOtdG9y?= Hugo Silva <vitorhg20080@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, 
	kees@kernel.org, david@kernel.org, akpm@linux-foundation.org, linux-mm@kvack.org
Subject: Re: [PATCH RFC v4] riscv: Synchronize instructions written to
 ESP32-P4 PSRAM
Message-ID: <axMvhwS3HGQ-58PA@dom0>
References: <20261130122328.280061-1-vitorhg20080@gmail.com>
 <20261202205804.435026-1-vitorhg20080@gmail.com>
 <sashiko-outbox-248657@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-248657@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 940AF14000B
X-Stat-Signature: athuoxr7f5f5em1rpxjxhrwtfbdrycaz
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796419675-526567
X-HE-Meta: U2FsdGVkX187r5WLmF94FNTV7cHZ4uVrOlfdVeiPEDS/aaaboElkFh0nUPocOGv0lFNZVsv3Z7LkySGR3fCPwT+HMI/RQBi4a7uO6Wz6TTcNZb+M8LLWVWwVUA6I1S7+B6dQoCIWoJpaA4n4BClEM3KuJBdZEwvg5LHpcpYcpvldmrLSGiiT45P6iR6irq6K1nsDIn1KakoldAs831hh59a2NJEMjNAHXq/DVE1ipsweNPHKDkbiH3drYL35lSMM61SSz4/Riw5KFjDlvzJ5cPVDpn/4iCHjpSTUKDmGm5KRGbRXFOUfObqsoXDf8kW8LGg8texpiY8q0iDWo9hhEPdc8usZhBx/WPfCCiAmPnWO+eu9RpI9nI/Y3kMxXAqC523GpdcSvVRhoJP2cXEtJP0LZa+jcG0oPsVlzJ4UKpAuOhGKBzo4n3DEWQcteUENccn1F2WDH+0vMhz4dZPR7gH5d2yS4gBcC8ESeSg/vv86MOhBylFIV2F4gU9egSux7kjCPjOO05auO7wjGlF9ucXTWqWxtdZC/0NVgbR7fle9cviGkhKuOZMJ/eLxjMZR/N00kFRKGAYd27mzO3zrCsPEvS1o47uUAlRRI6dQjWDJbayRbVdvOQJn8N3ZTIH+7fW1AKCvKuAvIY4q7+1RWviGye9gbWyyYYUOSSA0MItWGdHgwsqWaO79813jLhfAVW9lCQm+ipjoIRnEU0+8GBla2hOI7pUOHo2sAcl29NlOBB42b4AF0TLKdfg1M6Exw8llYYuCUFnlMAxR83TJRersKBVToJsCyhGbe7S0otKnCZm6XJTgsggsw/PvfYY5OwmqmvbC/aixbjJKGX+R7MI2tWJi6i/gcICsZ9KgvzyIWurtuhW+9xB0/4WCNGKjRIPvzM1Q8fT5iYEo6HqVotxebKNTEPVeOlesNG6/KV/frfRxur3FqZxFa/QnZNwTQAPzu7Ph27z2LpLRFGv
 0hsMdV6i
 4sx6jN1aQgk71Hjtid0esuRYwmAe4i+Tm/xdx2oLj8JuiaD4u1GdyC0FmXxZ3Bl+3eI52pEG42+hZ2HOht5L2mGgyJ/n5RHdLi+OWHYtgy1rdtow8WIVcyddNBgc2xTCxNDtsTTK0vAPNdR65yvO48wEIc0KkpcV5OLh++aSh6XmIauC0g/ScuNTLCPhT0sHCrhgxo4vGn7HgNJJcxqZGPkwE+e2LGx2xnyVDrRUhohrl6j99tq9llAob20X6ueiCktrfBeXZ5AP+c323kmUumCANMBCGbpSWpS863fopMZSRQoTBS5UzJPG8hqHjFeM/Ea35Wg7pduSnp3TWv7jOUDdSKrXZES6kFz5E1QwscdVXvgZMsgvxChk6oFTdaytpGbRtOfJaI1/hInNlBoeHvix8rDAgghd1sAqBXhqpQqxtG9PPKEtu591TDu44m+r6rwj8XKkRE3c6FUOoxv9jD6p+52BpQVG7/TzbxBICRmCdeZMeBLPIJT9VHgoWSFDfhOX9YdA7Pvv7LOcn8fcw+q/nOZqCRwSeH6RoDJZ8CTGXb2YEy+fWtilX5sTW/4+yALXQIPy9W49lMjp5zrgdymfELq4ZN4iPXnsfxsjKZ7xoT/IZvDzJ8255oA6a5nAQNu78oh5TBll81w8heCs6nP40/nCdGr3gz2fUOlNxzTaLLR1jETvF/rRIq1Uj75KbPHVLd8xgCvulpWZK4z0E1RL/uAwq//p6fix/CiJdlZjG+E9OnGGYMcGyUyRR/i9iImmapTxTwRg9BJJZcFzvn0bA3yqTjVdJU3NuATfK0EcfBSv5mHMhUyjmd2qwxkZS0+mIkl0BRJpO44/GDLG0vH2HMmfIzOOl0u+0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 08:58:47PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] riscv: undefined CONFIG_RISCV_ESP32P4_CLIC leaves ESP32-P4
>   cache sync dead code
CONFIG_RISCV_ESP32P4_CLIC is defined in arch/riscv/Kconfig.socs by
patch 01/19 of this RFC series. This v4 message updates patch 14/19
and depends on the preceding patches. I built and tested the v4 code
with CONFIG_RISCV_ESP32P4_CLIC=y on RV32 NOMMU.
> - [Medium] riscv: global icache flush in patch_insn_write() breaks
>   stop_machine()
The Kconfig option currently depends on !SMP. In this configuration,
flush_icache_all() performs a local fence.i and cannot wait for an IPI
from another hart. The scenario you describe would need to be addressed
before enabling SMP support for ESP32-P4.
> --
> 
> commit 1ae24c8e510defc8fad5a55c9c5e8db58020214d
> Author: Vítor Hugo Silva <vitorhg20080@gmail.com>
> 
> riscv: Synchronize instructions written to ESP32-P4 PSRAM
> 
> This commit adds L1D/L2 writeback and L1I invalidation routines for
> ESP32-P4 PSRAM and wires them into kernel text patching, executable
> loading, NOMMU mappings, remote VM writes, and riscv_flush_icache().
> 
> Link: https://docs.espressif.com/projects/esp-idf/en/stable/esp32p4/api-reference/system/mm_sync.html
> 
> > diff --git a/arch/riscv/include/asm/cacheflush.h b/arch/riscv/include/asm/cacheflush.h
> > index c2b0a2928f067..10cf0a105fe17 100644
> > --- a/arch/riscv/include/asm/cacheflush.h
> > +++ b/arch/riscv/include/asm/cacheflush.h
> > @@ -75,15 +75,30 @@ void flush_icache_mm(struct mm_struct *mm, bool local);
> >  
> >  #endif /* CONFIG_SMP */
> >  
> > +#define flush_icache_range flush_icache_range
> > +#ifdef CONFIG_RISCV_ESP32P4_CLIC
> > +extern bool riscv_esp32p4_cache_enabled;
> > +
> > +void flush_icache_range(unsigned long start, unsigned long end);
> > +int esp32p4_sync_user_text(unsigned long start, unsigned long end);
> > +int copy_to_user_page_checked(struct vm_area_struct *vma, struct page *page,
> > +			      unsigned long addr, void *dst,
> > +			      const void *src, int len);
> > +
> > +#define flush_icache_user_range_checked esp32p4_sync_user_text
> > +#define copy_to_user_page_checked copy_to_user_page_checked
> > +#else
> > +#define riscv_esp32p4_cache_enabled false
> 
> [Severity: High]
> Is a Kconfig definition for RISCV_ESP32P4_CLIC missing from this patch?
> Because RISCV_ESP32P4_CLIC is not defined in any Kconfig file in the
> tree, CONFIG_RISCV_ESP32P4_CLIC is never set, riscv_esp32p4_cache_enabled
> is always false, and all of the ESP32-P4 cache synchronization code in
> setup.c, sys_riscv.c, and cacheflush.c is compiled out.
> 
> > diff --git a/arch/riscv/kernel/patch.c b/arch/riscv/kernel/patch.c
> > index 2b5adf01c5502..a10b91a445c94 100644
> > --- a/arch/riscv/kernel/patch.c
> > +++ b/arch/riscv/kernel/patch.c
> 
> [ ... ]
> 
> > @@ -237,13 +238,24 @@ int patch_insn_write(void *addr, const void *insn, size_t len)
> >  
> >  	return 0;
> >  }
> > +NOKPROBE_SYMBOL(patch_insn_copy);
> > +
> > +int patch_insn_write(void *addr, const void *insn, size_t len)
> > +{
> > +	int ret = patch_insn_copy(addr, insn, len);
> > +
> > +	if (!ret && riscv_esp32p4_cache_enabled)
> > +		flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
> > +
> > +	return ret;
> > +}
> >  NOKPROBE_SYMBOL(patch_insn_write);
> 
> [Severity: Medium]
> Can calling flush_icache_range() from patch_insn_write() deadlock inside
> patch_text_cb() when SMP is enabled with two online harts?
> 
> flush_icache_range() calls esp32p4_sync_text() followed by
> flush_icache_all(), which sends a synchronous remote fence.i IPI when
> num_online_cpus() >= 2.  However, patch_text() runs patch_text_cb() on
> all online CPUs via stop_machine_cpuslocked() with local interrupts
> disabled:
> 
> CPU0                                  CPU1
> patch_text_cb()                       patch_text_cb()
>   atomic_inc_return(&cpu_count)         while (cpu_count <= num_online_cpus())
>   patch_insn_write()                      cpu_relax(); /* IRQs disabled */
>     flush_icache_range()
>       flush_icache_all()
>         on_each_cpu(ipi_remote_fence_i, ..., 1)
>           <-- waits forever for CPU1 to handle IPI
> 
> Could patch_insn_write() call esp32p4_sync_text() directly without
> flush_icache_all() so stop_machine() callers do not broadcast IPIs?
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261202205804.435026-1-vitorhg20080@gmail.com?part=1

thanks,
Vítor

