Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16BED606A324
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 12:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0NCGYhyd
Received: by kanga.kvack.org (Postfix)
	id 8DAF26B05B2; Wed, 16 Dec 2026 07:30:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B21F6B05B3; Wed, 16 Dec 2026 07:30:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C80D6B05B4; Wed, 16 Dec 2026 07:30:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0F2186B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:30:07 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9906EA0358
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:30:06 +0000 (UTC)
X-FDA: 85549778412.08.05F4706
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	by imf04.hostedemail.com (Postfix) with ESMTP id B31E54000F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:30:04 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0NCGYhyd;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797424204;
	b=4/gmg5AVS7GryrgRwR4npyYMmYrw4gmRM/u0mgWsWYifDRpSgAoe7VzHa5G0vNc80jl0pE
	XIJJFNWDualcAy4l8XjxCoaH6svpm/uE4pwTHqgYbz6/ZP87GOTIkkKFsiHfAIflMU02hf
	SYQYvARmY3a7SitWMeuMPwuMnCYPbus=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797424204;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+Qxxi6+Uw/RcFFnnHZNYBJb21OJYaQa34t2Rl/xYLzI=;
	b=wBP46oS4T3Vq3lstrSDScz9X23QjOtStnAUiNESUH3KB8zd1TFBXXZDD5kkAqYP4wcW9QZ
	scMdIx/WTMoC/vH8kv6I04UeaOzSg5plbPy4o1KMXxEA1q/gB6z6aWtmTj14PnaKvbNhWT
	ZqsG1sqsEOmvwal17wpA29XwaRYueOQ=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0NCGYhyd;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so12167165e9.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797424203; x=1798029003; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Qxxi6+Uw/RcFFnnHZNYBJb21OJYaQa34t2Rl/xYLzI=;
        b=0NCGYhydD3245VpA0ZRIMwzBxNy1xGT1AO1IxjpTML+PMwhrG9bu+XJ8gz3LB6Ao4U
         HyVj/98u7F2+IrkMrPNFyMzIK/I/ZuPPwQ55uKrgLe07LPdZdwnB43c2Dg1cMACYaB81
         F8O9bJ4tDSIR9w7+Uu0Lt1fFI7whcqEBfLqN25mfbQ404h0bCHNgwGU7T4qEUiogjUnU
         Th5I805uqPpS1jMy6cUT7CMqL/YZez3fIC0nuH4GAweYi7YMgbt/BpijaxT0r+JxTuz5
         M4CPZIeS4mqpNxAWWvCD8/rh0mcDfr3yeiSEsOoloDRsrs5wEh7BXdAEcWO4W8W1uVQM
         5k0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424203; x=1798029003;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Qxxi6+Uw/RcFFnnHZNYBJb21OJYaQa34t2Rl/xYLzI=;
        b=rQRQc8fP2a7nF8OR2xjVVn2C88tYGhCrz74sJzlhuWHeXQ3C8R/gXDweljZOmS4KN6
         nva2qD+rw7ugB88XbIRFLuuHezGqQ+Tb+CVOFuc/ZTTDHkYTW+cHGG06uiVkUjeN+Xms
         lvcOariyio8qDm1qI3DFdBmunSqVzk/lpXtdMaCYF5z2Y+Mgx4Gzs2jrtSqI+3fsSCJ/
         TwbpiYmiqZpY2gWxFeYYAallV8nDkXqV6qBqCTb1DAEkT5HTlTfUV9CiN4VTdB9guZ35
         M27lnUN40RdmUGxloYd7sgfpf6F8TuV8vzKKXQBNwJ10lOQNq0KQvI+LgK3XqHQwEZ2O
         lr3g==
X-Forwarded-Encrypted: i=1; AL+hErG99+xCwWXs9GaE/5gNo2R1CVUz8i7yuA0MmUrWPKB2OQ1epSZCrOuqFRw0L3HOKaQw10RonSLAig==@kvack.org
X-Gm-Message-State: AB4q+uESrijn5CiK3fRyYcTCLqibl/M5lzEBQi3aTHFW6y/LUg45x1vE
	04CDX94WQNHaZTutI3K7w84prQjZmdYtBjZCHSPZ9EicTkX8I3okYn90
X-Gm-Gg: AZFdTZeBHFE5RBAgXUgEl0e8a0y9ljlFvD1Fd3h+tfyPfyD8UEgdgFPjrxHf7sQMhfs
	8cr0lb7LlfvIwo41BsY+bIXKnaMjKFr/8cheYWXxM7jfY/fHonqFYYPcK7/8GWoykA/v6JRccJg
	3s9Jqr2YYGT7o9C8CuQNDZC2Mlhmu5g9zp059Z/nB3anQOlg4C2JQDICEPeVpAsf11hozBtim+G
	VHMTsfor2kpTfKdt5swWZOMGhz3v2RCcMsaZPry0dW6+gOqeqt191fcNu08EGoQWH9Cd3l9Wkf9
	au+zbL/U1+Df9Hkws4+brMd9bvgMTaGB1oFcpxHR+fPuQ/ePhm7A/C7Jj2vVuoFtU3Bzf4wBzOv
	c2jLn+lw4r8KrWv8dgJIN0oB/0RNmLAoYMcjUPLhJWfIFH1uX1CY/L0Jq5ZeF13N73zONJ4M39w
	B5n+8Fay0N+FaNyjZKkd9DY6gioq5sM+heEbChJK/IA2TLz5UgbqlDvTP6vJxhoQbEJpL87F/Ig
	uY6nWTatwxEjz+xGEWAh1ZSzkRw3pLhSo/fdBGM1HVHh8SwaPbwrtARjEhd1f2+ZU66Rd+WbMZE
	RtZ9x/5TQvRL7fA8KzCdus4qWRM70JbjKlqRATXwrJsg2ZyFztuUozPg0yZt4T+1NWMW6k2/Z5p
	4oDYFqRukcTLN
X-Received: by 2002:a05:600c:8716:b0:4bc:2616:6f91 with SMTP id 5b1f17b1804b1-4bd92e47f4bmr46183385e9.25.1797424202866;
        Wed, 16 Dec 2026 04:30:02 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ee8bsm150916375e9.1.2026.12.16.04.30.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:30:02 -0800 (PST)
Date: Wed, 16 Dec 2026 12:29:59 +0000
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
Subject: Re: [External] Re: [PATCH] riscv: clean up AMOCAS handling in
 this_cpu cmpxchg
Message-ID: <20261216122959.0ef7e94d@pumpkin>
In-Reply-To: <CAEEQ3w=_5+BzuHK94doGyxK_DPgQyPbs2mXK_=eXetzJrAN3Sg@mail.gmail.com>
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
	<20261208034923.62248-1-cuiyunhui@bytedance.com>
	<20261208090837.37fbdabf@pumpkin>
	<CAEEQ3w=_5+BzuHK94doGyxK_DPgQyPbs2mXK_=eXetzJrAN3Sg@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: h18sbxjbi9wfwhpddcjrcu16js31ha3p
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B31E54000F
X-HE-Tag: 1797424204-594465
X-HE-Meta: U2FsdGVkX1+0RS+6Eci65s7ippOQBVWgumJFSg4dBS2GXu7h6OmbgTF7iBf4zjqcZdWFtgvA9DQwf9HRM3SUTdwsLM4h4afB8Xo4zUo9L/LPTQ9/qMu0aqOXFZhQ7YLGeHH8dVlcc30lR5iYKhyrhm+6lRE2n1MErDN0IrXJOyOeETl1ceAOJUqFYmEl96RQAvtgq51LMLcUsaodvKXoiHkBLI3tsLyAF5lbAfbxetOY5ulSXG7Ukpn8cef58V8zLRKGZW8NnbMJCGnXo3qgSGtNixiZOe7/DHHtGh8CXGd8OMrHHWo4BFVEevDI1g++7aaq9Wa2QskElsusdZfeGuww+RIKzXzjJOrvZ/dOMmpjR7ckANaDyUFoAFmkgMk7oaPq+cJn8XpOCEM2m3mRr4RXnUkND1ylvibmwzgIQSTMOZi9qbSxJFrYyEiE+LTFqNVwGZjmrPJsOa5LJGCH8P6Csq0SraddmHKtzoetDIV7U7ML/6ASekL/Z/SZduc319TouYU1YOEVoQiMWhmDcv0KsvROzJRy+P1PB2IclcOoJerzjJcct7zMbAb6pgklf8VaWmimueeSaH0PtyaWsaAGzlv7UZClWbdp1hI7vH1ezbgMGc0wlDqX9FOL5vVucyB7TiC/eZfdDWqA1wel7ae+H4POB9bUb28DCgeFMGXravLQ43sHOlrBml242RFigvUKqrGoyqP8xo7hRxY7cvbJPLW/Y6puRl2wHQljXGJ5tBxQTxBFKwVniwUu6WSjGUYV3ksiL7dUI3I5URUKKt2GYuhonOtlK0SplDwaUXmvn+Grq2M36rMFdUMYDLgNopaiz12buO7AdJ4LMAgNcwWUh/GdZDUKvCXRTRW6ypKQtnQRr+mHEdL1uP1GU+Y1WG1twYjLDAdRHVIy+uF/rTw36EpvpjgNbPyqPvOA/SthkjJwXUsKf5Gxs4+GH9ttvUSwjg27CVBoBKMoLCX
 ++I1g8eY
 S2DhwnkdAqJJZ6egzZnnkXhyS5cKJb4Rq4yxalTJlSyH8fYmJ1tsOdrvlUcJidy0bRyyDAC5p4tvKDAmSzzC9kX8FZjWKXXDAVzBCqkQXUFrI1H4Qe2yiRUkkXJLBElhBr2Us0mlPC/bY5ZcnHabfhbKNPpTR/GCjPqtPZnbuor2tkEDgfRK/IvZpaS5E1G3mBeAtays074V17rzwvKdiLuvE9xP0dR+Or36TTGCqoOIKSy7sAUd5dQIOkVFMCHRfIuGIkWqmph3oDKu8KNvc/9pS85+MjGo2kxAqyFbgct0UrkjIkDK4wBLD0GGrVHQcY1In0Ff/SCUisic/mmn4AMoKXRrJCW3v4+bPylQIA7BVjMW5RyPTceaSMEjigZasOVJm+d5TfKbj684HW/O9nCYyj7b/ic18ukaEciki0J00znPf2cUke4Nhk+IdIXG5/qJEs0HLtFJPHEa5iiRwZ7ob4PjMvQhnmYmzSCGchtfZJO0c+PJySqe1JgskGPpQsnOu84lFzdcMcF8em/U8RMyvNGW8roX9svs+IlODd0MeO0SY8fkgEBhu8vCVQgWS0ZF7gGF45d5e7PZnxb6cY4tdktXphu+3tyJ3SFhec4Rqc0e/TeVmnFi+2fiJMDhF948OnKmkvaOUZv2fYBKk/+GlI177bo4420NpXMk8GCV2GXO7LTfMoPVBOvz+ecZ1YwDE9+/2Oz9j/srq/aogkK1wtY57uug7LjVS5qP2IvjWjQ5m3yiE1KEnT5WIe4q8fMjoihlB7UrH0QLSesQI3eKnQ7Y1ZDK5pBwMIWYVD86rCz4qqcR4H6qiZBSGJ0VT/L0us/8WZ7FB3T+3OHn1whElgx7Ic34cMdsh6VQFhEZHj/0EPeraXJvCCP3OkGnsaX7b
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 19:11:41 +0800
yunhui cui <cuiyunhui@bytedance.com> wrote:

> Hi David,
>=20
> On Tue, Dec 8, 2026 at 5:08=E2=80=AFPM David Laight
> <david.laight.linux@gmail.com> wrote:
> >
> > On Tue,  8 Dec 2026 11:49:23 +0800
> > Yunhui Cui <cuiyunhui@bytedance.com> wrote:
> > =20
> > > The native-width and subword AMOCAS paths duplicate the per-CPU addre=
ss
> > > handling and operand constraints. This is a cleanup suggested in revi=
ew,
> > > with no functional change.
> > >
> > > Factor out the shared assembly while preserving the expected-value
> > > input/output constraint and helper interfaces.
> > >
> > > Link: https://sashiko.dev/#/patchset/20261207023553.4591-1-cuiyunhui%=
40bytedance.com?part=3D8
> > > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > > ---
> > > Please fold this cleanup into [PATCH v13 8/10] "riscv: implement
> > > preemptible this_cpu cmpxchg operations".
> > >
> > >  arch/riscv/include/asm/percpu.h | 51 ++++++++++++++++---------------=
--
> > >  1 file changed, 24 insertions(+), 27 deletions(-)
> > >
> > > diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm=
/percpu.h
> > > index 275abdd1c5a76..1bb2d7e5d992d 100644
> > > --- a/arch/riscv/include/asm/percpu.h
> > > +++ b/arch/riscv/include/asm/percpu.h
> > > @@ -290,30 +290,38 @@ __percpu_xchg_case_##sz(void __percpu *pcp, uns=
igned long val)          \
> > >  __PERCPU_8_16_XCHG_CASE(8, .b)
> > >  __PERCPU_8_16_XCHG_CASE(16, .h)
> > >
> > > +#define __PERCPU_AMOCAS(sfx, isa, ret_arg, pcp_arg, new_arg)        =
 \
> > > +do {                                                                =
 \
> > > +     __PCPU_OP_CONTEXT();                                           =
 \
> > > +                                                                    =
 \
> > > +     asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,          =
 \
> > > +                                     pcpu_offset)                   =
 \
> > > +             ".option push\n"                                       =
 \
> > > +             ".option arch, +" isa "\n"                             =
 \
> > > +             "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"          =
 \
> > > +             ".option pop\n"                                        =
 \
> > > +             __PCPU_GPRS_END(gprs)                                  =
 \
> > > +             : [gprs] "=3Dm" (__ti->pcpu_gprs),                     =
   \
> > > +               [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),      =
     \
> > > +               [ret] "+&r" (ret_arg)                                =
 \
> > > +             : [pcpu_offset] "m" (__ti->pcpu_offset),               =
 \
> > > +               [pcp] "r" (pcp_arg), [new] "r" (new_arg)             =
 \
> > > +             : "memory");                                           =
 \
> > > +} while (0)
> > > + =20
> >
> > Don't believe everything the AI bots suggest :-)
> > =20
>=20
> Thanks for the suggestion. The duplication noted by Sashiko is real,
> and you're right that the current helper hides the operand constraints
> from the call sites.

Imagine you are looking at the code in a few months time and can't
really remember why you wrote it that way.
Then think about how easy it is to see what it does and how it does it.

Chasing through too many #defines can just make life more painful
than strictly necessary.

David

>=20
> > This adds back hidden arguments.
> > Something like:
> > #define AMOCAS(sfx, ...) \
> >         ".option push\n"        \
> >         ".option arch +zacas +zabha\n"  \
> >         "amocas" #sfx ", " #__VA_ARGS__ "\n"    \
> >         ".option pop\n"
> > with the define below then having:
> >         AMOCAS(sfx, %[ret], %[new], 0(%[addr]))
> > would factor out most of the repeated mess.
> >
> > Although for grepability passing amocas_sfx through instead of
> > pasting on the suffix wouldn't do any harm.
> > In which case the name of the define could be more generic.
> > =20
>=20
> The helper is used only internally, defines its own context and
> temporary variables, and takes explicit data arguments. Keeping the
> common constraints in one place also keeps the call sites concise.
> Does that sound reasonable to you?
>=20
> Thanks,
> Yunhui
>=20
> > The ".option arch" is there to stop the assembler rejecting the opcode.
> > It can't matter if all the possible extensions are always requested
> > provided the same version of the assembler adds them all.
> >
> > David
> > =20
> > >  #define __PERCPU_CMPXCHG_CASE(sz, sfx)                              =
         \
> > >  static __always_inline unsigned long                                =
 \
> > >  __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,   =
 \
> > >                          unsigned long new)                          =
 \
> > >  {                                                                   =
 \
> > > -     __PCPU_OP_CONTEXT();                                           =
 \
> > >       u##sz ret =3D (u##sz)old;                                      =
   \
> > >                                                                      =
 \
> > >       if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&                      =
 \
> > >           IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&                  =
 \
> > >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {       =
 \
> > > -             asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, p=
cpu_offset)\
> > > -                     ".option push\n"                               =
 \
> > > -                     ".option arch, +zacas\n"                       =
 \
> > > -                     "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"  =
 \
> > > -                     ".option pop\n"                                =
 \
> > > -                     __PCPU_GPRS_END(gprs)                          =
 \
> > > -                     : [gprs] "=3Dm" (__ti->pcpu_gprs),             =
   \
> > > -                       [off] "=3D&r" (__off), [addr] "=3D&r" (__addr=
),   \
> > > -                       [ret] "+&r" (ret)                            =
 \
> > > -                     : [pcpu_offset] "m" (__ti->pcpu_offset),       =
 \
> > > -                       [pcp] "r" (pcp), [new] "r" ((u##sz)new)      =
 \
> > > -                     : "memory");                                   =
 \
> > > +             __PERCPU_AMOCAS(sfx, "zacas", ret, pcp, (u##sz)new);   =
 \
> > >       } else {                                                       =
 \
> > > +             __PCPU_OP_CONTEXT();                                   =
 \
> > >               const long cmp =3D (long)(s##sz)(u##sz)old;            =
   \
> > >               unsigned long rc;                                      =
 \
> > >                                                                      =
 \
> > > @@ -357,20 +365,8 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, u=
nsigned long old,        \
> > >           IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&                  =
 \
> > >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&       =
 \
> > >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {       =
 \
> > > -             __PCPU_OP_CONTEXT();                                   =
 \
> > > -                                                                    =
 \
> > > -             asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, p=
cpu_offset)\
> > > -                     ".option push\n"                               =
 \
> > > -                     ".option arch, +zacas, +zabha\n"               =
 \
> > > -                     "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"  =
 \
> > > -                     ".option pop\n"                                =
 \
> > > -                     __PCPU_GPRS_END(gprs)                          =
 \
> > > -                     : [gprs] "=3Dm" (__ti->pcpu_gprs),             =
   \
> > > -                       [off] "=3D&r" (__off), [addr] "=3D&r" (__addr=
),   \
> > > -                       [ret] "+&r" (ret)                            =
 \
> > > -                     : [pcpu_offset] "m" (__ti->pcpu_offset),       =
 \
> > > -                       [pcp] "r" (pcp), [new] "r" ((u##sz)new)      =
 \
> > > -                     : "memory");                                   =
 \
> > > +             __PERCPU_AMOCAS(sfx, "zacas, +zabha", ret, pcp,        =
 \
> > > +                             (u##sz)new);                           =
 \
> > >       } else {                                                       =
 \
> > >               __PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);      =
 \
> > >               const unsigned long old_field =3D                      =
   \
> > > @@ -532,6 +528,7 @@ __percpu_cmpxchg128_case(void __percpu *pcp, u128=
 old, u128 new)
> > >  #undef __PERCPU_8_16_OP_CASE
> > >  #undef __PERCPU_XCHG_AMO_CASE
> > >  #undef __PERCPU_8_16_XCHG_CASE
> > > +#undef __PERCPU_AMOCAS
> > >  #undef __PERCPU_CMPXCHG_CASE
> > >  #undef __PERCPU_8_16_CMPXCHG_CASE
> > >  #undef __PCPU_8_16_LRSC_CONTEXT
> > >
> > > base-commit: 3e9715c757358569d1fadd1231c04667139d0055 =20
> > =20


