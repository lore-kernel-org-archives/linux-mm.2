Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE517606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 00:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAyLD7F0
Received: by kanga.kvack.org (Postfix)
	id 224016B09C7; Thu, 10 Dec 2026 19:33:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1FC5C6B09C9; Thu, 10 Dec 2026 19:33:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 111F16B09CA; Thu, 10 Dec 2026 19:33:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CD0F86B09C7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:33:25 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3BA60A84B3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:33:25 +0000 (UTC)
X-FDA: 85529828370.01.AF3507F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 9A695180016
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:33:23 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NAyLD7F0;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796949203;
	b=nwe612yqx//xX71pLjBOVbbQjqAupjGnuMSXmTputtQtX0g7WYFC4C8Jj3KsjdcM6JPZVi
	jOPqmhVsM/hqQmJcZgWb39QOCOtwhiBqzM0nwZGZQw3w2hYFn1LGyLWDpMRy51q2pWOXC3
	40E/4GKLy/oEh3A8MGqXUZc++G/Y/cQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796949203;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8lr2YRgAqPF5FFPYys32aKJcTyZE+FVs7R4f9ja8Qqs=;
	b=rd1aYa4WukZNK2JGX2QM63gllk3Bn1LxJP8G5xYoS3Glq3fszy23VeQK//kdXJqB9la7X6
	KAZGAHltYPZ3YuO5zBwTB6Z9//dQpyK53UnESfixc/vCy3ADNYjYAgy3aHNTu+Wl3UPM2y
	0OflU0+0ft0yiP1U8n82UuuxKfsMmm4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NAyLD7F0;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0C0A760DF7;
	Fri, 11 Dec 2026 00:33:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E9891F0092B;
	Fri, 11 Dec 2026 00:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796949202;
	bh=8lr2YRgAqPF5FFPYys32aKJcTyZE+FVs7R4f9ja8Qqs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NAyLD7F0pG47aTsSmdiivmzM6FzZVZzTy50nLgRWt4Fz1vWnKCyTu/YFpI2pUKHcn
	 kF1lXOWU9Qz6DivJ+poHfTX3B+O0GLn1q0wOMTzfD5YbYPz7Ukmm/kt2v3DVHqAk2V
	 OA0B3i7dSW2vQRmgysOa7RqIC2UEOTQvwRzb4k2iCYMOoIDOkKj9qEqu8maaFq5Zcy
	 0aiJ/gAsJeoOjVwyg5jp+IZQQS+L/1XcvujoK04K2Oo9FU+SkLih2aafEMIiIRZE3q
	 P2E1hVdm5Fqzj7jEYb6oKGmYjDNQZorLv5JMfQtf0o+ef4VMdJp4T+6Ex2MReFgYoX
	 mf4RK9Mv3s3PQ==
Message-ID: <sashiko-outbox-262254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot
 parameter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Andrew Morton" <akpm@linux-foundation.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Lorenzo Stoakes" <ljs@kernel.org>
Cc: "Jeff Xu" <jeffxu@google.com>, "David Hildenbrand" <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Jann Horn" <jannh@google.com>, "Pedro Falcato" <pfalcato@suse.de>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Kees Cook" <kees@kernel.org>, "Andrey Vagin" <avagin@gmail.com>, "Alexander
 Mikhalitsyn" <alexander@mihalicyn.com>, "Shuah Khan" <shuah@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Jiri Olsa" <jolsa@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, "Andy Lutomirski" <luto@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Huacai Chen" <chenhuacai@kernel.org>, "WANG
 Xuerui" <kernel@xen0n.name>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Sven Schnelle" <svens@linux.ibm.com>, "Vincenzo
 Frascino" <vincenzo.frascino@arm.com>, "Paul Moore" <paul@paul-moore.com>, "James
 Morris" <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Randy Dunlap" <rdunlap@infradead.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, linux-s390@vger.kernel.org, kernel-team@meta.com, "Jiri
 Olsa" <olsajiri@gmail.com>
In-Reply-To: <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 00:33:19 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9A695180016
X-Stat-Signature: 6gesqk1aryfhdnmegmbnpxyzjtfh9std
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796949203-660895
X-HE-Meta: U2FsdGVkX1/mHLvZ4K7eQp8x+S9k2gZjTGSckw9t2b8pneQ6GaUrFATWpsYxtnMqULFbqfV10hdnXMXcfnkKs1NtM9KsjdV2nIfgfy0rWZFBx8EqwX6kMxtMdB/NP4HjwEq3JqmTel1O6y3CFro5KdprTkAfXhjmj2tOJBY0rFQFJdJNh8ONyy/rgokvZMXFh+yPy/uKCcTBxfndmGCwkekIOpMI0Vl3JJZZ1MF4sm9oXD9zMZ3elrIc3ti81XLQiMRUlkmoe51PNeiEIUXQiQKCdtDCoWZcnUTqvTM+HqwbU001tP6jfeqz7TMu3iJDtVezK6ubBtegxTvtiG6u7R0s33bdr6xzJpkD+YgFk7UGVhkZzrXcGpUAx0/j5q8skq5zjptIqQ0xBTcqyb9Qv9V6dEvyvPMG4UQk7c98eamZbmKNh28fTzS3AF4IkUlHplFqcTJG145S/hJNzK8KjutkwNHr9Cg5R31eU0rAXEZeMM6Oy8a94/GxKD1YuzCxBeSrlZvaOfaGTBO+7SqDgDPmyEUIG+9DFAe1Jrg5AIHUopmL1spBGkkR/1XdfICor/VHBcyvINDmyeq9JayU7nbnULIiXrd+1Scv+dg0dG2EI1er13p4MJ7XZ40uymzYRplfd82/ll5UZ/E9kzob6+WZMrNn/+EH2T9by5FMccXNaOne8SZmskuFRFlZSKIh/qyRzGCEAJPZkGQtkB9o3qZ3xdilDUuRAKxBZKgnBfR3PERoQC6HinRZ+juSQTW4eclE4oZVYCI6rxRkDBSV2KFk69YrxuGXkY1enS8IC7kWnBaCoJwTpAlmZcXXp2V7HG07/jDwoFHS0IscZKCNF7ggKMTTtfs8uKs97e/n1SXxfghrNJrcBDnYKh3aRZiYqeiqubzMsjbFKcqdJlJ618cw2SdseVaavL5CX3jfyE9NW7L0AsfS2PM5uQIiqulc8ePr8rFIjtwMmriAWCb
 SNmtEFbb
 pinoQzoE1Z4N1giPw7HpOXET37A45D2DxHDVc1uDAq9KEkxnS3xKAwNApg6Cvo9Va7Kkfdf2+K9RaamyPbAizz7rl62eCXPIzU1rDJcOK2xDPoRxfZNOjq1Hcx7+jKvP0QU47NHiyI/x1VIM2kJQsgE4cEYkhG7L8l7Asf854dYm2N8FKZZHMCURifelROxycQS95XhDv/UmmsLKYT9/g9xl1QY/xuy1Wl02n2mwFYcmGSNCRvx/tYmh1436FFvdFzqFd7OxHu8HPuOe+MNMui0w6JbIdWepxfUYZHxeN0XOCyK2aLPL/y0r8WVxSh5E6cyuOoWf5WjE01xo7NbK1yivTY65MIWR2sIQ8OAKb6Jl3xnN7WMzZPj8/h17fDgT121+yNo/fzsYM7+od+Gkz9wZ637Y/HjgjD4/EKeA76SK7/z8ViA/SfeY2wRSh/c8VxVb4V+uKjzCXzWtNgtkk/4dfK/EmaMfTigMMTJO0nlxXfMrQ9FP4qMLbhatBNjE+eSB8QUY2i288BWmJUGOAaIp+CPYD+Vb6pB8cDjYGgNqgxf0Ums4EpFFItzoupEflD5H7QoqlC/koyT7lxskJC/Jl/I/v8cy/b/PyTP41TfeTKu+WFb73cKIBfgZ5HjrLtR1WvYOj3GdiIhWdsaWMRYJWm2fIIfnvg+g5eQ8wjqoPDXUeLI52PsZRRuuVGogKyg7tLsOKOa52tg8tmmu52sQZtXCslt+fwXeHZgRh2xMP7GrjMsDEcLN8fPis6mn9J5mway0Qe0SEIT/mndCO0jJUjsPySDahe1Z8kzaAFTtoRcCRqJ1JEO94j5aJs5WuGvDjd+ij+9fdfcWk4e90AvEnclqjpxZ5TBkKmRpk4ud4w2+l9Jc0zsm81A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: config MSEAL_SYSTEM_MAPPINGS not moved to mm/Kconfig as
  requested
--

commit 2a2cff167022c4cdb16d140223d77ee42eac70f3
Author: Chris Down <chris@chrisdown.name>

mm/mseal: add no_mseal_sys_mappings boot parameter

This commit adds the no_mseal_sys_mappings early boot parameter to disable
sealing of system mappings at boot time when CONFIG_MSEAL_SYSTEM_MAPPINGS
is enabled, and drops the !CHECKPOINT_RESTORE Kconfig dependency.

Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html [0]

> diff --git a/security/Kconfig b/security/Kconfig
> index a773985726a39..3af1b94665fbb 100644
> --- a/security/Kconfig
> +++ b/security/Kconfig
> @@ -53,7 +53,6 @@ config MSEAL_SYSTEM_MAPPINGS
>  	bool "mseal system mappings"
>  	depends on 64BIT
>  	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
> -	depends on !CHECKPOINT_RESTORE

[Severity: Low]
As reported by Lorenzo Stoakes (ARM) on v1 [1], should config
MSEAL_SYSTEM_MAPPINGS be moved out of security/Kconfig and into mm/Kconfig?
Leaving it under security/ routes future changes to this option, such as
altering its dependencies or default value, to the security subsystem
maintainers instead of the memory management maintainers.

[1] https://lore.kernel.org/r/auCxjbvY3qPv1sV6@gremlin

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796862702.gi=
t.chris@chrisdown.name?part=3D4

