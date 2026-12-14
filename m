Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1C9B606A32E
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=zb4s9ZwD
Received: by kanga.kvack.org (Postfix)
	id B3B906B05B4; Mon, 14 Dec 2026 15:27:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B130C6B05B6; Mon, 14 Dec 2026 15:27:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A28426B05B8; Mon, 14 Dec 2026 15:27:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 87CB56B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:27:40 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0E4E5404F1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:27:40 +0000 (UTC)
X-FDA: 85543724280.24.21A66E5
Received: from relay.hostedemail.com (unirelay06 [10.200.18.69])
	by imf29.hostedemail.com (Postfix) with ESMTP id 127A712000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:27:37 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797280058;
	b=3/5m7uEZPUKRMbPWmsHwrF4M2/SzF1RvMNa+jO2oZU8WwexnjictGc/PmfdRQNce/6e6bD
	6ZZhDOf0GLj/Zj3SnC4onV7dhs8B+30AFeJWNZ0Si/44E01UX9VdaoaqZ5b20yAcnZizWx
	RtQFcDl9sFD5U4EgKUWR9wy+ONI02bg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797280058;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T/u6jg1z3iEKDHl0CsJ5KOldd8y+M6O8xZVD6qsLyzQ=;
	b=qIM0WEyP+tyZbp+viUsmNssH89zIeKrr490yqFl7w0YX9USjqWCWCdhI0qL54f3KSkz98O
	biwdS4qlmHn48Hdx14MeeaBZwuwEEEVNjYF9P5eluNMi2hN7CEJQu3UKZE0FEE6C3gqWYY
	vFSeRpMTYTayULF5lyPxSDABkt+tgmI=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	none
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D85B6A8DCB;
	Mon, 14 Dec 2026 20:27:32 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id 3D67F1B;
	Mon, 14 Dec 2026 20:27:10 +0000 (UTC)
Date: Mon, 14 Dec 2026 15:27:08 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-arch@vger.kernel.org, live-patching@vger.kernel.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav
 Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter
 Anvin" <hpa@zytor.com>, x86@kernel.org, Juergen Gross <jgross@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 bpf@vger.kernel.org, "Paul E. McKenney" <paulmck@kernel.org>, Frederic
 Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, Tejun Heo
 <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon
 <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Catalin Marinas
 <catalin.marinas@arm.com>, linux-arm-kernel@lists.infradead.org, Madhavan
 Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>,
 Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>,
 linuxppc-dev@lists.ozlabs.org, Huacai Chen <chenhuacai@kernel.org>, WANG
 Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, Russell King
 <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>,
 Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz
 <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, Arnd Bergmann
 <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org,
 Michal Simek <monstr@monstr.eu>, "James E.J. Bottomley"
 <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>,
 linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, Chris Zankel
 <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, David Hildenbrand
 <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, Anup
 Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
Message-ID: <20261214152708.56270e66@gandalf.local.home>
In-Reply-To: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
References: <20261208212023.2149318-1-song@kernel.org>
	<CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
	<CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19r8n2jPt165Omq+sxdDy939uDdbY8PB/Q=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=T/u6jg1z3iEKDHl0CsJ5KOldd8y+M6O8xZVD6qsLyzQ=; b=zb4s9ZwDoK1mfG05JX/BjK9KsAM2Gz5DTl+DCvCfioXLS5CC70l8gdSkCzWu4Ji0b5jGv6c5KT1RcaWP+olEebyKIj//IZ5iuaXiUv2NebC85D+fl8/HqAKU37kCjplD5yrv47ZvULz5jVR97YLkC5DxUoanAZqlrKUlq179aWU=
X-HE-Meta: U2FsdGVkX1/x95XFJNRrt6GluZTjKEs+1NIfpmeYlx4VRJ+Oy728YxsWOcFMSOYkAsJ1A1dvClNwRpWtGEdDIF7iEnX53sm5xMqn11u9faDuOd28VeTOE0EsYwAA54ucWApOG0qY8OI2qhlGEtOIA4Ieoa4pkg0lzr5r9QohM0xqQHcQiEuccChfU6hivzvPt7qRLRmf6RmOtvwm4yXZtbUGC8y4ulSOiUVseK887ACRLj0WZA5TkkRMZBQgLYHMsltTu9N8HJWveARhhG/Lb2qr46+9oxqPacGXsSfCT9fekqLhA/0aG/IbG47Fi/Vit+ZVQb4aOeqlnpJTk5RxCVMIMd+NINKC
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 127A712000E
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: ghauert6e41nppt185k1fbdkw5cri8h5
X-HE-Tag-Orig: 1797280030-478856
X-HE-Tag: 1797280057-130630
X-HE-Meta: U2FsdGVkX18IVskLHJSmg+MCbcYdQLT6GdCC7fSMwFrc5jDAdqzwbd8LW52/jfx4g6NayAVAeCAh86ywXM0vCMxemOoBMXF5zgOt3OYXmU3z6vtB+ptgS8+NMFKN3qEWRkblYHWvmFF7KSeWzS5ULkVfbb3Az99PGB0ipwEkdVR57UdfsCBPlFw2aJdI6pq0/CMJgSiyMw92xYyUSl86KUZxnf4sHdEcyPz80q3Vl4YSNn9kPRMWpPqsv5wta59iyty1uW0NuANzLyXp5x3z0me5kGlNJkbPvrTBJUR8kDpu8mnfUu7ClEJ3IvtQPuws+RYnrfbGyW0uxPaj1L7shUEunL13UtNxBA1aCqkbIB8GLJuT/gBTbSrDPOeMA9Se2BmmjW61hDs04cQG8yfiwD9IKaFI4S1HevktRtVWThwtukhBSpu3bf/tKEL2dXX2Ar7i59p/qms9nOuxj2/t9YuZ/WWd9m0kYsdugmn3J16EUPpw0NIICBBzaCgEn/kT3lWh8a2Q/tOo7ngG7xwnoZ7nfw4ruIVoT1jMxOXfvihnEE9m4C/icFA98ZYS/b87i9ZNsEsyHBima/QbVoJvsAjkNSzwT05mXAvtQMSLU89GldCblLPHjFK4ouLaynGo7uvsvRWomsPX5Z62pKM0XRbgEnBsq/Z54lbL7nHN4MXwgiyTH2El7AroO9zzy7+VOsChmbx0sNURZ9QqqLd3/oJ8PIoJKmr2XhVeYzKNRgCZoxwsdpiKU1YQjqTGIrQx2/8qoGMFdtl9a3LlR4K9WJn63TA0lNCE3pD76fne8cE1BTNALlk/dpcqyxtn43bX+X+Gxx37Y/e3iOwi2gDy7Rjs+HGkDgrNptRxrvWQuVjEx3XCGN053+zec8F1FvGQv3rWVub76LR4CX5TbWlt47Znc4OJrYP79GjchAs6av9KwH4HhuQ7xOKBnrVEuqZN41Ml8sLamn3y8QD7VGf
 dAin0aRU
 +zNIrHsE93qBGoVV+rNiRUp/plPXPanVEODtT0Q2i34GydOynD1O8BGzslZii7BFfKzCiieUKAj6f4P0AxCPOQ+5iKkkZc7o+M3CrxPmqepKNk61b+Ezcz8nfli9zWimUdGbX0mNMzksIUOr6lpE1SaGTJKqRO731+RcSwmbFleqyqxNnR2o+pARyV9MA3BJbqVHrgt+MtVGH6fU6P56Qqg4OXa1QrRzZx35Q
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 10:48:15 -0800
Song Liu <song@kernel.org> wrote:

> On Wed, Dec 9, 2026 at 11:24=E2=80=AFAM Song Liu <song@kernel.org> wrote:
> >
> > Hi Masami,
> >
> > Could you please review this version?
> >
> > Hi Steven,
> >
> > How should we proceed from here? We are already at 7.4-rc6. Shall
> > we add this to linux-next soon? =20
>=20
> Hi Steven and Masami,
>=20
> Could you please share your thoughts on the plan for this work? If we
> decide to delay the set, maybe we should land some of these
> s/inline/__always_inline/ changes soon?

I would rather have each of the subsystem maintainers pull in their own
changes. I could take the ftrace ones now too.

If they do not and they have no objection, I could get this ready for after
the merge window and make a release shortly after -rc1 or -rc2 comes out.
Then we can give the maintainers the rest of the release cycle to complain
about it.

-- Steve


