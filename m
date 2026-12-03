Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7BF1606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=LYEwAXCz
Received: by kanga.kvack.org (Postfix)
	id BA0F96B05B1; Thu,  3 Dec 2026 09:02:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B51AA6B05B5; Thu,  3 Dec 2026 09:02:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A67406B05B9; Thu,  3 Dec 2026 09:02:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 397C76B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:02:12 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 88C5F80698
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:02:11 +0000 (UTC)
X-FDA: 85502836062.19.DABDBEC
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	by imf24.hostedemail.com (Postfix) with ESMTP id 82DA1180013
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:02:09 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=LYEwAXCz;
	spf=pass (imf24.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.161.44 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796306529;
	b=dhCY+f6PxjeG94BXS/wrPUXNqAmvjqyZ9Snnf46+/uEiyuEXL0OtRsANlY0yrQrej63R4F
	OJ59VBVesWg4EvmFx6mf3stYJKqM+phCE3g7C49YY6DIHkZXXXsgl3DryXbyErANqU8537
	bo58NxRKVHm/DtmAPF8+8MTBix3Jm3o=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796306529;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
	b=eWgZehVn0yK8unTDzTpC+nxRsH6661b6iYBK47rf2sNmBWm1MHq4hoHyTcyrL/I4fDVjea
	3/Xm6wA1cbF//74whCMcCrdVeawjSSJr85TfKviDmytPUn0qBb3gemNCPM28ZiIPiSEdXy
	9hQZv2Ort5wF/q8NJHG9kR85beZgAM8=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=LYEwAXCz;
	spf=pass (imf24.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.161.44 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-702fd86d674so9857488eaf.2
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 06:02:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796306528; cv=none;
        d=google.com; s=arc-20260327;
        b=I8HJtztfsjYPQUr0RKimPD6aQRUG+ehGfOvb6ZKMVg/SmH5GjBtPJDrX90rl8/2iM1
         rW4L+QyzQoWsYoma8ObkxqmXP/FcOxQKts711vkNtz21cMll1hHHiGnb+AX2Rs5QOCbe
         UlmL5ZGbKrDsZq3VAVm4iNAUgnsOQ1+ZBoSalN39jWKSb2WKUGFeCjScDoBPYUh0tGw1
         4gTImH/UP4Qw/VTCc3UZyXl/r4W2BKc/u3vK3ykCWJ8o/AguSlH4flOfdZYeVMl8xrUF
         8NYSUsva7OfEOJKHfa5f8FKvIQfjw5zje5IC8V0EniUFDbsu47B8pxRxdzIbUC7/PJii
         xE8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
        fh=oN/kBRlMTB7zmvtABFMFdza1tavDFgdlzNh6TekzaYM=;
        b=McyUFby3Ws4KsT7LNhCFonW1TuBR5QNYIAQJezD5D/EG3tLkFlADCx7FTOSMjqejF+
         o662VvKXLNOwnGF/NZX1R+jYFIrpxhVYxJBejodLfG88jvPDQ9qCQlc8yoPyvWiBxwP9
         hgR7WFhGTOpyey30ygdndKXyZiZRbN9QwrF6HGfolBT0++4r4M1kLrqHGQLTR9/Uou6D
         EP7aDRos/zUXdWiGq6ipSYwDuYxi/DdsvZETQV5SD4/KOa8SfBFDJtwe9k0tq9LaDv9L
         BM1dT/gjzW20BA5zwS00WdxVGJp8dtik+gggd8GG2MA9QQZBCIoQbD1+ioPSOP6IiJ+f
         TxJg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306528; x=1796911328; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
        b=LYEwAXCz54Wl4jUQqJ2/kWTglZtzV8gt2O9LZLK82nAiyRJKNijNIkEh5a7mNtS5id
         qWTUqE21jqVJy3EZAyc167df/kWQLqQ+uHB1oyffKj1Zh32pb7cCOdF0aQJ5sQw4/33r
         kkx59UCFxOueElRfF+q1UYu2uDxmvQ5+iIm+c6QOFScp5bIq/R099s3J/BT5bNsnW9gJ
         ZWUONed6qNiKUd4GGPv5Vqu4RX1fnCTKOxXM8mT5rBkzYGONlNNSZHEJGR1n3qvtgo1t
         dvv/8Sql/iQoDb2G/H7wk92rRpW/WvCh16+Rc9+bdu/bX/Uwb29NTB8jyOP9J9YpN8kn
         o3rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306528; x=1796911328;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
        b=YMdSl7ndClnMknSyUbepOFCsnee2i0KV21znX3PWPLgI9z31tFp1jkwN1T8QWt7j+f
         4XgVv3BiZVPUcTk1mDxJxAE3V94xjlyDo0j9XuBIeGo1DeDQEMocLkfiqgK0WV6cA7iI
         Ljxu+RPVHh4PjessB3bx9vdCl4hI5dAhSTy1TYUT+zONQacjrN4EmMlwrsRgy5WvNzmb
         TD4fu6Rp07GIfj1AheWlOo07jYD0yt2lIH6Waq3z7T3LP+EvhT8PkzWykLHF++PX/r1x
         gA2qvP105hd4ghFL6l8Uwjuqtr7xTKH2TcVCCs1bCSwPumHhAYTLaUux8fef95/VLjOB
         73CA==
X-Forwarded-Encrypted: i=1; AL+hErEf7E2RPtHpX2DfZwu4BAvplilsSgzdMCSbP2ngl0GKPaVzlBHSMS0LTeRmeZA8iSAlXBsJSJkd2A==@kvack.org
X-Gm-Message-State: APuU4Z+zKra96/KIpnWonrWPVk4jOqVyVTAfnachOWYyO6kfyRicY1mL
	F0gkn8kCpshbdiH8GqBaODU/4m9TrKoaVE4Pt4BMJZHS71fjkN60+rpZ9chDQ8bN+/C9N+BIb9K
	DIJHfo1XlARmCgJH1Z4sK0NE04aSELZHgHw1Uw4HySw==
X-Gm-Gg: AZFdTZcgz8zPK2nmKXXjrQ2Mir8oASioBewzZVJCAwAUweZY6kzj60JZkEOUSQHeZtq
	RdEZGbNrXBvePlxG09StrWHAzhpKudqKWVz/luWWsuvhUVojnQzF0rWEvFy4MS6SEe45rCTjNOD
	FJFv/P8Oe/evv4SXXdfPS+mEtcarxljOPLCdEThhn8G2ZOaSBwMb+7n6zfaLSYG7hDGTSp6FlPG
	XSTfx9BQpsw52RgTNeSXPnZ/PoXW1nOxxb2ayk0GK/yPgXbrZ9Ce++VeXDrbQRGNq0CXeOh781d
	HMoZmpkBCg+Wgcw8kW65WnmbOEcdbEkOaLSGFv93mTdS1ZLRn1BpxOkPPcoSK5vsqTbPYuzKCNP
	L9EyX44lTRhyBLVLEgFAYnmXh72kcYgLyRgK79F7RMtA=
X-Received: by 2002:a05:6820:1342:b0:71b:78a4:3892 with SMTP id
 006d021491bc7-71b78a43e5emr25854487eaf.85.1796306527954; Thu, 03 Dec 2026
 06:02:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112104149.38589-1-cuiyunhui@bytedance.com> <avWsuYF7R5Qiowp_@xhacker>
In-Reply-To: <avWsuYF7R5Qiowp_@xhacker>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 22:01:55 +0800
X-Gm-Features: Aa3M54qxhVHGfg4bHy1f6JJ2CKy7ltyfY6POCa28KLdEsYM5ixF2iuahTwEB4yo
Message-ID: <CAEEQ3wkEo4CRZ-V1DLK=b38YdMQJH2W22KGtTMYQVAN0N4UzMA@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 0/9] riscv: optimize percpu access
To: Jisheng Zhang <jszhang@kernel.org>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	david.laight.linux@gmail.com, tglx@kernel.org, conor.dooley@microchip.com, 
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
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: bm51dp9da1bd4u1hf4d8o44sirwiuemg
X-Rspamd-Queue-Id: 82DA1180013
X-HE-Tag: 1796306529-263627
X-HE-Meta: U2FsdGVkX19ZFBppsgweR4VcDttw3sDEPyN93Wx2KmBOFW03bOX30IZSoZhrjNg5Iky7Im9MLEV6UicqeBTsfwgOM518cYxBR5KrkzHUJ46SUCfUL6ZrzKCG6h9Ggf8MARenryUA9VF6z5A66UIAPWq8t5UaGyJQPUjXO43yXnREpaIF0D/DcvM0w4b2x+wkZIL0X8LOSMA9V+0lLb0Hl7hBVvmL3fJ1SXqwrv+RAgcNy17l93yJugwHmSt6ae1ao5EL5LB6uHxXP8RohREXbUAErNqq8gjCDpsHZdIfpMK74/j8EFV1n73004euyUDlqHvpd5onVlGgeI6rq5xy8DgFjbn6cSxxj6SdnB/kXReFfD3K7ov4H+/gkGmDlmA/WRBfuZSlQhyZigCWK/FgDgrdLz95rw23pdnAFAXSbc4JDbcVdNyK52gZngPmx1i01Tv+4SongXxTJYWgsp0E3xmCfzRe7TSolhdPT+P+Tw2aO10p3hMpJiKdfK1tvAEjbLDNguJLc3SLerfJJC6rDh4dy08ymFTXiu2iWKbV/kSkKUYIc62SY1xYPy8ulk2OGgJc/HGZyn6s609t/j95SI6DPaRBQP5qAgorV6NmLcjpCiNevuX3mDRqcU5IgdWu2MiZu/2l4VZiDdKMYXPKlzpbMwrVlStGlG0JOIfIypHT3YTWdKpyb1bjnzMPznKqb526xP54Yn92LBnS+q3AO8eNql07U388gh857wDKHff5tFTMUFI9BuwUaMl0IZ4oFf38G/ISG/gntb85wWyWoT94U3CjpuLWMHUBOe0WW4YRBdFX6ABtfMtMOOAb7iMLM+Xa4wg/plf+oj5okpbSCyzoCRh/TC5gsOAjRHOvoYxQQZKcP31hXBs7WjKDvIGByIorVt9BIMYue9ug/HyZX7W+/nPJt/X3kBGNL0Iv/e5aCHIcm5BWDSf0Zy7WLT74dmw8X9cicWIYmBiXnpB
 +8UnlUsI
 jsqP9NWw/vRbHaO/p9662mYwDEhDDyB+S75aLpPXrhsEB7PQhrw+sErY3icbOH2nVeRDNtD1byiUpZniVnbH1scoHGOppqWLaWeJKsWzw06eEbJnjMYRa5/wXBtUxQHwzPAGJacdNky1uNBh/SOC4VjdMv9JI+yReV7ut3Pdk1RXrTcnHWQ7D29fov7fQ+/i/HpYFM2WO1yaYg/7NoSpe1OxFU2IhWQiaLrHHhy9yUHjG8JnV60KcbA3gw839EbaPS6MdyZVuhgvs5iryieUjK7lppK3Gomul3Ut9sIB3eZdMNYlbttXJ57kR0fNFxLVzyRlfkKVSxQC2+goFoaBdTljUWyg0BVVCb3SAjJu4KKnLup1dOhbtjR8VgjIXDJkzQIaaQHMa1AR93FE2cxjKyTDVGjLRrOxckwlD3AY4zfVfui6e85Y9h3GogP5C4MWzx9pnm69wuY4hJN6to1Sao8XLMFi3pf79Lx5kxO2GR/y2dJQX2JSdhY+5wjV1d7DwlrhL7wHAFaAQYM1ZaF3T3aDIUhTp1Qx43gzRBvMidyuZzJ3pfk4OopQxtwm6zjwIlID4WzSuZwZL1e+F+td3jbshHcqpr175gzIK2annOyrW2vpb5HNXTT0YAduSP9780mgd46G01KV8jLjzNJoTm5HkVq554qE8QLoRXUCgtM+Z3dSop7N7HEdfU5rQ0ue7MmeP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jisheng,

On Thu, Nov 12, 2026 at 8:31=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> =
wrote:
>
> On Thu, Nov 12, 2026 at 06:41:40PM +0800, Yunhui Cui wrote:
> > RISC-V has no asm/percpu.h, so this_cpu_*() read-modify-write
> > operations use generic fallbacks that disable local interrupts. Per-CPU
> > addressing also derives the current offset from the CPU number and
> > __per_cpu_offset[].
> >
> > Cache the per-CPU offset in thread_info and implement preemptible this_=
cpu
> > operations using recoverable GPR critical sections. Each operation reco=
rds
> > the registers used to form its per-CPU address so exception return can
> > repair them if the task resumes on a different CPU. Use AMOs for
> > native-width operations. Use Zabha for 8-bit and 16-bit operations when
> > available, or a 32-bit LR/SC fallback otherwise. Finally, select
> > HAVE_CMPXCHG_LOCAL so common per-CPU counter users can use
> > this_cpu_try_cmpxchg().
> >
> > The recoverable-GPR scheme follows the arm64 design. Only the protocol =
is
> > common, however: RISC-V uses a cached offset in thread_info, its own GP=
R
> > encoding and exception entry code, and AMO/LR/SC operation sequences.
> > Factoring these pieces into generic code would share little beyond the
> > field layout while coupling architecture entry paths, so keep the
> > implementation under arch/riscv.
> >
> > As with arm64's SDEI path, independent NMI-like entry paths must
> > participate in the entry-state protocol directly. Keep the save, clear =
and
> > restore operations in common RISC-V assembly macros so SBI Supervisor
> > Software Events (SSE) can preserve an interrupted per-CPU operation. SB=
I
> > SSE support is developed separately and is not a dependency of this
> > series.
> >
> > With CONFIG_PREEMPT_LAZY=3Dy, GCC 15, the same linux-next base and
> > configuration, an in-kernel microbenchmark pinned to one CPU ran each
> > operation 2,000,000 times for 15 rounds. The table reports the median
> > empty-loop-adjusted time; lower is better.
> >
> >   operation                 v9 (ns/op)   v10 (ns/op)   change
> >   this_cpu_read(u64)            5.668         0.333     -94.1%
> >   this_cpu_write(u64)           5.668         0.395     -93.0%
> >   this_cpu_add(u64)             8.002         8.004      +0.0%
> >   this_cpu_add_return(u64)      8.335         8.004      -4.0%
> >   this_cpu_xchg(u64)            8.278         8.004      -3.3%
> >   this_cpu_cmpxchg(u64)        18.713        16.133     -13.8%
>
> Hi Yunhui,
>
> Thanks for this series. Could you plz run some benchmark to compare the
> performance between v9 and v10? We can use some benchmarks used in arm64
> version:
> https://lore.kernel.org/linux-arm-kernel/28978498-348e-4cfd-af72-1146a106=
e96b@arm.com/

The v9 vs. v10 benchmark results are in the v11 cover letter:
https://lore.kernel.org/all/20261203135328.32990-1-cuiyunhui@bytedance.com/

Thanks,
Yunhui

>
> Something in my mind: hackbench, kernbench, sysbench-cpu, sysbench-mutex,
> sysbench-thread, perf/futex , perf/sched and perf/syscall.
>
> I will read the code during this weekend.
>
> Thanks
>
> >
> > With the same configuration, vmlinux .text decreased from 14,369,618 to
> > 14,212,882 bytes (-156,736 bytes, -1.09%). percpu_counter_add_batch()
> > decreased from 330 to 228 bytes.
> >
> > Changes since v9:
> >
> > - Rework the this_cpu operations to remain preemptible using recoverabl=
e
> >   GPR critical sections, as suggested by David Laight and Jisheng Zhang=
.
> > - Put the cached per-CPU offset first, then split the exception/fixup
> >   infrastructure and operation classes into independently reviewable
> >   patches.
> > - Keep GPR-state save and restore in reusable assembly macros for NMI-l=
ike
> >   entry paths such as SBI SSE.
> > - Keep masked LR/SC cmpxchg operands XLEN-wide so RV64 high-byte and
> >   high-halfword comparisons are not affected by LR.W sign extension.
> > - Force both halves of the AMOCAS.Q new value into fixed registers so t=
he
> >   implicit register pair remains valid when either half is zero.
> > - Use TYPEOF_UNQUAL() in wrappers and fully parenthesize this_cpu_write=
()
> >   values.
> >
> > Changes since v8:
> >
> > - Drop the PIO helper patch, which has already been merged.
> > - Rename the first patch and update its changelog as suggested by
> >   Davidlohr Bueso.
> > - Use value-returning AMOs instead of rd=3Dx0 for CPU-local operations.
> > - Remove unnecessary memory clobbers from the new relaxed AMO and LR/SC
> >   code.
> > - Use .option arch,+zabha for the Zabha inline asm, matching the
> >   existing RISC-V cmpxchg implementation.
> > - Isolate arch_cmpxchg_relaxed() behind typed always-inline helpers to
> >   avoid macro variable capture while preserving atomic instrumentation.
> > - Make the cmpxchg128 fallback use the already resolved per-CPU pointer=
,
> >   avoiding the same macro variable capture.
> > - Copy the cached per-CPU offset from prev to next during context switc=
h,
> >   as suggested by Thomas Gleixner.
> > - Initialize secondary idle tasks in the common startup path, covering
> >   parallel bringup and CPU hotplug, and remove the duplicate initializa=
tion
> >   from smp_callin(), as reported by Sashiko.
> > - Select HAVE_CMPXCHG_LOCAL in a separate patch.
> >
> > Yunhui Cui (9):
> >   riscv: store percpu offset into thread_info
> >   riscv: add infrastructure for preemptible this_cpu operations
> >   riscv: implement preemptible this_cpu read and write operations
> >   riscv: implement preemptible this_cpu void RMW operations
> >   riscv: implement preemptible this_cpu add_return operations
> >   riscv: implement preemptible this_cpu xchg operations
> >   riscv: implement preemptible this_cpu cmpxchg operations
> >   riscv: implement preemptible this_cpu cmpxchg128
> >   riscv: select HAVE_CMPXCHG_LOCAL
> >
> >  arch/riscv/Kconfig                   |   1 +
> >  arch/riscv/include/asm/asm.h         |  25 +-
> >  arch/riscv/include/asm/percpu.h      | 701 +++++++++++++++++++++++++++
> >  arch/riscv/include/asm/ptrace.h      |  15 +
> >  arch/riscv/include/asm/switch_to.h   |   9 +
> >  arch/riscv/include/asm/thread_info.h |   4 +-
> >  arch/riscv/kernel/Makefile           |   1 +
> >  arch/riscv/kernel/asm-offsets.c      |   4 +-
> >  arch/riscv/kernel/entry-common.c     |  32 ++
> >  arch/riscv/kernel/entry.S            |  10 +
> >  arch/riscv/kernel/smpboot.c          |  10 +-
> >  arch/riscv/net/bpf_jit_comp64.c      |   9 +-
> >  12 files changed, 805 insertions(+), 16 deletions(-)
> >  create mode 100644 arch/riscv/include/asm/percpu.h
> >  create mode 100644 arch/riscv/kernel/entry-common.c
> >
> >
> > base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> > --
> > 2.39.5
> >

