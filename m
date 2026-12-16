Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A1D9606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 11:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MXNkS7v7
Received: by kanga.kvack.org (Postfix)
	id 4F64F6B05B1; Wed, 16 Dec 2026 06:11:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4CD0F6B05B2; Wed, 16 Dec 2026 06:11:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E3126B05B6; Wed, 16 Dec 2026 06:11:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0D6346B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:11:58 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 99AEF409CC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:11:57 +0000 (UTC)
X-FDA: 85549581474.11.278641A
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	by imf08.hostedemail.com (Postfix) with ESMTP id 11E6016000F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:11:54 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=MXNkS7v7;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf08.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.161.48 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797419515;
	b=vl0/vorYUXdg+/q4z5g2pUXyu76nWETwO3X4NRidTNHqAMaKa96Xqe+MTMLTvVUY9dCoUW
	W0Hio2fyLv+lQwBDosC6yamVHBi/t9PWOguoMb++hEK0TJxBwqFzijlzLmSPTiYlbSD4RD
	A5YBImLBBN4qXr4bdpCdgkVK/RG2rAM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797419515;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
	b=5GxE78DL7oyIuXlkWiPZznsDryKI/ReXHS4txY7Dv8b+G3anHSAivf3v/DWkrh1/MrBqw/
	DgbWJxQ82B+KKk9IzsiaHsyeVemCLOqZYmJeVfkdVgxakI76qj/rrRaPKHonjKOGHI/3qc
	oXCoaq60ll8Cqavuj11toIk1sqwJY3c=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=MXNkS7v7;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf08.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.161.48 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-720bbdbdbfbso230172eaf.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:11:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797419514; cv=none;
        d=google.com; s=arc-20260327;
        b=Qy9GYfU7UmXYyZJI5eBYJ/pGFj4kRidqAqgfuVGY4lUMJM931VIhbNWanWfD0r1mTK
         pH2iTDtXYk3gqo9QittcikayprCWaKfIE2l/PGrt2P6bkZWkZvnvdKa6cFXsrwM86xVd
         ZGzM5qeuerxHhzyfI5Q1gnuDf0rvwvNo3k/vCWeE74DAN1SK3k7WAU5RWtNb85Lxkcw2
         iJHRzXD894EycIyxC6tErVBukpS9vUUWgbF/im21oODh9P2tGwhvoqLUhJeUzFfVVaVJ
         Dd5YA+i1KWG7tT/JoeNU/9GRjDMXnMVfWdpzps614YNIyVgfaDZITjWZz+xqXNS8sWFp
         gXsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        fh=L41zi4Kdt3siA8gSCJqRLk/O1/56i/hImOoYwqi5rwk=;
        b=M8FurQmgfQzl2/rsBjSpspALUmFFUBMuHMash2lZrIvUBU3PajWsXE1YZ8tS8K0j5f
         hDKY7lAobja73HWYm9w7Y6HRhJdlro5WGaUHIjH9/PXYjnWccNf9rT4ppo1AONnzl2+Q
         9ZefSv9D/Ii2RbCilyXyVVwonvYL4BvCdB3Z5MEcY4VPvFP0u0yM2Mt1SJpcr52Fz80B
         Olc/VIABGAvgM3BhU9Zpq0afaIe4ZP0LyJzSE2uDV4YdceaWlBxi/DGhTCdRLl309C0B
         eXZ7O67PW5ndTpYJVoClRlT7FIQEG/Kmv6SUqHFD9rl6IFXCJaETP8E7Xf05zHcTxA6s
         sqKg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797419514; x=1798024314; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        b=MXNkS7v7yJQzQMsVtPINOdqLfBx+ynarrp6Y53jIhpiA1cXEylhtbk7xNPYUZh8y54
         dbzYxohdbTF2UM3HyWt+o8IWgRoWQoFUNAqozfoSYqEfimsRdBVRNCbi2EdeZSCjbgEv
         XEEaC9VEtalOz63qmmoarK+1dIfDWZyMq6G1dbBrOR/eT8HOW07dTts92qSYt0ZVbkUo
         GWy2d1TlpHE+o2yuofOeZkrxojsvd7NWZVmyencSxeqakFv8yOHxkNCBJ3Ohuw8j3VwI
         enfiosgdyyXmNUhg8keqpHSqdYaOMY29t7PnrUDZsO0c1gKPpOLUMZmhfalyjyzbpNq0
         Eetg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419514; x=1798024314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        b=xbqmThh5T5fDT1hvYwrf/TtBxfskgnchzk42Kh3nFCIxsp49NnT6NrGGBtb71IYHfS
         eJPqz2qv/iQC3ciRVMqEcs84KVP7k5pzHE8ywHvN6KMNe6IdE5Qlg8zNV4wUGmKobF69
         E/LmqK0wqJdi8NxglRqxbcC50HQhv5ESSF2Rj1OhTVTHPjc6W9LwrGDogUwbgH0Y71vs
         SkMluAoPa5kZ15kwswJozapaIVJAuuq33uwCYEouCnuetJa+aZxeqgzwUdyLCJGWZtW+
         +I3/fnV9QTQuc2e0qOwSHJSAxHpiYnosvRhnBE9Xf9Gz9h44OKVCKKvQaHbu+erLXFOW
         9OKw==
X-Forwarded-Encrypted: i=1; AL+hErGUkart+e+iN+f2Oix938EEMVP4hcV2UV8kVF30MjUqEWZHKZ7TDgFqb6DIucNthiuO0U83atRZxg==@kvack.org
X-Gm-Message-State: AB4q+uE/OzxfP2TnMz6FX+GTU7eQFZHDtGRrS0eJjWHkqTz5/cMouJdp
	64NnAZefgj/HDKMVymoqJiUWlkE50G9NgHv2fVuFM7TNBeF5sf0ZmjYCro4kHciVeV8nyILbDTD
	OEh6f0nV+FPuzt7nJV+41ac3hQtXow76Swx5uPcBdwg==
X-Gm-Gg: AZFdTZePRjRcnGGNBpnnXRPu3dyQisbIQpYJ8BWXq5Ov1QoGiBwzc0cbqiN17Aa/ma/
	zVMeAnM/bBx96c+UiJULBdACHRdVcg5Siv5OBgWT5fY41bi4EjYM5ML2ID/JliJ7c3ZPTUoMARj
	eFe6ihRgTQlnOsm3WhVAtxJLYghFuwHd7nu3uvo9hOFZk75mm7wScfPNJ3lI+eLqFcJAGHGEFa1
	3SoMZVSOeXI3G2P4Fxx35pwwaOEEzZa8VtWk/CbS70w9XE7L3B3ENvlT8vWIVkNSVENnOzoAuVY
	+8Iz3hJbgfQnr6+7rP4KP6/90GZxTeO9U96qwmkZ6X0kVJ5jlTrlS3D6oK4GvoUGVlxUOcP5kAn
	YVryKMBQU88Gz0uwZlJ81jF7cBDBUuLvnsED5uzKkKlenGaHQzX4uGZnDxd60brWd
X-Received: by 2002:a05:6820:a008:b0:6f5:467a:aedb with SMTP id
 006d021491bc7-71f57554d37mr1582985eaf.6.1797419513447; Wed, 16 Dec 2026
 03:11:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
 <20261208034923.62248-1-cuiyunhui@bytedance.com> <20261208090837.37fbdabf@pumpkin>
In-Reply-To: <20261208090837.37fbdabf@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 16 Dec 2026 19:11:41 +0800
X-Gm-Features: Aa3M54qLKpMXhQ9BQ0mzv7mYQJWsrKgvVgJhUuXiNVDxFYvcWX4TP2MCs-otgPs
Message-ID: <CAEEQ3w=_5+BzuHK94doGyxK_DPgQyPbs2mXK_=eXetzJrAN3Sg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] riscv: clean up AMOCAS handling in
 this_cpu cmpxchg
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
X-Stat-Signature: m6b8hqgcjgfymkfqa594ib8nw3dsfh5x
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 11E6016000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797419514-933248
X-HE-Meta: U2FsdGVkX19WKMEzSYlc9xxv+9Rdj2NVz/X2+Bjb7I2DwLHZ0ZfAIZ1ERBV65oovZGQ/NJpsca4mAnVIjwPXx4v325hydzZt0XazD+C89rDrMqXrAD6qtt/xVNTgpJ5wqhdPwFHcV8ZSpmHGubrGbC87f6hG149myyq5XrNOvalY84Ql2kCfpWVLigfCnWeJBIwbddaRe9WUhKhd4JiLVrf1V6SXqalGCTZEBkJ9DQ2s8Hi+TdJXKI/Gd3I+wMZvrwJiyxGgUhP0TO7KwDOW2e9Nb3YuZXy8hdZbv3jjvJB8w1VFijapanxfXgaIyMRG0ALGvwC2HAzBL7tRSJjJfo+9LELrcbXRZ/Bp1yLfmi7WeyW1YkIo3uGQCVV7qIHw2E0IFRTDyxhZEzYjVnymx2YEA0WYQ5tFnwFDNk10ok5VQmrRjelBfXjykdY8mIgwwq/D4pclOgD48DmOggsrjEGCHA/G0Yqlnmxl+i/ixMDwh8IS8UN6rakJs28Dtjk+LXNHU7gHDqAFOaxAKT8XcPSzn5LWjbReg8wEzMdU4TTcJjZiOxf6r/62FRLhLVbA78y77SeVQ90t/SeBFt0OpbEXXu5WEG33c6JGs5MvEET8dat1OnqaiXtA5P+swCXymmuOPzm1aEoehv0tCom5Xlo5ZAuT/pIHpyTEhR+YgioIMA7zogVA4Xp2E2NF5armToTo2kCf7ZvLPxWaozlFl0zrhq1pjGbtizCcBpnW2vMQ41ISnFyXDB/yGll8v2AxSbkvssExyTNx6hrFbJ+hWjSyXxVphdb8K14xd8dJdUx9h4ZPWTiDbpo6n92bx7nm82Eo/uhe0FEgaCx5Jbn7TYOsdYvZ+ACGS7CT0O3pspCoXnIu+JEjsAbzTekg+eqCaQPRjzIxivGx2Tmhrobx1wxYc/cpBMyyiZPRpZKFqFCWoC4VlX4OPYTjPgIYjNgkfWyUleXezXGqXegC+Ul
 DxFc2VOy
 VFZC0YhDFOOWqCRn19Hdf7WckJkpAstM+NhlIbhAn6IGFkWn7IKXMTdqxacvsKX3sX3pQtzzXOGvMipiKlPw2pozuZfRqMDPf/dT2SonyA96DyWHwRrEGtO3tNWtRUz54SzJxNNSkZ9JJrUQ7naDRUwz/VbU+gMS2cVZeil0bEDhENbkYJHUOvH1cAF+TtE+loH0FN1DrmHbgZeQo6uHcUn1ohkimLXxq5Egxemmex24fIQFu3Lx4E5bGOc4SCnDqjtq0Du5JvGkVk7c2ghhrXRVJfrue36YoSrHx/rsJTzcs2h3TpO3ueDSAR4RtkRjXbmpbcaM9h0xOAnKUvCfKiy7J6rLDNa1dl8qHkw//8jYMNI0yc0U2cSl/5yecBCpyHsDc6oETmAnhf6R8lncJk1TbrACkhzHo+kqSJwJEXBdFNKkuspVei47hZ9D/mKWTAu+Kq4rATHjrUO4jk6aYXt7LjAjiyT5M1TK5JZrK3x/VuVxiFTiYOz+IfjDB+e88C+KylfeqPtxEwySLGhhvHgUIro+aQ67u4kF9AtIj4VLTnyyOoL+Ib96QN6JyA37cnZ/dKoe2zmqDrUJzx0bOhgtI1h6s4PfnM4Z/Gqf7+aiWWfymxRxhHRYHrp7uYEVeJael813grkOZ9iTaM2EKdj1DnoDlwheFdRIa/QmZiPANB3xFX1yyL4FNx74oYpugV6pxy+j8aMZD5O0sYLvIbDw6OcTrBfN5z1yXqJnoG9Q21xk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On Tue, Dec 8, 2026 at 5:08=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Tue,  8 Dec 2026 11:49:23 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > The native-width and subword AMOCAS paths duplicate the per-CPU address
> > handling and operand constraints. This is a cleanup suggested in review=
,
> > with no functional change.
> >
> > Factor out the shared assembly while preserving the expected-value
> > input/output constraint and helper interfaces.
> >
> > Link: https://sashiko.dev/#/patchset/20261207023553.4591-1-cuiyunhui%40=
bytedance.com?part=3D8
> > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > ---
> > Please fold this cleanup into [PATCH v13 8/10] "riscv: implement
> > preemptible this_cpu cmpxchg operations".
> >
> >  arch/riscv/include/asm/percpu.h | 51 ++++++++++++++++-----------------
> >  1 file changed, 24 insertions(+), 27 deletions(-)
> >
> > diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/p=
ercpu.h
> > index 275abdd1c5a76..1bb2d7e5d992d 100644
> > --- a/arch/riscv/include/asm/percpu.h
> > +++ b/arch/riscv/include/asm/percpu.h
> > @@ -290,30 +290,38 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsig=
ned long val)          \
> >  __PERCPU_8_16_XCHG_CASE(8, .b)
> >  __PERCPU_8_16_XCHG_CASE(16, .h)
> >
> > +#define __PERCPU_AMOCAS(sfx, isa, ret_arg, pcp_arg, new_arg)         \
> > +do {                                                                 \
> > +     __PCPU_OP_CONTEXT();                                            \
> > +                                                                     \
> > +     asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,           \
> > +                                     pcpu_offset)                    \
> > +             ".option push\n"                                        \
> > +             ".option arch, +" isa "\n"                              \
> > +             "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"           \
> > +             ".option pop\n"                                         \
> > +             __PCPU_GPRS_END(gprs)                                   \
> > +             : [gprs] "=3Dm" (__ti->pcpu_gprs),                       =
 \
> > +               [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),        =
   \
> > +               [ret] "+&r" (ret_arg)                                 \
> > +             : [pcpu_offset] "m" (__ti->pcpu_offset),                \
> > +               [pcp] "r" (pcp_arg), [new] "r" (new_arg)              \
> > +             : "memory");                                            \
> > +} while (0)
> > +
>
> Don't believe everything the AI bots suggest :-)
>

Thanks for the suggestion. The duplication noted by Sashiko is real,
and you're right that the current helper hides the operand constraints
from the call sites.

> This adds back hidden arguments.
> Something like:
> #define AMOCAS(sfx, ...) \
>         ".option push\n"        \
>         ".option arch +zacas +zabha\n"  \
>         "amocas" #sfx ", " #__VA_ARGS__ "\n"    \
>         ".option pop\n"
> with the define below then having:
>         AMOCAS(sfx, %[ret], %[new], 0(%[addr]))
> would factor out most of the repeated mess.
>
> Although for grepability passing amocas_sfx through instead of
> pasting on the suffix wouldn't do any harm.
> In which case the name of the define could be more generic.
>

The helper is used only internally, defines its own context and
temporary variables, and takes explicit data arguments. Keeping the
common constraints in one place also keeps the call sites concise.
Does that sound reasonable to you?

Thanks,
Yunhui

> The ".option arch" is there to stop the assembler rejecting the opcode.
> It can't matter if all the possible extensions are always requested
> provided the same version of the assembler adds them all.
>
> David
>
> >  #define __PERCPU_CMPXCHG_CASE(sz, sfx)                                =
       \
> >  static __always_inline unsigned long                                 \
> >  __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,    \
> >                          unsigned long new)                           \
> >  {                                                                    \
> > -     __PCPU_OP_CONTEXT();                                            \
> >       u##sz ret =3D (u##sz)old;                                        =
 \
> >                                                                       \
> >       if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&                       \
> >           IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&                   \
> >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {        \
> > -             asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcp=
u_offset)\
> > -                     ".option push\n"                                \
> > -                     ".option arch, +zacas\n"                        \
> > -                     "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"   \
> > -                     ".option pop\n"                                 \
> > -                     __PCPU_GPRS_END(gprs)                           \
> > -                     : [gprs] "=3Dm" (__ti->pcpu_gprs),               =
 \
> > -                       [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),=
   \
> > -                       [ret] "+&r" (ret)                             \
> > -                     : [pcpu_offset] "m" (__ti->pcpu_offset),        \
> > -                       [pcp] "r" (pcp), [new] "r" ((u##sz)new)       \
> > -                     : "memory");                                    \
> > +             __PERCPU_AMOCAS(sfx, "zacas", ret, pcp, (u##sz)new);    \
> >       } else {                                                        \
> > +             __PCPU_OP_CONTEXT();                                    \
> >               const long cmp =3D (long)(s##sz)(u##sz)old;              =
 \
> >               unsigned long rc;                                       \
> >                                                                       \
> > @@ -357,20 +365,8 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, uns=
igned long old,        \
> >           IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&                   \
> >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&        \
> >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {        \
> > -             __PCPU_OP_CONTEXT();                                    \
> > -                                                                     \
> > -             asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcp=
u_offset)\
> > -                     ".option push\n"                                \
> > -                     ".option arch, +zacas, +zabha\n"                \
> > -                     "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"   \
> > -                     ".option pop\n"                                 \
> > -                     __PCPU_GPRS_END(gprs)                           \
> > -                     : [gprs] "=3Dm" (__ti->pcpu_gprs),               =
 \
> > -                       [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),=
   \
> > -                       [ret] "+&r" (ret)                             \
> > -                     : [pcpu_offset] "m" (__ti->pcpu_offset),        \
> > -                       [pcp] "r" (pcp), [new] "r" ((u##sz)new)       \
> > -                     : "memory");                                    \
> > +             __PERCPU_AMOCAS(sfx, "zacas, +zabha", ret, pcp,         \
> > +                             (u##sz)new);                            \
> >       } else {                                                        \
> >               __PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);       \
> >               const unsigned long old_field =3D                        =
 \
> > @@ -532,6 +528,7 @@ __percpu_cmpxchg128_case(void __percpu *pcp, u128 o=
ld, u128 new)
> >  #undef __PERCPU_8_16_OP_CASE
> >  #undef __PERCPU_XCHG_AMO_CASE
> >  #undef __PERCPU_8_16_XCHG_CASE
> > +#undef __PERCPU_AMOCAS
> >  #undef __PERCPU_CMPXCHG_CASE
> >  #undef __PERCPU_8_16_CMPXCHG_CASE
> >  #undef __PCPU_8_16_LRSC_CONTEXT
> >
> > base-commit: 3e9715c757358569d1fadd1231c04667139d0055
>

