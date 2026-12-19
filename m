Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C0BA606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 10:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDcP/MvC
Received: by kanga.kvack.org (Postfix)
	id B47806B05B5; Sat, 19 Dec 2026 05:29:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B1E8B6B05B9; Sat, 19 Dec 2026 05:29:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A0D396B05BA; Sat, 19 Dec 2026 05:29:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 27FE76B05B5
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 05:29:37 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 89E75A8B4C
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:29:36 +0000 (UTC)
X-FDA: 85560361152.08.064AB31
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	by imf21.hostedemail.com (Postfix) with ESMTP id 9A2BE1C0012
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:29:34 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="UDcP/MvC";
	spf=pass (imf21.hostedemail.com: domain of kazuruuni@gmail.com designates 209.85.215.173 as permitted sender) smtp.mailfrom=kazuruuni@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797676174;
	b=Cc9GdlzOJwoN6v+ln167FbtJelOCC9KPt5KRSj9G3I2H9g820nbE/h/QBf/bJOWUdLXqZX
	GDRlr5e+0OUFlQbj4bwQteuDIPGQrJjyLs025cZ5sYHJEUZESJTSMHmrzSXK+EAGf3XLZn
	rBnV882SlCjiib+zVKZszX+ov01R8EM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797676174;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
	b=E4IqUC25BPBSoZOeXr3cFzMAK/sp6iKe5jxc73dqlh2eiS09k/jgRrgjmLqe6GKJosviO5
	hd7i36KNUXWkH429kpup5ntKZHRygaKsNF0hI1/AyiD/IaVHwj8EeSIDaNTtRS43MyBl/W
	vcZc8Y4oypdBm29ldRoFpAPiNWh3Pcw=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="UDcP/MvC";
	spf=pass (imf21.hostedemail.com: domain of kazuruuni@gmail.com designates 209.85.215.173 as permitted sender) smtp.mailfrom=kazuruuni@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so1316948a12.1
        for <linux-mm@kvack.org>; Sat, 19 Dec 2026 02:29:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797676173; cv=none;
        d=google.com; s=arc-20260327;
        b=InNwkKb70pnYPfIVN/91Ao1oas2kDiU7Tl1EGrGUc3S8IQvGSsudOfv+Snh/MAzC9W
         LDfdQNDnG7daU/L7cKMhIovOD3talHHl25qzOs16Rf5q74vIjmJnl+/BPmH9cqtNKudU
         haZw229/Xmd6xNn4bxhy6S3nX4xXKl+jZXQrn/RQY+kpeAIodjcosrL9We1c08LRwIOm
         9lCiSs4fV7ugwCa7nADByCToj2yyhwz2XoJifw1Q72cT4GjyBJul+s6dy9/j7wuR/g9l
         IfWuMn1DQYJADAeb/XMUI/VMzlcqluTeP+q165eKsgUI72inUTqP5iOANdDDCPUGI/mk
         icPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        fh=KdzYa97D+vvnHvvgpkfnG/JTeL1pPz+ZstdyV06r1pU=;
        b=LtZJPo1QZOOnha6/BlnpQDWYJxY1D9rB+vRHbPXSlRz+OpEitt3TlRn1NDJRyAxT5H
         1ypm55FuSKAjQ5M0Q9dTT4yYnLrKkCPIpzbmFjpMqXx6dzYnY3ZAlpLifZYiV2+ve3op
         26KANQwnEizv8zihs8XlPoCwphyLiC0TYuN1lZ+ombQYFRXa5v5h5vTR4NzHVA3iVtIg
         DdPrSfbrjGYHWr4nD5Q8qRUTYhC/3Sy59v/ow2JqjEAvC1ddfLMD/Nqmirq0EmsaACa6
         7cqjEs/pfmZpKArXIFvojBxQsGk/K7y7mATH8hj0KS3Bdfdgnmv9MguD1USYub/xwDsN
         Nv6w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676173; x=1798280973; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        b=UDcP/MvCrurRBM796Ly+mwgvnstkhoBizVmWaSqJj+yCw7H8mmwgDT6fPABb+GcKwz
         FEOeczHvb3lCJVCYwJ1MvR2+thzQzQe9of43aM0jiKmqxstO6Dhu7CUsH4HUiOP1eE1Z
         2ir0AokeT8gSGhi676K7UxrRylbZ27y62ExTQB2m1HZkR3ofd4wa602uKaCCa5hyupZn
         EBIPqJdwdaw0nGnduRUYK4vqd2PWbNCIF5vxixwGGaxES4+eJwOQ0ZW8WnsXbWovrwkE
         0ndMCl7UQETivteUF9fBVvvxS0M5NipfqnmYExprPHk6pIJ00mN4hL63rulHQUSV2epp
         wb1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676173; x=1798280973;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        b=1InYjQ19pVbLHNdKSR8SGPga6o2k4Y6GlCI7Hq50e+nwqqzmTXZjK2Jy2smi3JGTcK
         /Y+XrJ9RS1veNj+QjZ+Jc8rP5p8UhDuboyKrMSN96fPtoAuTiq/ob0p12Zr0prWq4W4V
         4yOtgfJrdGrSlWcQ7uBs5OkaOC3VcZe3XtIVW6uigH3pUvWLFt2XA3lQCRlaNi1wBxII
         yBwKE6LIhyzuKRCMOdxNDu8tz8CmTQzxCMKlcJYu/73M8HTzummQuxu9E1i4qCez4RSH
         ULeK3GspwIq3D0uJ4YB9F9qzLFSmno9nq7L5+aMbU6IczzDjdQT9+HZAdSPKrvMHQudh
         ax7g==
X-Forwarded-Encrypted: i=1; AL+hErEf7W69+bMRYFEsYs6uL0JbG/1OhLzDKTLk+oD6RcznKcJPhMMUg/BeUFOtDTgKZolpojVVgG+zQA==@kvack.org
X-Gm-Message-State: AB4q+uFr0ZLhzBfUzmzRKy2ok9ji75k0I2HLDxMkp/9b4fB1ZZ1JlDR7
	9Xo+/msY4kKNeYCC88p/sn0JtylQ7y38oOjmzVZ1uZHp+loTwBnA2L1pGlOIcWHatyPnUlRPxbV
	aje0fOgdKLXZj/vEHJKxCS3cT2D+qgnc=
X-Gm-Gg: AZFdTZeOt60YEy0kf7Aiv5OIviwL0IbA495jtnggjLW+fQdbbax04vOR9cVA+GjMH8B
	M3PgaPSwGBzhVYH3fCD/G4ClYvutRahFR0PrIGi4vvRhvAxUsYRkbi2MwqyyTon3byQNGbZqQmd
	dpp4UemXtnrp+LWTM9vMqSxa9pRiJsYLjb8pT0f2AjrNeLsAFXubKAXIoVgw8vRy7HNAYx/NcFi
	9CIy5jPJoVqqS07lGL4JITdKUtuH8Yd35T4z5dX/tpn7Iq01Z+0NrK1EmV/hpbisXFvhskELbGK
	bk/s+lshcxczuJvxK2m7rulx9YVmhGZxu7I7BHysqx+UQmUHw8Kd87vIM5BnXhkakkSQY/bkLSk
	JjWs/NdSx0C3iNY3mC/ogKFYs8yTGq5Iwizf/lqokieZsYd+BR3OHz9e17rpk+Z+LNNO6xeqhAk
	4uluERv5AGLl4HB5zj+Ho0qV25XG8uUpZJ9wTUk4u+RbPi+oxKhy0f5eA1ToKMfNd0gvK41Sxq+
	Q==
X-Received: by 2002:a05:6a21:e097:b0:3e2:9187:4679 with SMTP id
 adf61e73a8af0-42cb748d869mr1282296637.53.1797676173263; Sat, 19 Dec 2026
 02:29:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216102159.1434-1-kazuruuni@gmail.com> <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
In-Reply-To: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
From: Seke Kazuru <kazuruuni@gmail.com>
Date: Sat, 19 Dec 2026 12:28:57 +0200
X-Gm-Features: Aa3M54pAY61HigwpMaPzlyTs49CNynu-t6nJfulZxa4Oq83logubArKo4gkt3KA
Message-ID: <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
To: Rob Herring <robh@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org, 
	linux-mm@kvack.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9A2BE1C0012
X-Rspam-User:
X-Stat-Signature: 9y549fc9wcpbscjujk7rzmdpwibenp9s
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797676174-836438
X-HE-Meta: U2FsdGVkX192TXkZN8Pumd2wn0QUlfSm0bE1BU49bTmQ6ci76p9jBZ6ML4UeUVRo7nX+WNyDDTHRv5pwPn4wf6uMnIWClMUxLnMiJI9CdxO2d2RM0/eD4GEdNWkuE3j/C/SZBozDTmE9OQ6cEdliPrN8ZIlsRBw2IxzzYs4qw9l6mQWA4w7zjWwkZ/0/bbwwl9gAPFRvRjWSiForvLAwQeLZRTW6gp7I52ZcoNuSKN+eP6C9N6E5DPomEAqJjobIXS3qE0Qtfc+Fd4JqQzR8mJC63bj53nwxyd5G7PklvojKAbKlN5uONnG8KmthpjKMQk8LObIwiQggbXsLf1o8C/qLloHVrJAatnpcvgEcjej5SGe8QNpmMYJCSCNImX1WytGz7rvu4QVeDzyo0dDHQLXlhNdqanmuiWia8B363jIQzJgrG2/mgGJRrgdShWXsSOuOs3uclq3ah+q/uUayDDhQvkiAXza2sZvjFtBmEzqYryfOq2k84mqzg1EMyp2xye+SpMrYoX9GQmNlxWtlMfboY7xSC9S2w7uztpbZrUkCUye8Cv2wXRkqnOyKL6AM+Hrlgn04STIEN0gEe/lZC91T1LRn1L8LBAUE+ARriUKPVP/7GXt+2Bh+Sa7lNOBWNrKrj0LZPV+i5YWBzrzIQJol2lKgCq+5TUSlzVm7jZ/sBoyvmBIj2cRzNaddbO5gUL9TeQW2tgKMZ5/sbTY7h1cXUkwYDjYWidvt1IEloR7SVyHUMgmdAEa7l0voeZtZcuxRT8s6HSURqZkVj2zKB1qyHHMlRmHdBPW5Gcrx9UviU9tuqnBNksOO1ZF8K+vrzdqHygZx7uQboPk1MOXmvZkV0OREpUbc8WcU1CZieojyZdE62YmanFXqDqkIRQnHKjHCMXyOKM/Qab5tuDNa1/5HQ3TEjdLCDyM+YKqhr+JN+8ViZUGfetUrWtOTTlpcJkGM7F3MabeqK4W70dg
 BVdrOsUz
 De1+g8tI5QN0VCECuXdBzFduMQe/2Vm7tNU39yvriNDpkjRC32+BFyxgBoI4ovqMn40AlTulhC8eYA/CgsnBXSj0WazqToEIlEUBGF87ncfj8qGTw8AQRuSA1ssku/MNub/eOU47nDvxTFoHgNjkqZj6f46UE8f1LamY087ggyXuF8UcErLqIUHU92ViBvZ7VMJdMMAqVdwAQjI+i6LKLPhW0hqKuCJ/iNbHXGXHFYoLIUNE3PoqOCzg98g5QPXXuz9Cd2NaajxM27QXTETEyvtqOA51g/idgPMLjPBjxDnm4dz0BdgXVgHjo1lNP0NCs7v4hUaYUTj+zmZejxB9x80eq4rEBtDLhXRLoQURl8ThtDzY+hPYjjxtNkBsWh+s1N+/GbHpWW/9lZmPVbN//U2Aahb1oUQtnyYfB6bnNqr9rynKLBU1TYGShvfiYaRZidMblJpYMk2wbXdZYx7tWCL+Ve3mkFVsxQQLW/Cfu2wt4IIlXMbB7QggfTGSb/r+9yaetFA2WwxFk5cyR6uCO89GLqBrWWc+uyEpcCW+QhKDy+r0GCKosktCvYtQxCn5vTUg0aiD5mRPKCd2VH7E4iXMNKrLUY7D1OY01rafotE3JFG8PbTrp84u3q5xjkV2L/heNqZ7y0D1qG9OCyzybuYoz/JlHBu7n5BcK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rob,

Thanks for the reply.

No. I do not know of production users, and I missed that part of the
review. Could you point me to it?

What I would still raise is that the failure is silent. The new kernel
finds linux,kho-fdt, does not find the range, and returns from
early_init_dt_check_kho() with no message, so the preserved state is
gone and nothing in the log says why. When the KHO compatible strings
differ, KHO does say so ("handover FDT ... is incompatible") and
disables revival.

If compatibility is not wanted, would a v2 that keeps the new name and
only adds a pr_warn() for linux,kho-fdt without linux,kho-bootmem be
acceptable?

Thanks,
Seke

On Thu, Dec 17, 2026 at 5:02=E2=80=AFPM Rob Herring <robh@kernel.org> wrote=
:
>
> On Wed, Dec 16, 2026 at 4:22=E2=80=AFAM Seke Kazuru <kazuruuni@gmail.com>=
 wrote:
> >
> > Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
> > renamed the /chosen property that carries the KHO boot memory range,
> > from "linux,kho-scratch" to "linux,kho-bootmem". The writer
> > (drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
> > together, so a kernel only finds the range when the previous kernel
> > uses the same name.
> >
> > The property is part of the handover between two different kernels.
> > A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
> > "linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
> > returns without calling kho_populate(). The new kernel then boots as
> > if from a cold boot, and the preserved state is lost without a
> > message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
> > The KHO and LUO compatible strings are equal in both kernels, so
> > nothing refuses the pair. x86 is not affected, since it passes the
> > range in setup_data.
> >
> > The /chosen binding in dt-schema documents "linux,kho-scratch", and
> > no released kernel writes "linux,kho-bootmem". Restore the old name in
> > both places, with a comment so that the name is not changed again. The
> > rest of the rename stays.
> >
> > Tested on QEMU arm64 (virt) with the liveupdate selftest
> > luo_kexec_simple: with this patch the preserved session is retrieved
> > after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
> > direction retrieves it.
> >
> > The fault was found with a cross-version live update test harness
> > written for an ongoing study. The harness, this patch and its
> > changelog were prepared with an AI coding assistant (Claude Code,
> > Anthropic) and reviewed by the submitter.
>
> The incompatibility was discussed during review of the rename and it
> was a conscious decision that compatibility was not needed. Are you
> saying that was wrong and there's real users in production?
>
> Rob

