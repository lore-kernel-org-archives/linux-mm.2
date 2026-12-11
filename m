Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2EE2606A330
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oeiclO6Q
Received: by kanga.kvack.org (Postfix)
	id 0A41F6B072A; Fri, 11 Dec 2026 09:12:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 055016B072B; Fri, 11 Dec 2026 09:12:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E862E6B072C; Fri, 11 Dec 2026 09:12:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C70496B072A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:12:29 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5F1231608DB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:12:29 +0000 (UTC)
X-FDA: 85531892418.09.5E260F3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id B228C80018
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:12:27 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oeiclO6Q;
	spf=pass (imf02.hostedemail.com: domain of broonie@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=broonie@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796998347;
	b=ZzE8dxfS2IAxgH8OyEkCBq8Y9v1m/QD75/Gz+Fgp6iT1qNYe1GEnNAQPCNJGWQImPTVIQr
	9puELKC6s/4yQu98+cye0J1lDrwoyEd14ji9ZPZ0+NiELNbBbEuxQMNwI+xuhU9UmxtayL
	fzTPlNQh6a5yeff5MnD/TAzjSE1V7NQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796998347;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uwCrUALOW2gSHAoJ783Gdfvvo6GeWkTX/Fd2vCC/nyo=;
	b=0TrpfSFnyyZFC9fVHX0dn0waAR1qZCgHqmtYEVtBV/i3XcopRbGPRX/XRpW6FwWitDpRQ/
	lqHA168IVUwBPuWXYcCkvplFEcz0YDffuIPmYJBs/kW3Psi2su99SU5IHEgykvc2GWw2oC
	cBGvLxgb1w6p4UsZN5PTGiKTtEceez4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oeiclO6Q;
	spf=pass (imf02.hostedemail.com: domain of broonie@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=broonie@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C26943B57;
	Fri, 11 Dec 2026 14:12:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 711A11F0092B;
	Fri, 11 Dec 2026 14:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998346;
	bh=uwCrUALOW2gSHAoJ783Gdfvvo6GeWkTX/Fd2vCC/nyo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oeiclO6QtwZ2SGH1jR0wtrST36RF2iqZ8xBal4y2P7bYD3AzdqHu6O47/umZAFRO/
	 2T5+xIHpQ0l6GjzpzM/HQuN01LwW2XGaVzoLSimpYp51G76ZDbIX45It7is2hU4vpt
	 oLGfTG0iwB3aKwzcButflZV+mtAJUq6lLnp9rrE3sobgTURN0luS66KIoWZ6ccHH05
	 OEjiv5nxgyD2TEAyL0v+Uifd1MSXGvFzJPuLaXY+PKeSxZqSN4wiYUPEzlQO0Bud/F
	 pAJ4VEyfdR+ankpi8DHBz+OuCyys31VHpukF/7Ce/gHkmEM+vJHQWek60Iz/zYRhB7
	 LwCtQoc4fDIjQ==
Date: Fri, 11 Dec 2026 14:12:12 +0000
From: Mark Brown <broonie@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Steven Rostedt <rostedt@goodmis.org>, Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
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
Message-ID: <64fb6b77-54c3-4b2e-a662-8aae28996e31@sirena.org.uk>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
 <20261210092313.78d1a4a0@gandalf.local.home>
 <20261211041659.GIaxt5O1ddU36UjoUz@fat_crate.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="4qABrX7afTOc4xD7"
Content-Disposition: inline
In-Reply-To: <20261211041659.GIaxt5O1ddU36UjoUz@fat_crate.local>
X-Cookie: Never trust an operating system.
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B228C80018
X-Stat-Signature: 8k7o8tw6m6qjxysjdjr751onnnkf1p15
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796998347-783131
X-HE-Meta: U2FsdGVkX19jo22BLtGOplxxdJp3hmTRtdkSpRLXPVnOuqV5UhflB5XI4LfPnSClX/Vot/bfHlqwdf+pFN6yYewqFD/d48utjG78NcW/tCmXhaA0Iivg8BlkytEBXl2AQXhUZe1J9EaJlldutlVTlM94YwE2zlY/SFyUIX3Joq11rwxY97iA49/XJOXgzUee6Ao5krmnZoKnniag6CTizKzjchSwQAmurQDkrU/d1UQCKDutR9HPQ7pTMQ16hgjjSilcry0mKtBXBol/p8y4y8/tlMzffaUkzMAQiEN31Z/6LBOrjWZVCONz+LKlf7I57Fx32UNIDZpFzo+tixhS2gGhALv2twRACVG+WJm4g5b3CZIxFRoyA3xqzHvQA4KtJE/O7fuZs22YyoVBrxJLI5K/RnWhi9brx7tL2XwNWab3VG10nFbcQbhLzgSfXo02S4GSffkRYAIUUrbrqk2aappPi5CK/djg/YpV21LKAmNC+N0F6aGwNnCok8qtzIGkjNtCY2oPh0awIeQIB/PbBLUpjzwGyEPYoUEKPtv7XJxweMv/FPo7FL0NiqjWD8CV6Ij23AbBSOjoThlBV1oS0CigokbKXKiAiyCs4n7M6/oazIJc/wIhiMP6648+HkKh9kCKD8cIs5FzHczWjdTJcSxCt8IvgPnVhdezzDNTdNv5zUMQ4cZ+tSz4rD9uIZPtCpYgRm1ZoQEEwV1GBBrSFIuNVJHbu2XJA9EKRD5HUaBq0oqljmFInmGUYaCRtxRQZCg3tl+g/PUtcI4TjsDMkUgLfFr2t6MpzFcvolfG/l6U5y0KP7T5fRxZAc7lcXaDa/1Nc9lfPV3dSsXpwRVbSAi1Lt6UDRhnT8GptlIy/LjnHYoq0CJhqKpsEnRK2AgGwZoYL2LqeTZ3NZO0+jsBqk4x6gW6HeDswA7Q5wmmGgxITosID/YsDD1TRwXyLrj1E96yhSR+7I1iiDS6IHI
 O+XW7sOD
 jIJhV9LYjeTUN4AOl5mS0nWA2pobcyExBVaidbNqtkhzs58DdVv0scZIrLdq56VG8oLYXo5jww/cXZ6ldjQn811JmHZNcf0BLM3xKuN490CcFmaKAXOWniVNw6ghBIMpYVR7Q68WBGIP4lrkwWDfTHxCP+cW7KFICbxMgo+loqkDe0gRN/SrsPy0Imcx8z7yrYnK7itsDd0O3zs45CkPtPtCvauchuZik5SinHc8MRS4TEWEnYhWEKYjUCcQu/d3odRZPGgqsTEi1pial5Ur9hMxXGyUUKeYNE3jdCkgTJhdbaMlddroy/DublHfevWh8XXBh8hE3CEanEV83Qm4m36zzx8ey9UBOD8Yy1iOX4Ker+rt9Dwjv7wqK0oY1btVzKoQv38M7hciaBSfkiv+t4+S1g+Z2YEkb3yetHSyRNc+gIqTWfQTj3P+3l3CWHmu+KqOuvvk0Xl5mxj+Dd8uiwNKJis3AGziNPH3qZIeyVbvkByww/zh9dWfaF+KZOAcQCg4axezIVc/UhUifOKYvKD91q7yZuWAx8BGU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--4qABrX7afTOc4xD7
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 08:16:59PM -0800, Borislav Petkov wrote:

> We have an internal Sashiko instance which lets people talk to it and do
> a back'n'forth with it until the patches are ready for human review. I'd =
like
> to have that for LKML too so that we don't need to pay attention to early
> submissions, where the silly stuff still needs cleaning up.

This probably varies with the typical contributor profile for each
subsystem but I do find we often need a design gate early on in the
process.  You see submitters wasting huge amounts of time polishing
something that's going in completely the wrong direction which is
frustrating for all concerned once there is actually human review. =20

I do also see issues with people spending time addressing bogus Sashiko
stuff, usually understandably so due to lack of familiarity with the
area in one way or another.  Sometimes it's issues in the "valid but
nobody cares" bucket (one case was polishing the UI on a debug tool like
it was and end user tool) and people get reasosnably frustrated.

--4qABrX7afTOc4xD7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscBLwACgkQJNaLcl1U
h9Bvmgf/dkfls9tthBHs1br4a6ElRo8mlI3F5X1lmycOgVTm0A+7wnhpLzMhdru3
c6sl9m+bU6cyRizxQOsExiJhqZun+vQos4vDkz6Orm+inBYJmPOsQt3RnxFV0P3W
sxLQ9a17NwFkdrQ67E5ZNx0cs91A03mXuRnEgeK5i2FaTt5C1/UhrcIJQr7EPcry
oUPoHf37H+UMOWCFBg+TLPcqWh+sL2VSwkM1sjfAWzakQl45IBgEUhg8P3nLQITn
2dFVof5Jss4CrjOVy9NCvn6YGwrtggvbrWN+fYTUJqTSEq9PaZ7S+wdKFPXgwnWG
1/pDHvR8MtjQLOGsBzEv0QVj4K3p2w==
=FMFO
-----END PGP SIGNATURE-----

--4qABrX7afTOc4xD7--

