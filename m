Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A5F6606A327
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 01:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fShKVGxU
Received: by kanga.kvack.org (Postfix)
	id 516326B05B3; Sat, 26 Dec 2026 20:45:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49F8D6B05B4; Sat, 26 Dec 2026 20:45:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 366EF6B05B5; Sat, 26 Dec 2026 20:45:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AF1906B05B3
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 20:45:40 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1C1C1403E1
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:45:40 +0000 (UTC)
X-FDA: 85588071240.29.16F2B6D
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by imf06.hostedemail.com (Postfix) with ESMTP id 5CC90180004
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:45:38 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=fShKVGxU;
	spf=pass (imf06.hostedemail.com: domain of 3wG0wawYKCL0vxuhqejrrjoh.frpolqx0-ppnydfn.ruj@flex--surenb.bounces.google.com designates 74.125.82.69 as permitted sender) smtp.mailfrom=3wG0wawYKCL0vxuhqejrrjoh.frpolqx0-ppnydfn.ruj@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798335938;
	b=f1gFwcPsPlW90XW7jVF6ccVmwdDWTP9MeYpTvtIOqRGtwxUaU/HOyNmHOOV7CUVzvGYOio
	kdRhsbKyyIZo5V8I1DXY/nP8jr1IrH/s2IEeibwzxhPfuXkONIuTaomiBsrEEGDIoYz9fG
	K4c0Sne0II+Dk9tdZ/h7zvlSNANY1vs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798335938;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=W7pQyFPQTHhxfmyUfnGVtFcjbJbGbvfiuqFYa+z7GTE=;
	b=5RT+UHAAbHB9+NG1ImERstyxLy49FJA6AzdvsDjSILn+8TPxyWHQcgzR6YzBSiqE22mXBg
	dBTbFxLiBsR5xnqjC8ODEsxVKQYP4pIPTfKMZ+MQfx0JofXB8UU1wlVAmNhjpL340SIFXx
	FxKOM2BSpnxnr53IL/Jd02E2P4b12U4=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=fShKVGxU;
	spf=pass (imf06.hostedemail.com: domain of 3wG0wawYKCL0vxuhqejrrjoh.frpolqx0-ppnydfn.ruj@flex--surenb.bounces.google.com designates 74.125.82.69 as permitted sender) smtp.mailfrom=3wG0wawYKCL0vxuhqejrrjoh.frpolqx0-ppnydfn.ruj@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1d46385cbf3so3139929c88.1
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 17:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798335937; x=1798940737; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W7pQyFPQTHhxfmyUfnGVtFcjbJbGbvfiuqFYa+z7GTE=;
        b=fShKVGxUNmgnc36PKsfJJNYPBlzjleKrkJjK7g5zbo5+vARC//xz5I+sVTh4G0TJj4
         oVcWHmnRuY7F3iNwfVuyBsAmM6aGjCJbZ/LLe3gdnWZVdIC41r/31qsZUSUVlo757Wf0
         eXec/L5Dne07iGXr2cVG9nQlcDCv4kTSyCHbKWxS1FNY7X/js8LJb9weZWBH6MLC3NZe
         CfVF+vVOmlRpMxm1uP+ZHsOf6MuwiRshkMDf+ZHAtIhDRPLOQKZEqugLs34YIFiwvxXK
         Ck76Uc5ueHmOg3IOjmv2b7fAcrxC3Svl9Sb70AQTfq1cyZkfs5oEwcMsvR8QeVByo+TN
         mlzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335937; x=1798940737;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7pQyFPQTHhxfmyUfnGVtFcjbJbGbvfiuqFYa+z7GTE=;
        b=bzJKeCZBxkDOdCiWuSiDQxaYON27tIbs7JrXYbKddOBD5ICvC6AyyC9DqfkTqwyHCL
         2yIlGA5/O05jfLbds0KFmNBdyp+dHacP4hHbjLqPkBRhXsnZ1hXSTr/Cc2P8+1Yp39xa
         7eM/dLoPrn0BDx4TWb7L/w4Qqvi/OsNrhYBaxOsOH0kUs8SE7XW1JD9JiHz+8U5mv3gc
         LuR9urwt+V0zOdLwqvB/SDtCnucUVe4VTYh2CTM2A2l6CluEpdA/zrAPLoxryw5I0UpI
         kY4MQbOpRNh0OLf/prAQQM5kE/1CXo2f0QBYLeg064lTik7vOlfsloh3lkoxv9VMrF/m
         0Qaw==
X-Forwarded-Encrypted: i=1; AL+hErHgVIfvs9+QsP/Yx2SuJUJ+DHzPLWXC+YrABIvEKhUfZzn6xDavNzlqiLRTnkbQ3EI/rCLk4wsJ5A==@kvack.org
X-Gm-Message-State: AB4q+uGCDT9l+Nd5NvZgZm+ynzRsZ1hwsOCsiGp4I+7qbkJCBwtmpzhq
	dh2AxadCUoKCs6iFpSBCj1wPsdkmde7C8khgi7UXSjZWH63YTc8ICPQjOBmRy77yZmSZ0peqGoV
	tFuXMtg==
X-Received: from dlbqj14.prod.google.com ([2002:a05:7022:ec0e:b0:1b6:68fb:e550])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:6987:10b0:1b6:2b65:a590
 with SMTP id a92af1059eb24-1c9b81886f8mr17257542c88.17.1798335936752; Sat, 26
 Dec 2026 17:45:36 -0800 (PST)
Date: Sat, 26 Dec 2026 17:45:27 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227014533.2705394-1-surenb@google.com>
Subject: [PATCH v3 0/6] VMA locking API cleanup
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, ljs@kernel.org, liam@infradead.org, vbabka@kernel.org, 
	shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, rppt@kernel.org, 
	mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, surenb@google.com, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: 5CC90180004
X-Rspamd-Server: rspam03
X-Stat-Signature: zjr4r5ekwek54877seewoy1au8zcbr3f
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798335938-161258
X-HE-Meta: U2FsdGVkX1/s5OnS4fDu+r1whdArhHcUoyxDuFwIbfaYiH/Ssz12aGnQ8+R5KiQFdH81dr3pC/+kjD519FpZmj1iO4UARq4sWw/gv96bF2HM7vxUAclGMVWzee24gGLKQfnBCjbKIFizuuvdVVlwRlAHdu9r3blWT16H4N2pAuajmpRKs1Nw0waaUaDeJtaG+PfNmje2m3wq5gAL3qCZd0qqIqvW+p6P4W4yfYzvc64pYrftchVqNj6tH4+m7U5O9/2GbUrr4abU6m8jDfvvwVv3Cfpg/V28csl2c3WaoNRTXyvv8hmwoukN8qsFTDzWjeQ/a9RW9Jy+sS5bcnpgfc5M+INvzHfdOHWsp78j8tRhizZgcGsuyl5pOoN2pYXFLjyaRP8wqZPzRLxj69x5GPshT/6LlH44EdgvjGpEW1JX14WYpMPyLaytbCeR4vbl0lEl6XzFj9y0NtPGJ7Ucic0cY3q6xzHDpCjP1khi3OlavQCd7ujZOm4/gswWtnvaQrQOlKRD2dwTendFRyFxdszjkPu1xvfa/YGksT9Z8rXV9MAJbJL+tcM5BBkRgWqJ+aX/4Mwu/mMtOKa1sRP4uW3XqJIOVZX7AiCFTNQzRBEmog/K1EpsHO3nRJV3x4MmoqswyC/6/cn6vfwY9stu45VoxzJ8nil4vfwVQaTBLGn+UQPM6ypZDFSxQdVPqsm5tuz1T6MQA6oFE+qX6xxF0tQwwGVHFWIjEdD10J3AajiE+lAtwuKmooJ0MkJlc1Nvr331Vza/T33xEFsTRg3OoMe6wgy62MmTVgIyTWJDz51pTusN5UHHudxwNCzqYBF7ynlrCPstgj2QWg5b+8XxUKfWlz9SY9XUUPCLQCQRFlWW/8OfkudiwffAVkJJcy74DPG9bvADn7nPsyxu0JxGpa8PI08MZtqf5Itni+/C2KobNTOAUo+/IdvAIvLgW8ddGH87V5J2iP0kDfez3yI
 dqoradwc
 3p9+VVYtIbuf3Kz3n4oGju9MakLNDE29GuFW+20/BQ7HaDPhne8qNm6Y2LCBb1rWkTn5B2hLpmNXC75CgsUdIJV0TRzvfXPxXaUge2xVuzsZ7OWLB57AwfwHZ7XpCxsQ8KhVqZhL8ZJgGrtJz8FD+bLZ29jd/cB54/j84UOmb4Jd9JVHcbhCsRwOBxp5zt2ALWkwELBDoMncqO1GaBsYulC1Y9pZzJaWJ0ol+fb9LkoRtpOmavBEBOnJKTj8eveE1Zkxm8A3xqyIpbfRZ6TK64Wx/Q6cAlxVbqVuGbMepfB0oZJP5zIo79m3Sq5zy3D0eq72TEIeQf+IJHkjYU22587SnBatoiHBCF4Yv3SHZ1cpalJmEA61zPSnwMUXeLHAdjwuaBBYFpe8aWh94X4Ln0ULCV5WwKI4TChUXPZaZsFJrpN5KCDAxMzcdozNL26jPs052vnRYLNpFI57ldgDUIe95INSDSLRWeBpOUZzOZ35at4IV8UEHpyo2KBYYoOvegMsWEl0tskLkxG3/QLcZ24G7H7lIxlvVoClA/96N14FrXWFcKsBQmMvD0ic/I5KXcc3kMLXpHEPZj7xwGJBOWctMOJ9YSSfa0Tobr55o/gdk3sfyEO1uIz3YnpIl2SVhn54C/VF3b2pmRbRzKeTLR+m3V5mNljkGDFqLKtUiPc/KeeJA0lUA+Fy8Be+pDA9e1GgQv7bQORhWudObZa9UkMKNKkBvlSFL80S5lc/SbAoy50Yrv/QjuUyQhdzPEju4BTQV+s2kV7ujBfC894fNtfn5kGahE5wrMmeX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix a number of quirks in the current VMA locking API which make them hard
to use and maintain. Consolidate duplicate locking code:
- Fix asymmetry in vma_start_read() which requires RCU read lock to be
  held by the caller and might drop it depending on a failure. The new
  implementation keeps RCU read lock untouched.
- Disambiguate error codes returned by vma_start_read() by returning an
  int error code instead of a VMA pointer.
- Handle !CONFIG_MMU consistently across VMA locking APIs
  (vma_start_read_locked_nested(), vma_start_read_unlocked(),
  lock_next_vma(), and vma_end_write_all()).
- Refactor part of lock_next_vma() into a new trylock_next_vma() function
  and use it inside bpf_iter_task_vma_find_next().
- Add an exclusive end_addr parameter to trylock_next_vma() and
  lock_next_vma() so callers scanning a bounded range do not lock and
  immediately unlock a VMA past the end of the range.
- Consolidate VMA locking code between walkers in fs/proc/task_mmu.c and
  BPF's stack_map_get_build_id_offset_sleepable() by introducing a new
  struct vma_read_context and vma_read_context_*() APIs.

Changes since v2 [1]:
- Added Reviewed-by tags on patches 2 and 3, per Lorenzo Stoakes; dropped
  Reviewed-by and Tested-by tags from patch 4 due to the fixes below
- Ensured vma_rcu_iter_last_end() returns an address greater than
  from_addr and checked for skipped earlier VMAs on the -EBUSY/-EOVERFLOW
  path via vma_outside_or_skipped(), per Sashiko
- Guarded against 32-bit u64 truncation of data->next_addr in
  bpf_iter_task_vma_find_next(), per Sashiko
- Fixed 2-tab function definition alignment, per Lorenzo Stoakes
- Removed unreachable -EOPNOTSUPP case and added a comment in
  bpf_iter_task_vma_find_next(), per Lorenzo Stoakes
- Added a separate patch to introduce end_addr parameter to
  trylock_next_vma() and lock_next_vma()
- Refactored vma_read_context_trylock() to avoid code duplication,
  per Lorenzo Stoakes

[1] https://lore.kernel.org/all/20261217155756.3506853-1-surenb@google.com/

Applies over mm-unstable.

Suren Baghdasaryan (6):
  mm/vma: do not drop the RCU read lock in vma_start_read()
  mm/vma: return distinct error codes from vma_start_read()
  mm/vma: handle !CONFIG_MMU consistently in VMA locking APIs
  mm/vma: add trylock_next_vma() for iterating without mmap_lock
  mm/vma: add end_addr parameter to trylock_next_vma() and
    lock_next_vma()
  mm/vma: add struct vma_read_context for VMA lock or mmap_lock readers

 Documentation/mm/process_addrs.rst |  18 +-
 fs/proc/internal.h                 |   8 +-
 fs/proc/task_mmu.c                 | 145 +++++-------
 include/linux/mmap_lock.h          | 178 +++++++++++++--
 kernel/bpf/stackmap.c              |  80 ++-----
 kernel/bpf/task_iter.c             |  59 +++--
 mm/mmap_lock.c                     | 342 +++++++++++++++++++++--------
 7 files changed, 526 insertions(+), 304 deletions(-)


base-commit: dc513b992f7a7370eb61ff27f0a2986313dc3b80
-- 
2.98.0.rc2.307.g244b56dba8-goog


