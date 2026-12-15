Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E655D606A684
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 00:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMcGMzR2
Received: by kanga.kvack.org (Postfix)
	id E39C26B05B1; Mon, 14 Dec 2026 19:41:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E0A8C6B05B4; Mon, 14 Dec 2026 19:41:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D20F36B05B5; Mon, 14 Dec 2026 19:41:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A7E8E6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:41:02 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BB5CE1C3ED1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:41:01 +0000 (UTC)
X-FDA: 85544362722.08.CADEDDD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id CD6E91C0012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:40:59 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mMcGMzR2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of song@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=song@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797295259;
	b=zQnTUkpnRaHBTXcTSorzTwQ2FC5vetcpB+o+ZpYF1o8E02/qgC8v8eYmz4os/nt9wzBZ5z
	ijGgCWF7x7/n3jxbakUUjz9w72zFyqB7JWjJrtNj8iDZm6IMNgeVxqu9zIBXR30Uht4vq9
	YCI/J1RCAGw8UwLEEZImuxmXvkSObK4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797295259;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WqOdyocQjKh9fDMO9nA781EbXTEH/YfBlU2+vCMuZqs=;
	b=AAfJNAGr1HtuMCd9DhDgmZ5M45atacz6I4UQbMO7Q5dUdEr7RP4RD1Isv3QE7aXEkNAuWO
	ydM4uXxNP5SasNL8UqPlbGlICVQQ+8GzzRaxv/X31YA7HWR2IN3AiwEvI0RlMWbJjQmYWN
	yn+xKZLmnx5xsZA9IjifdyJfQMNEOmk=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mMcGMzR2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of song@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=song@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 008CE6238C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:40:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A269D1F0157D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295258;
	bh=WqOdyocQjKh9fDMO9nA781EbXTEH/YfBlU2+vCMuZqs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mMcGMzR2JI9051xJoaW5MnXBVidqN3EiuNmWkKok7aIxJYDMNg9ygGqLInH+09zH8
	 Jw8JkrCuoB8s7edX4z3RlZBKWRkJ65z0UrMQVlKSVbmfy/F5kd8F9CODCsd0v3xeF8
	 Fv3Cc3x0l3sH3lskrS49VnxYfsDUi08UeYB91b0557OECzFCxk5O1irD7WZSM3dU8E
	 vL7vfWbuBBbh1zcZ+Xw/Je4YwUnMPl7iXil6mgZGeowCbzXzwwHdBKoBmeSkaohuIR
	 y64sTsTx4s5GDbkuSH2k5L6gT+GoOhdeXVVOAIU1kWKCRMkPcVqnEEArvqS8h1K7J6
	 2XD8pH77Zkf1Q==
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-945e6d9ceeaso20421685a.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:40:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFvvEGkYu0YlrbrpSAWVXKzazs87rGugyosqpjuiyCRioFaUlLO3PAzvT/40QF9zb5UXbkeEcTNgQ==@kvack.org
X-Gm-Message-State: APuU4Z/W7mCD4aokaVuqiLPromg8FlcC788A3kvg63Qwn2Gmbpj88jb+
	z5anaw4BYv8h4ulXUxNcepVBy+g0JYb7ZkEgaiCQut8ACEdusd/9SA0stg+oTD5zPK/U2OJC193
	lRpE33xvMHYi7jPZ0H3FT3Q4McktyoYA=
X-Received: by 2002:a05:620a:44d4:b0:949:bcc0:d05c with SMTP id
 af79cd13be357-94caea9f512mr105055085a.51.1797295257144; Mon, 14 Dec 2026
 16:40:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
 <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com> <20261214152708.56270e66@gandalf.local.home>
In-Reply-To: <20261214152708.56270e66@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 16:40:45 -0800
X-Gmail-Original-Message-ID: <CAPhsuW7txohrcxJchv4SR6Kioy=s13=4XBi37+9e3Jnsnif2Ag@mail.gmail.com>
X-Gm-Features: Aa3M54rbNiZCEQQQaUMllq_CYC6ksXeJZkoH3G58Izpif5TFpS3kc3YktOCgX3I
Message-ID: <CAPhsuW7txohrcxJchv4SR6Kioy=s13=4XBi37+9e3Jnsnif2Ag@mail.gmail.com>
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
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: z1h6hoaj9hkrx8cafezhk1fdqo18e3r7
X-Rspamd-Queue-Id: CD6E91C0012
X-HE-Tag: 1797295259-13957
X-HE-Meta: U2FsdGVkX19roDTB92mGJY5aWmCEsg9H3aEyRLerTNKwzx5M0KfyxuK3azCjOmkpmzGljb0SAft8OC4GXG9R9wrkXhhIoqwTZ/QDqbSa04qW5geQggDqtgXYN/BCyvOcPJOKKvYbxkwxWcRyOI1NQuFJbJzMWwz3F3P21JKo3UT+9mt2ZePuj9kPqxKup7DdYaY4Cr9zPGDVMuvjB0C/xEs2S3/WPOK1heZzmjTP76xK6Wbx1dpIDPhVv5oCmAWkPQ7vMXt2PCEFIcxJ4WTx5nGHdumkcojot0gOgaRD1ibWrCjboL+c1XEmL4/i82EhbXs0oL4fRDgOmESH3eVWSNKCjIzI9VBbxScGi0AAhVZ+BkfHZ6nj/EKio+3WLeUvsedXjZJxpTPg11RugK6JCo3XmRaVipmf11+xn89o+njCmk2i8yDQpj08UjvPe82fPPy0i+qrM0qFGpY+rhLgSkxrsiZuOdIbvaT3Pgb3KVckFJS248sVY1nUY3xPZNkpQSQpq9Y6b105c2y+TfJY+y5b3jvISChY9lk4Kpfv+mwJ078aCyqU2L7vuB511nvJbbDqSxZ3l+QCeSSOycfOrT6isZEV1fRCl7dF6fbW9Ca1C9106esqTPPXE+wdvyeVregmsFUrAOSyP0xhcol+Y/V5ted9nI4CrWCPQ52Z5FeCU2OuOVI4t6NNX1++bpD57EkqEveqoPnfw5NmV1FsHD+9gEhr2WwrWK50aXiinyUU047Fuzr9N5AB+N5b8YHETY4r5dMCDZoGWrlG3tY8aBlx0e6RUBkVlTUvRLwOLJEFy3/U9whNH0hQAx30dYd/4aTwZkoO7Vv3XLHR5L+UKSpSP7o2kghdUoHXsDMOamuWUUecyc1lK+VJFaCJXtGvgtnH6HSKuNzYsMN17qRuQp8F7otJ8hrD07EparVcszLVFKWCXtCrKq/jKT710fmnZ6arjnY6FQYRB8D+w3M
 2TNgegVG
 w3ikuirgA6Ca9yYmPin9rBtAx/+Tl5G9A433ozrlcVtOY2Lgpm8TuPDciS/2Cyu60Bx8w9Xycj7acuuLzkb5a3yyaHNhnp7FixPY9CjbF7UzE8sJ3onogl9H9/Gau1w5esCZzkMB4UgK+fOzhtNg3A9pVrul7ZZC0C4Sj6glS/jXeRb9IIze9lYd4ncDYqWmBOA1FVt8WzKUcf3eQ/oLotN1xsn6S6Grkm5KVGTTFsIcYf9QgeFTtMRAL6XfXZNcluK3HhOiXpUziHLOO5K8lgVzo+67OgyY5/DmDse2qIyrwaUTSuWqfESbmf2/GeClK+c+DJA8yWJrKtLCGlg3mqcYTRlwIru3vm9vfL6lOq78yxOdtqX2XEgvphzTsZmpgLhBEeFzFsoA1C64QrTm4kSeM8Ti2GWUadc/tx9MzfMJuu8sh3Uc19UYmFE1+gD+LRfpr2I34PNATYlNyFS45DBYlAnkiUkMNEQAUxIloVBBZMYYESLB96X9P/1YHds8uHt6ggQfO9PpA/sU/9dd+pSKNeE1BiGCE9DnprYk6ATXB05ZofnJ/CPRtJnB+nEYkKjvV8n0a9avoOHw7IObCuK/ETTygnKKWOXfPfQIwqPn1XXTCC4PMOL8SBmFZUQpQAWg6qd+Bn3rIi0xbyWyuwuP8zj2kBmuXCBjZ2LUcFwY6yMbanqG143wzKHYSVBoplAc7yNab8PwazojyDdEn82h4+g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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

Sounds good. Let's try to land some changes via subsystem trees.

Thanks,
Song

