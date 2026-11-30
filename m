Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93149606A32F
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 20:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AamY54Az
Received: by kanga.kvack.org (Postfix)
	id 946176B05B0; Mon, 30 Nov 2026 15:34:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8CF8F6B05B1; Mon, 30 Nov 2026 15:34:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 770D06B05B2; Mon, 30 Nov 2026 15:34:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 456CC6B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:34:00 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8B7F0A8994
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:33:59 +0000 (UTC)
X-FDA: 85492936998.30.582B294
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	by imf03.hostedemail.com (Postfix) with ESMTP id 7ED1420004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:33:57 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AamY54Az;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.53 as permitted sender) smtp.mailfrom=jthoughton@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796070837;
	b=WVWugVnbux/VCElp/VCch1rADdg/wHBSvCDC0Wxf2mvdLIUsbV1YnBDDFCHZGV8XDXd9aW
	bzyaPdDYSG9ueIW2hqZi/V4+8+zFP0XpTj+rGZx0ZPY1qOTI4ewvuSZEhdjf4Ogfs4It6D
	VOOpwXVp5OW5oML0jo1DE+U7oFqep0E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796070837;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NsAva94wJvL3j5qqBJgzmiQ/qim48uVaDMO2a1USYmI=;
	b=qImF0rt9ts7l+XF2MdKIxSewOK2rJg/UzE2fb8LXQVUGCIqTJTXoLKXDFS0qLibSk5Hypq
	D3HDrLN8/zzaV4Tn1PEYse+ESqU6lxUuiaN4TK/mfcdwM3noRdj1CS+XHaMcYAN0z85QYM
	gIk/cwkuz56fUuu3vP9RSXnjoE+9zAg=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AamY54Az;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.53 as permitted sender) smtp.mailfrom=jthoughton@google.com
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4395d31228so1897274966b.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:33:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796070836; cv=none;
        d=google.com; s=arc-20260327;
        b=fxQmgFU2/niR+yNRtrm8Ma61FC5sijgYQGHShIRpJgnkSSgLEiR+jaSIjZuPTBKpN0
         mUkP1kIQj5itG3lStPBGKi4mQPHPhHmkSV7R82o4X4Avgd2bgj+5jFt6C/SSz67NOIDd
         binfWPjcvAQAICU0rSHWtWKEghyr2covya3aviEqoHmi1JhGZa9S9+h/SlSWssaikB8k
         tZrhNLuuvLElzQflT38DxGxUeLvc1boPQr83fD2NmpiyiBBGzlg+kpK9i2hWqV4jK+9Y
         avOME1eqX+CugceMdEtjq4QBJXQSnF2UAp/xblNx59Vn0iGLLWI2PzagURGxuK1Mx13f
         9Ocw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NsAva94wJvL3j5qqBJgzmiQ/qim48uVaDMO2a1USYmI=;
        fh=nKgfmTPYpi8XdVTaHqTgZz2ZeDQmML8UBkfiy3hNzQk=;
        b=bo8Hg7D5aR3ZqmYU6rkgNklP6sWsKeTsWYAFvyEYOGHeGfNEOP2buMhwvlJdNtE8JV
         qppwJY/DoA9kkX1XsjAB0gw1qd4VG3905mMEOYLx2t5TGG387TS6TYAZ7xIFCI6jz57h
         yhan88oYt7HsP0pUiwhLAMPWQoqwxn9kAQHzl7U8NaOajzZx9Pu9AP+l1LgZ6aSqK2k0
         UIA+d9e3cdtchCuk/CPB3OJ9DsWr9+GdILfB61mViLuehzzjH6hj81f2noE1APSGYGgz
         GtS2TooXSX7JCqoXYAPfUqy7JxfiEBaT2pPSz6DMUCqdkVM4Ou/dVxAHhJfQxf96KYd/
         8kmA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796070836; x=1796675636; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NsAva94wJvL3j5qqBJgzmiQ/qim48uVaDMO2a1USYmI=;
        b=AamY54AzrBpEFijUwk9qk/MQVu3khmcpYSuhD5UvvSXMxkDQWkCgvK3nTMYm1n6/Oh
         O9zRUHP5NyptgyPSwZHkpi94Mx4vzIjNUqrV2KdPw3nDAUtdwWk6pLE+FFH2pqYJqN6F
         QD/gPySQvY3ZpsBWCqE22CpFFzvTB+JQSj7ZumjDTqiBYoDCosDdqeKQAOLr12S4Ajel
         8JGHQbuhrbPStypYaMigJLhxzxwH0WRcCnAX4ehkd1grtsGo523Mg3sEvdfTrvK+mCrH
         nSfDvpXLpnrlfDvjBBiwIpx4+nkwTxR3QAvdDlvGDFEnGyGUzqvo3GRHQtB1txtTq4Fp
         4ZrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796070836; x=1796675636;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NsAva94wJvL3j5qqBJgzmiQ/qim48uVaDMO2a1USYmI=;
        b=dtOd9R1i/1PMRNre3EccKuF+cTFaFQJm+8ZWNN9dqM5MF2d29tZQMGcrfB9pbVVuL3
         QvDu0C7PmM75gcalKw6RiXCkOtJm+6XfLN8OKaYUukYD+cKLJTpJgTVfOcv4c+s5jbGv
         Lw19Ry3qRDSlXj9H588xHbYXTUYB2XIL9akAwNtzxYiwQXkzatLAsQdCmpphb1smvkkR
         x8dar3LfpkDYxg0IuAhS/x7FYcyO55AedwzTcwSQG2MJAE/llyn8SpiRIzr+9MehaRPD
         7dcErRND4GX7ATsXi5bgz8HpIY4reibXIBb+pQZx6RTeNCbwbP5nlbsLTZip4pFYuKAb
         uMHQ==
X-Forwarded-Encrypted: i=1; AL+hErHmYUkJ19mZEnBuJTfmUqCg6KYp+9yRpY1ORBbj+rqRbw+lVaW/hUu0R6EpTIoP9M5jbwGdgpNd+w==@kvack.org
X-Gm-Message-State: APuU4Z8KWfkRKgKw1YJdL0UqI03MliP11UxBEOzjTSGyw6mpQLB9YKr2
	TzBuQZENzq6O2536i/2mZCT7gX02oxyIzTqHtUu9qM0vNuqbxR1fxvSAFtFJZpQLSiKU/+iDyuL
	RdBpV9r3AJnnq3gXtjpKurSzZk4J0NEhuePu1nHTt
X-Gm-Gg: AZFdTZflQQjoOVds6yom4dPft6AKTSgRwqICmyt8ZjpbJf0JETgVW1EnWGK+rXCDaS8
	B0MR5zd+R4eUrlJIrclRLegdqrZW3ThjJC7kIH07gdJL2uylqh4Du3qRVo0E40wtBRXsb9Z2btR
	FCiPDg7tguu5dX3/xoQCho/rA7MNMKnCdlnCIpnDWwt4nTA8FftB8OQqtKNfR+GRBHY3RuZF3Qe
	cz9/cPfoTqw2I3n4FrkR1JcdwC85ytxtYHaNzX9z1TtRyDRBeQwevpSUmwUIAtZbNDiuEgpklCK
	wxjtGQTOK/5P63I279PteiZzlxbjXs2xPXCg/JWF+UIUsVt5JQ4g8ynaKandX6BfLBfq/Nk1uPY
	LvijeJjdInTCjnPBKgq4hWAleklX61DRdE6h3ROl0fN9aTiSj+SGydCPq+CMdhQwtA3V2sFL3lE
	ZErUJSvwQK+g2NYckd7MDcTmQp/IySV3b8LU7MBT6Lq0vfUvzIFVVqfbWN2F8byRSQHF8nx+mcv
	Ks5CZ+t
X-Received: by 2002:a17:906:b091:b0:c51:24a7:deb7 with SMTP id
 a640c23a62f3a-c513a39f14bmr2128079566b.3.1796070834498; Mon, 30 Nov 2026
 12:33:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261122184453.2668189-1-jthoughton@google.com>
 <20261122184453.2668189-9-jthoughton@google.com> <9487E341-5F59-4245-BE0E-EFDD413E45D2@linux.dev>
 <CADrL8HXPKfUhRaVhVyV6CPoQ2apZx1FCpyqyPMr=p=Q_kF3HBA@mail.gmail.com>
 <0EFB24F3-D3F2-4B28-9684-68CCCC1E80B8@linux.dev> <CADrL8HXM6Or4_7LM+D0XP9++4eENFt0J4ssShuXQxcmX8mAkoA@mail.gmail.com>
 <84A17A08-7A1B-4057-9BBB-BE9959A3B74D@linux.dev>
In-Reply-To: <84A17A08-7A1B-4057-9BBB-BE9959A3B74D@linux.dev>
From: James Houghton <jthoughton@google.com>
Date: Mon, 30 Nov 2026 15:33:16 -0500
X-Gm-Features: Aa3M54pvzFkesr-mSb6hdakn3nFoQs7ZyVylBHfiBsnBu8EfDe930WhKIHBkXCY
Message-ID: <CADrL8HUuZ_nGmpSQtyLCUr-=b6cfez_SQhXmeqfo3Q82-fwsmA@mail.gmail.com>
Subject: Re: [PATCH v3 08/19] hugetlb_vmemmap: Expose whether HVO is enabled
 to architecture code
To: Muchun Song <muchun.song@linux.dev>
Cc: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: auohng3zq5ec8fdmczp3pfeb8qacg4h6
X-Rspamd-Queue-Id: 7ED1420004
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796070837-39204
X-HE-Meta: U2FsdGVkX191IDOG8NBLxYHB2uSE1dmb8c21Fr5wCnedOGMvRG8p1TgMz+9HdkI302K9OXdbWhsHv1oMOIAmorIhqxz0qL3rvNaMrlGG2SQS/x1IfcCzzU7lG02l6d0iIRmJcKxTRHW/wR5fXC8fIMwIf0e7VAmoR6YwEdNv2ZTgTJPfR0BWSKYpYyZp6jNkSgoGfeMEos/ip8e+G+zucnL6iWvw+WJQhzO23A9dk2VZe60XE8PjJEK47i8Cxq4vg+wFzyWG+E5pJF+ZOT88Z+vSS1KCVynoeoGdE+pgmVG0mzvMKSNYd0UMd8iInG67kZnP1O6UXREcIhasE33gejGe9wDDxnnz3L+QPqrBPXnAddzkJGChGWKDt90mEX+8cWbxOGQHxD1d9bJnIQpK6w7LPiwojn+9FPlNy6Ej6/ruvOL/v5d4zqdR3oT9U1P4Eg7aGeKyQzFCGlhvSrYUSHHXU+Bp/5ZudYAGzFfeGvHf22o1ruSE5d4SBASL8l/wFbJOzvAgsvMqgmkAiSyxECXDt6JCdXIPWzzmu8CUKKpQdHHwe/dHM2FRZ7Ym5UlUuPueu0d8Ld/VtMmJQafiRsvpASgq9LoiBo6SzF/n78N6E9JhcVrCUuyC6rDiR168Ta5kglwICCHiN3fu+cZGhYXDJKvaQpiXJ/KP4CaEVeC2b9S3api0hFX7vlSLqzVYKnHjTA95/NG1d8wG/AYBdwXAwoAF2WHFnTXGVvIy+k8X60QDquSEwpOHDe44ZqBFRPTPvndVZjxxDTh6Yeo5cl2MA+Yfejjb+b556hc92kI3VzPNE79tW395hE3KIJ2RMgCBxYh8At5GYDzUOIvLqMVlI+3O1tCrqxAPJPfOdFCcXlz73GD9eHHdTPcVoaYfSz/OjFFGqIw9rIweZ2vxjk9zXE25H0XbjWJujKUeT/Us84Caf5FIHmCf0AgM3wGDpfNvyKrvl+/xLgJCeQG
 RR3Zg5LL
 jWJrMImCtoo1KDKdMzjPlj1ZeQuFiNe9CWEFeekUYOgAUqSGMYeQjDVGtHh0MeuG2g8QKpLarBvFnmZB4cMBISVP4/pdOzgqgyemkhVZQHVVBjY2HvkczATAjeFm9nX+HavnoB4KvVs89Zji+fzdQEgclQYOUjOpDPGn5P6tpJymGQQNZ1hjPBjkIZ4VElJp15tz6IxrfMDqJeegodOfJ2hfrOwW4Bcsjq82ERENYoDGijoGZDC2CXg9RSreiZHwT2O9fndrKutgVClTgAEelQyaSNtGL4gMoK7V9B4yc/77Ll0EMD/RZp0jS7X6BG4YbJePUlXrm0xa18EKCv5Q5f2h7EsBUjjQukPVFH3kRK9NFiFFPI8INVlTBtwX6Hh/xK4GHpWoq0HCs1CxB/g38xck9m0kPrrv9sRETOiYQmx1doaQYLs986QzthkRfw2+xmkj70G5/c9Qi9PcNP1V919TFfJY0bX/kbjC/6kXcmEeRYJQ12uN+sxedsB4jjCdEPvbz6PzVtKcsx34vWtinDzqSBwmRReHdpHF/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 8:24=E2=80=AFPM Muchun Song <muchun.song@linux.dev>=
 wrote:
>
>
>
> > On Nov 26, 2026, at 00:26, James Houghton <jthoughton@google.com> wrote=
:
> >
> > On Wed, Nov 25, 2026 at 6:24=E2=80=AFAM Muchun Song <muchun.song@linux.=
dev> wrote:
> >>
> >> I checked the command-line parsing paths, and having more than one
> >> handler observe the same command-line option is supported. In
> >> particular, it is not restricted to handlers of different types.
> >>
> >> do_early_param() walks the entire .init.setup table and invokes every
> >> matching early_param() entry; it does not stop after the first match.
> >> There are several existing examples:
> >>
> >> - "kfence.sample_interval=3D" is parsed early by the arm64 and powerpc
> >>  MM code and is parsed again by the generic KFENCE module_param_cb().
> >>
> >> - "pci=3D" is registered with early_param() in both
> >>  arch/x86/kernel/acpi/boot.c and drivers/pci/pci.c.
> >>
> >> - "console=3D" is handled by an early_param() in
> >>  drivers/tty/serial/earlycon.c and by __setup() in
> >>  kernel/printk/printk.c.
> >>
> >> I agree that duplicate parsing should be used carefully, but these
> >> handlers would not be competing to own the same state. The generic HVO
> >> code does not need to expose its internal policy state solely for arm6=
4
> >> capability detection. Arm64 only needs a local snapshot of whether HVO
> >> was requested at boot in order to decide whether the BBM-through-AF CP=
U
> >> capability is needed.
> >
> > How HVO is requested could change in the future, right? Like if a new
> > command line option is added, for example. I (strongly) feel like it's
>
> I don't think so. The command line is part of the user interface, and it
> doesn't change over time. Ever since HVO was introduced five years ago,
> it has remained unchanged.
>
> > better to provide arm64 a way to properly determine if HVO has been
> > requested, rather than parsing the "hugetlb_free_vmemmap" option
> > itself and trying to keep mm and arm64's parsing logic in sync. Even
>
> Sync? They don't need to sync with each other. For ARM64, it only needs
> to know one thing: whether HVO was enabled by the user at system startup.
> And the only way for the user to enable it is via the command line, which
> cannot change along with the code. Command line is the only source of tru=
th.
>
> > today, although the parsing logic is simple, duplicating is really not
> > ideal.
> >
> > I feel like Will and Catalin will be opposed to having
> > `early_param(hugetlb_free_vmemmap)` in arm64 code, too.
>
> If that's really the case, how do they view "kfence.sample_interval"?

I'm not sure. :/

>
> >
> > Also, doing it this way, if an invalid value is set, we would see
> > "Malformed early option" twice instead of just once.
>
> Yeah, but it is not a common situation, nor is it a major issue.
>
> >
> > So let's just add that helper to expose whether or not HVO was
> > requested; I don't see anything wrong with that. Do you agree with
> > that?
>
> I'm not convinced we need a separate helper for this. A helper typically
> reflects runtime state, whereas arm64 only cares about the initial
> boot-time configuration. That is literally what the command line is for=
=E2=80=94it
> already acts as that source of truth, just requiring a simple parse.

Okay, I'll post v4 (tomorrow?) with the duplicate command line parsing
unless someone tells me otherwise. Again, I suspect Catalin's and
Will's preference will be the approach I have now in this v3.

