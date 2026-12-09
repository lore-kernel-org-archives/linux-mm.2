Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 184B8606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 03:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTbGe+KO
Received: by kanga.kvack.org (Postfix)
	id 70A146B00EF; Tue,  8 Dec 2026 22:46:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B9FE6B05B1; Tue,  8 Dec 2026 22:46:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CFED6B05B2; Tue,  8 Dec 2026 22:46:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9E7CE6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:46:37 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 125DCA02A9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:46:37 +0000 (UTC)
X-FDA: 85523057634.25.76DBDE9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 5785A180010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:46:35 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nTbGe+KO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796787995;
	b=MSeRbDyCEcCC373YkV1DtXEzM/3W+zpY6JftqfKu3BPdhDvPwMMVtG+LOZtZpZK6fE6+QK
	sqBl2oU/qDrM6had2EVqmHKTKya3fP+UE70bgRRHRmasiRH7X7bsGHs0hDDCrbvVZBzBvK
	BmT6t8HfD2VxgCHRVaftArJ9Q6Esvgo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796787995;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yU61pmG8ex/u3JnN7mereQeWzuvY4A4jPA5R3gb2VLU=;
	b=FlEQAL/7nQQS4LvTuIMR3rQF/6U2Ol8jFkKndahmF/BqU/w3CHK5wdKETkc6oODNA9kvJt
	HD4NtANIac6nepiRJV/L5Moxol5lRgYoEqrMW6Qxa3gAlRW+pCqOsarrtuxp8mWIli4NpT
	00O1Eh/it+nRfJYfsp3KWDmEu34WOuE=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nTbGe+KO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BAB8A60EF1;
	Wed,  9 Dec 2026 03:46:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DDE21F00936;
	Wed,  9 Dec 2026 03:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787994;
	bh=yU61pmG8ex/u3JnN7mereQeWzuvY4A4jPA5R3gb2VLU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nTbGe+KON9BzSBu8wZ3T8htyrt4FAXDHRW5ILeVVZFUht34wC2R6pAC9T8nQwnRn3
	 MrdqncUgxbpReyYetMkN0q9f5F3Bqsj/Ko8HZIyyL0cYX839Sn6oeBZ+mYkpA8kD/q
	 1WDaOkD3Srh9eXRLKA9sBqqnbm+4ogU/S8oe7Vnubt5EtnZyDxFEBMMRtXpGNo/Lqo
	 ZYaDzzEF3O9fLztRY4FkQz82HIZiCl2cFoEkVrgmEqv8P8bik1c14L5zI6a0kyAmNj
	 qDzRoikmpLGh2mRAzApQMCn9izuEI1y0MzzYQn7SS+meaYA3DPgYOcaviBK+QZhDag
	 mD+bob/6AdaQA==
Message-ID: <sashiko-outbox-257992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] mm/mseal: add no_mseal_sys_mappings boot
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
 Corbet" <corbet@lwn.net>, "Randy Dunlap" <rdunlap@infradead.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, linux-s390@vger.kernel.org, kernel-team@meta.com
In-Reply-To: <fc20abc860f63154161465bcb7b0185ec90e1f59.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
 <fc20abc860f63154161465bcb7b0185ec90e1f59.1796692823.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 03:46:32 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5785A180010
X-Stat-Signature: dejxcnr1odmerwdrg8zd4skjjxipey7d
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796787995-219238
X-HE-Meta: U2FsdGVkX196gsCQAbDOFt34ihdIUfMUmTc+ph2eE70qNxnBZVxQtOxkkhTU0fcg9HvqdhOmtlFX5eZiag1lrAa/B09pcivnrISeVufZPUtpP8sDQu3f6HWMmRTRgFhKxLd3e1QAB0UMCfmhSZ94ieqHgVgQhXvlxGwl2KUtLeI8wKRNnP3bH5qDzH0+hivH6Cnxg7CwTsmVhafJzcb5Iaxw5tFYtT/TUwdymFnB4CLJVlavn3GRZ+C2VWpksDoIF/a0nhyoOjSDLaiPtQYtnWIbPom5OHhkwAOL5F+nbIrYTQxdrGi82E+OXucVlxlrCfn5180C9UOwntmfWIqnL7r50Uu/CkxIcIGttA2K5L/axmrr2bWWaJT5g/uV4NP32w12XRSyDKbzaqziLuL5ZLuJIsRO4afaeW4ELUvBpwU6s4Psrh5tBYjJP2IEBbPYa150m2B0178b+g9B4qZR5V2H39KAJxFJjUHHYod5QCs1kIB1h4/dVVH46FA7r3JJQEgnCv44IZmZQ/UKhRnNooBkY5MH0Hgx6ju3s81hlDTpMdtjuEC2OwQ41mlF/Ox3iAPKGdfZBJf3PuWwUlr2P/+rnmu1kmlZ6QY9TUpkYxhSSICXUSt63QXq6aFBQknpY6yfTf5xLrUUueF+5whSGeLbKbzBMcaSuhOFaEhiJqK54OoI6MkJsrPW4CPb3osozTSRgsSP2ait8l+Ia3KykPH3OUZ5WGla3EjNCNUiyeyDzqAK6Xq/sM7guUM9GUQEBF/9cCd5b3Rmg7NsOehNxj3gKKXcH1ilwT2k5yKH1wXUIggCYHdSLgOBptXclXptAquvPLF6RDA5ZL2TGo5lExgxMvUowLA1TFUIXWIcUO33ejIs8ULrNWQ/+rBZnz5lxr9H/2oBgH7iFymHEAYU7gOvecVC2b+JYRlxUha8kaXr/Xs6zpMHL8wt0q3bSw4UCos3ZYZXXS9LVSnAjMd
 NmwVPKcD
 7g82f8s+vZ++WiUgRoDPf0ng5sjCeTcXK0cLcgl2I2ucZslWS8JfYgSzQtO6dZnRRbqcwCjkahLmsncs3C7AVT40HOIl9M/7qk3l3R4/FWrc9JRQiMav13wD1Uy0lWv66Bds/anpUZpwdrxQdq0dwu8dopND0Fq1rQ449UkKAhiEoWYb7/wz7tUpjVZItL2m4wy9pIF63NReENGUfY4e1jP/wdGRON1J7c99UJN8WF6eE53llXUII2qeuRQlMSTni1mTBHkQ0r3Av4eqDbIiXjpVEeMjg2naL2VBL4JNTBDx6R5TLepnPInahsG1R+2pr2w/T7QctM0sWVNGqZd4o0eq33NKAqow4wbzwhlbVGJzcCKczCqb4ousfxRhfXly4+vVZcrhpP1Z+sMVe/2GC0UgtURAxl4A3cIFoTT/7iZES7lErG0syDCOwiiZOPfMcL6A1kYtNOc0dAXaSXH2b6a2tXi9irT+JtzVqgT9uuUeP7ZPf8hyxNWYA4pqX5GTZrzJdl231JSzabmcHPU/wltNTCOPosK1VOWyrdvv4VNg1+4eHIphBcpgTI2Dkh9FTRYiH0iT0Kccw/sRsWyyMLQKLoPntnwadRWA8w7xFOi6Mbx0WsEhGBBAxXDJDe7z9AIGVRULF6BSG7j7q6XGrRlSujJCzvCsLvFiTHhokbFv++mM/X4qrR+9qfhMYuwSCkqNqkxTQQ/Z2r17ObfSaW0JMhKaDCh5GV1PQs4JakaR3SfnatlrScxSmFy7F3V55o9r07/dctt6lwgSg7dQhD2QkzrnSbFXaMMJhOLlQEM60GLSc6cl6LR5WnI+ORJi+Hsaprgp/UO9PrPWqwiwYxE4RnP3P713NqeXx8HGJU7TjAGO5Fa+hXQogkw==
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

commit 60faaf4831be72ec33f56c155b3e89186b766dd4
Author: Chris Down <chris@chrisdown.name>

mm/mseal: add no_mseal_sys_mappings boot parameter

This commit adds the no_mseal_sys_mappings early boot parameter to disable
system mapping sealing at runtime when CONFIG_MSEAL_SYSTEM_MAPPINGS is
enabled, and drops the !CHECKPOINT_RESTORE Kconfig dependency.

Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html # [0]

> diff --git a/security/Kconfig b/security/Kconfig
> index a773985726a39..3af1b94665fbb 100644
> --- a/security/Kconfig
> +++ b/security/Kconfig
> @@ -53,7 +53,6 @@ config MSEAL_SYSTEM_MAPPINGS
>  	bool "mseal system mappings"
>  	depends on 64BIT
>  	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
> -	depends on !CHECKPOINT_RESTORE
>  	help
>  	  Apply mseal on system mappings.
>  	  The system mappings includes vdso, vvar, vvar_vclock,

[Severity: Low]
As reported by Lorenzo Stoakes (ARM) on v1 [1], should
MSEAL_SYSTEM_MAPPINGS be moved out of security/Kconfig and into mm/Kconfig?

Memory sealing is an mm feature, and keeping the Kconfig entry in
security/Kconfig means future changes to its defaults or dependencies are
routed to security maintainers instead of mm maintainers, who track
mm/Kconfig in MAINTAINERS.

[1] https://lore.kernel.org/r/auCxjbvY3qPv1sV6@gremlin

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796692823.gi=
t.chris@chrisdown.name?part=3D4

