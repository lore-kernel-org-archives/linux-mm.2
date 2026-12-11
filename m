Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE57C606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LVRwO+8r
Received: by kanga.kvack.org (Postfix)
	id 97B746B05B0; Fri, 11 Dec 2026 12:21:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 953256B05B1; Fri, 11 Dec 2026 12:21:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 842966B05BA; Fri, 11 Dec 2026 12:21:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5EB3C6B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:21:08 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CCB02160AC5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:21:07 +0000 (UTC)
X-FDA: 85532367774.09.BD16CA2
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	by imf20.hostedemail.com (Postfix) with ESMTP id CE5E61C0013
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:21:05 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LVRwO+8r;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.42 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797009665;
	b=phuOL/W857rLC6p1Qa0BnwZUdvSNmfOYsCvKX0Vgw+W7r6dQGD3Dx+fw64+6yGVBtDyQgN
	w5pqIYOaOww/6y2Mk5hFzQH9HMPxBvPRKZz5Wcr9mMl5Rm3OuYaY9NQ6QcVU2MW7AsA1a/
	8P+6Mj6R0sxHhrZYbe4QgcgbhWH0ct0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797009665;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
	b=XZEOSRjJTnChwaWJbl+so1wSC8GxUgJIBuzJlH8ME0G5KnJDPQ8cePOBfXsLohTqqh6NVv
	s8CvFOmbkU6mFLvWGyF5B3zCdLSxq6HOyQRbrxt4t/KQh8rw2ajICPjxSRwbc0UznzwId9
	vD3CfouRoA5DmtgkDMLbtAntx0Bu56E=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LVRwO+8r;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.42 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5272b99fabso161995066b.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009664; cv=none;
        d=google.com; s=arc-20260327;
        b=r24Ih2x2xa80UinAmxBstbH41oNPE3Zg5zAcYRIfiswowrSPic7igjqa4oBt+/okiS
         govy6sp6bQd722T8iXC0xS6+leVOE/GJTK8QuZuLnpypdf/UzBryvE6mb0ufrdG1Dt3M
         k82ownss/LJP59xDX+q2yvqeO2pKhqYxLAC9dGRZUZ+CUULudWBVr3qe4cPeQZmjvruH
         i5y/EzAVYT+vpzIZd4upZAF2btsbBHdYPRCfAg7rJUAtdt0HycehEta8AoJwFR71CJbH
         ufTAkwnIYek6IZM7vPS8TRC4Bz5pGzjrQWuBeXiMi/o8LiUK5xTc+J4SQjvtMLUX5TxP
         dPLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        fh=AhQPFvV1yC0DNpqYedA715EvukI8aIic27JurezhALI=;
        b=aQnDw+l7NizzZEsZuot1Uuoj9NQV/eztUILqax5W07LZ8LNllT511MC8kKrTjwaZsY
         7fhtLEYzFZlv/6tMyRiuQ/ReASoRb1B6yPefv0vl+u/aj+JrkPkQ6jzcmAKET2tSOOEA
         kIcErknoKbgofw9DlaimTXo/n2lkgxpRCFbuFPZpqA8ALtRwBP0q9nvoOYDCVr3bP6gR
         CBT51QsVTop0Ow3eCklqOHbVxpEA9svxOpaymU9Ip2eM9DIrjLSLttdjjSHIkdghG18Q
         nvTJYAw2O0/hhqDZmSi/fSqQjq3Jkm1P7Hr4DV6cpFGH+kSP/5LTMeFl3MPUz0JghyC7
         FwRQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009664; x=1797614464; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=LVRwO+8r58F4OVO16z6C0H+KR8MNCguBNetB0EAUMHNYVbXbNtJgbTXTKy7acIR9qg
         datvA9ZQhhncSZ/QZfvFizQtOGO3ufmsY4xRZz8EKi6Q0Wml35s1DOAbkDzIrcG7h002
         qKX97uUoBtvacLcB4XjH6adr7US6XJX20/VAONg1j9Fq8RZANEIwPczWqqkXeyutgZOI
         pWkrOJrwfLQ+SJ1ukncwzPiFmapygYD7IrS+NeFEgx8jB5hpxPB2fHmqgqVxFJpNWXxa
         3DpaXMxKeaPLY36+Tns0VUWfWXOuAMspuzI8WprR6h0PYHCTDCsrXewmNiXjYN3eYXUB
         od7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009664; x=1797614464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=1akXDaqyj+9AXdkJ2GyWNmv/t8E1pdbZ7vmGqAdFy2THmpeZWStR3Evl96RDng1ENy
         NDdP2mj8DtoQgzNudMGs0pL+e0t5TubjlAzlE+a0rkYEHu/dkQTPc77XacIb95xSHy26
         Kz/jXLY8Sh1x1amsLf7VPKzSr88S0VwKN9M8E3SoRiX/+RwTIry6HrvQFxmVhpQ1RBbw
         jlRpsI7vPEcAsWKo/yGuO1I3pW/tVzJRO9e3jYRlmXEEOZB4RdV9ykUEy+DfEQlQSmHB
         kB/43PqZJjO3G7cYI9OYWiRlUqBbX7o3mTBWRf+8TfmtC9WYQy8KsxpJISUr6UZEVbYF
         vqLA==
X-Forwarded-Encrypted: i=1; AL+hErETOVXpy6AxkhnzKJAYyOej25GzM21n+CXBUYcv3khJQNDUq3wCreEXBkk+tMDvSbeX4ck2031L3A==@kvack.org
X-Gm-Message-State: AB4q+uET9w/UhuQaPCcutRAkVoR2NsTA7Ypkpz9btaRG/igQhjEUkyf7
	jPxTMerCYZV+DcSjkC8xyZAbp5SPb6BzdOg/Qzd5l6WdeWxW2//Y9F2ZEH8hQDrKOS28vrbUkVc
	c1uues/t/eb/SG5l4VXGAK97/52G9iVXE5iIts8hW
X-Gm-Gg: AZFdTZeHaIT+JO/PIea4hfRgoiBGeP5GWGYN0OZs8bu3CDqNz9BOUqvuIaK6kTqsoXd
	LSvI/wF8YEzO4EfQryBXb4+Ina3iuhx4pDTtjx19+S3RGiMir2VwrCR+JaTrcbjraYWsIw+3Jxr
	WxpvxU3ceXX+0pBdSRrw3iGEXM+xo6n1sEbzZQ90P2HcsO2VQA29tLMdlcuMfWz/2UDMBkBm5oT
	HILY7G6+4dhSOwg4p/5ukVoABdM3d6oL4VYhoWQ2O9qeRf/8oynhkHQ53UK02aI44uJS0PZyIxl
	9dtEfZift0gDzQr54N8oUSvJtgeiW/eQSsPwynF1YovJ57jlTe1QufIElbXiT6VKoyEErZDMH+k
	88Ww7GiJCrBB2F0U/8hhfI1HZy6jbqqzD1I8FXwZwo8VByCVf83lBQrMxdeJskg28oleMRv53Xd
	YwdS4nXr2xGmRDtxjx9HKta1/7qoU7FkxY/fFgToj9KXsL+sk7zib6FlIIsqaaUcEZ+9xXI+KXc
	Sp1ggfhzE8GcPz7V8BmivZiWkKrMCL8Pg==
X-Received: by 2002:a17:907:3f96:b0:c55:85f4:842f with SMTP id
 a640c23a62f3a-c55d11fe36dmr222304966b.30.1797009663642; Fri, 11 Dec 2026
 09:21:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
 <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com> <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
 <20261211163818.108a6263@pumpkin>
In-Reply-To: <20261211163818.108a6263@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 12:20:25 -0500
X-Gm-Features: Aa3M54qsjHjxTqzYDoAfcbGz-mGBEzhz0uwi-ren1SKLZ8ymQQYO8R77pdsZHUk
Message-ID: <CADrL8HVhn9aTT4v9-QuAfbRbyo6M_iAqBAym0xDwUEtsrUHfSA@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: David Laight <david.laight.linux@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	Christophe Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)" <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CE5E61C0013
X-Stat-Signature: cij5yprm4j36pzhxhqoi7ym8apdh8qka
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797009665-334300
X-HE-Meta: U2FsdGVkX1/r0/UCw/JOJ30TojAU60asvY9jXj4At0LjbbxTyuYmY/G+l3h7AFw0YIsBHFd33o4gtSiDcA7sSvkVI0eKQ8GvGkTQc26US/uJNEQSAcF7dVah6BITqLtJXY0MiLiVnnW+4SquA6lsTkfsWtRLgPDw30YP8J0ypvZcCP/5oOA/PFzTlBNewjCQlrSJtyfOEQHrWnjGcDWguQ3AhgP4uHM2CfRWjyWPMXEPMrDhBbcuxxoU8gWKLyQ3kyPha2z6Cvi0EWGhJdrJSHBCalB0GjXuEm6jJY/UlJzyoFRXk6ExpYfKFgXJ+kO/sqSyNdMZhFQ1HMMmkYrAvnZSFjTBxLyRhU3da+1DpgRQK6Ry4wWk9cqJAj1lGrtmud4N9FarooDYLZQ9I7JvUoJ8xEh+jXz8DANHnboAvsjaVeiASyzyhbkzPhlfVWsO4yhD73tSxG2ysCr0dnyREXvf3L54JRkk7f15ghCfhaacnLiGt4UpDXadAqzlXAf5kUlYfGceEqZa0Tcg/FSBPl8cO/aXYWcnIPdpuFpk0h57FGjccBnHp7TgQtnSDiE2LdooHCSNw3whbhkzxxNbTUm8rbGQ5thS9wPtH4R5JHw8he54Dh5HQBZd2aoi6D11Z9Ymc8MmWGtGS0NNsP+5Jsvh4QrY5CTJH/tOiCtu7+ZqYIS47F8ceVSBZW4QH3HvO3Am5VpSAlwVaHe0jJVyQeTrDzQzjilpTNzCc2MY6YB0PxTAI6zNbr0mdYqrhE1INLaVtpeWnJ6F43FUXABNaciQ8giUbrGtMVs6HMGO0yv5T6tFgb1ZLrqa2P9iGWl9Myn+f1nqnUULHRD5qa26UEikzS304yTWyfNAjD5K4fGHf+TzsJ4PbtXQweh1v1QKEzX1WxW0u7BV/Wd8A+/gZf58bDX9NrhB3TNkhm23b38Cn0et0ChaoTteKjzJzPzKE7K5Z0eU0+NveVoa5ry
 89O4DhTj
 KrcO6iGWjaPzFOzfUVWk2p4i1hrs7TvkO6IGAnoExUOp0VSWHjJsaOFq0KMdyYOUrRWe2H0rVv1hA5d9TicGir2Iba/mMf6dr7+X6KHDNnYQXQiUpWqtrxF/UZvPeyUPjVkfW0tyGxTrau8lg50Nw4OeYznC0G3YSMJ2QW56iL/k3/gCHew4rNHzI/X8qx006g4GvUSPRHYMO5HvVKT74ZexQFXflcwPeG+OEwLJ8oT8I3eztkbdZXdC3Up4HyEYz+TQiwHK3/6CAz8L35nTYfoDzURt9PndJoCbKpLA9/CxFErailCNP544Ejl4Hs28tk7sQaSSySqLMAfClVWwuSdhPIctmZcIwEOBPb+U1sfmbE6F0F/QgAMePysWi34MlrtBhsoVRQrLAju1AP9IHRi2FY7lEtY9WHYKIYbkvdYMquYBnhRhsXGO/ip47n0OS3m980EKuB0PAUA+Ne6KblNWo44WG/neIi7y1XfyG171MHtNG8hGZ8ADQ0oDO482gK6imb+mGGx7+TQkgAasR+mkdBS7buhkDZeQ4vRExjrGzQUlll8yzNVfo7MycmE/0yrGXuUa8MkCosdbw8F9S2JoWBXZw/qat8KLjfnPNJf84Q1Q4DfXvSpx+Tg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:38=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Fri, 11 Dec 2026 10:32:26 -0500
> James Houghton <jthoughton@google.com> wrote:
>
> > On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> w=
rote:
> > >
> > > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> > > >
> > > > If we could make "runnable without an mm" compile-time enforceable,
> > > > then I could get behind the static analysis argument. might_sleep()=
 is
> > > > a useful preexisting analogue. If might_sleep() could be made
> > > > compile-time-enforceable, then we could make the current->mm check
> > > > compile-time-enforceable too.
> > >
> > > I think I'd also prefer a compile time option here, but perhaps
> > > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> > > turned off in distros and mostly used for debugging, while
> > > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> > > and by kernel/configs/hardening.config, though the default is off.
> > >
> > > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> > > itself, as both the current->mm check and the object size check
> > > deal with runtime detection of usercopy bugs that can lead
> > > to data corruption.
> >
> > Putting the new check behind a Kconfig (that generally =3Dy) makes sens=
e.
> >
> > CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> > on failure (and its checks are more expensive). I think many
> > production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> > want the new check.
> >
> > So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> > EXPERT, default y, in security/Kconfig.hardening) is probably best.
>
> Hiding it behind EXPERT doesn't seem right.
> Isn't that usually used for options that are likely to break things.

I hid it behind EXPERT because the new option would just be an
unnecessary extra decision for most kernel builders. It's a pretty
obscure safety feature that kernel builders won't know if it's okay to
disable.

But if you really feel strongly, I could remove the `if EXPERT`.

> Can't you just make options like HARDENED_USERCOPY enable it.

I suppose I could make it `default HARDENED_USERCOPY || DEBUG_VM`
instead of `default y`, but I quite strongly prefer `default y`.

James

