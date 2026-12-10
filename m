Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B2E6606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 00:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gsKUGJHJ
Received: by kanga.kvack.org (Postfix)
	id DDDCD6B05CB; Wed,  9 Dec 2026 19:32:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D8DF96B05CD; Wed,  9 Dec 2026 19:32:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C55F96B05CE; Wed,  9 Dec 2026 19:32:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 99B646B05CB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:32:58 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2DC72A061B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:32:58 +0000 (UTC)
X-FDA: 85526198436.30.5C3EBAD
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	by imf22.hostedemail.com (Postfix) with ESMTP id 4DA6BC0004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:32:56 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=gsKUGJHJ;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796862776;
	b=FROBA8auvsM/JUOXiZuzPZEdmM2kCREJY4n4HNCNXE7yUgcol1OpnJagrN/XcJ/EDmlTvX
	/Zj/JbxqYzf0rZQPuT4/bHkdlCgqgDemBdGAZHs5QwNhTPMMXXaSXVNTfXZcvQyDlVsdl0
	Va3MlXjdseVwVa1/voUUlkHpOIaNXdQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796862776;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ZDQdt/19bZUSFszwfgW4HNINUJumP1Qauoc+qZHKtcc=;
	b=AVn7StBXewn1z8FV0s41xFqJgoJMKxZc2OpAajB/URs+qp46WumCGhEeOBeaQPNaTujl/K
	xhImF3UG+kYu3sSQgFgrfFi+udkFlzcio5ZWvU6z3KoeElDpzB22i/dizqB1SxAqny+rcy
	18AcBfbmGuwCfQ4k9PaS6BFsP4T4ToE=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=gsKUGJHJ;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67da62357acso2066653d50.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 16:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862775; x=1797467575; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZDQdt/19bZUSFszwfgW4HNINUJumP1Qauoc+qZHKtcc=;
        b=gsKUGJHJhVhHaV7cNZNwbtz2esZw9zZk0AIcUuVORyoKJM3W5nZ3+Qt/vjAUpDyJVh
         FWMhLqJP/9eXiXaVeOgAffUWtJLGgsTvnl6bVXaxbJVULY2nMtxszk92zrjZV6Un0cXr
         tg4p/38lItOBScgj9yoSbCX0NmwvhHI85FJ54=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862775; x=1797467575;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZDQdt/19bZUSFszwfgW4HNINUJumP1Qauoc+qZHKtcc=;
        b=aLVX79varBU6K78ZkaZxYNmR52avQzDcZSBmiUsM/vtpgFPyRiUnEmVvw4YD10BjFr
         jiNsminDfaKCqe5Xlj3dBeLVoeejLBnK4wIuqnWuXlfSJWbhtJ4lW4Q/nNRM6fKhMsD4
         b3arvsv6FUAKFRvach7b2x5wd7zcKZk+OgW3mmISjW3HR3oke17ONi1GsQlAs4O/5NT1
         tUwbhOfiLS9v5O3IUyrFpL44KI0N+1YE5HS/yhyFDY6gNrRc71x4LTety3xe1uV9c/jE
         ZwtF5VwbIfVhoWWQIrQ2GvIoY7oNIZtOZwJ8ml0Igba2Pago53sNo5iE9ZsSAsaC4LWh
         +MhQ==
X-Forwarded-Encrypted: i=1; AL+hErGIZ28q3T0tv8HRVcU/IOKkdC4Fx7zs+Fdwu3CDDbm1bDrQohSdRYpPCWc0ved7S08uPknVo/GUcw==@kvack.org
X-Gm-Message-State: APuU4Z9G7osagcbfY0W4yewddqKWCfwo0BllgIkENSg+6fzumz+FTsJw
	/2zkPO+gJywcAaJti5xS7GcogvpD9oXPKZsXH28lWyp0cRl0HPTwSE+jS1diCUAMZsU=
X-Gm-Gg: AZFdTZcemmIWUgO5l3RsYKHuPpOB0Fwsojq1ft/Xa/NOcn4D0FI32NRZ7QTX11ULZck
	l+NOmmm4CKHmj4kg8j+JJ3Lt7FrfiiB5jTNj4z50zQbokz8FwlYzW9Bivq2HNht1j9zgvWUiiW1
	GD2OfDEkAxMDBLHpMGevK6etZBjbC72acn+iN/OSiBJSo+dDSNqhao1k07Cf7BGNnEJYLvk0y9o
	+rWEikcYMtlEIhnMGrvaUm55ZMXGFYfxb4sHg0TXhyHjlcKzrB10YTo4y5geiI6ob/+im9A1v22
	qOCo6Y71nMui1dq+wc1NecfXVMhHh5BdKSFf1MQ+Y4YGEqtBZ314ZabssTvcgVjdZyJhsMXyuYc
	eBgwvQJitmz9q6GffUdQnTvGx1Hx5co61zXQ7aW+g0+747+7SHoZ5FslQAlnK1AHcVn//CsKLA5
	s9BBXfCE9cKy3CyLz1B6xeVWUlk+DuGP26Jk6Ljss1SE9ddG0npescC6a6+18ZDcZLeLd9tRznA
	65rpVwVLPPOAUhXH99KfyuLKB4uHtLrRXOmPuNPY17tlX4q38rhdZE85UrK0PtbSbJKh7revHau
	CHTNSHuthqyK9wu+a78E/Gpp/7oEk3iDms8GEmSA/kPKmE5///FSSr6sZp5gzeNj1hZEpNutFVN
	O4IQZBv3XnJCspn/XuHRexfk0gyLds/bNQ4E0pTXvxc1gWa1gtaqwhF7x9x8x9XRao+zMOpOhXS
	P3+JSa8WjE3mV5PddODWN1+jMvhSVH0fCV0MEdmRcCFJVmrJJJBGVkQz7MUkgtaMAhEGJXLzRRb
	3Ls8Bic8btlnDJcXXLk
X-Received: by 2002:a53:ac99:0:b0:67d:be3c:9582 with SMTP id 956f58d0204a3-6802db043f1mr1819086d50.74.1796862775179;
        Wed, 09 Dec 2026 16:32:55 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadb6b9sm2143769d50.12.2026.12.09.16.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:54 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:52 -0500
Message-ID: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at boot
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: 4DA6BC0004
X-Stat-Signature: gxxsh8buwx7jkhmr34nkx68swesebq6s
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796862776-932319
X-HE-Meta: U2FsdGVkX18WPojToTZnyAh9H4+jCXoxDB1ChLiNpV1r2+ubzP9PzMWwy5rit4RXuHwybqcPKIEeE5D1zkls0bBvCABxcz44lANpRd/alznn7jkFeWWwvcyyT24q3WrxAW40pu5L0i6cW5szlrf+jDsYbMRWrMEQGgMjouMW5khwMa+mHA4uAtDaZXAHNpypbLg4eQ6PSNej0PnXbUtr0RDXoCiewWBr6YWduhXep7xuHKl6pCth5ozF9vDreEKQ/13p6HxlEvRW7HyySJjNZpKmimzToSjuDZte92bsOyMfeyPHdTGKyZ4xCieqofFaMLC2INvUUM80lMuHyG7PKAzeicr2RqF2PM4zKLOIgcWlO+3o0fqDPIGubHmIqZSVDmNKWsYkEwx/AnvVj3hRinhM4EKvcKJ7KkLcu1AGoallq8qDs5tgtVE7X1D2WVJ3CXRdfjXdNOtgAZ59MDZNDlTBL3pFugGaOiZz7pzarmSlziWb/y7nNvAsn/onJWY4g+UaV9Ww2BigOraFfvTV8b6FGSf0veiY/QRKujqdBS7sRKE0vlYJAr+hPIwzEX2Lk13iSDKZKPkkVFqyuQHZiFiN9gwkHgU4sRFEU5e6pFQ+30NQPQvEtv0eUVjFacAFDc1Kuwa8slCDLlNmBDoqaTarBWgTXqGw0qm0DGgonOmXIcEKdr+MBrLKafomqCzbYkeoiEYo4KQ8/euP27G1Hx2A1JFb1dZL8rwmBUse+TUabJCdd6llFPxwvxMR4v5QytOb3IJXzmZz05Arp1493FUJ62ivswcr9NWhBmXdVNOjPqp6Wbo5YuMYb48Py48miNd3EybYB7EKkh9yQJRy51P26MdL46SEEnv+eHAOe6RSMSOn0lwXSrbqLf9dCRu87PkSUXJyU0UydMcGwI9w0VKm66RTrJO0x1lh4BzCWDi1y5Egd7PkKMmIVpaR3OkG9MwaSGgoe2Fsmm16kst
 rK7Bi37/
 flFSs3cA5yszNxEY6DFebXBlzAOkOOEOpioTwxchC7THIlRd6A8yubiCVrC1jewurZxeC8AFM2rYBhOAPz+hEqdGeegFW0FlDZL5kqUIV4UYLo2qcf8TrmSMJnkN+rQFZR2tMazx6K2vubK+13p9zN3zmk5Yyyl525d7he1FMFmTSS1d5N4wXp1jwFF3fpRq8c2HISPRhSygwPscIZBRaUA+aE1G07UVnaq1KqnZrJNrKK8bZkLr4uutpHo0Ril8FgSAcIPqeUjtBadmGD2h6pYblRZ82ePUJ2yPVolvrS4p91ghnOYw6FFUr6HuirVnsc8RxYGsnunuRGGhHHnnxspgEQR8wFUBHG0GRFUq75kuJf72f5ROx5UAxE3xE5nxC0ZT2snqU4oYXsBEMeTDO3F2/j21GaJWdaN3BSsQfGzzHPjovaQoEHZsPGXpF8j8OUd8BQN5nPlP2r0gYIArO22NznhvJMD6uzHMRxw5/CMep2JZr5E8o1EVh64wck60xK6bklpTpSejPNP6bCoJHa8DHU/D5zapPnkvS6wUtJp0AGc77CZje0x0ZFQYN+XJY7JfBpHrn9dU5wKvPBFCZJ+SUjSGb7ejyYPabA4GI569bPJ4fJV3IaYRLTEkjiFj+BuhKSP7iKpBSxalM0eIUXh8aHd1T9Qs75VRoFgrJP61bLhnbIZtX4SmyrKKLD96Jrg3fAm9iaYHOi0s=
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

v3: https://lore.kernel.org/r/cover.1796692823.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1793718940.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793094611.git.chris@chrisdown.name

Chris Down (4):
  uprobes/x86: Don't warn if the new trampoline can't be unmapped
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


base-commit: 5de611897f30f5c33d3bc62b67a5c51c225917b4
-- 
2.56.1


