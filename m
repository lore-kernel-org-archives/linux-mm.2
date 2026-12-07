Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2AB2D606A68D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 22:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KYgO6CS7
Received: by kanga.kvack.org (Postfix)
	id 2F5BA6B00EF; Mon,  7 Dec 2026 17:36:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A6886B05B2; Mon,  7 Dec 2026 17:36:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1955D6B05B4; Mon,  7 Dec 2026 17:36:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3E6026B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:36:45 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BC7E21C45A4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:36:44 +0000 (UTC)
X-FDA: 85518647928.04.B53674E
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf07.hostedemail.com (Postfix) with ESMTP id D6C9F40007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:36:42 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KYgO6CS7;
	spf=pass (imf07.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796683003;
	b=igFimw3vOknWDi8vyySGv/S9WnUq2FLiSqSQYG7c5VOu8dWS1CPK/pYNi3IE6G9T4gtJ09
	4BlW2KWKG5JP3mB0dthVeqP6v61wMvLHPlXxgDz9RQQUeUB2zHHpQHEkNkzpf1imwV6PwJ
	zLVnVCC5REcaRl0HxRBJMtiTVHLfikY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796683003;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M3tyIGihdC2060DGW5FNjN2+MsDULQFbYuVjfQfdfJA=;
	b=u0/7SE0EnPWCu86UCaDvg+A7uaC26lWkN6BUVmFO5cKZMGoBzagQqpw1EgX5s+RSAkYZvF
	Lo5NURIlsnipV36Wc8BhPH77wPgnaijvrUGhaI9vlhVgBlWSLazxqqHWMrpH+Bgya1ywpL
	oe2aA6uBZQJYD/h2ZzyKQNrNbLetkNg=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KYgO6CS7;
	spf=pass (imf07.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso3576355f8f.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 14:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683001; x=1797287801; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M3tyIGihdC2060DGW5FNjN2+MsDULQFbYuVjfQfdfJA=;
        b=KYgO6CS7AUGk5gKoH3x+czbPWIpZI33VXB4mAKIE66BhbLMf49QWpDb35SHQPTkOHF
         rXS03ELNwwn7cukY6WZC1/eRxqxch42ZFq8qaTQYSOws9B0e2L4kcj9A8RctZuMfGxs7
         TD42EgzfHTV+0N7v0Ffyi+ParwTMsu7ZpMmkR/AKBQvALLnDPes0X7iD1M4GGL7IgxYc
         YASAmojTRVeRhOSqSypeMCOpJLWGXM95SQ2UjmlfVG6dF5j2PFJ1ujSPwNDmhWlm8Lqj
         GbG/3y6HNFeI38WNUWMYGYVeoHmQ8MBQ4zCypgxBVPxr7WkNIxPmIdMpEgMTY2uLBUsu
         Putg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683001; x=1797287801;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3tyIGihdC2060DGW5FNjN2+MsDULQFbYuVjfQfdfJA=;
        b=o6jeEAn8sHxfF8JLWnnVwGdGs7boCiuJNADIVXhLOUzMO4AwimeJYbgAURHQgIfKsh
         CzedcZOqO4G1Wpw6+ebJi+iZC3BD5D3geliRH+LpN+08hART9IuqLY0bM+XumQL+tCmB
         s5YhIQELD49HbDgkO3OzzO93e0Reh/bdL6PAxE6hi7PTO7spI/QAuM7roqy2Og2qzv3L
         cX1Di1ZWG9LRM/z6NHQPCdE+PfX7Nc2koPDik1yiJnD8KnL0pjnG7kYmoMQsxSY73C5l
         wPNHoSNN0IhRbXHghypQcGy4ZH0COjVRPcdDwYmZ3fDDIXdLMwE/KyI02l0xvGL8AJNu
         4zZg==
X-Forwarded-Encrypted: i=1; AL+hErGyEg897k0m6V6shRAd1uP6MbCZJinML4JeqZN2sDG2n2jP0+ykZ1Wy8fZCx/AsRvk8+b0aZUhcdw==@kvack.org
X-Gm-Message-State: AB4q+uEMw3hfs36CO/BgxOcrFp9yMY5hiGfm0/NuoMUWLQnba4DUyZgv
	2qukpQ18g6rG4/ZyGYYRwXAAkHlZ4IKcjntGap6QKMrs2A7/k6os5Ng7
X-Gm-Gg: AZFdTZcBP/XK9JkXDnY4UcxYrd2M06WGRFqrnLcoXwHtDmQiDnjKL1WXNF7hsEs0e62
	XBOqptIoIOw771OZlv0JTzwEM33LNMv2ZYGYgJYk70A/uQyWBdT7J/9Ad/pIi/s40PxD8M+4eFy
	JAVsbx0xArxqMEMLEGMH8gJedp5/Ng+WsBBk10l6K0kKsEeFsZhK0Rl6YebxzvpsyVCm4sP3OjW
	Icw1n+p2T164pQE5s4Yq8Dc5ug1IQAkqZCmMe0h/8dmmbjg8j9OHb/3L3uw9Ak903HAQtyRV2J6
	fqpfeKttBMCFmRI1SwbrxGF+P+l9z5QLzWzMpFEjZHvGFUQEuYZsu86QePthioE68d3CSkqPYSG
	a4VAVNV12MSXS5bJxKBwTelzFgoMieOmYljg0zN7PmbmCufyTtEhFA95/KW/Bey143M/0WS9w9c
	8J7+3ZhZCjCHt/MzRBfwOF/cGbDE4Ni5hnOFXJUOvIYYTSBY8TzS1B9SNFqAKJeKSimEPQXpkqp
	0UVHH/Zmt4zfDyJj4yzoQFHUN4zGByIAI2EmFIyliVZyIS/EVS1HDQtlzh5p/az+DHYU2A0YZbx
	GVQIFGc0ZJDG5tCHrr6dgj5sz489rIoRkc3HKmY7ZGygIR1SzKAtr3BTCayfu7FL
X-Received: by 2002:a05:6000:98f:b0:492:3982:a80c with SMTP id ffacd0b85a97d-4d1ea1d4b61mr26849787f8f.29.1796683001373;
        Mon, 07 Dec 2026 14:36:41 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm27294313f8f.43.2026.12.07.14.36.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:36:41 -0800 (PST)
Date: Mon, 7 Dec 2026 22:36:39 +0000
From: David Laight <david.laight.linux@gmail.com>
To: yunhui cui <cuiyunhui@bytedance.com>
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
Subject: Re: [External] Re: [PATCH v12 02/10] riscv: add infrastructure for
 preemptible this_cpu operations
Message-ID: <20261207223639.571fcbfe@pumpkin>
In-Reply-To: <CAEEQ3w=+mRwnqw+grEvzJe_WVoF7uG_4w67Hy35eBFTz4MBCDA@mail.gmail.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
	<20261204085859.42277-3-cuiyunhui@bytedance.com>
	<20261204100934.41d214ff@pumpkin>
	<CAEEQ3w=+mRwnqw+grEvzJe_WVoF7uG_4w67Hy35eBFTz4MBCDA@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D6C9F40007
X-Rspam-User:
X-Stat-Signature: 3x7pwso675q7fqo1cc7gdezuposjnfdq
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796683002-315996
X-HE-Meta: U2FsdGVkX19o7zJScPVTvwuFlhUBcdMZkpT7ItnVnma3c1zzu4uAJtFiMTDpIdAbNYt/XBWu0jf5aM0t8fAm81dI/hys8dEwQb47DMqM/bC4FHRwUSewaRmNonyObDPI7PPwltBuiSO2ae7p5N1RJ3HjEUWE8qW5U0i45axtZko/eD7g1GMTX0GMFSbXO5DsZx9/9boRFKCkNMIWgxHqzV1rqq/0gA7AUyJUUEeVY1Wsk5lb+XYSCTw+R+fnDqlu5+Or/EOFyFDrA/M3gxYU0otSJvZsM39m/zr/SjyueJSFYUIZuoXf1XgIGM4I4nZxP3UCF6VngzDOb4gLrseOtNR/LGxm9lYT5fdMWs5hFMPkE1cjLpRIkxMaDwnUNB7fLmBHGF/2pdZ418tH9xuzUW53VMLuRxeXxVoh4JbcSocWCBCm/F4q/uX6ndI0Lf4aVusm2KqdrLZ/cRoBIy8+7OzJyrEW/sSTZet2wF3LkoULTDhz8a/UdMai3MESzbak0qPKiu1zSYRN0KzM3nXOoNjovDWEkTvfMotzVPU1CpkZK1/QP3ns0RbqUTc036ErNgQicJdk/mMM5Jp9PiB8HGdROgBwz/DiwvBqJxJ12UiXobVGzruZiJUiSSC+i+5Lb7pc6m1KFTuUGn++fbk/64njuGCS7RF2E4IicOQyU80kIPwvW0zgg8r+b0MvVKf50IYYuFg7UOwGdJt6uChaDbtTjNRqp/3KdHfswfnO76BE8AU5VpWTyDlaaBMBQGXs2Qi3ABwRVgloZf3qjxNVaIbEqtkk9A4M4cVaXNZNpaV6PS8/ZcnUI9QHKv8hDA71YynLm+EXMfZ0Xy0Yax2cNCoZZTI2EMpzJPpscRK7ndzJkpSMaWc6AT9nU+/E4EIMPxf81Yjy7A88w8eoqCK8IXpFTgP34ykVYFLcZw0n10Ob47WtsrgW2j7lcJirRhWtveX51X4ruBNsyL8OC02
 5oPUWaXS
 YOJHy2oYPEvJeSYAoF2XFnnm7XR95xZV7gzIdU04QIyAJWgHkPftftJTA73kyjAKvkCFpgS4gjSFp/YAE90rOc7e0n0zx6WLr+3iTJ4Ly7c3jiAMEjUYYL2NQirZt/RsnxniBmqwK6I0r2cBvs+mjjxzjDvuhTAvAx4AfXjJgYMoLDegGWb2+1ORc5CGSSRjLP1E7uF8EdCefVfzO5oL72VdD8nuzBow62Hq7BcL0tQKtO8TL9k/md52JeWBA2e0PT0lZe8cMtcUNz9H5+0BjGqtfwT1csAVk7qIwVhwjI2/bAuc8pScM1f2eu5Hc6B1SSpiupUHRXJbhMkO47tJ7lXv04pE/62SN/cKxzSGoWw6t+Bj+ovUUxjOOXhK5frc6ZJNKL6k+jBYWwCRo69lnxly4+mP3IG5+qTujH45S9oYfyDJendxwtkYvsbdo14ecM/x1KLqyENA7pZqvU5PFGOILH3lu9dxnty776rD1IzvFFOB0T5PsuDpkF54vXbvl5ib+v4UA+IkeVcEna1f4kn4TI0aHEr3e1lSqHiX5pqrOfk0wj6NizkoXHZgHaH7jHMwwmfU1pTvQto/bxTHNg+QZKeQRNkfKMHnbZCyHs++kfHuhG/kUSU46PBmStoewnxpHS/zSyMHJcVEKtJHArXYl5BX3ZevOIxKN0PIU3nuJ/q2BdB5DMhF5GgaBkmwZboSrhtNOl2eMrE3sjJ5VPcWaYGqmF8zb7JGKAdqNlmgXY6vXDhLLzIAfiNozfvUKe+IcWW2B/KH0JL8Hn/P48QQdpJl0nmoAkQyYVCHLi/tEZnvr5Zmrlb4UYA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 10:20:06 +0800
yunhui cui <cuiyunhui@bytedance.com> wrote:

> Hi David,
>=20
> On Fri, Dec 4, 2026 at 6:09=E2=80=AFPM David Laight
> <david.laight.linux@gmail.com> wrote:
> >
> > On Fri,  4 Dec 2026 16:58:50 +0800
> > Yunhui Cui <cuiyunhui@bytedance.com> wrote:
> > =20
> > > Generic this_cpu operations disable preemption or local interrupts to
> > > keep per-CPU accesses on the current CPU. Provide infrastructure for
> > > RISC-V operations to remain preemptible.
> > >
> > > Track the registers used for per-CPU address generation so exception
> > > return can repair an interrupted operation after CPU migration.
> > >
> > > Preserve this state across exception handlers so handlers can use
> > > per-CPU operations independently. Make the entry/exit protocol availa=
ble
> > > to NMI-like paths, including SBI Supervisor Software Events.
> > >
> > > Suggested-by: David Laight <david.laight.linux@gmail.com>
> > > Link: https://lore.kernel.org/r/20261108213254.67805ef0@pumpkin
> > > Suggested-by: Jisheng Zhang <jszhang@kernel.org>
> > > Link: https://lore.kernel.org/r/avG07pmpcLGkq5i-@xhacker
> > > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > > ---
> > >  arch/riscv/include/asm/asm.h         | 21 ++++++++++++
> > >  arch/riscv/include/asm/percpu.h      | 50 ++++++++++++++++++++++++++=
+-
> > >  arch/riscv/include/asm/ptrace.h      | 26 +++++++++++++++
> > >  arch/riscv/include/asm/thread_info.h |  3 ++
> > >  arch/riscv/kernel/Makefile           |  6 ++++
> > >  arch/riscv/kernel/asm-offsets.c      |  4 +++
> > >  arch/riscv/kernel/entry-common.c     | 30 +++++++++++++++++
> > >  arch/riscv/kernel/entry.S            | 17 ++++++++++
> > >  arch/riscv/mm/extable.c              | 18 ----------
> > >  9 files changed, 156 insertions(+), 19 deletions(-)
> > >  create mode 100644 arch/riscv/kernel/entry-common.c
> > >
> > > diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/as=
m.h
> > > index 06ac38f733b0a..6515adb29dc60 100644
> > > --- a/arch/riscv/include/asm/asm.h
> > > +++ b/arch/riscv/include/asm/asm.h
> > > @@ -81,6 +81,27 @@
> > >
> > >  /* Common assembly source macros */
> > >
> > > +#ifdef CONFIG_SMP
> > > +/*
> > > + * Save and clear the active per-CPU GPR state on exception entry. E=
ntry
> > > + * paths which bypass handle_exception, such as SBI Supervisor Softw=
are
> > > + * Events (SSE), must pair this with pcpu_gprs_exit around their han=
dlers.
> > > + */
> > > +.macro pcpu_gprs_entry tsk regs tmp
> > > +     lhu \tmp, TASK_TI_PCPU_GPRS(\tsk)
> > > +     REG_S \tmp, PT_PCPU_GPRS(\regs)
> > > +     sh zero, TASK_TI_PCPU_GPRS(\tsk)
> > > +.endm
> > > +
> > > +/*
> > > + * Restore the saved state before resuming the interrupted context. =
tmp must
> > > + * contain PT_PCPU_GPRS from the interrupted frame.
> > > + */
> > > +.macro pcpu_gprs_exit tsk tmp
> > > +     sh \tmp, TASK_TI_PCPU_GPRS(\tsk)
> > > +.endm
> > > +#endif
> > > +
> > >  /*
> > >   * NOP sequence
> > >   */
> > > diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm=
/percpu.h
> > > index bbb88a42b48f8..4d88c6830a7e5 100644
> > > --- a/arch/riscv/include/asm/percpu.h
> > > +++ b/arch/riscv/include/asm/percpu.h
> > > @@ -3,13 +3,61 @@
> > >  #ifndef __ASM_PERCPU_H
> > >  #define __ASM_PERCPU_H
> > >
> > > +#include <linux/bits.h>
> > > +#include <linux/stringify.h>
> > >  #include <linux/thread_info.h>
> > >
> > > +#include <asm/asm.h>
> > >  #include <asm/current.h>
> > > +#include <asm/gpr-num.h>
> > >
> > >  #ifdef CONFIG_SMP
> > >  #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offse=
t)
> > > -#endif
> > > +
> > > +#define PCPU_GPR_PCP_SHIFT   0
> > > +#define PCPU_GPR_PCP         GENMASK(4, 0)
> > > +#define PCPU_GPR_OFF_SHIFT   5
> > > +#define PCPU_GPR_OFF         GENMASK(9, 5)
> > > +#define PCPU_GPR_ADDR_SHIFT  10
> > > +#define PCPU_GPR_ADDR                GENMASK(14, 10)
> > > +
> > > +#define __PCPU_GPR_NUM(gpr)  ".L__gpr_num_%[" __stringify(gpr) "]"
> > > +
> > > +#define __PCPU_GPRS_VALUE                                           =
 \
> > > +     "("                                                            =
 \
> > > +             "(.L__pcpu_gpr_pcp << " __stringify(PCPU_GPR_PCP_SHIFT)=
 ") | " \
> > > +             "(.L__pcpu_gpr_off << " __stringify(PCPU_GPR_OFF_SHIFT)=
 ") | " \
> > > +             "(.L__pcpu_gpr_addr << " __stringify(PCPU_GPR_ADDR_SHIF=
T) ")" \
> > > +     ")"
> > > +
> > > +#define __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)                 =
 \
> > > +     ".set .L__pcpu_gpr_pcp, " __PCPU_GPR_NUM(pcp) "\n" \
> > > +     ".set .L__pcpu_gpr_off, " __PCPU_GPR_NUM(off) "\n" \
> > > +     ".set .L__pcpu_gpr_addr, " __PCPU_GPR_NUM(addr) "\n" \
> > > +     ".if ((.L__pcpu_gpr_pcp =3D=3D .L__pcpu_gpr_off) || " \
> > > +           "(.L__pcpu_gpr_pcp =3D=3D .L__pcpu_gpr_addr) || " \
> > > +           "(.L__pcpu_gpr_off =3D=3D .L__pcpu_gpr_addr))\n" \
> > > +     ".error \"PCPU GPRs overlap\"\n" \
> > > +     ".endif\n"
> > > +
> > > +/*
> > > + * Mark a region where the per-CPU offset and address registers may =
need to
> > > + * be rewritten by exception return after migration.  The three regi=
sters
> > > + * must remain distinct for the whole region.
> > > + */
> > > +#define __PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)        =
 \
> > > +     __DEFINE_ASM_GPR_NUMS                                          =
 \
> > > +     __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)                    =
 \
> > > +     "li %[" __stringify(off) "], " __PCPU_GPRS_VALUE "\n"   \
> > > +     "sh %[" __stringify(off) "], %[" __stringify(gprs) "]\n"       =
 \
> > > +     REG_L " %[" __stringify(off) "], %[" __stringify(pcpu_offset) "=
]\n" \
> > > +     "add %[" __stringify(addr) "], %[" __stringify(pcp) "], "      =
 \
> > > +          "%[" __stringify(off) "]\n"
> > > +
> > > +#define __PCPU_GPRS_END(gprs)                                       =
         \
> > > +     "sh zero, %[" __stringify(gprs) "]\n"
> > > +
> > > +#endif /* CONFIG_SMP */
> > >
> > >  #include <asm-generic/percpu.h>
> > >
> > > diff --git a/arch/riscv/include/asm/ptrace.h b/arch/riscv/include/asm=
/ptrace.h
> > > index addc8188152f7..338612cb5d28d 100644
> > > --- a/arch/riscv/include/asm/ptrace.h
> > > +++ b/arch/riscv/include/asm/ptrace.h
> > > @@ -53,6 +53,10 @@ struct pt_regs {
> > >       unsigned long cause;
> > >       /* a0 value before the syscall */
> > >       unsigned long orig_a0;
> > > +#ifdef CONFIG_SMP
> > > +     /* Active preemptible per-CPU operation, if any. */
> > > +     unsigned long pcpu_gprs;
> > > +#endif
> > >  };
> > >
> > >  #define PTRACE_SYSEMU                        0x1f
> > > @@ -145,6 +149,28 @@ static inline unsigned long regs_get_register(st=
ruct pt_regs *regs,
> > >       return *(unsigned long *)((unsigned long)regs + offset);
> > >  }
> > >
> > > +static __always_inline unsigned long
> > > +regs_get_gpr(struct pt_regs *regs, unsigned int offset)
> > > +{
> > > +     if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
> > > +             return 0;
> > > +
> > > +     return *(unsigned long *)((unsigned long)regs + offset);
> > > +}
> > > +
> > > +static __always_inline void regs_set_gpr(struct pt_regs *regs,
> > > +                                      unsigned int offset, unsigned =
long val)
> > > +{
> > > +     if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
> > > +             return;
> > > +
> > > +     *(unsigned long *)((unsigned long)regs + offset) =3D val;
> > > +}
> > > +
> > > +#ifdef CONFIG_SMP
> > > +void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs);
> > > +#endif
> > > +
> > >  /**
> > >   * regs_get_kernel_argument() - get Nth function argument in kernel
> > >   * @regs:       pt_regs of that context
> > > diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/includ=
e/asm/thread_info.h
> > > index 523e95c1eedb8..4a123d40fbf4d 100644
> > > --- a/arch/riscv/include/asm/thread_info.h
> > > +++ b/arch/riscv/include/asm/thread_info.h
> > > @@ -79,6 +79,9 @@ struct thread_info {
> > >  #ifdef CONFIG_RISCV_USER_CFI
> > >       struct cfi_state        user_cfi_state;
> > >  #endif
> > > +#ifdef CONFIG_SMP
> > > +     unsigned short          pcpu_gprs;
> > > +#endif =20
> >
> > While the value is only 16 bits, making this 'short' starts looking like
> > a 'recipe for disaster', especially since the field name is the same as
> > 64bit fields in other structures and the local variables are 'long'
> > not even 'int'.
> > It isn't as though you've dropped into some padding. =20
>=20
> Okay. In v13, I'll use unsigned long for pcpu_gprs with matching assembly
> accesses, and place it next to pcpu_offset in the first cacheline.

If you just used 'unsigned int' for the locals it would look better.
It is probably worth keeping struct thread_info small, and I suspect
the pt_regs field has to be long.

Davod=20

>=20
> Thanks,
> Yunhui
>=20
> >
> > David
> > =20
> > >  };
> > >
> > >  #ifdef CONFIG_SHADOW_CALL_STACK
> > > diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
> > > index f54c336bf547c..1f0639d807f1a 100644
> > > --- a/arch/riscv/kernel/Makefile
> > > +++ b/arch/riscv/kernel/Makefile
> > > @@ -3,6 +3,11 @@
> > >  # Makefile for the RISC-V Linux kernel
> > >  #
> > >
> > > +KASAN_SANITIZE_entry-common.o :=3D n
> > > +UBSAN_SANITIZE_entry-common.o :=3D n
> > > +KCOV_INSTRUMENT_entry-common.o :=3D n
> > > +CFLAGS_entry-common.o +=3D -DDISABLE_BRANCH_PROFILING
> > > +
> > >  CFLAGS_syscall_table.o       +=3D $(call cc-disable-warning, overrid=
e-init)
> > >  CFLAGS_compat_syscall_table.o +=3D $(call cc-disable-warning, overri=
de-init)
> > >
> > > @@ -52,6 +57,7 @@ obj-y       +=3D alternative.o
> > >  obj-y        +=3D cpu.o
> > >  obj-y        +=3D cpufeature.o
> > >  obj-y        +=3D entry.o
> > > +obj-$(CONFIG_SMP) +=3D entry-common.o
> > >  obj-y        +=3D irq.o
> > >  obj-y        +=3D process.o
> > >  obj-y        +=3D ptrace.o
> > > diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-=
offsets.c
> > > index 50fdfe75eaf78..9cfd0ee8e6316 100644
> > > --- a/arch/riscv/kernel/asm-offsets.c
> > > +++ b/arch/riscv/kernel/asm-offsets.c
> > > @@ -40,6 +40,7 @@ void asm_offsets(void)
> > >       OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
> > >  #ifdef CONFIG_SMP
> > >       OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offse=
t);
> > > +     OFFSET(TASK_TI_PCPU_GPRS, task_struct, thread_info.pcpu_gprs);
> > >  #endif
> > >       OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_=
count);
> > >       OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
> > > @@ -132,6 +133,9 @@ void asm_offsets(void)
> > >       OFFSET(PT_STATUS, pt_regs, status);
> > >       OFFSET(PT_BADADDR, pt_regs, badaddr);
> > >       OFFSET(PT_CAUSE, pt_regs, cause);
> > > +#ifdef CONFIG_SMP
> > > +     OFFSET(PT_PCPU_GPRS, pt_regs, pcpu_gprs);
> > > +#endif
> > >
> > >       OFFSET(SUSPEND_CONTEXT_REGS, suspend_context, regs);
> > >
> > > diff --git a/arch/riscv/kernel/entry-common.c b/arch/riscv/kernel/ent=
ry-common.c
> > > new file mode 100644
> > > index 0000000000000..164505962d131
> > > --- /dev/null
> > > +++ b/arch/riscv/kernel/entry-common.c
> > > @@ -0,0 +1,30 @@
> > > +// SPDX-License-Identifier: GPL-2.0-only
> > > +
> > > +#include <linux/bitfield.h>
> > > +#include <linux/compiler.h>
> > > +#include <linux/percpu.h>
> > > +
> > > +#include <asm/current.h>
> > > +#include <asm/ptrace.h>
> > > +
> > > +/*
> > > + * If the interrupted context had an active per-CPU operation, rewri=
te its
> > > + * saved offset and address registers for the CPU on which it will r=
esume.
> > > + */
> > > +void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs)
> > > +{
> > > +     unsigned long pcpu_offset =3D __my_cpu_offset;
> > > +     unsigned long gprs =3D regs->pcpu_gprs;
> > > +     unsigned long pcp;
> > > +     unsigned int reg_pcp;
> > > +     unsigned int reg_off;
> > > +     unsigned int reg_addr;
> > > +
> > > +     reg_pcp =3D FIELD_GET(PCPU_GPR_PCP, gprs);
> > > +     reg_off =3D FIELD_GET(PCPU_GPR_OFF, gprs);
> > > +     reg_addr =3D FIELD_GET(PCPU_GPR_ADDR, gprs);
> > > +
> > > +     pcp =3D regs_get_gpr(regs, reg_pcp * sizeof(unsigned long));
> > > +     regs_set_gpr(regs, reg_off * sizeof(unsigned long), pcpu_offset=
);
> > > +     regs_set_gpr(regs, reg_addr * sizeof(unsigned long), pcp + pcpu=
_offset);
> > > +}
> > > diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
> > > index 628b85e3915a7..bb50317deecc5 100644
> > > --- a/arch/riscv/kernel/entry.S
> > > +++ b/arch/riscv/kernel/entry.S
> > > @@ -198,6 +198,10 @@ SYM_CODE_START(handle_exception)
> > >       REG_S s4, PT_CAUSE(sp)
> > >       REG_S s5, PT_TP(sp)
> > >
> > > +#ifdef CONFIG_SMP
> > > +     pcpu_gprs_entry tp sp s0
> > > +#endif
> > > +
> > >       /*
> > >        * Set the scratch register to 0, so that if a recursive except=
ion
> > >        * occurs, the exception vector knows it came from the kernel
> > > @@ -281,6 +285,16 @@ SYM_CODE_START_NOALIGN(ret_from_exception)
> > >       move a0, sp
> > >       call riscv_v_context_nesting_end
> > >  #endif
> > > +#ifdef CONFIG_SMP
> > > +     REG_L t0, PT_PCPU_GPRS(sp)
> > > +     beqz t0, .Lpcpu_regs_restored
> > > +     move a0, sp
> > > +     call riscv_pcpu_regs_fixup
> > > +     REG_L t0, PT_PCPU_GPRS(sp)
> > > +     pcpu_gprs_exit tp t0
> > > +.Lpcpu_regs_restored:
> > > +#endif
> > > +
> > >       REG_L a0, PT_STATUS(sp)
> > >       restore_userssp s3, a0
> > >       /*
> > > @@ -341,6 +355,9 @@ SYM_CODE_START_LOCAL(handle_kernel_stack_overflow)
> > >       REG_S x3,  PT_GP(sp)
> > >       REG_S x5,  PT_T0(sp)
> > >       save_from_x6_to_x31
> > > +#ifdef CONFIG_SMP
> > > +     pcpu_gprs_entry tp sp s0
> > > +#endif
> > >
> > >       REG_L s0, TASK_TI_KERNEL_SP(tp)
> > >       csrr s1, CSR_STATUS
> > > diff --git a/arch/riscv/mm/extable.c b/arch/riscv/mm/extable.c
> > > index e252eba55edec..cb64c58148a83 100644
> > > --- a/arch/riscv/mm/extable.c
> > > +++ b/arch/riscv/mm/extable.c
> > > @@ -27,24 +27,6 @@ static bool ex_handler_fixup(const struct exceptio=
n_table_entry *ex,
> > >       return true;
> > >  }
> > >
> > > -static inline unsigned long regs_get_gpr(struct pt_regs *regs, unsig=
ned int offset)
> > > -{
> > > -     if (unlikely(!offset || offset > MAX_REG_OFFSET))
> > > -             return 0;
> > > -
> > > -     return *(unsigned long *)((unsigned long)regs + offset);
> > > -}
> > > -
> > > -static inline void regs_set_gpr(struct pt_regs *regs, unsigned int o=
ffset,
> > > -                             unsigned long val)
> > > -{
> > > -     if (unlikely(offset > MAX_REG_OFFSET))
> > > -             return;
> > > -
> > > -     if (offset)
> > > -             *(unsigned long *)((unsigned long)regs + offset) =3D va=
l;
> > > -}
> > > -
> > >  static bool ex_handler_uaccess_err_zero(const struct exception_table=
_entry *ex,
> > >                                       struct pt_regs *regs)
> > >  { =20
> >
> > =20
>=20


