Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EAA8E606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 00:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef4Nlw1O
Received: by kanga.kvack.org (Postfix)
	id 3D29A6B09C5; Thu, 10 Dec 2026 19:33:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3835C6B09C7; Thu, 10 Dec 2026 19:33:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 272FC6B09C8; Thu, 10 Dec 2026 19:33:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E03256B09C5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:33:22 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0C1A780902
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:33:22 +0000 (UTC)
X-FDA: 85529828244.08.D56D4A9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 64BE41A001A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:33:20 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ef4Nlw1O;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796949200;
	b=Y4lRZiO8MiPHCjRVQ/LytGkviw8l2aYA0foATYEOJvfUgfYDLPJ6dpvb0UiiZiB4RzFNn1
	eTE6AZKlB77x0xmEYmsPNLMqrx0pQGdgMW5etMxTcGElTmQ8xByWoCDsVigfBNaJzLU4M0
	HcznDuzsBdOkCYg8gbDHaTcpI3bBUGg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796949200;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/G1UeAY/l9W6cFVYSRNB1gFzeVr5lN7EbuScXFwdC/A=;
	b=Zk3iMAtjsPQFFebBInTzvGXe6OhFuF3TTT2Wt9DsaShrIxpt4krCDiR0Zah9yX5mMAr7Bk
	GC29AF11WFTyo0Mm2mVFRMCotpqosfKt7B8zlS/SUMYydvk7eOaK8QL8o067HrTOuoIK1x
	XvyQ/yJBLMXbixZIILZN+j73AbtRzJM=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ef4Nlw1O;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 46037618AE;
	Fri, 11 Dec 2026 00:33:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 359B71F00A13;
	Fri, 11 Dec 2026 00:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796949199;
	bh=/G1UeAY/l9W6cFVYSRNB1gFzeVr5lN7EbuScXFwdC/A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ef4Nlw1OFWBHxmUseFDthgl/G9ixLffjCPvwMlS/w2/JuPJ4yuwK7uVCk8ginohR3
	 PX+k9il56oRzj3j/GtJXDIb+tUV0dNjV/P0P087d+jM6v/Dk12Qc8iCHIkrsJRjwoY
	 Wzy89V1T3up6BmiAtHcRyQWMjMeumlXj+5njN0fM4+tOlHMpQMbMwiHSrhMtRrmv7q
	 a31Dxw8LerR0FYbyok1gcavp8+nUG7AuHwMw0VQ14084VcCWSNmUesS/OCP9kmBLdm
	 WSvg9U9UQhsmuxucQuMgEYV+fEjofpTSwhkEOjra3HHagSV6mHCf5SqWlKBwIPvjn4
	 rUkFCOqcU3snw==
Message-ID: <sashiko-outbox-262252@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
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
In-Reply-To: <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 00:33:12 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 64BE41A001A
X-Stat-Signature: 95pkfgreehbzzkmkxf1ygq4anxfg6t8u
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796949200-836813
X-HE-Meta: U2FsdGVkX1+NB3fVXkS/f2mInu+271LNMWjBQaOmcOTMNOnnyeVHVJdUWoJaDdW5W11ye2JvbBPjFIdv44gdsV0cxZn3NcohyvmdNGMq+/WuK5xK43nqpRvArRAso4Kt79/ILgwfpLWCZ/MAj/8/5SxVhpr5XNJcHe+KOrpcwZrvCS3cv4+er1vPLTVdQLspeWcuaMtVTECiKZOm4jxLrxxgxwrBfe7KuF/BknpdRDKrRxH4NauluYGV1WiDyPXN+OYpbWOPjV7SBvSQWJni+4b0AgXHg3bRPtFe1jSVxzWlSdVxyNxahK0kF+S0Y9PQn+oFj/l+QPW6+ZwGQt10i0p9cwdrPlu5Rqhs1+OnuzAnXfAX+Pd7akY5fhSDoA08wWKTZOg01EczEsyK/JMdUsF0PbuB02zgcttxOw3qD9txal36hZh4L9PKTMBrjRuU0x2DdbQ8APUfFD1QbxC3d51eYzIbruiSlGidQTmTH9gBcPBM4/23DHZh5+X41HKpq82i1nkPAxwbal/TY6TfyRYMdZFbw9Lpo4TjMtUVyKXnk/p6ymCye/68e/au+fAfocl4sbyYBO+NoY2XtPHxLEv4twwqMeeX7PY2W9jeCJxZ9F4Gsp44PNrUgeDUIRLogYBGY4xWoTyA9+htBv8/C6yqHaPzEAgH2T5JCf1iyuuO5Wabo7WdnfsWaPCQJE2XZl4CrCwXF53cVElBuxkVTaQsxK8OQwOaw/h0gtPKa0yHUr0sMrDCkuFHOmIuzHR2I3boUjfc76F5XgnEoWXxCSni32d88BVScwpi9CRg1hf8nBhaFsqFTqW4B3OZPesMhy8ieOKo1P8KktZ9j7fm3J6rKigCs/vNFgsID45j3XNHWmuMrnzpgwlI7HSLb5+V/jHF5dspWBoOfILrjtuOxMZJArjhdzBGdY80TgF+JEW2UcJr4T7IohzagEjTLqzweqPL8UBBcftwe5ZFCBd
 SU7/b3G5
 aHRUweEv1ms3X1P5cKGzTN1JUnFKgkCXWHyNhSvyPoECJaSrp8FaixlpxK5hzzIPXYhXobFnjwHIj89YtuIycgX5NP50vU5rxmOw05vKyjzXidB6gHR7vYSXiwBpava6hT7KVvil1LStcbq+I3E+t7e3CMHIi0CXBPfIbgnxrn77/sLJuKomuoxEIapxSx0kzhtXcpgmJxU73E98fWg8OR0kpC5zuDyEEto1lbIy3MPva/eDLkirl+5pqCUG4iclfmvaxNf9LjUXN9CQoxvbolZNpz2oNPmr1OrfjI8ZXIcN6B1xaG9XsRnm100y2BocL6JG0i6lMdActK1Sz2ghL9bht8lxd2cC58xZxGjGLhoWIy4J7jVAbJn4AAeHxzq+dB6C7oynpnt6LyCBqSnBMRwxkKD3VHVSGRNhFx0a/C2iFUe6SrIbWQ4IkHbXOxjf8jCo2ePE+yJ/Zi1bRzJgE2O4HIpCK2gfPSz6sUqmWVNGGeU+WxuWuVrhVTh2DWJvliBI2x7ZHb81zSpZ2LcdWHZ+U9S6lA8FtU6lhxGxXwLTaTnYK9Fn8nelK9zSpSaf7nfd7/KGFQfHS6U+0a3Q5b/2ZhuHi9VaHGaeM3hxTW5yJM85q9hc3kafJBZCFSvnYjvAyRq5/OhhM1SW4995sA3o5d+oLNOQDezZEsZMBPWfYf5c2vAY04wIXajtneRNEssY//hv0m0BcoMaSTSNb7syPEbsdqalopf45UC3NGcFKdPt/tUzNZE/OMRYEgLC2O2jSer9UTpiswz/WVy5f573G5G25NcBye+xmXnTxYs0B0Dyndhs12L3HUcmQs1wzwiTB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/mseal: config MSEAL_SYSTEM_MAPPINGS not moved to mm/Kconfig
--

commit 68114bf85b3b018e1db3d5bfb4a597289b82bd71
Author: Chris Down <chris@chrisdown.name>

mm/mseal: seal system mappings in __install_special_mapping()

This commit seals all special mappings directly inside
__install_special_mapping() when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled,
so architecture callers no longer need to pass VM_SEALED_SYSMAP.  It also
updates Kconfig and documentation to reflect that x86 uprobe trampolines
are now sealed as well.

[ ... ]

> diff --git a/security/Kconfig b/security/Kconfig
> index f7bf6cdc6229e..a773985726a39 100644
> --- a/security/Kconfig
> +++ b/security/Kconfig
> @@ -57,7 +57,8 @@ config MSEAL_SYSTEM_MAPPINGS
>  	help
>  	  Apply mseal on system mappings.
>  	  The system mappings includes vdso, vvar, vvar_vclock,
> -	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
> +	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes,
> +	  uprobe trampolines (x86).
>
>  	  A 64-bit kernel is required for the memory sealing feature.
>  	  No specific hardware features from the CPU are needed.

[Severity: Low]
As reported by Lorenzo Stoakes (ARM) on v1 [1], should
config MSEAL_SYSTEM_MAPPINGS be moved from security/Kconfig to mm/Kconfig?

Memory sealing is an mm feature, and leaving this option in security/Kconfig
keeps it outside the mm/ MAINTAINERS entries so mm maintainers do not get
notified of changes to its defaults or dependencies.

[1] https://lore.kernel.org/r/auCxjbvY3qPv1sV6@gremlin

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796862702.gi=
t.chris@chrisdown.name?part=3D2

