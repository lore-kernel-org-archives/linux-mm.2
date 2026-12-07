Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD872606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JS2FeSGY
Received: by kanga.kvack.org (Postfix)
	id EEABF6B05C0; Mon,  7 Dec 2026 06:42:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E9AB26B05C1; Mon,  7 Dec 2026 06:42:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D62216B05C2; Mon,  7 Dec 2026 06:42:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9E3336B05C0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:42:27 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2A2B61402A8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:42:27 +0000 (UTC)
X-FDA: 85516999134.16.CF8CD04
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	by imf14.hostedemail.com (Postfix) with ESMTP id 3B2E6100013
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:42:24 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=JS2FeSGY;
	spf=pass (imf14.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.167.182 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796643745;
	b=fo6Fpk+RqH+HZseVywWmQ1RI72hLxWRWMVYcERKoyozCxsT8dDtGYVZgzYCdTRB6c0zayF
	XOj+ZBBc6AbwHyFRPgop9G1jiaqDt9dHwogRGJbxURlhv/wVrXKNOmyYQjuhhVJKPuDyz4
	cbZlzHnquO5a6G55CTDE8XVBJFNCZ0w=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796643745;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=++kQtNxGi5R5Eb0VyIZHsH8LYW0rFTXTzQEKTox5YT0=;
	b=dFOulAruYt9qKxcK0UkFw+ab5VjiBd007Xc419oga+hRj4B1kF4gQCjFFC+MxZTYvqL/I/
	xJ3uXejkXLm/eehr8hcjnPjWwTqF703dZK+fJLcQuLPNYqGo20TRtnOen9Qtyz4KskwWDd
	Wf2Mo+nQtblgdDOySiUVX/gz500Vglo=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=JS2FeSGY;
	spf=pass (imf14.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.167.182 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-53dbe9b8d6eso3143920b6e.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 03:42:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796643741; cv=none;
        d=google.com; s=arc-20260327;
        b=mLhvo/9/IFKWH5RXqL1AcGrAgVDQK5c1dan6rfNjSpZ+YjRSL7fKKX1Qc1O/uTYx8Q
         Ij7W3BRf4Onsk7Yqi+JNT658o3sxQS7X4d0ehoyaH2ZPP+LjUaqlFfAlDrWmkjtB+xat
         Q/misvdCvDRhQb11sybfem8yfb63hLvNNpafR0JS7+0Aq6t/Cdxkaa1fBn4RgKoP+muh
         9+p+Fk+OXJ3bwzjUMIRhtX+K7gNHoIV1zy2gilXvwHA56JwHYpNhYvPDMIJc6ZpqUetC
         AwbjEZ0SIcmAQ9JTB6DiBXwU2dTfjk2gkGud9ztF/6XvD5eQb07GEcYMKzYt+Vhod3iK
         kGEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=++kQtNxGi5R5Eb0VyIZHsH8LYW0rFTXTzQEKTox5YT0=;
        fh=AuEMNj7kEeN6OCPZqncZfC1BUmdZmw+gB77O9ufp5eQ=;
        b=OQxcfbNhR3R3IgI0d6cEsqOTRdY6cw4nJ5GI3Oq1ZwT0raEHWlKoKXFjYav0CrcqGX
         OhTyPJacOrwoATr5Rpbu4d06KuwDlgsTGQKN4CRF+ODVGg4NRqRM9W/xBZb1g2+BPshB
         OV3vh1cS/5NiyAgEOibrJCOrqHt/rydqSzFYIUfAdjHYJE3M06bPEPGa3x1/efeMiU52
         WIDgLTnyIAnPlt/46Ege2sZ4h/hTIT63JKhhFRA20mMLHG+Pb0T00xVF3P85fwIhkvbn
         5VAx/8eKR1iwRIX3hASYNSxyGdl6oo4S/spu6imcaXSBqWrM6kJNAMeA/ZxRYdjVxNTW
         6PRA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796643741; x=1797248541; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=++kQtNxGi5R5Eb0VyIZHsH8LYW0rFTXTzQEKTox5YT0=;
        b=JS2FeSGYGTfOixpLYj+4UVLqdKK5M+vUYGMqCVk8aC/I2AIWwh/mwId8FHzrxHhiNv
         dWlp3RYHj5ukjbmHLJ2m4fJxMmmOuIuEh51iy4CHEwskenHWJy0NpNlTrxV8Qahyooi3
         FWRw7414Ny4EjG3rSQP3Eci/01kSWNtsLqGXWzfA57CcsfGAW14OkwJ5a6NmVP38j1GX
         effybq+FR6+oct2hEd406FlgBR+jwtPa4VQOh/mnyIqIVLs8wb8+JiGfHs1fr9fnvIVX
         YP3xBq52p5z5d+wUO4eZSe0Dz2xd5BbsD4M8hBWsaMmJa72So7jdNqvdmhKc9PfNdBxo
         wh9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643741; x=1797248541;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++kQtNxGi5R5Eb0VyIZHsH8LYW0rFTXTzQEKTox5YT0=;
        b=l4yk7ojY9ICQZcwRQDxfVHWDEwKfwd/iva4jz9WWL9iqA9d3j5P1hjfzj5wO7orcDS
         GX4mqsaEC3nHH9clypepl3vsxc0dR2GggpJbgvW9t1EdpWMz7AgWJbMadzZbQ4fGR5bw
         u/1+9yxqYyViXZtbEWf4Shmy3Vu+pFdW9Q+svVXyatY2CD/oP0+v4BJinGzRq6PaYt01
         fqHDRKVGZXK8KIHJZUg3F5k6hWx5PPEonL0HguStFyiTN/CzsaEc4FNhRPBQqQg5vz3N
         hfU4Az6Op6Ag2+d3cc3x414AsZCgh6mB/yAe4nYP06/+fxKs2yNDf9aWtQ1wYYTIX97g
         wnDA==
X-Forwarded-Encrypted: i=1; AL+hErFGIz+ozcz8CrRqCSnkIkH01LQLchDpL/jtQ1ldokkuUtPGauUp4fjRG5p7W9Sti1els+gCqGQGmQ==@kvack.org
X-Gm-Message-State: APuU4Z/w5F1YRcMBT76ApzygveXH/KzPIPl1l3Oal6O6nJXoFn2K//bI
	mWKsDiVo9nAPZEDHIJbwnXq4CVe/iFW1QeGzU630aa/6mM+8OHHvrJzT2fHjSbSE0a0eI8pF9LE
	F/QKTbs6Kt5eAudsWDRPmJyKwrMTf0j3eY9iD8TI7hw==
X-Gm-Gg: AZFdTZd0BeSxX/yegHheAw/BunIuD4xY/g57L887mylur/kp/mCnnd064g1Q9jctBav
	MGBPe5i9VuMwcH/0ranKeDfe0YrnItTkuX0qdLdZo5qS7hzHldbvez6i0O2tW44ZdOECgtcplTE
	nRey/8Xekm6LoK3TZty9RVSdhUY4+HUSva8KT00m9sLxGRcWt2fly2UUc8pba0hYuDSK0XaRcYQ
	PYV8SMck8NoYwBS7vDPKC55PqlZEphlih+hlbBarj4cAJpstcoc/qA5/Z5sjsIpQEtakqX9WVhk
	gqmkNoXl1MAugY3Ub1er0GtFo4B6yVClwFSgiT3s7Dueg+j8UylPMdBUBb2HASGpMHY0eoXkxK4
	zI6ILtgJxiqxJRNbaKLnXi4B0NF0Fd6P+HkZ7ILE=
X-Received: by 2002:a05:6808:2e4f:b0:573:8f51:6f1 with SMTP id
 5614622812f47-57f207efaafmr6174440b6e.23.1796643741358; Mon, 07 Dec 2026
 03:42:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
 <20261207023553.4591-3-cuiyunhui@bytedance.com> <sashiko-outbox-253162@kernel.org>
In-Reply-To: <sashiko-outbox-253162@kernel.org>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 7 Dec 2026 19:42:09 +0800
X-Gm-Features: Aa3M54rOAyDjEW-tTzVNxe5CUqpq6bBKCJtBgJtlP32aZZa1pCwIooTbktFUn3c
Message-ID: <CAEEQ3wnajTMw0hhVfW74L_YR3uAt9bSUaPzmreL88-sjrVhF1A@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v13 02/10] riscv: add infrastructure for
 preemptible this_cpu operations
To: sashiko-reviews@lists.linux.dev
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	david.laight.linux@gmail.com, jszhang@kernel.org, tglx@kernel.org, 
	conor.dooley@microchip.com, thuth@redhat.com, ajones@ventanamicro.com, 
	ben.dooks@codethink.co.uk, rkrcmar@ventanamicro.com, 
	samuel.holland@sifive.com, zong.li@sifive.com, debug@rivosinc.com, 
	seanwascoding@gmail.com, andybnac@gmail.com, menglong8.dong@gmail.com, 
	cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, atishp@rivosinc.com, 
	apatel@ventanamicro.com, arnd@arndb.de, nathan@kernel.org, 
	nick.desaulniers+lkml@gmail.com, morbo@google.com, justinstitt@google.com, 
	qingfang.deng@siflower.com.cn, linux-mm@kvack.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3B2E6100013
X-Rspam-User:
X-Stat-Signature: 6gw5u8ghgbjg118xun8x1yaeeoy3esrh
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796643744-627602
X-HE-Meta: U2FsdGVkX1+yAUkb+meiFvOKXqd4Jhke05xpRew5AoOvtqq4WQUT08cvIa+G6WtilavghAI9QXfhT9axfjA2R15y4JZRXkEQuxUJ3JdXG5asKOMdjEkgCsXsvXTfLECS64YPJt5U/PgQZlzrJWWMLDi+yqzEvVtBPCX7BScdrHmOvw1qovuaTjRIl0CBAJWzM6f21YPpTiMYVxqEoOGbjCWmD84eOrRcCVW9/SYvd2Ete3fRme2RpzS8xoa+0kP/MlyE8ug5UbmmCsbp3BFkY1Mf3RJyZew3B8V2JNEYrigB71Q9sLG+0riIU7jAVhdyor221QHY3beONkegvkp41MqWpAMURY1E75ul5JY5EMb6/kXSXlm1/s19VcU+5nHFR0+cpIImmnEBFpuPQwA5hFa8KonO3/YT1ujiOvfU3T9QzpNKO1JGK7kfcu9zQzdjD5yXm9q3M8iQD8GMoYuOghkLjxkQcCp4BOhorUck4amEGeL7jdAJy4s94ja+JhOsp6G3AEcNRABH1/pP6N2JtfWWN/yVGIpRLbQQ026JdK4hosY1JICvMPuMqTT6skD1Q5x9xlawQrQzUUZ/m/Fae7WhsAYZgCaU6rW07eH9IWRJm0rBrkjD9pSb7vE7GtB300siqwg7dZ3pE2xT6v2e58je3mW3YWcLi1t9D73jtnSjuj5TMSb7Gr3guEFr+CRnqS52CXTD1eDECXEgSM1+9pv4Z1K6/W+Q1mj5T+d0foJtNVph+UvLzmx5GoEAx/DuAkOKCpf2icLFNUHRWi9RxO/dFrIxl3yo5GZbXRzAOMdV5qzMIHtl5cuCvGy7/94bO7CkVBhq3obkEjhSaBgTHobe6Q8dOmsmzW9kSOrXgQqFQXk8fVkZUd8OqC94d4RiI66VXhvJPV569C3q5M2P9+gQwXzxlifrhkhA1gxUHs8W/7FxFPbgRaW+NITd05u6K3bFrGS0IgxBBIUqdBi
 +d1J0tem
 GsWmvgJA0PM6F5hSoG5DySwLggcNj2coM86BxmpDKEKZbaGGeDxKC+IUIhbihxkuEe/2ZGx5o0x2XE32k8wg27qnHSFUQ1kPGu0HrQ/AOLXjSq0R9NmYblrn6FhER8o8VKn1wkaTNMT7XKK83NRaBFIJw7kqipgIijfGLvayeItQftki/ETjKJPeIqiya8FszZ71ctMt9aqIR9kOubKBJWaOiYRiHSYHf15IjlcURPi1mpn5QWF94vnX8/9pbX/DNhj4eyiYOyLJPjTTCcENBh8oA858ooBrYNvMUWxllOpswOV7ALW3tyD7TEOavDvnGEFRo2ygM10+9xclGHTuxDc7Xlym+nqiN8z9ZQOp3Vq+16MOlnFhNDoZLQ/sN345M9O/jkHZgmv8DypYOx5uYV+BeuqxotwdrqAU9/9gnwOavD3FxuZfVuZ49ZNieWEkY1OzjLP/nerrzpkogerFDibFMr8OfLzAZYgpcg7wWHv1GVdSDmJWnpmruJCMM6APL6fxw4URr3RxtVTj85okPZxQxjRmHY49IYIMYX5YuEK9TYtGYVFEMjPQHbCwbgX70yXIT4/D3LlA6wGd8c4C5P1iPP52r7eAFJBT6W1VzZy91LmPzVqNHne6Tqxdp2uU493nkd0BvoDUHlImYeWk1iu9+Xr7dyu5sBCZYLzsjnLKBNhwJC0Wm25A1Er+bF0nZ1zLVAlUTs1Ulew4FDeDOldxVREafD4zsFtyiilBVxFcsbsc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi sashiko,

On Mon, Dec 7, 2026 at 11:05=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] riscv: thread_info reordering spills syscall_work into second
>   cache line
> --
>
> commit 3ffa0e07d317a203c62cf46226a4dea95f6f01cc
> Author: Yunhui Cui <cuiyunhui@bytedance.com>
>
> riscv: add infrastructure for preemptible this_cpu operations
>
> This commit adds per-CPU GPR tracking in thread_info and pt_regs along wi=
th
> exception entry/exit fixup helpers so RISC-V this_cpu operations can rema=
in
> preemptible across CPU migrations.
>
> Link: https://lore.kernel.org/r/20261108213254.67805ef0@pumpkin
> Link: https://lore.kernel.org/r/avG07pmpcLGkq5i-@xhacker
>
> [ ... ]
>
> > diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/=
asm/thread_info.h
> > index 523e95c1eedb8..7889ffe8ecc72 100644
> > --- a/arch/riscv/include/asm/thread_info.h
> > +++ b/arch/riscv/include/asm/thread_info.h
> > @@ -61,14 +61,20 @@ struct thread_info {
> >        */
> >       long                    kernel_sp;      /* Kernel stack pointer *=
/
> >       long                    user_sp;        /* User stack pointer */
> > -     unsigned long           syscall_work;   /* SYSCALL_WORK_ flags */
> >  #ifdef CONFIG_SMP
> > +     /*
> > +      * Keep the offset and frequently written GPR state on the same
> > +      * cache line. Match the state width to pt_regs and assembly acce=
sses.
> > +      */
> >       unsigned long           pcpu_offset;
> > +     unsigned long           pcpu_gprs;
> >  #endif
> >  #ifdef CONFIG_SHADOW_CALL_STACK
> > +     /* Keep both pointers on one cache line for shadow-stack checks. =
*/
> >       void                    *scs_base;
> >       void                    *scs_sp;
> >  #endif
> > +     unsigned long           syscall_work;   /* SYSCALL_WORK_ flags */
> >  #ifdef CONFIG_64BIT
> >       /*
> >        * Used in handle_exception() to save a0, a1 and a2 before knowin=
g if we
>

Thanks for pointing out the syscall_work placement.

Yes, syscall_work moves to offset 64 in that configuration and is read
on normal syscall entry and exit. It also shares that cache line with
scheduler state.

The placement keeps pcpu_offset/pcpu_gprs and scs_base/scs_sp together
in the first 64-byte cache line. Without CONFIG_SHADOW_CALL_STACK,
syscall_work remains in that first cache line.

The SCS bounds check uses both pointers to check the stack extent and
end marker. With CONFIG_SCHED_STACK_END_CHECK=3Dy, this check runs on every
scheduling invocation. I kept these related fields together for that path.

I compared A (the current layout) with B (your suggested layout), using
the same base, compiler and configuration, with
CONFIG_SHADOW_CALL_STACK=3Dy and CONFIG_SCHED_STACK_END_CHECK=3Dy.
The only A/B source difference was the field layout.

Both commands below were pinned to CPU 2. The table reports medians of
10 measured runs per layout across two independent boots, excluding
warm-up runs.

Elapsed time in seconds; lower is better. Change is (B/A - 1) * 100:

Command                                                 A (s)
  B        Change
perf bench syscall basic -l 100000000   12.5745   12.5700   -0.036%
perf bench sched pipe -l 1000000         2.6050      2.6100    +0.192%

The observed timing differences between the two layouts were small
in these tests. Given the scheduling-check access pattern and these
measurements, I plan to retain the current layout.

Thanks,
Yunhui

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207023553.45=
91-1-cuiyunhui@bytedance.com?part=3D2

