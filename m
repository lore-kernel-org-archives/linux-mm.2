Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5132B606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 12:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrTsAtBA
Received: by kanga.kvack.org (Postfix)
	id 741A96B0644; Wed,  2 Dec 2026 07:25:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 719D46B0646; Wed,  2 Dec 2026 07:25:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 62F076B0647; Wed,  2 Dec 2026 07:25:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3A7296B0644
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:25:28 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C70C81202DF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:25:27 +0000 (UTC)
X-FDA: 85498963494.16.DDACDDE
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	by imf05.hostedemail.com (Postfix) with ESMTP id 04809100009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:25:25 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BrTsAtBA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of vitorhg20080@gmail.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=vitorhg20080@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796214326;
	b=DFV9v8dFcKjPgU6Zq+LQLYwgKdkEuAlLWHrwToOXpiZ4WTEp33S2GwTsepc531wB84VJ6P
	7YLhilsHGnPR1GRBzpm38BbrQtNZF6/kNmrM6OTd1eEEk9WK75tIYNN+xViqqK1XQOZgth
	u9l2rn/zOkfPQfa026xlDgDhofbfaxA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796214326;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/iTAT8RSvvOKkT+x9SBPIKoG7zDw10l36R3nlJ0dTKE=;
	b=bN3yk2Q/Dge0RZl7DoHpztN9NglDSCP5sYQ42Gl/kUWc/Fd/IiaPEWWpATA6LISV2tYQ9C
	3dF48O3/2siUSfnSEh0dcbX7NC8vsEnYLDjseMJslr5R95e/Gr9nkvAYZqbgX8YH/ZYqvy
	4vqWUpbG8CnQ6S20UaJDJ/c8vqqINzc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BrTsAtBA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of vitorhg20080@gmail.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=vitorhg20080@gmail.com
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-498f5fa5103so7782692f8f.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 04:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796214324; x=1796819124; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/iTAT8RSvvOKkT+x9SBPIKoG7zDw10l36R3nlJ0dTKE=;
        b=BrTsAtBAwq+BGKXLk6epN2unuyfWMvctbx6VHnTIP87ki/t4pHVoYQ9M7HfMVS1IcI
         fzIV7jTzJDGsN/sjZhniB2CDRCiDZGIgpD1TuE/fp6kCp/R3x8pOgS8O/PfcFTRbIhYd
         2ZZWWnydH4kW/LLv4gnN6q1UzEXxaqQhClPK+RYJw+WUOOl2Ls/+2plCW46tRxWmuyUd
         kr4BHDXMxMqy/Y/xHVIuyTM1nOeJnza+1b/XJebuDbIFAy2c93AiVnoMl5GygaqLG+kA
         H4c+KT3LGn94pQQjDI9ZJZReZKgeuFoxJgRnGNSQZM7kv3FmIWdXAgHaJFDPZ2Ep41jf
         QElg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214324; x=1796819124;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/iTAT8RSvvOKkT+x9SBPIKoG7zDw10l36R3nlJ0dTKE=;
        b=oKHoPgm71hSgQBwGtFwRGOveSYAdBGNmOyt9u+wSsluPDletCeDLFkmUE0rWCOJR4G
         g4RzSxLTsDXkjn4hG6z11Xp0+33VsyuvCgAobATsvoiFxfbqJxOp9TH6Jz4ILble2AGI
         REUuGAdsDY+Uodrwmkl61mWX7nJ4ySNMzYHI0tCTd6pUVWNEz1wr86mqir4sjUDGLHh6
         XHR47hsKFGkWwQXaiQ2+yhgTiOZqIz+mXVRYgHvX5reulsGTNATNc1b/DXE0cuRDNgJo
         OYl4n9YBCN0xzlnwl+lmk+fKTfYs2h7jg2+Ai+CElnJ2t1kgxlDx8zMs3iW94mKkZfjW
         AwOQ==
X-Gm-Message-State: APuU4Z8BinwIS9OcBIcncM/9lGJ9Yq6UO45MpUqWH/BeF1G/lgFr8Gxf
	/6H5KxWpZc6HiQZ+zd+4zDuXOfGYUr5MbY6Mnc8FCR6y8X7Y34cb72Mt
X-Gm-Gg: AZFdTZfJPq4bjYFBJ/FSjB5kpj+sKt6fXkewDsmUbh4m45coMoQ4rzkXcLskmfmy4XP
	40hZiz0Zp3UjGxVJxvITOTFOGYwEBEXor7wqan716TdVaTOmoqvcrhITFe00Ntnnrumnj1ZnWfU
	oIq5AZTvwG8aIC/d6qf4Grogc/vzxpZfoGmcCYZBh/zSO0o5eBBy/uN3/LcYiZH4aqK/2PGo990
	ouzloAPxvhzlQYRRnJ0T+Yf8voI1pVTHYru08FQKP5VHyhy8p0uxDRByok/Jyij8Bhakf60H/up
	N6YUVcPCweNVZsslRSpbcB7QL/+HyskrH3o4wQUANWLTI6fsIRnAn4yzFZtdtCeaJXA5MVC9iav
	wPJjw210xXPG+fQ9vyt1Kd0hf4JTVI+QH5faShnbi0G8RV4bDcoAoAX/CNeT3YKDJi+hL5PA91c
	/g704jV0Val9vuhrhTU9gsv0/nMc8M4HFk9zeDlukGgrZUmxgv1qE48Fir2jJJyKqF3JOhzeT9C
	XRYE/+cgEICFEbYUI9Mv3Ha+uM6XO9gzm0xdyvHqh6IrFpvxxTo0nNy9r2SFDv5rutefmtQai5C
	7KQ4H8a3QtK19ef91uAlI+PJdCgGCI6bs6eGdITgSz4RihYUyiZj+K9gbGZR45PwJu7KhgQKLVA
	=
X-Received: by 2002:a5d:5888:0:b0:4a7:8406:1e91 with SMTP id ffacd0b85a97d-4abb532eaf0mr69412455f8f.30.1796214324286;
        Wed, 02 Dec 2026 04:25:24 -0800 (PST)
Received: from dom0 (bl20-90-91.dsl.telepac.pt. [2.81.90.91])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm85021030f8f.59.2026.12.02.04.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:25:23 -0800 (PST)
Date: Wed, 2 Dec 2026 12:25:21 +0000
From: =?utf-8?B?VsOtdG9y?= Hugo Silva <vitorhg20080@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-mm@kvack.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	jack@suse.cz, kees@kernel.org, david@kernel.org
Subject: Re: [PATCH RFC v3] riscv: Synchronize instructions written to
 ESP32-P4 PSRAM
Message-ID: <axAN0LIsa0CN4xuu@dom0>
References: <20261127221346.197911-1-vitorhg20080@gmail.com>
 <20261130122328.280061-1-vitorhg20080@gmail.com>
 <sashiko-outbox-243254@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-243254@kernel.org>
X-Stat-Signature: 5skwzq9aekggft8wybf5s6uhu1qnz3ms
X-Rspamd-Queue-Id: 04809100009
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796214325-159795
X-HE-Meta: U2FsdGVkX1829yiCy2KU6+V4NOTFm81LFEn7vYSD+gw0KIUmVEe4ueeLmlIHuATuy1105MRumOZRIffhARx7WGeWWhQ81jwzjPN8pyV+uEZ/e4guALsDe3Vt2Vj97AvfXgE1qWkrx/lbJWKIT6HlooBVMNrcl2FCM3hIZrBkk3ci1B/Mg3SrYrUauSbvTwiOAXLS/QUkSw8lQfJQipdGBNEVHcnDZ7uOlbSNm9dE4A19hrWrAL1iPxgT1zjTGlLDjQQgFoPgpOd6RducgwQ1lObdQPBhJDZRYAt1/89iQjD6fhMbhWEFvtDXJxEFEQNO/0kUUSTpxqOWaewS957yReMIQFn2Mjw8JqQHrtp6kMEjzBZ3e0KETYREQQsxLsbRc1DMRtefMc9UjohdGiHEcTaSBidsyWMQ2UTSzI80J119Z6n3pvSD9gkrO8ZVUWSyJbq42aeDzr634K2O9LDOSjDyiiQ2yzSPOnWBgSbmb2Tzno3bEI9l5qKE3y0mZ0MVUwhi9ZwDytlokG9icxPNKGp9dc36MJ8m8brWCgOunfVJoLua7EtjwMYx8aE4F/LPQ0fzzbnOD9PiGlfSkH1MdU+FmJii7UZSgN0mVDQNspf5JbMKziIoEQ9pStq9I0wS3vBHuFYtNEk5Z+Hic4H8pwee0eajCNTFRApeU3+/pjS2NBj+gKnC/e4tf/2CXZX10dHfy6oe38sQuFZqJ8qAEraZjdWFic6I/76F3JAMIyYDxTomZ0mOrQult46XhRfBS/H9TLOAYHCiu+A6xKicvCFtEX7Cay68z5T2nbUHCzlKhAEr1S9x2D8KkAgP64jgC+gC5ZpioXNlZWaGa3JayL9UzlhnzeZ1lgn1YLETFd8DO9NzfXz9tZn1LG4bk/7o8il4rnExuW0O+MlzknRqLmRsKb6Q3wzAF2g6hBhRm0kBLsJbBjhXbeGOQx1lCA/MSx9RDUaspxE5kZfk210
 T1AN6ew9
 d0dp+wHh5rB8yuUXnwQC68TKcCb+/v0NWILNgGobWW/TKtQOPsEbUUXx+EkagOGWgyP25uIdL7gw4p7xihB8uItshuvIesiGMYAhWq/GO6entCighSr3B8OshdL830HyySwJHP+wywxpUFoziiGTaAsSORoUXBHHEHUs4B2F5yXlv2CddKCWAfyW2Hnkpy7U4c7TZIxCZY9Ts2OEdK4dDwhHL9Tlp50SuecWVsFy2zTYHZ+gG1edzhinRt8VDCaOfr4SVOg4tEJljbffjVRm5+G0M5yoloNvpCrVNMw0zJq50jrXE51lEvonhOWCXXC9PrENPKObtYCWzqmI4w7aNWcplW2SNCHQUD9MUfwqlWvakV5EIcPcSr3hRyAV6b3AKhtMdBsP1GN4HMo00p8icRxLYDg3ks4KRZ8+iA4NsA+luGId/J9XeZTVEEZT8KMKKveDGD7gHiutenNf2V5gPLV+XETp0xlCzlYPQXo7M/dIS6zfPSc8rampEY6jsInT/zJM3efZ0SYOaJe5FQT/hU7MQ8cAuQAPno3kdpN2Im8nq5ugqD1Z2LXK/7IpgJApeU4nAB2+pSw3/EgWHOVSnqELYomtSuflAc4zudWue0h+L+QKbk62hQNIVdW4PLsN52uV9NsWT2j8dT3kVpuRShwtidFliYxUhqpZgDHyM8uSfJCu7upNdGzoPkdvx8Pug5/MucmPweRh7WSMztB2S8PSMPoyPbkuXJmqNJMJZpEWPtz4KTazZxUlxTHT6Un5PD7B10UQX0WZ/7+lXfBRrgXgRQLGmLX1XyxyHYpIbZBmpcDmsx1hIgAl65BnJNWbgVS/u+EqEy0bXCaDDZzn3LOJKqFdfo+WquCc1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 12:24:07PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] riscv: undefined CONFIG_RISCV_ESP32P4_CLIC leaves ESP32-P4
>   cache sync dead code
This is defined on patch 01.
> - [Medium] riscv: missing ESP32-P4 PSRAM cache sync in
>   flush_icache_user_page()
will fix.
> --
> 
> commit a93787bea05c89af4cecca5e149bea63b6550ca3
> Author: Vítor Hugo Silva <vitorhg20080@gmail.com>
> 
> riscv: Synchronize instructions written to ESP32-P4 PSRAM
> 
> This commit adds ESP32-P4 L1D/L2 writeback and L1I invalidation routines
> for PSRAM instruction ranges, hooking them into kernel text patching,
> executable loading, NOMMU mmap/brk, signal trampolines, and
> riscv_flush_icache().
> 
> Link: https://docs.espressif.com/projects/esp-idf/en/stable/esp32p4/api-reference/system/mm_sync.html
> 
> > diff --git a/arch/riscv/include/asm/cacheflush.h b/arch/riscv/include/asm/cacheflush.h
> > index c2b0a2928f067..b87b06292606d 100644
> > --- a/arch/riscv/include/asm/cacheflush.h
> > +++ b/arch/riscv/include/asm/cacheflush.h
> > @@ -75,15 +75,26 @@ void flush_icache_mm(struct mm_struct *mm, bool local);
> >  
> >  #endif /* CONFIG_SMP */
> >  
> > +#define flush_icache_range flush_icache_range
> > +#ifdef CONFIG_RISCV_ESP32P4_CLIC
> > +extern bool riscv_esp32p4_cache_enabled;
> > +
> > +void flush_icache_range(unsigned long start, unsigned long end);
> > +int esp32p4_sync_user_text(unsigned long start, unsigned long end);
> > +
> > +#define flush_icache_user_range_checked esp32p4_sync_user_text
> > +#else
> > +#define riscv_esp32p4_cache_enabled false
> 
> [Severity: High]
> Is a Kconfig definition for RISCV_ESP32P4_CLIC missing from this patch
> (or a prerequisite series)?
> 
> RISCV_ESP32P4_CLIC is not defined in any Kconfig file in the tree, so the
> #ifdef CONFIG_RISCV_ESP32P4_CLIC guards here and in setup.c, sys_riscv.c,
> and arch/riscv/mm/cacheflush.c always evaluate to false, compiling out
> all of the ESP32-P4 cache synchronization code.
> 
> [ ... ]
> 
> > diff --git a/arch/riscv/mm/cacheflush.c b/arch/riscv/mm/cacheflush.c
> > index f8ead7cb7c7d6..b8cebf1882105 100644
> > --- a/arch/riscv/mm/cacheflush.c
> > +++ b/arch/riscv/mm/cacheflush.c
> > @@ -4,10 +4,147 @@
> 
> [ ... ]
> 
> > +void flush_icache_range(unsigned long start, unsigned long end)
> > +{
> > +	esp32p4_sync_text(start, end, true);
> > +	flush_icache_all();
> > +}
> > +EXPORT_SYMBOL(flush_icache_range);
> > +NOKPROBE_SYMBOL(flush_icache_range);
> > +
> > +int esp32p4_sync_user_text(unsigned long start, unsigned long end)
> > +{
> > +	int ret = esp32p4_sync_text(start, end, false);
> > +
> > +	if (!ret)
> > +		flush_icache_all();
> > +
> > +	return ret;
> > +}
> > +NOKPROBE_SYMBOL(esp32p4_sync_user_text);
> > +#endif
> 
> [Severity: Medium]
> Should flush_icache_user_page() in arch/riscv/include/asm/cacheflush.h
> also synchronize the PSRAM range on ESP32-P4?
> 
> arch/riscv/include/asm/cacheflush.h:
> #define flush_icache_user_page(vma, pg, addr, len)	\
> do {							\
> 	if (vma->vm_flags & VM_EXEC)			\
> 		flush_icache_mm(vma->vm_mm, 0);		\
> } while (0)
> 
> When __access_remote_vm() in mm/nommu.c writes to an executable user VMA
> (for example via PTRACE_POKETEXT or /proc/pid/mem), copy_to_user_page()
> calls flush_icache_user_page(vma, page, vaddr, len).  Because
> flush_icache_user_page() only calls flush_icache_mm(), L1D/L2 writeback
> and L1I invalidation are skipped and instruction fetch can still observe
> stale bytes from PSRAM.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261130122328.280061-1-vitorhg20080@gmail.com?part=1

