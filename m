Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 997DE606A33B
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkLMse//
Received: by kanga.kvack.org (Postfix)
	id 942A86B0601; Fri, 11 Dec 2026 11:38:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 91AD76B0603; Fri, 11 Dec 2026 11:38:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 832336B0604; Fri, 11 Dec 2026 11:38:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 573916B0601
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:38:24 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CEE57A0B38
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:38:23 +0000 (UTC)
X-FDA: 85532260086.24.3E82B0D
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf13.hostedemail.com (Postfix) with ESMTP id EC0312000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:38:21 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="nkLMse//";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007102;
	b=26lZlffs+4MpUk5Md+6qhQwaTC5FRoELpK2NgbTSm16klbXuxydYvjYy4XNCXp93m7Gfwf
	6wo8jYQqIORBdbogSK32jjtDCDTTHExFGVfinAnCek/9ljG+OKE4I265ryIeee9c5ZIJAJ
	grbqldl3LTDDFlPMOVvm5aRwZptihtk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007102;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p7VuwrUaih9IfODKpAZNtJB3LGjrhIx9yymaE1cGXE0=;
	b=UvJgoGjel0Fim8ZpnBsZPjYalqVcO6yF/yuwO9B3XmAShDP2+bI/V0TQ61iEv+xkYdCqpC
	WxG37Z7pzDv7W85jCbJXwqq9oOnRg1R2tizffcBEQeJVkFbS9tDlZiqGovDjw65eU0XRd7
	DbOfW84mvWdLrz6GHs+6dyYg2/xyTOY=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="nkLMse//";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so10618945e9.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007100; x=1797611900; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p7VuwrUaih9IfODKpAZNtJB3LGjrhIx9yymaE1cGXE0=;
        b=nkLMse//n10JC8kmvAgwGCjbldLa/fruA3K0Z/oy1C99vCR8Plnvp5Uj9yXeRHh9+t
         az6bWjXzRSkVOlWtaN345kPI0QivAClS5a+/cJp27Z1jh93dvQjkUtJk3tXLxPGE95/9
         4nMg2IHPjDFm1/BddG426inO/ZncfXCvFN4lts3KQy1IdKvudZsgDDOJJrYZzf0qQkpS
         y/bCtHf0Aoj2XnozkyDisjypYa4BolzTJ20OmbgcRNK5/didUm2rkkSfUsdfEljZqkEP
         tMK85dSIJYDmThNJTiwyNe4kC18dK/RL7yjdl6PTocwC17Idw6HvZw8+meXGDlZBOuIa
         u0kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007100; x=1797611900;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7VuwrUaih9IfODKpAZNtJB3LGjrhIx9yymaE1cGXE0=;
        b=C9Ir/392o5hr1Bg86jfb1kPv1xXaj2jMyqqoC0XYsZMKa65UtyvnalnHcdX1u5IUCa
         CR8sxBxqkd3JArHTC7OyeMnKWr5XWHY4JeBpp9mGyuqcXv/5bUPgVF7HRNWa2N5hXGsG
         +2nernhPNHr01ZzlZwFgnlrZ0SjPqq36hWjjP9EZUHaCE6RLDNRR51Z6oYkx+cq2XzjL
         vBnnIEOCvKltg1Cxyc1IJCpsFCyslgdGX8Hz46n3JBS64ZMF2PB6BRuG9HmRMmEFv0QJ
         EdH0abe3gDNM5F5xJ2MBuODWTDhROYEfbnQZGyb0L5jGM/6R1pAVW/E8ajcQhMgkqAvM
         Lr3Q==
X-Forwarded-Encrypted: i=1; AL+hErELo2SFKwdQiX7Cw4qkZA98p7J3Am09VB8QOsLZYDBhZGgFfv1yaEbfU2SdOdXMyK0/nxKwE/yqtQ==@kvack.org
X-Gm-Message-State: APuU4Z/68TsOWWMNYsoLMlMzKIjGGkO1+DpaqEfiz8XuaTRC0i3ylON2
	TBX6OuwIGmBeN1R4M6aehLs3YsM3GO5yk4qPQxFxNUzgVFdFNab/Kt10
X-Gm-Gg: AZFdTZep65LDluhptXv4C2hVA0/cOqUvAvjGI0KZKeZjtzudJWT/AKK/QfwmiWUqLKV
	M8XpF/3fB65Jjfb8xPcYyQjcDsvicXjdn0okq+xVW4/elfFLgV+GP7iI9WEUDgMDZ3pnu7sgVMd
	+Hq8ywZiNigjj5E30VAujpUEauce7FX98IC8dgCiHKZVxZ3y4pUZxueXrXNXocZcd4wNHB2Wj/y
	y4YX2jVzGwjFjARWVDxoUwbGvAaJEuG5FcSznXGVq9I1cdLDF2TzWYTy9UqKzbK28gTHm1190Ue
	VjOtdUd3meXLEnt+Y69MnkmO2NEAgkUZnLqPF1hSz7FxQC3NoO1lFd+flQaAonVz/0aVMhjCrR3
	arIggcA9vD25MW66JqQ5R+2PRzwv1YdFQz/BeUfmnyZqN2CTnSvLp3f+BZhSGkdkkoi59kP/RPs
	qlNsYbzzelrk+MJmQe15iJhF0EQX5IMsmlCqLRFqZRvk6ZyCA+2zyJPZoeazgZMesPyzlwfrRO+
	7ZBvUv7Q15Zt2IP1l1KbJX9fuIkENOKdS8ih9bjfm2vLnCOzjzvszkD3ULASlTJFnWm6uZ5Ko5d
	C+3TzoOTqe7ILwd0XuEMgPITpNIhLhiCIRqFqxgb8N52rsKuBsGcq39OjL3jHjXm5g==
X-Received: by 2002:a05:600c:3f18:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bc279a1a21mr56619805e9.1.1797007100279;
        Fri, 11 Dec 2026 08:38:20 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm49102275e9.11.2026.12.11.08.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:19 -0800 (PST)
Date: Fri, 11 Dec 2026 16:38:18 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, Christophe
 Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)"
 <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov
 <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>,
 "schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
 <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung
 Kim <namhyung@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, Masami
 Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
Message-ID: <20261211163818.108a6263@pumpkin>
In-Reply-To: <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
References: <20261209163830.476066-1-jthoughton@google.com>
	<20261209163830.476066-8-jthoughton@google.com>
	<20261210100636.08ecfdc4@pumpkin>
	<CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
	<a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
	<CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: tfizxqndrem4a7mo9bqhom3te9dx4eei
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EC0312000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797007101-421234
X-HE-Meta: U2FsdGVkX180MR3gGOgb/BbvJFF0jD2pfub0pAQ8BgOcEJ8aUb1NNcLCCGh7bM6s0icZzar4SLCcCmYTwAdPAcuCSsLlqMN1JWz6UA0EKuMu/mnhpe+OJrNqOiC/MkHAXyWB8zSxks1YruY0MDdhB8CNX90tgq9XSIEwqkhKZoh6/nG13ych69KWNHohU2MdlTJbg6j7+Q3gWeSFgK33hCPHvP06wYcMJdg2RJeItUXw1023RpcdvP6dAD3VDPERozgStaXsMx6Phdkt1U6/v2l7YYuZoTzY0EgmiXuOlDut6fxWTQmhrNx0+7q4cwhjD6ZJOwsc2hLdiiapNhOV5/cgeFtGvN7LtLA0GF5YjXYfSs9yKJmJB2nSNKY5A9KxtSfV0dYcqezZTfmVv1135aXrdX/jQPon9NikMSnIzNDQ8gVeCYYWPmpHgI56cDKaeEckf7/DP0WecZGRR2kChzZFT9Uw6IMCzgr0Z7qayXxD3wpPVmslO41x3x6EOfOCE2mpgNtJoqzfCFPxS7i1zeoGtx+hIBNEdFmxndhsRkiwIsEzMKnOzK6kGRFUqamJvZsmWMYgO9t5ULu/KSAjKJ33KI1TIlY7s0eCqSKnq2yZwhDBags/vS1jP9fcJHC4R3dYBhF5GCUW9kKg5FJunMEGmymyaXVIAnF/RXjcSmfK3PsEDIr5r4cz8y5lw/t/pw5XtJ5hEvckRm61NWkzCT7hM41XXmXCDlgGXUqNR5ezUZgbKkAXcO9q+8AO/T61dSm0W/6FAdp0/NKKV73K1ft6J+oj8oL/JKEPehY5cD8x3LjxOjOPPgw5r10us27WUO38RUzBxWS8yHBv4vraeUfNbTipwLIZiLTZwLwDUsq7flRagVO4fCDxMm7yO6E/xVjGFxp6CVJMMTYAJEfFTud3W66pihx59wEkBc68hd7hgoumIqMCe0Al6HA1YOOyqxCL/4E1RYrPotHpBsN
 4RiSm0Mt
 xOWuIoX3xLBllMJVmoo1XvIKBffiDHLdHnvYqNj950eoV/IPKtbR3vnv0gbTiAnPTZ5FuLW1SM8lzv3q71aqPMuXvPKsrBrxuGARLvhrdkBE8i79cQRHQ9uxRvf3v7+XmYgVg60fAduYLFDguXX5KrVqvZRPezal+G4G35eC0QVZiJnDVRO2NI9tI5hTQxYDskzC52O3qlwNaQkOohzrJYUudN4yyCJBR1fz9JSWzbvhjZSutAvI1jhdwDJB5VCnlZB8TxR7ZERVR5g84ETIvMF249gU2MWlFQZfW7S+DFbxP7zZPev5f4KC3WpTDzuU/pZgEDvoZ/f8jbyYE4qOkHXJB7MMtVWAtIfrSKv9QCiAJMMTtBC7Sc5T2ZfNHnmtIopGy7p2qt+4EJKz38wL4GHERtm3qPbyAvbjc6X/xuyk6dwKTTdkhhVluZS6hK2FytLymURvzCt23d14ldeDqvwfy/MZiww94mLnm1JMYRP2mDafFdgKimSDqT4+j0RziTKHidXEILQRf/Ls3jCw6HGUsKj4PR+AWMEtSqxlazJ6Z+XGHcZAlbD70kuiqYZmWaD3rOUjcE9MHpHM6O2R4c30zdCPtwbvmIC279SPx7aD7M2HzObsH34wtdKny+C3GYscT7/upLcb0as15CKG3pZdZkhayYVbqeitQKoL4USsgbly0iomBpc7D36PWQaVFp9WMfKmKYyx4+ZtI4qvY1HVBxQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 10:32:26 -0500
James Houghton <jthoughton@google.com> wrote:

> On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wro=
te:
> >
> > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote: =20
> > >
> > > If we could make "runnable without an mm" compile-time enforceable,
> > > then I could get behind the static analysis argument. might_sleep() is
> > > a useful preexisting analogue. If might_sleep() could be made
> > > compile-time-enforceable, then we could make the current->mm check
> > > compile-time-enforceable too. =20
> >
> > I think I'd also prefer a compile time option here, but perhaps
> > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> > turned off in distros and mostly used for debugging, while
> > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> > and by kernel/configs/hardening.config, though the default is off.
> >
> > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> > itself, as both the current->mm check and the object size check
> > deal with runtime detection of usercopy bugs that can lead
> > to data corruption. =20
>=20
> Putting the new check behind a Kconfig (that generally =3Dy) makes sense.
>=20
> CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> on failure (and its checks are more expensive). I think many
> production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> want the new check.
>=20
> So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> EXPERT, default y, in security/Kconfig.hardening) is probably best.

Hiding it behind EXPERT doesn't seem right.
Isn't that usually used for options that are likely to break things.
Can't you just make options like HARDENED_USERCOPY enable it.

David

>=20
> (To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
> which adds the current->mm check to the nofault helpers. The nofault
> helpers are meant to be callable in any context, including without an
> mm. So the check must be there.)
>=20
> > =20
> > > +static __always_inline bool uaccess_should_fail(void)
> > > +{
> > > +     return uaccess_without_mm() || should_fail_usercopy();
> > > +} =20
> >
> > I'm not a huge fan of mixing these two concepts here and think
> > keeping that in the caller is more readable:
> >
> > @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from,=
 unsigned long n)
> >
> >         might_fault();
> >         instrument_copy_from_user_before(to, from, n);
> > -       if (should_fail_usercopy())
> > +       if (uaccess_without_mm() || should_fail_usercopy())
> >                 return n;
> >         check_object_size(to, n, false);
> >         res =3D raw_copy_from_user(to, from, n); =20
>=20
> I agree. I'll fix this.
>=20
> Thanks, Arnd!
>=20
> James


