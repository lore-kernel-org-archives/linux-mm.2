Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C14C7606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 00:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JF/iakXs
Received: by kanga.kvack.org (Postfix)
	id 256426B05B4; Mon, 14 Dec 2026 19:51:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 214B16B05B5; Mon, 14 Dec 2026 19:51:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 12A936B05B6; Mon, 14 Dec 2026 19:51:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DCF656B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:51:40 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D4A901205C2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:51:39 +0000 (UTC)
X-FDA: 85544389518.07.0BBE347
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id D50BD2000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:51:37 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JF/iakXs";
	spf=pass (imf03.hostedemail.com: domain of song@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=song@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797295898;
	b=yWPbtGNaom8p7tW84AfmYC4ZY45d8kjkQDfHjnEm8RZ9JdHRhR9q+Xz1rpKJrNRziV4XcZ
	hUgTx57/AVJCfdV7lOGiL7iNIt3Ix0sMJGiHKP8MRd90XIQ/TrTYm4NRmlzMzGaS+6mkgn
	p+zsF0f+Vnb4PDmXEjdIr3shAxj4j8U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797295898;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q82/pRq4NGHLxDTZAweU40boP4sw/UK/oZ3iuVuUMlI=;
	b=oJHuLnUW9x8ZIYDdpJjI+W5XNhfgDUI6guvESrLrFL08dju/VNmDQ5oT33vgjxx+I5dtG9
	P8/ru8C/YpiZ7qa1FBJAYX95EVpH8wOHV/9skpq53JTQM3268Rf6+AqzFZn84ZP4XVkPVp
	sXOSYe2q59eJZuX/EwEY/iIDfdXoWd0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JF/iakXs";
	spf=pass (imf03.hostedemail.com: domain of song@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=song@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 99742455FE
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:51:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 597541F0157A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295896;
	bh=Q82/pRq4NGHLxDTZAweU40boP4sw/UK/oZ3iuVuUMlI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JF/iakXsNqK5ON0UIl8lUXq7AoAkKE9g7CDs8DudGWZzKctTIUqKsgcrBx2ZU2lt+
	 RFRRuOWP0MdfZ++QaGrv+jO/X6Te4ijBZ9xOFCeq79D4kJdbtR6so7NdNmdR2ZSU/l
	 Sy6VpAMKbur3AdGete219XTkQHdUEjMbnTwurhgZ7THobUPT4IOrLujwBEM7j6+hcL
	 /RDe6rSpaV9QyJU3hMs4C0ew9MrTre3m49G/tjDG+ESC36ggcPVD+HQzmevcThDmMq
	 B/Wt0RjQNbm0slJT0nFjOBleTu2M8zW1wNj1BWBIJ/Duupriz8+D0G+w4rUMXEI3Hc
	 DNSgQoNF9LZIg==
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c95320a9fso24457485a.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:51:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGiICWcZq7XGciK0hLhrASEzXg97rOofWmrOc5fkeqpn70EgCi1VNXyFnzZaCLmFIjaIfXq4xPHzw==@kvack.org
X-Gm-Message-State: APuU4Z+UgvV3uX7W0U/FGpWhJM4QcQ24nb8iuEB4QetF6vKPXmHudk6/
	wMgmALnOi4VhnsENVKti8VJLgcGebnx02/OTgEc9Tq7g3OHKBuPlkM+sun12bEB7Aa11K1aX0mx
	EZDLJ0bk4TZx5MBLaafVj5xHe1vU/4oE=
X-Received: by 2002:a05:620a:f04:b0:94a:73ca:671f with SMTP id
 af79cd13be357-94cae950cb8mr106202485a.38.1797295895525; Mon, 14 Dec 2026
 16:51:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
 <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com> <20261214152708.56270e66@gandalf.local.home>
In-Reply-To: <20261214152708.56270e66@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 16:51:24 -0800
X-Gmail-Original-Message-ID: <CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
X-Gm-Features: Aa3M54rXRvxKqTK49oF27tMHIieTKEgGc6g5_1XsZSw7plf6g0nL-IpKR9xcWAQ
Message-ID: <CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org, 
	Juergen Gross <jgross@suse.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	"Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, 
	Tejun Heo <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	linux-arm-kernel@lists.infradead.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>, 
	Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org, 
	Michal Simek <monstr@monstr.eu>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, 
	Anup Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: ux9omx1x9m791sh4yjkgf79bpfj515kz
X-Rspam-User:
X-Rspamd-Queue-Id: D50BD2000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797295897-224788
X-HE-Meta: U2FsdGVkX18TM1EOfyoBUESAUqgJ365duBW/G+yb9e1EygdNh1UlLzdC00ZUfOuidyDsvTjYO85VXogYzCV7DwfYKS5ki8ma10txnksKMG5xf+oRBUytry/K0MFcsUKhw04yK8dbnnirkxVL1qkJFxC6m7uKmCipJugc6FpElW9qgprmJEGoRxvU1Qr5gUu1GhA54tJlWayZT7Savj3KH4QFn6Kpqg7C3rzv6RhIFFDcuPei+0D/1xCgQXFBYJ21Geie/9PPnoetusIj1RBWYakWmWDskXk8mD7y/F3SrJP0U5l+pDiHOGcyfE+CHHl0+QSIbHfxIQM1sQsCPXYZagxM761/Qb+BKXqjHD4qqeH9RjTicoJrO/KPJV8NhW5QhWAp5oV8oAYQaiHeeNaTZuYBShX4AWPw3GhGkh5vwN4HlzlLMHFEP4Dx1L1SZ6VQK2+j4w3lGxcBWTk2gtzxtug/o7e83x2wAziEkWIg7RXG10L1dHJ6iehIgx9VRmr14+/Bsu/guX4+W3UmwXd7BvfWOGNcFfvgJaEfPjqXoha3Savc5IdJKfj+Lwj2YLw8VXyvyDeLIYxvdxNZlCGvBv3BzhDiSZcdzZBj9dzthXzvY+f2yYol+nxNUvSaoqv/7c86Rsw0GDTE7/P/CcaM+XV5ZQnMxeuX1igyFcLdPLWZiBTUowZcbTzC4w6Bo9mTBMC+3+R8KG8wxTKKDuEIs9SchWRDF+lM4ATOkofKqajEZsGOLiIo041rWR2D4hMb0rB4dKJ+EoZrQWu09Iy51qb2qIN4aw/9B221dVG1g6bUbYd5Q4YN/t3hHobhUmdJntooB1g9ybOHItLK9ONu5y32jFIANkUf68VRn1HHmK9miHe3VYaxB1niPsAGxVXgcPwE61MVZI2klPysYwY27Tj7qKmBWnjCe3UjuU0zuRIVj/rIZwWyAfsnqHjVVnZZCDvWiy1+PQ0HRalyXfk
 JQvM5F3W
 dTQ4tlZkRqb/YF/h3flmJVoFpnkTTiQZMTwS/zd8DFuvZQDTNXAw793pK7DhWIAEu3AycknAJ0wzO6ffhtnGqaEEWb1BPX3uVOnqLmLdxnNTwGZCi8yZrIydVmcA1bwkKH9tIxxwgjsrX5DNu2KkbFm8oHwXlA2WgPipU7Ga6r0pAepgWRLdMkC7X2zW/bkPm1vBj9FkqUbTUTqcZza3b9yoG2tT6aKxL++6KpMub/Q5IyzawKzditbsJ9b0Dh8HjVLfeJZeofhfA31P2u2vKJZVj/wQjfHaNqX73k2UcZNoHAF1o2JsMLb8TsIzYPum/922ZkNw4JgcH+vjP9lHf7wNzMyT2EQCpSFCk7sBbkUX0+w48t3AkAAYKtIeloyofOy5dVWGo9flxERloJDxsBeNXa0YOZeFI8LSlyNt5KOAWnQRRGv7wqS0RUEyLNaYgGRM86cePeA5Zg1S3b/oRXNydDHpeP56FTzb6o2TZFRm5jYZt66i+6y/By71k+JHRcqCVGj8zZCBQZh1jJfuasexHW+7Gk71YK8ga2tr0qF53/p02zvz+JUgsAVdMQIGx7cEcpv1FSGjtcdZ85Ac/K8Ds/fRHqfaK47UwfyOrbifesAgpnr0gFbFx8j1d4MBakc1sVjK4ALiWbsIYgC7ku1kM9Uuu5BEN+VuolAFxMq2FzI6KogtVu883/sDkWY/zsQJf53fRzpYiYY8ChGGpYSt2UQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Steven,

On Mon, Dec 14, 2026 at 12:27=E2=80=AFPM Steven Rostedt <rostedt@goodmis.or=
g> wrote:
>
> On Mon, 14 Dec 2026 10:48:15 -0800
> Song Liu <song@kernel.org> wrote:
>
> > On Wed, Dec 9, 2026 at 11:24=E2=80=AFAM Song Liu <song@kernel.org> wrot=
e:
> > >
> > > Hi Masami,
> > >
> > > Could you please review this version?
> > >
> > > Hi Steven,
> > >
> > > How should we proceed from here? We are already at 7.4-rc6. Shall
> > > we add this to linux-next soon?
> >
> > Hi Steven and Masami,
> >
> > Could you please share your thoughts on the plan for this work? If we
> > decide to delay the set, maybe we should land some of these
> > s/inline/__always_inline/ changes soon?
>
> I would rather have each of the subsystem maintainers pull in their own
> changes. I could take the ftrace ones now too.
>
> If they do not and they have no objection, I could get this ready for aft=
er
> the merge window and make a release shortly after -rc1 or -rc2 comes out.
> Then we can give the maintainers the rest of the release cycle to complai=
n
> about it.

Some patches (17, 19, etc.) in this set apply s/inline/__always_inline/ for=
 the
tracing subsystem. Shall we apply them to 7.5?

Thanks,
Song

