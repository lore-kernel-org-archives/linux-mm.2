Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8589606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=U1iJ8oNS
Received: by kanga.kvack.org (Postfix)
	id AAD226B05B8; Mon,  7 Dec 2026 22:45:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A839C6B05B9; Mon,  7 Dec 2026 22:45:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 94BA96B05BA; Mon,  7 Dec 2026 22:45:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6517D6B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:45:35 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id EA455A0AFC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:45:34 +0000 (UTC)
X-FDA: 85519426188.12.7C18189
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf28.hostedemail.com (Postfix) with ESMTP id 2CB4AC0002
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:45:33 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=U1iJ8oNS;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796701533;
	b=KJmX6eNjcNA6OqUqbcFSr6FKQ15nkT0Zn/t6buGsK1w5AnZHhMEJyNdKZ2TkGvqeUdAJfa
	EUVaiDwBGWT63qi8OzXmQwlAD6wsQLUA2Kz6wKgHy+qgFthQwb/QVcHWuXKWprrOOn/fzv
	m3bl5pyLANh2DJpwjXk1KKrC9dMnOYc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796701533;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
	b=2VRV7/RY8kIPUmXDOE1rTRprJNqfrTcLhSJl/STit6/sRmrtdARv5x/4rxMYRdQUN6dXs3
	2iQCaPxts/0HBQ6YowEa5se4/DKMv0hRIJaabx/ClIFnp9RDTQujfQ+zPdvuZXjD+1eW0N
	PlQ3oJQuhT0hvxdg9+afIMjz/vakf2E=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=U1iJ8oNS;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4b467581b98so31069995e9.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 19:45:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701532; x=1797306332; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
        b=U1iJ8oNSspdwfCcIjZ7NF9fAI0JSXFkPT38RhYfgh+jHzDLuZNye3PNXrQ2zl0eTv/
         chY01U2Suc69c7QB+IIfXdrOKudmIAKY/JZ6+0zfyHc6Sx0nXQ3jqZvpfsAjXHHGYNJB
         dDAVBz0a35DLyr3JvivPTW3k3bdLN7lcEEFlo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701532; x=1797306332;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
        b=sR1rPTDxL+C4XRtFa9NVE1CRXuccbG+OPfuUPPrVyMQwRO/WBdyWsfSYDYgqywbCej
         jaSUSWyOesNE4eYKdJ+NljIzottAIt3PKoiBc8oQDlljlbUfYf1gQCqeuor5kqqS5MHd
         HYt/eQIu8McGNyfeytPA0h42AnlEHaKyox4ICX6/cojRwTAFeLTu0tLd4JVwnLpDSxwN
         UN0qxW3363t6YfkqFEwYzJB/WAZRC9qZoBTSTfKvzXAx1VLBalGkwZmIVEE/Del8hrua
         e2PVy1Z1Ht624FYQjRoxEUpExxcfQkkUSnpx9ciQ8viRk9X1+ne0gV1xexG7Ghc1eNwF
         yodg==
X-Forwarded-Encrypted: i=1; AL+hErF1AzJ4HjxWkBNspADrBnJo3AKJCy/mXcXgwsAVRbwplO5jMn2rbSlYNcWsbbLRyqTnSNY/Z6Pg0Q==@kvack.org
X-Gm-Message-State: APuU4Z9Ak++bStTRm8tDqEAsYV80ROOWBhFNiW+5RJIzgSQkv6PFBU12
	J43CmoRuVX79ojSPRT3mcx4N8LQfJKXLGCRaaFglG9vfCepQnG6wAdSJO/AYSXzf/Dw=
X-Gm-Gg: AZFdTZfgx2OBT+Iq+39a8M/QCa9IulrsWSCfkWZM/yo9aTLFJcQNdebVntHuG/HY3Im
	uwZnTmV6SxDMZ2zevMxgoSqbdUdGzRr5jth0TfAzoZYfDAP/Tx8mappNbCmB880jHD55jpsbRiA
	XkMq21BzcspjhkiBpWhqY+HDKuVREyi0k7tcRCIHRqWwzVp4VtQj7cvLl3GbTFylXIxxn4rzHYP
	NuB+yWksNkWhQ9G4wZvvWYp6jlC3w9o6KYQt5QoSHK7ec+vZdkjbh5MqBKbTmE4LYi8DmMp2N8K
	FuifHxMWRr1F84gfk7qkjK6gnk4aTCcNOGRVroJFLANDhCzgmtw6YH7t7ASXOEU9+OqMYlnwZFv
	vgyGMEqrE2/2an0DZoFQjWnSeXyT9S5Pv3a3n9MPClFXi8tLcPhwWd9N4iDloO+vTPVI7gOkaOh
	FiS70Yb2mmiS7DJLVeG1/ogIpsa9/BCsUWSFF2QAav7UFm0bJ1GW5ZEQSoYeFBFcvudxqUfWBo5
	nNTkajzDaeoYj1fo7+ZEgfWYPfvzna2uZ4xjQ4aZaDOclJ6B+4eBMAQg20+QuPNIgkTQtId1TMZ
	SOy7wIJuWWP53T16h5kzdl1OwjX8/SESeE/OXmRl0pHBvoNOJk8hQuVnQkWLMl0qmOWCAYfq0+n
	8ub2Zz46NsPYhTsp9ARoY3917eWYP6kJiFEJIOQ+7fyyl11/2SCSuBxCSy1tmvh/dykivylmlm3
	YF2Jll10PiREOjcq1zuXeNSYRiXzBaMkeP8yOkDFfdsXL5dMjixRT9ZX4Ou16O
X-Received: by 2002:a05:600c:a318:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc0696ef22mr24338425e9.7.1796701531662;
        Mon, 07 Dec 2026 19:45:31 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e58439sm21140115e9.3.2026.12.07.19.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:31 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:19 -0800
Message-ID: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 0/4] mseal sysmap: Choose system mapping sealing at boot
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: q4thxk3okq99aee87i15azck11op7fxm
X-Rspam-User:
X-Rspamd-Queue-Id: 2CB4AC0002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796701533-768250
X-HE-Meta: U2FsdGVkX18IC9aJa9LDSWbd5ZFQOK16mDfWtt6JA4j5Jpszt71qD0mV3XwPMtKKPMAhKxhOfmcWSyxvhs9YYJzCMCdg95TolQHxGKRPxNLwne4k3MnbDzGLXT6y3ITqNPDb/0ZtcC+xGwFRmuAurs187kPYbG3/0lrm/vPxif8aGE87ZP1MmTk6hxt179V8ekhiksPrvARk1Pw3qzhMwuJY7d/YEbUeLtSIxQEU0hHOUgz6OE8u8VdKgJ5WnJ8EtFWYYxnjx8zfE3AOAvqSwARb0Y1r3hFr+N2++1+K18qPx1IGaXdRrh8oSkY3OBQfAIZozUeDj60f3UJ39TWa1wmGgOYhs+ETTzGIYBxYOEt0zoZxkTkGdORTv2nN9Qk1tKHDVGZX52HFhpw9e9O8huQeIKz8zR+2Dz1XUWjQ4ZOD63H1uv4g8w9LVqMOtF7zvqjB7uy3/tke3AWbHWq8kNRJJ/7hbM2QHrFzRcAFMBNRQ6ppXT6RJSIVc2nrptzvNuUeiHdNXo73NGPKYwL+f3Txziivkk2j3fbXs+cLKStuMKtQ6ZeeFZbLQkqOkXatCYomCsoVmB/2FsGZa64dU9sXGDEUn7+C5g874Um4agsZnDD7RJ6c6NvUv9f/PJw2T0QFYdub3r4pH+ejQoSE0UFUT1ro+mlflr7Ziz01dFcPS2sxZc7hB2KCi1xA6q12KhZDz2eJ5PvGnguaal+TEo9HzmchKTxGaTJXEeJ//CoU53RNSQUHz9ifjQ3PEwjIqefPBnj9/lzhNHHo7vus8l2QcbtkybkoFWS2Y99Su7ESTsEYRZpY57ZqGsLKCv06DmVQb9DbrHzEe6GEs1jgC9y1Op6rgmBLECKlW31mcDSCSsfCPLHEtHdSgCqsJNPMSesjODsnVcFYuj/HeUQzxQT5DTntxlpMpgboxl85FP0SUwREeptsL7k5nwot1f0+EFubDInTl6ibjXitNvE
 MRvHqo3f
 JOFIDgs/x31/100HueSL08CuqLWGlStOUwjRJJ7B+XWtv2Zj0sW2P+PRK1fjSsdNGhHfb/SzZow7eRkgPy35TbTW4hb7gc3g+9EnRwMlc/E5cmOWvl/xdjoM1Kmshmv1yXt5royjGQNy4DnZ4ZcYz4QwS/F1ERenpMg8UeiTTCQsTY6nc3R1ZpsRAta/j70Rh1zSQK6rKa/fV6Cel5BevX6E3U+oyckxyktRJG/p71FOkFUQjMtqXQ0nZG/EBT5LpZkXQpefplazq035T5R42zMzU80dixew0rFSG0LNjDkVkRjqhxyY9+SwElob/iLz+SEybfugUK07E1EA7uSM7Dt17OIDJkqMHNFAWBDariecQAI4xAgAjx80fv2CrGQoOWRA1QGTBIq+Vx6stX7O3VXseojHp4ZF/LllwmKhiAzbpNMh3yBa+nWMbeXZzdzzQpMInFj83ObLwsqEhbUIduKEGkuRXF7lVw3XQMv3czbuP91Jc3922OcZn3034iJ1vXMQgA2QDiUVhLj7F/geFIzp/hFywLMXGuTH00yaO46tmfrU0BnUu5oR4uKUJpmcSYuCQ5NBDBLUNfY2LSwI7kxSRnjPngY62gI2lDDuK1nXJOGYaN9slbZ8BHFR++2+93vLxyXE08117G2YEvexnNjVhWDGZEPHg586h2XVHDt7gDxc6EjuQV6S4RJzzB3kUmdEzzZ73Co2RnpKmJuORsth10u6gMVYxniQImOXqWlZNsWE1tGUfTAgvlptDF3L4MqM19ewNtqz2U4cK4muwYMZRmKm4Kq5X9GSgicB1qlKuq6yV8kwLtxMnHsq+VyRZ3FU0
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

v2: https://lore.kernel.org/r/cover.1793718940.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793094611.git.chris@chrisdown.name

Chris Down (4):
  uprobes/x86: Leave sealed trampolines in place on optimisation failure
  mm/mseal: seal system mappings in __install_special_mapping()
  mm/mseal: remove VM_SEALED_SYSMAP
  mm/mseal: add no_mseal_sys_mappings boot parameter

 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           | 12 +++++++-----
 arch/arm64/kernel/vdso.c                        |  9 +++------
 arch/loongarch/kernel/vdso.c                    |  3 +--
 arch/riscv/kernel/vdso.c                        |  2 +-
 arch/s390/kernel/vdso.c                         |  2 +-
 arch/x86/entry/vdso/vma.c                       |  5 ++---
 arch/x86/kernel/uprobes.c                       |  2 +-
 include/linux/mm.h                              |  6 ------
 init/Kconfig                                    |  5 ++---
 kernel/events/uprobes.c                         |  2 +-
 lib/vdso/datastore.c                            |  2 +-
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.c                                        |  2 ++
 mm/vma.h                                        |  8 ++++++++
 security/Kconfig                                | 15 ++++++++++-----
 16 files changed, 59 insertions(+), 35 deletions(-)


base-commit: c3d678a97d8033920cf1ce048dc5aea22c9c81ea
-- 
2.56.1


