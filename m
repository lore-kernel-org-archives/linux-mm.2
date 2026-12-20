Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9EADB606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 17:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AXC6fxZO
Received: by kanga.kvack.org (Postfix)
	id 86DA66B05B2; Sun, 20 Dec 2026 12:27:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 844186B05B3; Sun, 20 Dec 2026 12:27:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 735196B05B4; Sun, 20 Dec 2026 12:27:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 439F46B05B2
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 12:27:25 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9B6A51C4C71
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:27:24 +0000 (UTC)
X-FDA: 85565042808.05.D815DA6
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	by imf08.hostedemail.com (Postfix) with ESMTP id D5538160004
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:27:22 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=AXC6fxZO;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797787643;
	b=dZL/WtedCxERoDzqoC5clwPhmWkGX25HGoUgg7gVlXWIK7sKfjvUTPCUmDwKb8Gq6HxvJJ
	0LoVBca94UdLIo5yQSXCVKU50WPl3GQcKF4TtPW5u0knwLvlIVi3e0FxXxAZ8Y/+N0sNp7
	kQUYi6YZtVD7GGJZ3FsskM56UrwXeIE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797787643;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=qyiX26jNdjDs7YlpykznDpef49kso6V8IGQYqEsI0ng=;
	b=FMMZVQgXkVGpHjlpTOY3+n04+7uKL8GrEzYEDXyE4iSwoEH2Cgoto30CzRdZyAzlOVZktd
	YHnENew5KsoOLzd5+qhdwBXFcr7oi3GpNM59DzSLkhrUl6l/sBoBReoynliA6rIY8ME9t4
	mVlPO+Jw9X+bPMOfmq0n7YsSY/W/VBU=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=AXC6fxZO;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efb90d8790so231409f8f.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787641; x=1798392441; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyiX26jNdjDs7YlpykznDpef49kso6V8IGQYqEsI0ng=;
        b=AXC6fxZOVUtvDoX8fdGllLjk6WTxL/0xX1XMJtgYZpdEB7pJQohFhl+5VYZfUsJ4Ve
         Hx/mhjUjdUzUlnF3jN2GHWVbDpb1/Vy++8Ef0rIQSA+0oFJxZa+050n+pe96H/ec/1m1
         WFooqRBiZ4XO9ikQLrHa44K4jjMKrdRMM0zJU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787641; x=1798392441;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qyiX26jNdjDs7YlpykznDpef49kso6V8IGQYqEsI0ng=;
        b=2yAIIYlt05pTLzrylFwh4qXhgA4iJYiIvejAK5qdkmp4MCjnMiwg6MiBFqmKZJA/p5
         ZTYuIFNgtWWOj9hkRiTAkJRQGx7cd9D4Sv6bzt86ft/eP+zOHXZQ84fjw7pij0cWt10R
         FMMiPnr1QDizRtH74UEQtNMK3uKzzLDRlSAmm1k97rMVXcSzZTYfpazLALMKNxpQO0g6
         6aBaNLzjIMfhe4gMUVMBePOoRFdW4hFSytqr1mJBQeOGhZADxm6Vqwn9w0XYjT5nnVP7
         iSPie501Zn6xRehf0lLGRHhjMGaPvlaZJGb5MpKzO9pzGcdtAccPLecLCOYWg46PSBBn
         pD9A==
X-Forwarded-Encrypted: i=1; AL+hErEBUzLe/GtJeZWUYv8oz+SuKbnQXJQeir+HWt+KJSoekbAGzotqUXOCGOWCQdSzN2AZDreBUiXkXg==@kvack.org
X-Gm-Message-State: AB4q+uG7tYzsGXb6Yqo3zpaSuCYVPo+EHcg6N8lGvTWtkZ1MrbM9EHVN
	SxLks9awRTOAhGjGNC/FZa6hbDVEqcEHVK/Fh8tY47P9UcIv9d2/QXtICzuboNHK2UU=
X-Gm-Gg: AZFdTZezUz9yoBTP/Aa7RwGsLpRRCyRprgujkWavZ2Eex6pYTsG7oR3n33ooz+bNi/y
	ihIMDyiAWqrXBbjZyh9Wc/WUQ2ErlXYZnI8n3aMmYTXKcjY3SRZpgI54S56EZjSEs2EiA9ZAEuf
	eeRNkEEbxBP05YEhLMJeMTLRZ6ZGwATha7aO2j6ckUCkxQ3i0RsUs2tcf6k4jVxMGPHFhrF8Mqa
	dmd7iWxO8tdZmMt6WSYp5HKnQUzvh86B0PgWGDa79doOOgmOeuPYZ6z20s0XkO6x8HYR7TWlHVo
	fApZwvqdIl03iKHUoKXJMu5Lh58s0pbqsnZ86yQUyXk3feMboKOiRtSjpz+6ke+tQo/I8PPd7wI
	hfGxhEc2YMPvET1jpq7UmUuYqA4YY2WmPQXejxQK6ctuuJBIwt1xtyqVBf0cw7kEIcr06iPWmzJ
	j/a5WVAUgImulCRc/4/4MY1X356oNrKIrwrEZHxfeNkvj1TmFPdtmDABn5bwT8uibmF37BlDqIo
	yOkvdtlV8iISsunIE+88ZJtct7tOjXmnwxFLEOhsdLMO9PvohMAwfoN/mBb3NcK6jvjcqAQNg9y
	+OKFgeeM0d+ocWoYzJCK4visGEFUckuS9qOY2N5HhDw/trkf+RunnC4jJ4k4m173sph9/6nbm9o
	uxPzeHdPMpCJmz0MpDbYigbUtYAO6WR5vnjpEn7Pl76IDFz8pPQPrrCWyh8/BwpNKmN1Mw5wLys
	kBwygn1Ke9sBkIfcVBOw+YvCrEK2chsSb9aanPHKStzt4micyFCXq7K4THZY0D9QCrMM494B56F
	Nxv6MUwnTXJmtj4+ldZatq9CbxwI7h+r1sc1OW6S3M=
X-Received: by 2002:a5d:5d11:0:b0:4b7:6dcb:e90c with SMTP id ffacd0b85a97d-4eee13230f4mr8126712f8f.17.1797787640282;
        Sun, 20 Dec 2026 09:27:20 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm12109754f8f.9.2026.12.20.09.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:19 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:16 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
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
	Borislav Petkov <bp@alien8.de>,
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
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH v5 0/5] mseal sysmap: Choose system mapping sealing at boot
Message-ID: <cover.1797787473.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 8z3iifwitax6giio7xhbhx48omojos3b
X-Rspamd-Queue-Id: D5538160004
X-HE-Tag: 1797787642-278192
X-HE-Meta: U2FsdGVkX18hxFyhXpgKhXaSvz5LL2JcuR0o6L4mxenfzmX5pQ/heMZnX8I37hXc8N0VixsIM58E2NU9uGlsVVDZVmIVhCQt/qwZa+5QVN+IXupO7/Mi/pD+wetE4Kw+Rn5PH8L7Jn5uFsrjn67N5fE/5XY61nndlE31pplpfYbKBOYR6H8advawYI9jZos0rVPv8MGqaUne2xUyGrroCTqIQ5yEvUP/vYF5vrl08b0+0RERkd//EzFNbRVdsDJsR2ydX8NbWVl1fLdJyj3o81GruR2Yl1X5htEmwCmw96GCJ8Jzeqmh7UJJrkUeKPG22tGERZPE/QpUPow7Hh22olltwpOlHxM3i7NsS0UOBSUuGKpso6LEhlLHtfx7xeajU2b6jJ/xLCEonuOUUon7uUslaRDRHDK190UfTzDrWAkV72lJroiiQEzGYM6SK7ae30f0OLWS2yvmB/3/R7ogj/dU+uBVbwZgZZ9aWFBX+p1tssKPsyyKP509WLfj8Swex1t4cQF+RtzUKV89ZkL/96g8KqgAhhXiifa1RqB6Jyd9u7rkXamkLFcIWphI++o63g7+P9ZRaCoKo0PJ7lIPXr0AQx7BUFKHtiYUkWLTgICf9TltTwwoDRFSO9J0PIp0KEUL8QVpxzm+TK+4w/fzKrxp5ixozYZVVXUMxLv990VV/R5cYD7XHlSdz+6vpHPFKI8mOWRMzuIkIL4RiqfW/VXFlflZDLgJfsBNRnRclgym8ERWIe/kaK/rsXM3Pp7P7XXNZr5Ae9bqHT39HbYmV5X25l6ULHdKOPOrgZ8wdBb6SDfLGZUpzAcN7tu9dSQwm3YlFeQp+MMHFKxywzESE0gmWmpruq35kdVaHB2UbAURLF3O2rT43f583bfPViZXEVgq9dP/X21PeYyKlKzaxwsIBvGy6Jwk9WIIF1dG1LWnrU9pz/jl11J2Vr6DyaeuteIAqCpVHAqKRBdnICA
 yO4wtTxD
 zOe/vhQQYFmx6f99jzy2DdwkDH8lXTrBDbRuhnGTGITaMjhcObOTgjBfOppnHsAI1af+fhfzaL6WTlB5zReoHagM5Dn04G4ve1TAleOPgwp1iZ52K+FVNf4h463M/UxHiPndbivi/72OXYYlOk+TmFMrGyRPDU1WJRX/2uSvnRew6OqFM9vUWfxa7CWOFHlCx62OJANZa3Hq1Gc3kKizQpEazfPAGF/OduvuVPIS1G9sHsv1a0vXsrh5/zj+/NpkRPXccLH6ZftTILxQbyOSzzS+iVDLvu/XKpt+eS0y8v7gYTIdu4M/5GaRU31flsm8SZPCui7v+BXOUpLOAqwA+brGwAdF8H2iVIjmhP3K/WYoaXid8o0SMl9ClQ1uUpC9jura2o51m3CPkkC75sErQtuvOcSMQUfKs+xmt92RTq9wT9TfEyhRUTKyEH5US1Mx9GEjvNKTKBHuprYFtGlnjwOhqVVPq3OEAJmLpORQhDTST8ZSS+in9b6itbs9Ai6JsFp5a9jEqk8vHi6zkBGh3vwGikMK9+Hzf2jfrs1GtM8Hn2L6+wNc/Vw2U29+9bVESALgjywol/gGsgvEOBTHRy8ji/EFnnysFSoDmKTdkPnZElQiU+Hq1imB3pA4lJZaV8JACgfNTrBo2nf6wHfXUBB00pN8cFPf1IsOU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

System mapping sealing is currently a build time choice. Hosts which
want it and hosts which need to move or unmap these mappings therefore
need separate kernels, which is not ideal. Let's allow the administrator
to choose at boot time.

v5:

- Move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig as part of this series... again
  :-) (Lorenzo)
- Keep the !CHECKPOINT_RESTORE dependency, since without it a failed
  ARCH_MAP_VDSO_* on x86 could leave sealed mappings behind (Lorenzo)
- Stop listing CRIU in the documentation of the parameter, since a kernel
  with CHECKPOINT_RESTORE still can't have sealing built in
- Make MSEAL_SYSTEM_MAPPINGS depend on !COMPILE_TEST (Lorenzo)
- Leave uprobe trampolines unsealed with a new no_seal in struct
  vm_special_mapping, since the kernel unmaps them itself if it fails to
  optimise the probe, and drop the uprobes patch as a result (Lorenzo,
  Jiri)

v4:

- Drop the warning on unmapping the uprobe trampoline instead of checking
  whether it's sealed (Oleg, Jiri)

v3:

- Trim the series to the boot parameter (and mandatory infrastructure for
  that), with the move of MSEAL_SYSTEM_MAPPINGS to mm/Kconfig and the
  selftest changes to follow separately in order to make it easier to
  review (Andrew)
- Split the removal of VM_SEALED_SYSMAP into its own patch

v2:

- Skip destructive vDSO tests on unsealed 32-bit x86 mappings
- Move the sysmap tests into selftests/mm (Lorenzo)
- Use shared vm_util helpers in the sysmap tests (Lorenzo)
- Use PROCMAP_QUERY for the vDSO lookup (Lorenzo)
- Keep test changes in separate patches (Lorenzo)
- Put the enforcement tests before the kernel changes (Lorenzo)
- Move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig (Lorenzo)
- Remove VM_SEALED_SYSMAP (Lorenzo)
- Seal mappings in __install_special_mapping() (Lorenzo)
- Leave a sealed uprobe trampoline mapped if optimisation fails
- Replace the boolean parameter with no_mseal_sys_mappings (Lorenzo)
- Drop MSEAL_SYSTEM_MAPPINGS_DEFAULT_ON (Lorenzo)
- Drop the CHECKPOINT_RESTORE dependency (Lorenzo)
- Document the software which sealing breaks (Lorenzo)
- Keep Kconfig default-n regardless of CHECKPOINT_RESTORE (Andrei)
- Retain sealing by default when built in, with no_mseal_sys_mappings as
  the boot-time opt-out (Lorenzo)
- Explain the security rationale (Lorenzo)
- Describe the Meta/Reverie use case (Lorenzo)
- Skip general checks on unsealed kernels (Lorenzo)
- Add expect_sealed for strict CI checks (Jeff)
- Use the existing -T filter to exclude strict checks when needed (Jeff)
- Test that no_mseal_sys_mappings leaves mappings unsealed (Jeff)
- Add the vDSO mprotect() enforcement test (Jeff)

v4: https://lore.kernel.org/r/cover.1796862702.git.chris@chrisdown.name
v3: https://lore.kernel.org/r/cover.1796692823.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1793718940.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793094611.git.chris@chrisdown.name

Chris Down (5):
  mm/mseal: move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig
  mm/mseal: make MSEAL_SYSTEM_MAPPINGS depend on !COMPILE_TEST
  mm/mseal: seal system mappings in __install_special_mapping()
  mm/mseal: remove VM_SEALED_SYSMAP
  mm/mseal: add no_mseal_sys_mappings boot parameter

 .../admin-guide/kernel-parameters.txt         |  7 +++++
 Documentation/userspace-api/mseal.rst         |  3 ++-
 arch/arm64/kernel/vdso.c                      |  9 +++----
 arch/loongarch/kernel/vdso.c                  |  3 +--
 arch/riscv/kernel/vdso.c                      |  2 +-
 arch/s390/kernel/vdso.c                       |  2 +-
 arch/x86/entry/vdso/vma.c                     |  5 ++--
 arch/x86/kernel/uprobes.c                     |  1 +
 include/linux/mm.h                            |  6 -----
 include/linux/mm_types.h                      |  2 ++
 init/Kconfig                                  |  6 +++--
 kernel/events/uprobes.c                       |  2 +-
 lib/vdso/datastore.c                          |  2 +-
 mm/Kconfig                                    | 27 +++++++++++++++++++
 mm/mmap.c                                     |  2 +-
 mm/mseal.c                                    | 12 +++++++++
 mm/vma.c                                      |  4 ++-
 mm/vma.h                                      | 10 ++++++-
 security/Kconfig                              | 21 ---------------
 19 files changed, 78 insertions(+), 48 deletions(-)


base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.56.1


