Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18158606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 09:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAuqHrnl
Received: by kanga.kvack.org (Postfix)
	id 35D346B05B4; Tue,  8 Dec 2026 04:08:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 30E126B05B5; Tue,  8 Dec 2026 04:08:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1FCB16B05B7; Tue,  8 Dec 2026 04:08:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EB79F6B05B4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:08:45 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1963680BAC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:08:45 +0000 (UTC)
X-FDA: 85520240610.21.16E2B4C
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	by imf06.hostedemail.com (Postfix) with ESMTP id 2F45C180005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:08:43 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aAuqHrnl;
	spf=pass (imf06.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796720923;
	b=50sNmEIvpTDR+DfW2nuAWJFT3Z7arCulRGeYyYY2WYPTqBwPATod8/eXWTv9rOXYJMXx8q
	6X83Z9iP5sDKhHM88O44ktDwdNwn3fMbD/x43RzL0bzu6gqB91gCR4d4AMk8pcDezKWLR+
	2/18AOUDMxb9wc0hkGu0mOIKozD4JiM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796720923;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qPr1CNdnxDu66CxQXd979mOW+F7W6twUIGZVYcrNCCA=;
	b=S/Bnf3edmCfSctSZ3EhNnGBIrcj9fr/kqFOU9qm7URnF44ZMZY9k3ksAYN55r0w1YEa1e8
	k4aAKi/CbnCXUyq4kDi8ve6gAHeaYjVUOGjHvajU9SZYVQTaQDODzMpfu3OD4ssa9ejBvj
	Z2MJsTtA9h+UkZrjYr+lcDw2ZJEimWk=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aAuqHrnl;
	spf=pass (imf06.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a42b34e930so3483993f8f.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 01:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720922; x=1797325722; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qPr1CNdnxDu66CxQXd979mOW+F7W6twUIGZVYcrNCCA=;
        b=aAuqHrnl9EDOxxJWhiuCYCt50/mlMjuILXCXWJHsEEEZMWlapSmWiXLaqE0XKI6iR2
         4wr9Zq5k9oq2iSKXdZCNpsCJEBRRDXc1XXxWgvuE92YCZ5BUoVsK2PzuS+iaPTj/FWl5
         QhGQQ8V0DPZJqauPkG7WRJ0CSHiWjKtZQNC6Y5aUvz4CWGGBgt2D65V6ohoq70C/Pzdn
         P4cL9UCB2O4TjDaW4XwfLocV8LYBoZy+gbiWNpEfDXdcr5rJaCm+CgNuKAhA2zizPFiO
         U/P/QLqBL7xdFeGml/2rimjAF9ZymbvFgtWABHprEJLIUexE5/3viUXCFk8T1LQiNCip
         bmGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720922; x=1797325722;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qPr1CNdnxDu66CxQXd979mOW+F7W6twUIGZVYcrNCCA=;
        b=yPzdMD4tJ+d+/9zd+buMxSH7AuoHBooOwd3MwYxd3qoBe5YsIV7DQE117NENE5JshW
         Sgci0jouHGWwTsAJpolVxrQ3sXVLIVUr7jXs0uwRY18W18sbRT12KK/7yjDDwD/RrLPC
         ZMv2kz75kS0hqhh4TTXkfNJrvd0i59MDacPnVLlxs74iwm6BwG/OlpuRrS1lGbXKJuXM
         UizHXsuqw9diHNc7LYROBmySLJGhJj485tXwb483QSxCwK0FTofOg5PlkCuJUZ53pnGr
         3nxFmzpHa08bneo+0jBYOpytbAVBZh6pjA/kTGCL8eXBELdc46nnNEyh+iB33BcoM6KU
         sTAA==
X-Forwarded-Encrypted: i=1; AL+hErG5WPfZZUFtrmfB7MlN9r0LEh2cDlBTDyS2Vvpwmd+2+RVSJFozcAr4tdRbbdtGSka/GvT5j+b+BA==@kvack.org
X-Gm-Message-State: APuU4Z+Hx6BLteBPj7iJdsT4Gv2FEHlaPJsgy3VT9uP0PmN5Ht+P6nVt
	lbEimKQd/lI62NfhJRfvdTwv4/q4XMxZrRCvgIuuEZpqFDC+TFLmLL82
X-Gm-Gg: AZFdTZcFP2XVTjETLNfTlA8S/oEKItsSoFdIb0NdQx5GYrafXYoMHsYVKMUtLuIcloS
	C1vIp/ed73Z5ZR3oBgTRN2Cx2fz4ISnRX9tYcABYX/uit+iB7nU3NUnhhQkc+EEAqPuIFpp1pJA
	VHgYrshESbQyNUVHQOvRZ6HIDTbtw1HEQviTeEEjq5aCRPTUTSU9MO6cK0oXLzvXNlsDG7FUm0Y
	CELP/rB1250bSGG4ZXKlCMcpiDU2EWmlIIe3bxfHhNU55EN19Qt12hWTMPq2GuT9fuvppOZDz/r
	ghQif+bjvOUv+NRyExJJGfcbbd2M1gHlBl/nuqdPlYnRFBfzWU0CHTXfmOdWINjeyVdj3ztzL4b
	4lCCOKxlrRdqIwFmFwETshW7acULkkBreAMtizdv3nbLKa4tX1OUdQo4V2RLvg5uodPl0h7dX5U
	ma19gzg/Ffcy/HL5VIQcIrkLCEESzbL0mUMquLIzJfoyIt95svG4rvbBdpn39+U3rgayVTcKAxp
	aF0j0/YF7qV2tpK4HQxJ1eHgtVb9hQa6cPqwjo5h4MTXQ8G3qke3CwBt2tBJMPTr0i1P7IToG+b
	SyQb5UEyPzvVLweAamcD5bwZ3UyaudBoHTZYk4ao4JIC5LvZTTEzbzwR7tySJE+w
X-Received: by 2002:a05:600c:a49:b0:4bb:e8b5:7c8e with SMTP id 5b1f17b1804b1-4bbeb8cf93cmr246680285e9.35.1796720921501;
        Tue, 08 Dec 2026 01:08:41 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5efecsm63935705e9.15.2026.12.08.01.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:08:41 -0800 (PST)
Date: Tue, 8 Dec 2026 09:08:37 +0000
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
Subject: Re: [PATCH] riscv: clean up AMOCAS handling in this_cpu cmpxchg
Message-ID: <20261208090837.37fbdabf@pumpkin>
In-Reply-To: <20261208034923.62248-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
	<20261208034923.62248-1-cuiyunhui@bytedance.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2F45C180005
X-Rspam-User:
X-Stat-Signature: txkzsgpiq3zj9aiyyi3ewc6iwccepowh
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796720923-510401
X-HE-Meta: U2FsdGVkX18Vx50C+LBsdiFCu2qZCazhn7lrGf+7J6jqlXa75yu9bGSDWxkYCGd1qmDuUB9Pifql+iAhekdcIcQuf61mqEzlaKeODrF6zZqXESXDUgKKX7wninGfhrJF2WYohsH8Zg+/FcC0OknCC7ZJZ8wnA2otrbVsbmnZg1faRMllgxQZKCkkUdfujsYLacx1EbSRKTl8ahX7FgC+Ugb7yPvQEJ2HvsD4OVtNPKwhFi+GIE9nyCqb8bXSWN+WrK8Ziunvbz6+u4tf72xZPHpK/WUu+J0tJkhpGM0X9IcOCFRwwzrz1sq4UPYwmFg79zYYYnvqVxppuq8fFyfb3JJf6gTUKKpHYjhld9O8j8w3ogpH4ixPA9E1QNHH9LK9CYMjc+q+HyAmuOr0RFvHC82aT1wj3XKxUdfP+kabMgUqlWveZUnWlJjccxwm7An3HP742EgAQoqCbSygn6aQkUeXFbaMzAqVk80Ro0DM3HcVj4nThWpWdI6iG33ooCopw0GgEphKga02adXF5aEhaY13DkZ4w+f4HRY9l9UhXD8VZ+UizxLlQtbv2lRlHc2v1ZT1/WmHul1pfHUIO14SW1E5v8m7ceoBtd8iYG7N/PjE+313GYaRUdwfhCH6yZAe84Rfw4BxHnsuVteEgoVyA/1S2iTM4p3FlIGjJZDuyXTL5kcUZf+ulzg1sdOcU3bmnykLLaW3B+o+e72iIGqdPuT/IICTYLRePSHmNtUAlOYzOCxtLWE4joq/fe0meRy/ueYRxtCFxC5Q4hkN+fQ0jMfUfBrjTX0nW5tO2h3WB5oa6spC6Q3D+RaSWvSlSLBaNsgLfl6fXCR63Xb1rz3rduiJgumJ5no357vmC8NYbf2yfzngF8z04Tlo70T8mFK9Mokhjh1RvRoACtKCHSpK/aSlo/bzdBDob3B44ZcQkuFv9DWsraeTeLmCGS0JlP6e4ZvKTaaWTSkd6Hx7aPy
 mYeRu9AS
 5v3k4NiBZ1RvqZnJKgRw7cuNuyhXjf5CtdeLzUYImw1SO9MSk3VHMfdODx3vHm+5U6iAS6SIhm+P8BMrVQLvzDgEu7EZcoyZNMzPMdnlpGtPLgHbrQ4BaL7UnYynTPHF07t5+KD9rNBPJ7c2ziWSKwdMElOtQ/FJCK+DFUqLJ2jbF+3s2C2n/WL0pFIcxwcW3G0y30JFDNxXd3lRvlPH1zXEPIcOfjuiXZdgVzpXUO8UgEHviERoFM8A6l+5YdlWl0DNWK8Y4YRg7efSeh36LNGUdH8JtBjh4/SNLYJrqCnnf2m+bzwdatu3pVs8AF08GsV7aOm93kKXSi9OHOlP/LaXQ+6IkbnH7iu7ChGWNRqaBwUx+Z32Ba3kY+TQxw/VPIm24KLV9ylh2KcJnTFWqJiQCp64BPwcLjZqKfXhV8lfh23goJ8Q8cAkUm+t9JUnkywZfkheBWM4uCVOb6+j9CiZ3tipaWVkVEUjv7poFYQ2PerQ8fPdOkYny5gzmSs1eLsiZk5oZgwDvrnLvr+2FwC+MvgdSayb0WEx5RsKzKs0TWyzb6ZEJIY0nyDowFd55HQsE4KwwV7bv7VqIaiDq2JEMADtqe1pey/ETY7EM8u9uMopsvBXrQo+h2i4Mz5KA8Ic6lUV/X9D9anMTKPX6L15jTPRLnkVPh4NBPfr0xLNOOWjSrzic1V5lVfpQXTFGzM3WgzsaHrx9WYKV98OXcajG2dxhK3mZLGLgh7BIylXJpLtJbvD4Wstmuy4jRdcym0ElW7gr3vcNdRvHJ9tKuc6AEqnpfnjgoIgFLDhFw5WoJGuKaHLW+wFC6Jqzd7a1rF/oGAtRl02Fl56mKib+KfjBVNxXenzLi+p771H7ne2u0vI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue,  8 Dec 2026 11:49:23 +0800
Yunhui Cui <cuiyunhui@bytedance.com> wrote:

> The native-width and subword AMOCAS paths duplicate the per-CPU address
> handling and operand constraints. This is a cleanup suggested in review,
> with no functional change.
> 
> Factor out the shared assembly while preserving the expected-value
> input/output constraint and helper interfaces.
> 
> Link: https://sashiko.dev/#/patchset/20261207023553.4591-1-cuiyunhui%40bytedance.com?part=8
> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> ---
> Please fold this cleanup into [PATCH v13 8/10] "riscv: implement
> preemptible this_cpu cmpxchg operations".
> 
>  arch/riscv/include/asm/percpu.h | 51 ++++++++++++++++-----------------
>  1 file changed, 24 insertions(+), 27 deletions(-)
> 
> diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
> index 275abdd1c5a76..1bb2d7e5d992d 100644
> --- a/arch/riscv/include/asm/percpu.h
> +++ b/arch/riscv/include/asm/percpu.h
> @@ -290,30 +290,38 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
>  __PERCPU_8_16_XCHG_CASE(8, .b)
>  __PERCPU_8_16_XCHG_CASE(16, .h)
>  
> +#define __PERCPU_AMOCAS(sfx, isa, ret_arg, pcp_arg, new_arg)		\
> +do {									\
> +	__PCPU_OP_CONTEXT();						\
> +									\
> +	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,		\
> +					pcpu_offset)			\
> +		".option push\n"					\
> +		".option arch, +" isa "\n"				\
> +		"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"		\
> +		".option pop\n"						\
> +		__PCPU_GPRS_END(gprs)					\
> +		: [gprs] "=m" (__ti->pcpu_gprs),			\
> +		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
> +		  [ret] "+&r" (ret_arg)					\
> +		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
> +		  [pcp] "r" (pcp_arg), [new] "r" (new_arg)		\
> +		: "memory");						\
> +} while (0)
> +

Don't believe everything the AI bots suggest :-)

This adds back hidden arguments.
Something like:
#define AMOCAS(sfx, ...) \
	".option push\n"	\
	".option arch +zacas +zabha\n"	\
	"amocas" #sfx ", " #__VA_ARGS__ "\n"	\
	".option pop\n"
with the define below then having:
	AMOCAS(sfx, %[ret], %[new], 0(%[addr]))
would factor out most of the repeated mess.

Although for grepability passing amocas_sfx through instead of
pasting on the suffix wouldn't do any harm.
In which case the name of the define could be more generic.

The ".option arch" is there to stop the assembler rejecting the opcode.
It can't matter if all the possible extensions are always requested
provided the same version of the assembler adds them all.

David

>  #define __PERCPU_CMPXCHG_CASE(sz, sfx)					\
>  static __always_inline unsigned long					\
>  __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
>  			   unsigned long new)				\
>  {									\
> -	__PCPU_OP_CONTEXT();						\
>  	u##sz ret = (u##sz)old;						\
>  									\
>  	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
>  	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
>  	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
> -		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
> -			".option push\n"				\
> -			".option arch, +zacas\n"			\
> -			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
> -			".option pop\n"					\
> -			__PCPU_GPRS_END(gprs)				\
> -			: [gprs] "=m" (__ti->pcpu_gprs),		\
> -			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
> -			  [ret] "+&r" (ret)				\
> -			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
> -			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
> -			: "memory");					\
> +		__PERCPU_AMOCAS(sfx, "zacas", ret, pcp, (u##sz)new);	\
>  	} else {							\
> +		__PCPU_OP_CONTEXT();					\
>  		const long cmp = (long)(s##sz)(u##sz)old;		\
>  		unsigned long rc;					\
>  									\
> @@ -357,20 +365,8 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
>  	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
>  	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
>  	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
> -		__PCPU_OP_CONTEXT();					\
> -									\
> -		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
> -			".option push\n"				\
> -			".option arch, +zacas, +zabha\n"		\
> -			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
> -			".option pop\n"					\
> -			__PCPU_GPRS_END(gprs)				\
> -			: [gprs] "=m" (__ti->pcpu_gprs),		\
> -			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
> -			  [ret] "+&r" (ret)				\
> -			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
> -			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
> -			: "memory");					\
> +		__PERCPU_AMOCAS(sfx, "zacas, +zabha", ret, pcp,		\
> +				(u##sz)new);				\
>  	} else {							\
>  		__PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);	\
>  		const unsigned long old_field =				\
> @@ -532,6 +528,7 @@ __percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
>  #undef __PERCPU_8_16_OP_CASE
>  #undef __PERCPU_XCHG_AMO_CASE
>  #undef __PERCPU_8_16_XCHG_CASE
> +#undef __PERCPU_AMOCAS
>  #undef __PERCPU_CMPXCHG_CASE
>  #undef __PERCPU_8_16_CMPXCHG_CASE
>  #undef __PCPU_8_16_LRSC_CONTEXT
> 
> base-commit: 3e9715c757358569d1fadd1231c04667139d0055


