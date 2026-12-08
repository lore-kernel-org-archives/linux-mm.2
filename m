Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F166606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PDom6H2A
Received: by kanga.kvack.org (Postfix)
	id F23D76B05B2; Mon,  7 Dec 2026 21:58:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED4C46B05B3; Mon,  7 Dec 2026 21:58:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC4126B05BA; Mon,  7 Dec 2026 21:58:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B18B06B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:58:39 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3D0941A0A4C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:58:39 +0000 (UTC)
X-FDA: 85519307958.28.F383350
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	by imf09.hostedemail.com (Postfix) with ESMTP id A12A1140003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:58:36 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=PDom6H2A;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf09.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.161.54 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796698717;
	b=WJqfpnM2rqQUWOVpR0sHFJxbO0dVrLpdnc6YKJYofA+KGd7JwC+/thv6rvg3xIAUJAW4gX
	RAHngw7xdYAHYm64av76AD3li+1n3W4hsUC3Ugqt/PyeD3DHZIpHnIa2aIYnqir8e6rtME
	4mTpk7g4drzWRQR7pRIPsSx6sDkJa30=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698717;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LNiM3503y8+gblW8duGIDs9QojubKdq+jXXBgCTvkjg=;
	b=FeeIBpwY9XDIMJOxrHQVENcNiQ0AFDZvZr73wgMHeO8FjJ4YXtYiTmeeGoIzSDsqvNKgL+
	EhCaVx1Lle0UgeeN+5LrHXrs5Y7inrkBGXqwQ1QZ/0TPDBtTRcB9B+Gy4eUTRphi1AIcp4
	2bRG47wMYfu0be6lXC7WhZytV9m5WTE=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=PDom6H2A;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf09.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.161.54 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6b1afdf5196so139920eaf.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 18:58:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698715; cv=none;
        d=google.com; s=arc-20260327;
        b=T52RZQJHeIb0pG6QO9l6HBHQDvaQfH70hQMZ+x1udeTBQmSvxbTL+chMvbDz/w6mwH
         f8IZF4CfQyr381UVLRx7yG3OscUn2hQWNeYkHpByGEvRIWux9TDLv/PTUEKtnNvCDQ8f
         GpTNfxg/LEdyhNCkrOBDAUAFzPWsviAno1EXBK1GjwWGTRaDqN4GlAdE4XlGvIHccpvO
         3sV38tMPPupzi2rz+CVRbWiuPYS4oLonITkCjKSQaoM0AP7xUnwahmpHFydGexpDb7/E
         DrTU08ae8i9UPuDUkCYf6V0qiMNsWTId+CokYLb1joP9V/q26bpLH+0ifZAUOXwX/arS
         ZLgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LNiM3503y8+gblW8duGIDs9QojubKdq+jXXBgCTvkjg=;
        fh=KE1wfm/DUc3tIXqWqvBOjpsg4l81J6ln/GjWSzBDQ80=;
        b=Vz6VdNp+kjd8AL6ZpKuTiEAb2EBiTaUcolxdVxwPz14X6M1Duba7q3tyKOtD4OREGM
         q8js8RmkSbojIZur2k1RKfNUIaa+MDaSHEw7Ni35aVX1jY4oKEUu0nxxbyXdLEmYKACO
         AkAKPzZWofxVwx62/EQGzw8rsWhPYiZw2wj2s8eOJ9IVsMJGATAAMvEQuORL5gTI0fUB
         rF2isv92517fm4DdAMhvuNjdyRZeY9X0ADhvVk5Lqebl17KeOTqlmQqpYN4hmYS7Am5K
         T/RiZWFbDTrFbbHoN2kApIsq798Ge4J5ULn5s71mONFk9owhS3AaaXOp4urPRn1TvudH
         Yplw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796698715; x=1797303515; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LNiM3503y8+gblW8duGIDs9QojubKdq+jXXBgCTvkjg=;
        b=PDom6H2AENuJPIegmb/nOJLIlCs53tHsX+qa3ZoDmwfbXVp5UQE30jYovL51gJfF6I
         bPiDVlC0nIY+HuhUf2g2axn2zgAsuE3yajM0F93x2EgMDTVE1ICP8zhPGZRrPnTQOWY1
         9BdjVHB/luUqmyNSc2cX0OkBNhbvnTeEkrb1MU7w/1201gsa7cobzNJITQUdEslTDmTo
         crIDBo89+hf0gEGD1J0BnBTIOR+OOOCAHFJwlX/mPUxNp8AgBy9kzG5lUVmOj0Lnb1Uf
         2Fk2tCohFxdbrrvqip5f5APEn2WzhL1QAV+/3eHwSAZseZoUfIVBr8YGUvwmzeV1pHai
         l3+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698715; x=1797303515;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LNiM3503y8+gblW8duGIDs9QojubKdq+jXXBgCTvkjg=;
        b=o4KrgaftC4nMaH+mv6D3wD/qLgKr2oUTRrfwWVypmxm8e/zOuQcRMekpsS9gi7jvUg
         xEh4pbFR9wbk2GQ6DHnmVZJObJtqJuoyFtVY19Ka4nxvlmc8qQDb9wGosk96q4hLPS5+
         6niLPNtf5V/bhKMnuf5YPOgXFfnvavHCKlECMpYTisE983CcQr5KNQ59O/b7tIT8t1pk
         BjFk/JD5Zr81VszF2nqvaCR6CLDDZKgUQbqSacA8PAURWnawH9ovkhb0ZhNuvqJN+zsO
         ltFpmeUGvC7XPMDd050zsbyobAZTyU1tpOZx8OrujL17RLJ6KJWP4lm23o9zIIADboai
         gnyg==
X-Forwarded-Encrypted: i=1; AL+hErE0pbmgJ+I7ikwI03b8KsvsNieR8t8BaRXJ/KxYWU+4gSCJg7DOXqZrPxB9OW1H5Ccx+m6NrMfc8Q==@kvack.org
X-Gm-Message-State: APuU4Z+8K8DBrjXB9ubmKPqFaDelt8CSDmcPIQ4jvgOzrfQe0ulqnv56
	CWDHNDlDN12MI5Igd3tgc83XhLbMpa3BF915uJH2FhNsAS2L+j6jcD/BGIJ4o9W06RDXcqtZXfH
	RX/Pu9ZfDzSl1x/r+D95piYHtRK+epZa2qYzkOGWepQ==
X-Gm-Gg: AZFdTZfYDjDldr+LLMc3A8tZtIqpVxAbdUvGG/d576ekPGOdfMt+6wjKqG9QAValXe3
	FHEGnRuoAp4JsW2OfRV9DKDTYfucs/fkP+7bJ4KOqZw0iuZnLazNKyUmjPNeV94v79QepSU3phX
	DX6bwHFq4jNzktebKCmMEeHZpMQ1WxqH9n3aOQdoCQLG90p4lt00PQF7fQiekWbgtqZkCrx2oj+
	ksNGKPYrMHv3VP0UGzrt/Fm4MXHOAy6Gcih4wbig1t2DRM3iiI31wcb0LhGBxWFaqG/Nwo05OCk
	CXsri8rSqPtabO2keDK+ooDIOVDzDylsZgrPv+dggrvVGWFkCvIfVsfjxsBZmoNRj/Vm1togak0
	8oc3LBogrxVrkPefuExBZY/8MOas8TxD4+B2c4M8DR/XD9icbhOFGPqrCJWc=
X-Received: by 2002:a05:6820:c7c5:b0:71b:bfbf:d457 with SMTP id
 006d021491bc7-71bf21ad7d8mr7588981eaf.50.1796698714796; Mon, 07 Dec 2026
 18:58:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
 <20261204085859.42277-3-cuiyunhui@bytedance.com> <20261204100934.41d214ff@pumpkin>
 <CAEEQ3w=+mRwnqw+grEvzJe_WVoF7uG_4w67Hy35eBFTz4MBCDA@mail.gmail.com> <20261207223639.571fcbfe@pumpkin>
In-Reply-To: <20261207223639.571fcbfe@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Tue, 8 Dec 2026 10:58:23 +0800
X-Gm-Features: Aa3M54oQEkbeUvJhoMsvU_P37ueTQ5RM5Jv0rIP-3rIMLvGivgL79oyuDuFnHGo
Message-ID: <CAEEQ3wn5KxqmMNj8kzb3ror7ftXMqiS9aQ3-XjCkKdMFQYyX0A@mail.gmail.com>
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
X-Rspamd-Queue-Id: A12A1140003
X-Stat-Signature: b4px6p1n8g7r8ixrke5otcuoybcaiztu
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796698716-927560
X-HE-Meta: U2FsdGVkX1/9IzMf5/fVDYgr4TDwHwleJmcjTna2+7hJ/nolvcCqECodUSzkEzao5scjSUCt7GiSCkJlWT/lhREED3mUPgu1y5U1Sr5oBzQi57+rmsrqvRtBILJWG8C+ZxMCTyk6lDu6mfjEduriaHJqERq8ErmaUIp0wkAsxkpDhKRtam08faKYvyDnMAKhfKMoBG7KjgAj9cq7NF5/3zGqAfbRj+TQ4XAGBP5JNdndGGkUks+RNPyDyfNg0zF789/MlKRNoSZhgdy7qbrqV7vhvgr4w59e9wGalOHeSTQdOqTeicrm3t4nAKDWoK559OwzirLeTp3PkqGcAHvgNWvklfgss+YWPEKok6IKD5Yrhe+WYRvqpc5z1fNlJD5c/ZWoHQNXiBVkDrcf1ZTxaZqXjBYJc7NDKtR+QYozDNbKg4d5vRmIHG2kYbZeS+czf8WCHG3bqd7L3SUhX8fG5ejSr6JVzcZxw9KgqinEyyKCoTOv0lZ9KspaDCU29hTbGFTSIljT4gLTHPsr38PpfWkjSWU3O/+XH8aY7MNP3IwOtkyxDj0/zyEB3WZT5iy3AR+5GRzdlP2euVrSsl5RB3+3h5HCcd/lvJuem+q1njdUbAm8IiQljb/DDSa3i2tCTIm4qIOheAJ0ljShi8+5u8Y1pA4hjtELdeDr+2rOaqQBd8OTySgQvbMYZPAR+7l4GS+1jFtFgRrLzAXlNsJ1ZDKsd3/C0QyfDj2hmeibAN6NsDs6wTteuolJlZeByfGyK1wNcQ0DqTg5sEcJXp/5/RIprLa1XuSawUmuEOAdihTuqt+CyMASTR5g/iL8Ik1qz/X8DrVGv5Y5T/KWIfaFwYgMz6cPPvvIqS6BDPHZ/5OwEsnaxRrdF0FlinQAEXsEEic68+0qa8imZrwcuYR3+L71GlUOP5USBGwSQMUls09NCJVLDMWZWg40huHta1nK6nJyQNR7vJVkXHyj4T/
 Sb9we3Pt
 8EtPv60Mnvz0V+Hb2cdS32n1936ts4ftf4lBWj5+NBHOJj7lPoylaUVgDC6UISjMQ6C1monZunYeeQf9r2t4btB74mxzz5VxjW0fDvrgJH/54vrSaaIZ5+EcvHxIJ5MBWOd9rdUaiPtlZi+AkneirY+0h/48AxNdasw4IMhnMH1aTdzpZX+tH+jrE24BmtGgSTWlkOW+o5LnM7pfKwypC1dA2iROv6bbUDSoZYvBFuOCN2q+xff8JnK3kVyXv5d08ho4yWYEUjKjg2+zob1AEQSNDLCG+EhHa/OjW3GlfgRsRhGZ9KpcWKOv7ScaEe5oRrblqDMI1pQlApXFd0D6y1SBxIUbsBA3bCaqXHoGSeQTh8vw4mXJxOkGe2v1umg5I19bYrZyzI/QGFC/Ii6eGxMpGuTqJePpSCE8c8yNapRZZqfCAJ4Quo1HZyb+T77/8HxV7kNMrICxOcIeltQD3HAqP27qKJYA5kWJNEYEZ6HXdTf8FU3yZ+KZb32gf8FdjJdrRHS6ASfkyuxU0GYEIaaqwxm+5uNkL7M8xPA3IIo374pgw0HE5lXknwCNQFWLpP39nsqm8ef+Jg1STate/xDMuj5kAp4UxOxMmPxR1ahkmAkyB2wEWyN9z6t53S7Oh3rOv2UQrKWaC61plJd/xS4/Ywg1osbbQGOEG1k1SEVcLzGPIrUdviKLkI8/X3Yd7d8yhfCEHEeg3kZI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On Tue, Dec 8, 2026 at 6:36=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Mon, 7 Dec 2026 10:20:06 +0800
> yunhui cui <cuiyunhui@bytedance.com> wrote:
>
> > Hi David,
> >
> > On Fri, Dec 4, 2026 at 6:09=E2=80=AFPM David Laight
> > <david.laight.linux@gmail.com> wrote:
> > >
> > > On Fri,  4 Dec 2026 16:58:50 +0800
> > > Yunhui Cui <cuiyunhui@bytedance.com> wrote:
> > >
> > > > Generic this_cpu operations disable preemption or local interrupts =
to
> > > > keep per-CPU accesses on the current CPU. Provide infrastructure fo=
r
> > > > RISC-V operations to remain preemptible.
> > > >
> > > > Track the registers used for per-CPU address generation so exceptio=
n
> > > > return can repair an interrupted operation after CPU migration.
> > > >
> > > > Preserve this state across exception handlers so handlers can use
> > > > per-CPU operations independently. Make the entry/exit protocol avai=
lable
> > > > to NMI-like paths, including SBI Supervisor Software Events.
> > > >
> > > > Suggested-by: David Laight <david.laight.linux@gmail.com>
> > > > Link: https://lore.kernel.org/r/20261108213254.67805ef0@pumpkin
> > > > Suggested-by: Jisheng Zhang <jszhang@kernel.org>
> > > > Link: https://lore.kernel.org/r/avG07pmpcLGkq5i-@xhacker
> > > > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > > > ---
> > > >  arch/riscv/include/asm/asm.h         | 21 ++++++++++++
> > > >  arch/riscv/include/asm/percpu.h      | 50 ++++++++++++++++++++++++=
+++-
> > > >  arch/riscv/include/asm/ptrace.h      | 26 +++++++++++++++
> > > >  arch/riscv/include/asm/thread_info.h |  3 ++
> > > >  arch/riscv/kernel/Makefile           |  6 ++++
> > > >  arch/riscv/kernel/asm-offsets.c      |  4 +++
> > > >  arch/riscv/kernel/entry-common.c     | 30 +++++++++++++++++
> > > >  arch/riscv/kernel/entry.S            | 17 ++++++++++
> > > >  arch/riscv/mm/extable.c              | 18 ----------
> > > >  9 files changed, 156 insertions(+), 19 deletions(-)
> > > >  create mode 100644 arch/riscv/kernel/entry-common.c
> > > >
> > > > diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/=
asm.h
> > > > index 06ac38f733b0a..6515adb29dc60 100644
> > > > --- a/arch/riscv/include/asm/asm.h
> > > > +++ b/arch/riscv/include/asm/asm.h
> > > > @@ -81,6 +81,27 @@
> > > >
> > > >  /* Common assembly source macros */
> > > >
> > > > +#ifdef CONFIG_SMP
> > > > +/*
> > > > + * Save and clear the active per-CPU GPR state on exception entry.=
 Entry
> > > > + * paths which bypass handle_exception, such as SBI Supervisor Sof=
tware
> > > > + * Events (SSE), must pair this with pcpu_gprs_exit around their h=
andlers.
> > > > + */
> > > > +.macro pcpu_gprs_entry tsk regs tmp
> > > > +     lhu \tmp, TASK_TI_PCPU_GPRS(\tsk)
> > > > +     REG_S \tmp, PT_PCPU_GPRS(\regs)
> > > > +     sh zero, TASK_TI_PCPU_GPRS(\tsk)
> > > > +.endm
> > > > +
> > > > +/*
> > > > + * Restore the saved state before resuming the interrupted context=
. tmp must
> > > > + * contain PT_PCPU_GPRS from the interrupted frame.
> > > > + */
> > > > +.macro pcpu_gprs_exit tsk tmp
> > > > +     sh \tmp, TASK_TI_PCPU_GPRS(\tsk)
> > > > +.endm
> > > > +#endif
> > > > +
> > > >  /*
> > > >   * NOP sequence
> > > >   */
> > > > diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/a=
sm/percpu.h
> > > > index bbb88a42b48f8..4d88c6830a7e5 100644
> > > > --- a/arch/riscv/include/asm/percpu.h
> > > > +++ b/arch/riscv/include/asm/percpu.h
> > > > @@ -3,13 +3,61 @@
> > > >  #ifndef __ASM_PERCPU_H
> > > >  #define __ASM_PERCPU_H
> > > >
> > > > +#include <linux/bits.h>
> > > > +#include <linux/stringify.h>
> > > >  #include <linux/thread_info.h>
> > > >
> > > > +#include <asm/asm.h>
> > > >  #include <asm/current.h>
> > > > +#include <asm/gpr-num.h>
> > > >
> > > >  #ifdef CONFIG_SMP
> > > >  #define __my_cpu_offset (((struct thread_info *)current)->pcpu_off=
set)
> > > > -#endif
> > > > +
> > > > +#define PCPU_GPR_PCP_SHIFT   0
> > > > +#define PCPU_GPR_PCP         GENMASK(4, 0)
> > > > +#define PCPU_GPR_OFF_SHIFT   5
> > > > +#define PCPU_GPR_OFF         GENMASK(9, 5)
> > > > +#define PCPU_GPR_ADDR_SHIFT  10
> > > > +#define PCPU_GPR_ADDR                GENMASK(14, 10)
> > > > +
> > > > +#define __PCPU_GPR_NUM(gpr)  ".L__gpr_num_%[" __stringify(gpr) "]"
> > > > +
> > > > +#define __PCPU_GPRS_VALUE                                         =
   \
> > > > +     "("                                                          =
   \
> > > > +             "(.L__pcpu_gpr_pcp << " __stringify(PCPU_GPR_PCP_SHIF=
T) ") | " \
> > > > +             "(.L__pcpu_gpr_off << " __stringify(PCPU_GPR_OFF_SHIF=
T) ") | " \
> > > > +             "(.L__pcpu_gpr_addr << " __stringify(PCPU_GPR_ADDR_SH=
IFT) ")" \
> > > > +     ")"
> > > > +
> > > > +#define __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)               =
   \
> > > > +     ".set .L__pcpu_gpr_pcp, " __PCPU_GPR_NUM(pcp) "\n" \
> > > > +     ".set .L__pcpu_gpr_off, " __PCPU_GPR_NUM(off) "\n" \
> > > > +     ".set .L__pcpu_gpr_addr, " __PCPU_GPR_NUM(addr) "\n" \
> > > > +     ".if ((.L__pcpu_gpr_pcp =3D=3D .L__pcpu_gpr_off) || " \
> > > > +           "(.L__pcpu_gpr_pcp =3D=3D .L__pcpu_gpr_addr) || " \
> > > > +           "(.L__pcpu_gpr_off =3D=3D .L__pcpu_gpr_addr))\n" \
> > > > +     ".error \"PCPU GPRs overlap\"\n" \
> > > > +     ".endif\n"
> > > > +
> > > > +/*
> > > > + * Mark a region where the per-CPU offset and address registers ma=
y need to
> > > > + * be rewritten by exception return after migration.  The three re=
gisters
> > > > + * must remain distinct for the whole region.
> > > > + */
> > > > +#define __PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)      =
   \
> > > > +     __DEFINE_ASM_GPR_NUMS                                        =
   \
> > > > +     __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)                  =
   \
> > > > +     "li %[" __stringify(off) "], " __PCPU_GPRS_VALUE "\n"   \
> > > > +     "sh %[" __stringify(off) "], %[" __stringify(gprs) "]\n"     =
   \
> > > > +     REG_L " %[" __stringify(off) "], %[" __stringify(pcpu_offset)=
 "]\n" \
> > > > +     "add %[" __stringify(addr) "], %[" __stringify(pcp) "], "    =
   \
> > > > +          "%[" __stringify(off) "]\n"
> > > > +
> > > > +#define __PCPU_GPRS_END(gprs)                                     =
           \
> > > > +     "sh zero, %[" __stringify(gprs) "]\n"
> > > > +
> > > > +#endif /* CONFIG_SMP */
> > > >
> > > >  #include <asm-generic/percpu.h>
> > > >
> > > > diff --git a/arch/riscv/include/asm/ptrace.h b/arch/riscv/include/a=
sm/ptrace.h
> > > > index addc8188152f7..338612cb5d28d 100644
> > > > --- a/arch/riscv/include/asm/ptrace.h
> > > > +++ b/arch/riscv/include/asm/ptrace.h
> > > > @@ -53,6 +53,10 @@ struct pt_regs {
> > > >       unsigned long cause;
> > > >       /* a0 value before the syscall */
> > > >       unsigned long orig_a0;
> > > > +#ifdef CONFIG_SMP
> > > > +     /* Active preemptible per-CPU operation, if any. */
> > > > +     unsigned long pcpu_gprs;
> > > > +#endif
> > > >  };
> > > >
> > > >  #define PTRACE_SYSEMU                        0x1f
> > > > @@ -145,6 +149,28 @@ static inline unsigned long regs_get_register(=
struct pt_regs *regs,
> > > >       return *(unsigned long *)((unsigned long)regs + offset);
> > > >  }
> > > >
> > > > +static __always_inline unsigned long
> > > > +regs_get_gpr(struct pt_regs *regs, unsigned int offset)
> > > > +{
> > > > +     if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
> > > > +             return 0;
> > > > +
> > > > +     return *(unsigned long *)((unsigned long)regs + offset);
> > > > +}
> > > > +
> > > > +static __always_inline void regs_set_gpr(struct pt_regs *regs,
> > > > +                                      unsigned int offset, unsigne=
d long val)
> > > > +{
> > > > +     if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
> > > > +             return;
> > > > +
> > > > +     *(unsigned long *)((unsigned long)regs + offset) =3D val;
> > > > +}
> > > > +
> > > > +#ifdef CONFIG_SMP
> > > > +void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs);
> > > > +#endif
> > > > +
> > > >  /**
> > > >   * regs_get_kernel_argument() - get Nth function argument in kerne=
l
> > > >   * @regs:       pt_regs of that context
> > > > diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/incl=
ude/asm/thread_info.h
> > > > index 523e95c1eedb8..4a123d40fbf4d 100644
> > > > --- a/arch/riscv/include/asm/thread_info.h
> > > > +++ b/arch/riscv/include/asm/thread_info.h
> > > > @@ -79,6 +79,9 @@ struct thread_info {
> > > >  #ifdef CONFIG_RISCV_USER_CFI
> > > >       struct cfi_state        user_cfi_state;
> > > >  #endif
> > > > +#ifdef CONFIG_SMP
> > > > +     unsigned short          pcpu_gprs;
> > > > +#endif
> > >
> > > While the value is only 16 bits, making this 'short' starts looking l=
ike
> > > a 'recipe for disaster', especially since the field name is the same =
as
> > > 64bit fields in other structures and the local variables are 'long'
> > > not even 'int'.
> > > It isn't as though you've dropped into some padding.
> >
> > Okay. In v13, I'll use unsigned long for pcpu_gprs with matching assemb=
ly
> > accesses, and place it next to pcpu_offset in the first cacheline.
>
> If you just used 'unsigned int' for the locals it would look better.
> It is probably worth keeping struct thread_info small, and I suspect
> the pt_regs field has to be long.

With the current layout, using unsigned int for thread_info::pcpu_gprs
would not reduce the structure size, so we retain unsigned long to
match pt_regs and the assembly access width

Thanks,
Yunhui

>
> Davod
>
> >
> > Thanks,
> > Yunhui
> >
> > >
> > > David
> > >
> > > >  };
> > > >
> > > >  #ifdef CONFIG_SHADOW_CALL_STACK
> > > > diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefil=
e
> > > > index f54c336bf547c..1f0639d807f1a 100644
> > > > --- a/arch/riscv/kernel/Makefile
> > > > +++ b/arch/riscv/kernel/Makefile
> > > > @@ -3,6 +3,11 @@
> > > >  # Makefile for the RISC-V Linux kernel
> > > >  #
> > > >
> > > > +KASAN_SANITIZE_entry-common.o :=3D n
> > > > +UBSAN_SANITIZE_entry-common.o :=3D n
> > > > +KCOV_INSTRUMENT_entry-common.o :=3D n
> > > > +CFLAGS_entry-common.o +=3D -DDISABLE_BRANCH_PROFILING
> > > > +
> > > >  CFLAGS_syscall_table.o       +=3D $(call cc-disable-warning, overr=
ide-init)
> > > >  CFLAGS_compat_syscall_table.o +=3D $(call cc-disable-warning, over=
ride-init)
> > > >
> > > > @@ -52,6 +57,7 @@ obj-y       +=3D alternative.o
> > > >  obj-y        +=3D cpu.o
> > > >  obj-y        +=3D cpufeature.o
> > > >  obj-y        +=3D entry.o
> > > > +obj-$(CONFIG_SMP) +=3D entry-common.o
> > > >  obj-y        +=3D irq.o
> > > >  obj-y        +=3D process.o
> > > >  obj-y        +=3D ptrace.o
> > > > diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/as=
m-offsets.c
> > > > index 50fdfe75eaf78..9cfd0ee8e6316 100644
> > > > --- a/arch/riscv/kernel/asm-offsets.c
> > > > +++ b/arch/riscv/kernel/asm-offsets.c
> > > > @@ -40,6 +40,7 @@ void asm_offsets(void)
> > > >       OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
> > > >  #ifdef CONFIG_SMP
> > > >       OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_off=
set);
> > > > +     OFFSET(TASK_TI_PCPU_GPRS, task_struct, thread_info.pcpu_gprs)=
;
> > > >  #endif
> > > >       OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preemp=
t_count);
> > > >       OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp)=
;
> > > > @@ -132,6 +133,9 @@ void asm_offsets(void)
> > > >       OFFSET(PT_STATUS, pt_regs, status);
> > > >       OFFSET(PT_BADADDR, pt_regs, badaddr);
> > > >       OFFSET(PT_CAUSE, pt_regs, cause);
> > > > +#ifdef CONFIG_SMP
> > > > +     OFFSET(PT_PCPU_GPRS, pt_regs, pcpu_gprs);
> > > > +#endif
> > > >
> > > >       OFFSET(SUSPEND_CONTEXT_REGS, suspend_context, regs);
> > > >
> > > > diff --git a/arch/riscv/kernel/entry-common.c b/arch/riscv/kernel/e=
ntry-common.c
> > > > new file mode 100644
> > > > index 0000000000000..164505962d131
> > > > --- /dev/null
> > > > +++ b/arch/riscv/kernel/entry-common.c
> > > > @@ -0,0 +1,30 @@
> > > > +// SPDX-License-Identifier: GPL-2.0-only
> > > > +
> > > > +#include <linux/bitfield.h>
> > > > +#include <linux/compiler.h>
> > > > +#include <linux/percpu.h>
> > > > +
> > > > +#include <asm/current.h>
> > > > +#include <asm/ptrace.h>
> > > > +
> > > > +/*
> > > > + * If the interrupted context had an active per-CPU operation, rew=
rite its
> > > > + * saved offset and address registers for the CPU on which it will=
 resume.
> > > > + */
> > > > +void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs)
> > > > +{
> > > > +     unsigned long pcpu_offset =3D __my_cpu_offset;
> > > > +     unsigned long gprs =3D regs->pcpu_gprs;
> > > > +     unsigned long pcp;
> > > > +     unsigned int reg_pcp;
> > > > +     unsigned int reg_off;
> > > > +     unsigned int reg_addr;
> > > > +
> > > > +     reg_pcp =3D FIELD_GET(PCPU_GPR_PCP, gprs);
> > > > +     reg_off =3D FIELD_GET(PCPU_GPR_OFF, gprs);
> > > > +     reg_addr =3D FIELD_GET(PCPU_GPR_ADDR, gprs);
> > > > +
> > > > +     pcp =3D regs_get_gpr(regs, reg_pcp * sizeof(unsigned long));
> > > > +     regs_set_gpr(regs, reg_off * sizeof(unsigned long), pcpu_offs=
et);
> > > > +     regs_set_gpr(regs, reg_addr * sizeof(unsigned long), pcp + pc=
pu_offset);
> > > > +}
> > > > diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
> > > > index 628b85e3915a7..bb50317deecc5 100644
> > > > --- a/arch/riscv/kernel/entry.S
> > > > +++ b/arch/riscv/kernel/entry.S
> > > > @@ -198,6 +198,10 @@ SYM_CODE_START(handle_exception)
> > > >       REG_S s4, PT_CAUSE(sp)
> > > >       REG_S s5, PT_TP(sp)
> > > >
> > > > +#ifdef CONFIG_SMP
> > > > +     pcpu_gprs_entry tp sp s0
> > > > +#endif
> > > > +
> > > >       /*
> > > >        * Set the scratch register to 0, so that if a recursive exce=
ption
> > > >        * occurs, the exception vector knows it came from the kernel
> > > > @@ -281,6 +285,16 @@ SYM_CODE_START_NOALIGN(ret_from_exception)
> > > >       move a0, sp
> > > >       call riscv_v_context_nesting_end
> > > >  #endif
> > > > +#ifdef CONFIG_SMP
> > > > +     REG_L t0, PT_PCPU_GPRS(sp)
> > > > +     beqz t0, .Lpcpu_regs_restored
> > > > +     move a0, sp
> > > > +     call riscv_pcpu_regs_fixup
> > > > +     REG_L t0, PT_PCPU_GPRS(sp)
> > > > +     pcpu_gprs_exit tp t0
> > > > +.Lpcpu_regs_restored:
> > > > +#endif
> > > > +
> > > >       REG_L a0, PT_STATUS(sp)
> > > >       restore_userssp s3, a0
> > > >       /*
> > > > @@ -341,6 +355,9 @@ SYM_CODE_START_LOCAL(handle_kernel_stack_overfl=
ow)
> > > >       REG_S x3,  PT_GP(sp)
> > > >       REG_S x5,  PT_T0(sp)
> > > >       save_from_x6_to_x31
> > > > +#ifdef CONFIG_SMP
> > > > +     pcpu_gprs_entry tp sp s0
> > > > +#endif
> > > >
> > > >       REG_L s0, TASK_TI_KERNEL_SP(tp)
> > > >       csrr s1, CSR_STATUS
> > > > diff --git a/arch/riscv/mm/extable.c b/arch/riscv/mm/extable.c
> > > > index e252eba55edec..cb64c58148a83 100644
> > > > --- a/arch/riscv/mm/extable.c
> > > > +++ b/arch/riscv/mm/extable.c
> > > > @@ -27,24 +27,6 @@ static bool ex_handler_fixup(const struct except=
ion_table_entry *ex,
> > > >       return true;
> > > >  }
> > > >
> > > > -static inline unsigned long regs_get_gpr(struct pt_regs *regs, uns=
igned int offset)
> > > > -{
> > > > -     if (unlikely(!offset || offset > MAX_REG_OFFSET))
> > > > -             return 0;
> > > > -
> > > > -     return *(unsigned long *)((unsigned long)regs + offset);
> > > > -}
> > > > -
> > > > -static inline void regs_set_gpr(struct pt_regs *regs, unsigned int=
 offset,
> > > > -                             unsigned long val)
> > > > -{
> > > > -     if (unlikely(offset > MAX_REG_OFFSET))
> > > > -             return;
> > > > -
> > > > -     if (offset)
> > > > -             *(unsigned long *)((unsigned long)regs + offset) =3D =
val;
> > > > -}
> > > > -
> > > >  static bool ex_handler_uaccess_err_zero(const struct exception_tab=
le_entry *ex,
> > > >                                       struct pt_regs *regs)
> > > >  {
> > >
> > >
> >
>

