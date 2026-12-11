Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFAD5606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 22:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJzcBafD
Received: by kanga.kvack.org (Postfix)
	id 8E4B96B05B2; Fri, 11 Dec 2026 17:53:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8952D6B05B3; Fri, 11 Dec 2026 17:53:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 784066B05B4; Fri, 11 Dec 2026 17:53:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 41FBC6B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:53:49 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 33BB01C453B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 22:53:47 +0000 (UTC)
X-FDA: 85533206094.27.FD77E1B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 735EE180003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 22:53:45 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GJzcBafD;
	spf=pass (imf16.hostedemail.com: domain of broonie@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=broonie@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797029625;
	b=r8E1PZ0AKJwR0e4kWcqZ9W6X+y6qxLuoVmmFv5rWyYUeqhP5Nzoj9tysgq+tXwYtnsQwIC
	Gxo0JgnFqO4TjZRg5qTDfIuGn7jDTVRl1S8/PuG5VhWR5D0jGeyd/bRFzAS+bn/3D0MlOH
	zJCFJ59NF7gvqVsYfg+sySt6w03fgtk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797029625;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DYe6zg1TdQqoEuwe1kxbgVD7IOjgscZG089KPPLehRw=;
	b=SjV2F59/gR2Bt3LRY3BtrEID/tcvlrpF1Ld+3RxShpDBabM+l+J+5EePwz1wMmOECcj6NE
	NC2Uf4PKNHhgXRA2sM2ZrRRq1mu+pukGsH8XbczCZONFmVlUuLopi51RXP2IBBnWx7ukGl
	2+B4eN2aBx5GkuVFoLygY+iyOxiM2l0=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GJzcBafD;
	spf=pass (imf16.hostedemail.com: domain of broonie@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=broonie@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6950441748;
	Fri, 11 Dec 2026 22:53:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08CD01F01563;
	Fri, 11 Dec 2026 22:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029624;
	bh=DYe6zg1TdQqoEuwe1kxbgVD7IOjgscZG089KPPLehRw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GJzcBafDwFduZgac8n3uT82UJVJXMtyBP7xnlShY3rx9BC4pOZXMdJ59t5Ln51oVW
	 WJ0mOXUeEfElygCuh3XSAGTPYfLBLXj0ijkwwyPzIyNxZ8HOt9tPsQlaYaimvYAxQB
	 AzQRF3Dd2elNP0RCYMREAVnQ/SeKydGmtPz+gf/NX/h20l/oHTz/OV9Q5/7XnBpW8B
	 ieGWPbUjB/3h65qcW7lZZgnUr9NURAgvV5DzYaE77Rv0MX1p/vTkD7iSuAHK/Z/x8/
	 e5ChHBwS3kwejAElwR1OzavH8EKWzAM5hu9pBslBNzQuY08utG9zcGoMcyk79Rx6ER
	 EZ5N/9IpBZtQg==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 2B77C3684110; Fri, 11 Dec 2026 18:35:05 +0000 (GMT)
Date: Fri, 11 Dec 2026 18:35:05 +0000
From: Mark Brown <broonie@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Borislav Petkov <bp@alien8.de>, Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <0922eeff-a41c-492a-bfd2-caceff807137@sirena.org.uk>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
 <20261210092313.78d1a4a0@gandalf.local.home>
 <axq_lF4hftlq50IK@gremlin>
 <20261211114524.5ce24fe2@gandalf.local.home>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="+tBbrTcMajPGfh+F"
Content-Disposition: inline
In-Reply-To: <20261211114524.5ce24fe2@gandalf.local.home>
X-Cookie: A watched clock never boils.
X-Stat-Signature: hz9zbj666k1osgty86tyjrw418nmox13
X-Rspam-User:
X-Rspamd-Queue-Id: 735EE180003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797029625-512017
X-HE-Meta: U2FsdGVkX18rUNvVtIpRNqGjD/gj6lbyFCiK470xA+uHDgovblH5iFUJoILoPEFwBSvo6zw517MAgZaROrX6ax+MGE5Gwd8QTSkpe+HsHkvt0+3KfD3pMtRfts6tFemh7B7so6pwVSifNBUKY1F67rQ++hOeRA4CkZhQK61KPpAHuDwj+LtrynfigpebGi3DMdtENg/+8SiXy5Mr7e8TELPK0p/dbRbyuHNsSO8av38/App8oeYq+wBFVWXFW9Ni3APaLDST3142jZS/9OrCuuGclbmaQl675ROjUVFiLZjuQY112A2+dnwOv1ip8mPPfDxZ1kgA3dttDOMIoBgdjtg9bwsSISwbaEQ/aJb+igBHCpXsnwvIxduzq+/bmyNH6KrlUX1fccS7CipuvnODvqlzWs2n9sFGp4ybstCqQZE2yK6Mut07c7UNk5jecw8HNN7T1fXch2hf7MZVmO22Pc1XAFd6VFXynqK5sq3tGfGrLYbaqK6f54No9u5gyiExZU7EcfS5cfSQLoPaxmPGOO/FIZGGbbnZELBwhIZwR7nbDYb1V91XbApFx8wblgl/RPLHYGVuduK69mJbmHCoNZqoBg/8jZibKBL6i2f5s/U0JF/JensMtpeTokBaSj299JhiJL6Yr5XtMQDDf5VRigp9ShR5omYJY5aLHphav4Ka/Zx+PUCLMzvMZQ1cEAV++rRnPBTNeDk8/AQtwZ66EmRv30CJN3bNdJ/Qr2fMN1x8n2pyFbUUSPmgqc/pzPQTJxaXw/vLxagmX0/rDPrnG52MBR1n3ktjolGj3kjd68SKERSBp67QvJ7aRMDkxHTkZnKCoB4mrhxNLe0XHdBtUxSNrUsCjcGjVKqHAI44omaGUMTy9GuLes7ZpHo9KyjBgJxPMNW5cPqH40CGqaST9s66Y3A25Q1ZP88dXLv9DEtc3cIRI9+eJpLIkMVNR9i8aEmw1dMkfsl2Wm2oBS3
 et9J1ypl
 JCg3otfd0xradti6EiQxx+YIhQ0wbyWYp8HK85sGYjI2qXJDmDkFLFIc+hFQn19tSUURyuGxWJfLruTacoAaknnNSyLLt11y+z+J1rmYnGyASNYsltDUuz76P2WW2V9L9LOxA7larsjftpXGoFBYHpKICArtP9ynZhcTX6YruVirIkQ5i1XB8I4wBq+Jj2fn1B4RYJqOIZM7wZbLx4RFwapxEInWefY/TaUumUqjk9f8EIb77OAgQFCUu+Gsjw5GknxuWOv8scUcftUiV7Te/Lrrog2yXHdK5qlrOGsCnFuskQ60R5CfUF15eVY2bUpKn83qxKGdij9InF3AxJwUlf1oZqW776iM4KRpsbsKUBnzYEIXmXkLfITJ8hl1johwyS43FZXc1gWmeTeX2PJ6//YroL86FazYjvrqBE0P9B7T9f9mdvCQ8gBmLi9mTI3pQoiz3ckMsn/vRXt3SM7pz1BeOHzFK4Hmhj75FC3tiAw+9ZVKm614FtIwU3yYkh/DxtX7jYBxtgt2To2hUP41p6LxEAno46yuN0tmRAnvUeyuXPHIazyiQc3jEgBYp68/KJFCL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--+tBbrTcMajPGfh+F
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 11:45:24AM -0500, Steven Rostedt wrote:
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> > I mean I'm glad that works for you, as above absolutely the complete opposite in
> > my experience.

> > You end up with MORE to review, MORE volume, and I find the people are more
> > difficult to deal with because they just respan 7 times (or more likely
> > their LLM did) for sashiko.

> I also use patchwork, and only look at patches that are in patchwork. I
> ignore most the stuff in my INBOX. This makes it really nice for those that
> send you 10 different versions in one day, because patchwork only shows you
> the last version. All the other ones are marked "Superseded". You can look
> at them if you want, but by default, they are hidden.

I'm doing a similar thing with b4, IME that works a lot of the time but
over the broad base of submitters doing weird or unusual things you
inevitably get a bunch of things where new versions don't get identified
as new revisions of an existing thing.  The failure mode with b4 is a
bit worse here in that you have to manually track things so you do have
to pay attention on the way in (but equally thanks to the subsystems I
maintain I get CCed on a fairly large volume of things that are of no
relevance to me so the initial triage is helpful).

> > My inbox is already a disaster and I dropped all my reviewerships over this
> > AI flood (I simply don't have the bandwidth or sanity for that), and yet
> > there is more and more.

> Hence why I use patchwork. I tell people, if they don't Cc'
> linux-trace-kernel, it doesn't exist for me. Now for the patches that don't
> go there, I still have my internal patchwork that reads my INBOX and it too
> only shows me the last version.

The volume is a real issue no matter what.

> > I would suggest listening to those of us who've been dealing with this for
> > months and months and are somewhat at the end of our tether with it.

> > And again, I'm glad that somehow works for you, but all my experience of
> > this is the complete, diametric opposite.

> Perhaps its the tooling you are using. I've given up using my INBOX as a
> patch receiver long ago. I'll still go through it and reply, but I skip a
> lot unless I know the person sending the email. Which is why it hasn't
> bothered me. Yeah, it's annoying going away from your desk and coming back
> with over a 100 email patches. But I use claws-mail which has a quick
> keyboard shortcut to select a thread as "read" and I move on. I'm told mutt
> has similar features.

Part of the trouble is that if you're working with a popular subsystem
(in my case mainly due to lots of driver code, in Lorenzo's case I think
more an area where people have plenty of exciting new ideas) the volume
of things that are sensibly directed is just very high.  Even after
dedupling I can see 50 new serieses over a weekend that actually need
some attention, a lot of those are just simple standalone patches so
relatively easy to handle but still.

> > The human pass is critical, a human brain is critical.

> > 	AI + SKEPTICAL expert = force multiplier.
> > 	AI + anything else = complete f-ing disaster.

> > I deal day-to-day with this crap, banging my head against the wall
> > wondering why I'm having to put up with it.

> Unfortunately because it's here to stay. We need to come up with ways to
> handle it. Banning it will only postpone the inevitable.

I imagine at some point people will notice the econonics of the
situation which is likely to help a bunch here.

--+tBbrTcMajPGfh+F
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCaxxCUQAKCRAv73Ows9A4
iQSTAQCzskLAYedoDLmKf+DuEEfuXsmk+ir0TEDWwne1Ywr/zgD/ddio46/XbZdV
bmNy363UVCNgoQSq8ZPwar5Kn73VbwU=
=OZe+
-----END PGP SIGNATURE-----

--+tBbrTcMajPGfh+F--

