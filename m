Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F33C606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 17:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iZMQ9taJ
Received: by kanga.kvack.org (Postfix)
	id 64B316B05BA; Sun, 20 Dec 2026 12:27:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6226E6B05BB; Sun, 20 Dec 2026 12:27:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 511DA6B05BC; Sun, 20 Dec 2026 12:27:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C04BD6B05BA
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 12:27:44 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2BE12160CD8
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:27:39 +0000 (UTC)
X-FDA: 85565043438.29.944619E
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	by imf10.hostedemail.com (Postfix) with ESMTP id 4BFBBC0018
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:27:37 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=iZMQ9taJ;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797787657;
	b=y3mrG6zXhTeLiypvCiyqr8kt4E2UPGBY8/wziW+YyNHcPCOZTvK0LNXRCK9wkuaiSJhKOS
	p4qd1FnCrBYaLWoa4ZMGx9lrnukz9oIQftABFNQ6CoWKyguaSCx/Q1fTI3etu6KECPol22
	zRHqQ+0jR5RSdcg5zwA+ewK2ea0tNmA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797787657;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nNvM5s2koW/XwS8QAsQaiaedgVEBFa+NmvawiUXzdNE=;
	b=M82Rs7YiF277sSem6kRZgZueqsUk7FIqnUUokiVo0xz9DOf4kCAoOwZ3lodK0IcaPWJZ3p
	8syEOfqgKXNccwcNRBBptmw11pPc8DWgQK/9y5dD4cAoGU1aFcFmGOL1W9ryayZi2iWrf8
	6HXtceLlQHZIXYwAVuIRuQLYG78sSUo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=iZMQ9taJ;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so1378921f8f.2
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787656; x=1798392456; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nNvM5s2koW/XwS8QAsQaiaedgVEBFa+NmvawiUXzdNE=;
        b=iZMQ9taJYg2redqO4BOULBoWAEN0vvPRU8oGxsfXxUlZ+L7gpKtwjvpsgBrMXJA4Kx
         JTSaCaIUY11MEWHvpxDgkgAMkCGp/EaPujUpgQfC35P7A31yx/tSPad501+MvnPQeKBB
         juiyEsBpwWISXmGmuUZwOlc+cq7CMj8VxwAnk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787656; x=1798392456;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nNvM5s2koW/XwS8QAsQaiaedgVEBFa+NmvawiUXzdNE=;
        b=YfmfM14TWfcAZ0fkr0xEw2moXqPn9vSLuzRkFsnBh+gKAgt9TcIXkWN8s5B6eIv3UW
         eqit4DN47CykjbwpIQGUfnmrr3VjLkm0emWQOUnDeVi6u8CIwTK+8yLbrx6TUnMe5C08
         tEW8qYCoXEsAlsajMJUx5ux5EzYAZDNwR1P/hfrTi4/Q8JNouWngqx1CHYGWu+Lei6RZ
         i6CGKcG3XBIw8961diW80BcmuvlxQjgffGDokv34BJfdgF4jHqNl3fMrw7MmuoVL92Jz
         jLwyF1yEUL1T79/e23PMTtLR9AFnGAtnenbIAv8tN1fNLpYewXOrS4uEg1oE9e6r/j2X
         2Ypg==
X-Forwarded-Encrypted: i=1; AL+hErGZPIcAhI2dDauCiTGo0ljrky0WazfbwyLilqe3AJHHuG1kojQa0wHIO6YT3+Wal/omc5YcJmJzlg==@kvack.org
X-Gm-Message-State: AB4q+uHJZqW5MsJ0Vei4M9JUtPURPcPmYY2wy5ulUwbgKI7vAPPFQr+S
	GRhCnK6hCmwdlat7zOKI0UpFY4r3Jkzwo81eBzwU4DXBR7ig8QbixSJjXUoW0YpPYJs=
X-Gm-Gg: AZFdTZeQYRwS0Gme+1YMKx0R2fZ1bEfTfb/eJbV7dUsIfCLPKQI+rV73OCKg2YLx6SE
	Y/HCatr/j+ugjSQAUKQaz/1ugM+FBAac8EGwncFTiZvpgQ+y4l89ap8RZULkJXCaFQbD1TA/5I7
	Iw1BHGbkU/IUIU/LMA6GwyirC5JC6ydMN+XBCLGZMyK1GdirHsEBOREhflQloEEa+/ukbFm45Qu
	IlFMuSc+mg0FVuIZuWU4z7X7WP/NV3EXJ/z6/tjTTmg4nnOGiTOps+45/Q2KGlHJwIJFUOpTQeJ
	cx0Z4T6Fys37Wck+D3aY7mdEF7yfLwrNn8ET2gs1hFsqMSUcMxjD9IOaXkJf6jKUsKgGGcx6TUv
	U3Su9nxby/oI66nTgKKhZXAvCX93D+DHky7q9hzHDl44IZ9DzXYg7XHzox0f7HP5n2aAaSZU//T
	0XtwCQvdTvPvEi8f4uLS3kz1c7H04qESuBlF78GKGcs0gzXH9lkgA5LAR0Q+SpQUvfQFx8LzEbn
	Qux0KclIvChvTweN/eKWkn1S1BPgbGYETXga802UmSQZOOd8gID304qxwnczo+Q+jThxXH0dCuK
	L0b7Kz40+LWYadg09+naB9VsCL/3wx9aEfodDMtftuoeEkPC3GUYYAHbjtAnFMp1nxYuB86lJcp
	Sr8kVHNP9Qd8NWeKhPz6j0rrfEMdNTi02QtI2w1WgZcA3jlX/NT9jMRyExgxwxXLtcwMxguHS5A
	O757crD4ReoaOfL39CIIRe0hZ2Kzvo/EKexTSg6SH8ws8Hs7Feaenq+J2p2pkD42tPIqYm1+h9k
	nCbDPS/Xc3GHNEqrz1T4fmudYi4nLPr1OuCzaIC31s=
X-Received: by 2002:a05:6000:2c0e:b0:4ec:f2d8:3bf2 with SMTP id ffacd0b85a97d-4eee4b00a98mr8840972f8f.55.1797787655800;
        Sun, 20 Dec 2026 09:27:35 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e04e1sm11474756f8f.34.2026.12.20.09.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:35 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:32 -0800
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
Subject: [PATCH v5 5/5] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <fd0e3f2774741f89b5a06b7d6e077a45a0686804.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: ciyrj5nzjzuongr7gxyqnw8y3e9a4mw8
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 4BFBBC0018
X-Rspamd-Server: rspam07
X-HE-Tag: 1797787657-894421
X-HE-Meta: U2FsdGVkX189sz+T7iEVwsnBjbFKCgBWrXhGMBoIc+nh72wBL7aWqeRCKDg67k8nrojSORKyKXkRSC3XFnrlvsTtyPkBDIMXVndByrC1FLo1lv9AwOyJqV/Ku2sAH1mmxuCOuXE/C6rCIAgqyMPASJRooDqRPOK8lZNbEccxdRL3C9pfgw2YQYN5yPdXPNXCO3CS0tV6NvYwk/oTk++neTKjDXqMoXkS67LhDWGNIx8EHaqomUzEbiFkX9Ggalojxd7QYWxTqZhCwL1wrel39Ua6Ircq1cG/zC5yZT8YEBCgAe3oHKNmOmUWrLpslWeVyyfWSB+X94PR/Kqi9AOq8/+8Y+BpM8eTlI/GRFdYswPvHSrcLPtzTZOUsLCZQ1ZEVRXMB8OGPZS4UXV7ztYr96mhH+FsqAeq86krBzDzgvlBR5GaSvpsfQ/NBb6xP1XlEsiegSBtS2oe57KAlVzT3grqxI/wXsfASfoYfdBSniiJAu87wW9LNYjC2/Ti6lSCdsFCPhdWVD6KNdWfJzpf50vliml6mGhMW5R7UO/8BGtgXnLeqrQqOFtKS+n9mp47aYWSNcBpQhQg0cICb4T6EpTo6Fm4MXaxM4LisB6GlbanNxEhp60gstNwvmtMHyB+esuCKysowUwxMYwBsxHac2Ieox7IVi2g4F/W/KqncD6JIxgcIWSH2awnsZbLfmpffT/pUHczNKoMgv+hWSnKs7Igi5Tg8mOa1q8JeltDMXfVBrOefSoXF66tKiSsqO2z7hRis7SveI8bF7kRQQACFbAhlc58d4/a9DD2Av9ECxuA8j9qOWhj7v1c3VL+dI7/REZU/cmpvrmAEy7PyKumYL79xM+/NR94n7N8JO+Uudy/b8O4B4ew6Y/mS0jN5eUC/tH1ianO/Vo5FsKeIdP+kT2ewGq3cfMZq/wtSJs3XGJbUHUwFH8yq/zpmNJcvxkVYPNg2iw+EkFlWJhsBzT
 VO8TRD1s
 AhrBYRNr3X1Dkoa46NhDrqE9L0rHWUorDup7F/1XMqNaRV/KXAVTZuFf6BJlAzD775idD+BfCVQIZZVJVCtObR+rBQeOuNhyB+da9RoFBRJLyfsMRir4RdB4hhD2kM5jfDy0Ub7/4c+ZD9d9fHu897WOBsXie/43SkAdWT8Wj/GeuwufoPkoVt6wzO2KV2f/3i55LS1luvGpEe3C9hHg9htoVUHF2UqMFv9mHacez3OLQmgBgWNnPQXsCrcWj5ozy4+Zrk/M3ejjvXXAoz6JzqCZMH2jWchLRJMUsBGY6vyJcxfavZT0JGY7NjMCBBCFgigBlT4GK7e4A6m8ae7hduyBFDk/u4HHQKuFrVSzNUviky1j/KH5ycHS2/fBBAQkeZ++mhVLc4oKHzCgmQWlArOU+i8Ek72oydezRpEJSQ6NoGaO1/z5Ac4qxZJigpKpdWi67sn1AhbGyTf1h2OSAG+2CFAjuY5r52Iqp8xm2MdN5TY7IZxefqwtFAXHJOa0Efpg5EfqVHiBSWOQJR0xIFuAKqxx5lPtg29yAJFzFGdG0AyD4ClhNtzh6twA1Weo66fV1em02ZiA9f93JDYU+WswjipS8lj9A9II4CZrJycnZdhcHiaUPSa2zjsCyBJ0nS7sNlEmHjhd++lDWryVHyD8/Ibts5XyGW4bkO5hoKQ+3I4SDbXgcgRYJZcNVgxzyeEVT3RttP48Q8BbQaEXEBH6uoAPxzmslhOkcuVIrgepBDKE/fPw9IA+dpGoFJRL088JepgdZiqQHE/HvwFBZeh2Q0ka3hdt/9Ab2CzSL+BykExk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CONFIG_MSEAL_SYSTEM_MAPPINGS seals each process' system mappings, such
as the vDSO, when they are created. These are read-only or execute-only
mappings which every process trusts, so sealing them means that a memory
corruption bug which can pass a bad pointer to mprotect(), mremap() or
munmap() can't be used to make them writable, or to move or replace
them.

However, sealing can only be chosen at build time, and it breaks
software which moves or modifies these mappings. This is not ideal,
since hosts which want sealing and hosts which run such software then
can't share a kernel.

For example, at Meta, we build sealing into the kernel for our VM hosts,
and we'd like it on as much of the rest of the fleet as possible. The
problem is that the rest of the fleet also runs things which it breaks.
As one example among many, Reverie (which our deterministic execution
tool, Hermit, is built on) patches the vDSO of the processes it traces
by injecting an mprotect() [0]. So right now the hosts which want
sealing need their own kernel image, and this option is one of the
things which forces that.

So, to improve this, let's add no_mseal_sys_mappings. That way one
kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=y, keep sealing on
by default, and turn it off only on the hosts which need it. Kernels
built without the option are unchanged.

Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html [0]
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           |  3 ++-
 mm/Kconfig                                      |  5 +++++
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.h                                        |  5 ++++-
 5 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 4a5450f01d40..aaa6e638a22b 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4606,6 +4606,13 @@ Kernel parameters
 
 	nomodule	Disable module load
 
+	no_mseal_sys_mappings
+			[KNL,EARLY] With CONFIG_MSEAL_SYSTEM_MAPPINGS, don't
+			seal system mappings such as the vDSO. Sealing them
+			breaks software which moves, unmaps or modifies them,
+			such as UML, gVisor and rr.
+			See Documentation/userspace-api/mseal.rst.
+
 	nonmi_ipi	[X86] Disable using NMI IPIs during panic/reboot to
 			shutdown the other cpus.  Instead use the REBOOT_VECTOR
 			irq.
diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
index c039d782f9f5..c5c624212ae6 100644
--- a/Documentation/userspace-api/mseal.rst
+++ b/Documentation/userspace-api/mseal.rst
@@ -142,7 +142,8 @@ Use cases
 
   If supported by an architecture (CONFIG_ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS),
   the CONFIG_MSEAL_SYSTEM_MAPPINGS seals all system mappings of this
-  architecture.
+  architecture. The ``no_mseal_sys_mappings`` kernel command line parameter
+  turns this off.
 
   WARNING: This feature breaks programs which rely on relocating
   or unmapping system mappings. Known broken software at the time
diff --git a/mm/Kconfig b/mm/Kconfig
index 09b0c26a05eb..2902f0f8fc1d 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1365,9 +1365,14 @@ config MSEAL_SYSTEM_MAPPINGS
 	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
 	  this config can't be enabled universally.
 
+	  With this configuration option set, the feature can be disabled
+	  with the no_mseal_sys_mappings boot parameter.
+
 	  For complete descriptions of memory sealing, please see
 	  Documentation/userspace-api/mseal.rst
 
+	  If unsure, say N.
+
 config HAVE_ARCH_USERFAULTFD_WP
 	bool
 	depends on 64BIT
diff --git a/mm/mseal.c b/mm/mseal.c
index 7a8ac66dc215..271b44e628c5 100644
--- a/mm/mseal.c
+++ b/mm/mseal.c
@@ -7,6 +7,7 @@
  *  Author: Jeff Xu <jeffxu@chromium.org>
  */
 
+#include <linux/init.h>
 #include <linux/mempolicy.h>
 #include <linux/minmax.h>
 #include <linux/mman.h>
@@ -16,6 +17,17 @@
 #include <linux/sched.h>
 #include "internal.h"
 
+#ifdef CONFIG_MSEAL_SYSTEM_MAPPINGS
+bool mseal_system_mappings_disabled __ro_after_init;
+
+static int __init early_no_mseal_sys_mappings(char *buf)
+{
+	mseal_system_mappings_disabled = true;
+	return 0;
+}
+early_param("no_mseal_sys_mappings", early_no_mseal_sys_mappings);
+#endif
+
 static bool range_contains_unmapped(unsigned long start, unsigned long end)
 {
 	VMA_ITERATOR(vmi, current->mm, start);
diff --git a/mm/vma.h b/mm/vma.h
index 8ed50a9813a7..8f289f0815f8 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -799,9 +799,12 @@ static inline bool vma_is_sealed(struct vm_area_struct *vma)
 }
 #endif
 
+extern bool mseal_system_mappings_disabled;
+
 static inline bool mseal_system_mappings(void)
 {
-	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS);
+	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS) &&
+	       !mseal_system_mappings_disabled;
 }
 
 #if defined(CONFIG_STACK_GROWSUP)
-- 
2.56.1


