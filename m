Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1E0B606A335
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vWgNs/E5
Received: by kanga.kvack.org (Postfix)
	id CA9926B05BD; Mon,  7 Dec 2026 22:46:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C81666B05BE; Mon,  7 Dec 2026 22:46:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B706C6B05BF; Mon,  7 Dec 2026 22:46:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2E1536B05BD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:46:19 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A5A5A160B63
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:46:18 +0000 (UTC)
X-FDA: 85519428036.29.CEAFE30
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	by imf15.hostedemail.com (Postfix) with ESMTP id B5F8EA0007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:46:16 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="vWgNs/E5";
	spf=pass (imf15.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796701576;
	b=HkYkZIPi4KnomMy9boBOEkLdFJW4IYJtto5k3x7em9tMjlT8YYSFDwXsqYW8YJSYJWdPWP
	w6wOiWRydnE2NVMg5SxIjALivq6BQIYiDvdSAO72SD4yfknNC0HSBqOh4htr931WgNOtBB
	Q3a2Ugwoz6fgGtHk6kOa+bEfbQUks0s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796701576;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gga4/HsdR2/u/ii9kAQD0+xRANM8Uz+ZNUJk1j7DAX8=;
	b=zg0ih8vTpShY9W+Nqc+BkUAj+c8mLqLGx/X22sRhWThBeK07h/pr6tlJ0HByxj/sArmDyp
	IBF2JaGG1obwT7xdnPbckSTFeFCbIA7VKZ0W+a6n38wHIX0nRBzjbxhfpbGAatxzYcsQDL
	rfDM5s+OCBUpAPPIbOv6xpNSFjEw0KM=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="vWgNs/E5";
	spf=pass (imf15.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1727062f8f.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 19:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701575; x=1797306375; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gga4/HsdR2/u/ii9kAQD0+xRANM8Uz+ZNUJk1j7DAX8=;
        b=vWgNs/E5p7K5l03OvqPwDaYJt6hb/PIFXXDLuXxaQAR5dnq/532fiwjhtUZDZSLXay
         XZNApfze5QYznEgcU43pcbGr+rNZ0/e0PWP/Da91jNndg0IoEbR1E8aMxyL9wd2Higu4
         ehgiuQpStwzPey7QVU2wDLay1dfzsa8YbLhpo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701575; x=1797306375;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gga4/HsdR2/u/ii9kAQD0+xRANM8Uz+ZNUJk1j7DAX8=;
        b=i7ZRHPIQfYw5D+iWzYySFwL62mry2VkFE0APcnGq0QCXnRMVUnkc3M4LH23ay1QkbM
         mtFcIcMFib7ZQq2JhnuePcqZ9re23cBE0HBN/jIsdZ5+MMaW2lofN8UrsymKgaD4hCxT
         MNROTQkVNRHtDcE5f9f6ZkRA5CdGAILB71JpUSp5HNjeuCV+XKquau3c8H1v9iEan5wU
         NIg6TM8hF/dtnJWaCpM4OBWKI8S29rzKKs2q+fnn6sbKpiPb/wSzaQhGzEIVWIPcaaDK
         V6fXK0MTesbNrxCGUCyE1VuDWHDqyXYnn3h+mHztDpGcyB9lr4BPBSkNuRsM27qqT6zC
         guug==
X-Forwarded-Encrypted: i=1; AL+hErHVSWFH/KVKxfgPCZ8g+/8dRTBQvgS5MdDOLMe+vg5yiwRZySf/+wMxD8PyMINwlOx1zO1ssbMlRA==@kvack.org
X-Gm-Message-State: AB4q+uGmd6XJXHwO7KWuDNqhOUfsWWyMqD0mFlh11LgRtvAZMlYGE5Co
	5mREbUsqoQ1ktQjz9cBf+hcY+4PRjqZNvOfQSd1NnXs6AP/HBNGTqUYi20NgcctIUe8=
X-Gm-Gg: AZFdTZf8jIa/LJ8QvMryOuJxowTyxtx/MoG1cv+Kbf2aqpg6UfKQom7kW0cPGM7isub
	QsNGIi0ofbimk4mrzReIC0pudySP9bbUKqgB2r95u6sDmxkhLrxGYbnoX9MtKnGLBk8WRGZqKTe
	kS9r5ksYWh5rn9Eu9N4M6xrefS1laWjdujRlhOt65LeJ4T45I305/CDz656R8b4cDqcSzNg/eca
	UcUes/pBTtKm9K0juEyFh/sPDb9u6hOOjeHPlRm4Nbv7q/P760D6sda2jde5pLPKAqRkrmtxw/l
	kvbT3nd0huoBNxq7/mV8O1O/eAyLY8tZ5T92/hUTKG//g25QbtXuTCwdj/0c1SYYi6Nc8d4/muH
	bzTleHKjwCYqq59QQePMxhsoIjQQNdqrdZP6w6Icxj3zWRm/AprGFR8quX7jxnBD0uMsDrXPrIs
	rcTEwbNGV3SiyMkuCSeTDgeaFExjQ9NvM3VLP0gWuHjjbcrFMN2bJPvAMsoXZcH4GVgT06Jsxgi
	ArO1nQxOgglGOVS3LNOcx/dzjIWKdkWIgc+Xz56+vTfsrKR7fR0Cm8/kT6cXEcgHeH+lKKWYLOn
	grJtDzm97aKE0BqDJVrygP6TKoHwuZ3oCqVW4MtqEIX+ewf7JnOBFs4LLuGCMBVRgtf8bAer9u8
	YXCfC6FtaD9Xy2vyNG1hHOtIuThzNqHd4b6WocizuO380sbL3+UnVZ1TVRnI5Er4ECITqLapiCS
	cRoq7+2RoLO3ZQIm2gOxjpnwmvEu9PJEdDvKBLKNtBQny1oyN6BlclTIbTQ84X
X-Received: by 2002:a5d:5888:0:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4d1e8dbcc7bmr24127695f8f.9.1796701575279;
        Mon, 07 Dec 2026 19:46:15 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc422sm4900297f8f.37.2026.12.07.19.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:13 -0800 (PST)
Date: Mon, 07 Dec 2026 19:46:02 -0800
Message-ID: <fc20abc860f63154161465bcb7b0185ec90e1f59.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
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
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B5F8EA0007
X-Rspam-User:
X-Stat-Signature: fnzd1k3do5k9exuytgf75win4j88sa6f
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796701576-76809
X-HE-Meta: U2FsdGVkX1+DtP4I/YvozWzReZaUFopl0zvoh3JRUIzgoJAHj8vStEJp148R8o0ITkOGzHXWordp3U9cyaJtUyCknyiTCED9Rj1FOYWd8UY9CS5Q3unkf2JxSDsGEr2gB3iAnk6q0eBu7s6KrX/bpZrIA24bI3q5Om61m9/ZMV8KnLMcj7j7mPG+1tukhRcU+yNJycxc5ameJVhtz9HKFdCv6ReGvIUudh7D/wlKv1+ej1R0x69qQkyD1ynZDE3RVU5LyHFEMFdOggHOR0bvCTH1NpzM8NNg06uKmMeTVMfW+aCObwBoh2SeSDzePDuHboD0lFM2o1v5pgHUbmCn8wiUTMIzWgzynY2fn8zmvk+HUgEkzDGw6ojP5bjc3ZnaYMzJAapoLDcB1JZu9BUOC95xCuOcflxDz+YZ+zJgiybKNM//Mm6rNGc5aI3fYn9PlgKzW2DuPVq6v3IEoTTena3iupilceK4Att+9h/R5REypfNW+3yIU8AH5FvTOdPGP1qqE3eMiyVbhTbfLCoMiOVlXOxz6ucsUQ+5XWjtkGrInFhACh5geaYthO1rK1fWd2tnStaN8kkxpq2aHsX8kg0FpPzjSnM+rZlNTTht2VB6QFd2PCmovKfmSQWBS1W4uB3/52cWc0weMJQNo73zSihhcYatn0c9vIQMrY3eVjyax45UWgdLjKxz+SsnKKCE/ec+LXdrE9zzBSz49+diOCDAAyurb4+6QC3/EZY19D9Ym0ByuI916PPItXDH6JRK7U0EaZH0ShzZg99jB+1lnarlQ3HqafEDiu1Q92TH9/9cuamVD8CprzyHCytsi8Q7Y0g9GwNgMscxx6Jb55zOd8JoQh6zmIE5Ql1nWHNYPj4VYr7bahwY0Uv69YnK+8Eki5roRbuisY9Hd43dE7nveATdC1aaYhywaIvqzFmkluGvUzJ2nwSxhVgTq9JK9TzDrjEOGbwGVL0XOJEwhRy
 goG/xxcl
 oA6EQdaqs2Tj25T4v0CxXuekUMUMXHJi5tTi0ZqV73a2U18NpB2XnTInjBNA3yFEqrG1UozPfgmjb7BPJu+mU9wfl8pDFdTuZTnzj6WkJfCG3Ft9S/H4sd9VmmbHo/BGzCYtjePnfQmG5do2Ok5EFKcPy3tm2C+yOHYr3J/D5QdvQbOZplnhDK+Xe34rSYGxVt5oQi/HXJ+m7+oDTjc9AamFlS3gDrctEeyHqDLjjdY6USr14J8Bg8IAb5gmMJ0s9IoVemR2+Ex72WlRxlK4LPSKH+iPtyQXhwz/4b0bxJupv6sRbqxciQ+Ac67SZw0yrWBmOzT1WZ8IwYVS5UONaITDRlh0SLXn8zGeElOEFD9H8+hDF8LVJZqe2CwHbMiRZ6m1m2boll7yJn2ytk8Cliug5I0xDB2FnPa0hTb7ZR4rycDhaG1CdwnGDOhDZmU2dXlunWXw09MmY2pqvzwPmCcSPz8LFw1mWi0oawvTm/RmRXJClR9wITm9jQBS9ohuHQVSS5UqvWlbB0+2UNTc5iAwJ9CZtc3zKkgP3Xz4aIYaC/AHlu/UFjWK67VdAfEQTS1MDxJ8tVkwA8/0n50ixPXOdc04FyrmByUtJGWtAQi90DYMFd1KluCZ6wby7WtgFKERJY/tCTl5q/fGJB3/UD9AZjkjsvzUFxpnTfuHEQH2opMC4dUkFpNT3yiqdoFtAm5TFzjhlx0dAKMiKG3LQ+OG6xgPBS3bLi7doakF24Ga5eoiAOBrZLvd1luOiIRkinrvmSCQgA6DsMQisl38v/reV0J+7HTX4xrmWdmu9wkOpbTShOfrTQfKQNlIHcQEOs/1ByRMatV+yfjmwkoYDwLPheLkhG1Ol6expz2iGc4Z64T6Y2LZqntc220DDjl28uBiwYAhZsGaQRLClEwvmUywie772vZAX+e+naduxIO/PtlM9nPI3iZ81VgyDQ3hNANuH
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

Since sealing can now be turned off at boot, MSEAL_SYSTEM_MAPPINGS also
no longer needs to depend on !CHECKPOINT_RESTORE. The option is off by
default and already documents that it breaks CRIU, so let's drop the
dependency. For the same reason, the documentation no longer needs to
say that it can't be enabled universally.

Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html # [0]
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           |  9 +++++----
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.h                                        |  5 ++++-
 security/Kconfig                                | 12 ++++++++----
 5 files changed, 36 insertions(+), 9 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..3d01876de9d9 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4606,6 +4606,13 @@ Kernel parameters
 
 	nomodule	Disable module load
 
+	no_mseal_sys_mappings
+			[KNL,EARLY] With CONFIG_MSEAL_SYSTEM_MAPPINGS, don't
+			seal system mappings such as the vDSO. Sealing them
+			breaks software which moves, unmaps or modifies them,
+			such as CHECKPOINT_RESTORE (CRIU), UML, gVisor and rr.
+			See Documentation/userspace-api/mseal.rst.
+
 	nonmi_ipi	[X86] Disable using NMI IPIs during panic/reboot to
 			shutdown the other cpus.  Instead use the REBOOT_VECTOR
 			irq.
diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
index 060c9829306b..0efdc5469085 100644
--- a/Documentation/userspace-api/mseal.rst
+++ b/Documentation/userspace-api/mseal.rst
@@ -143,12 +143,13 @@ Use cases
 
   If supported by an architecture (CONFIG_ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS),
   the CONFIG_MSEAL_SYSTEM_MAPPINGS seals all system mappings of this
-  architecture.
+  architecture. The ``no_mseal_sys_mappings`` kernel command line parameter
+  turns this off.
 
   WARNING: This feature breaks programs which rely on relocating
-  or unmapping system mappings. Known broken software at the time
-  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-  this config can't be enabled universally.
+  or unmapping system mappings. Software known to break with it
+  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
+  and rr.
 
 When not to use mseal
 =====================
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
index f519d13e119b..82245fbdf250 100644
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
diff --git a/security/Kconfig b/security/Kconfig
index a773985726a3..3af1b94665fb 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -53,7 +53,6 @@ config MSEAL_SYSTEM_MAPPINGS
 	bool "mseal system mappings"
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
-	depends on !CHECKPOINT_RESTORE
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
@@ -64,13 +63,18 @@ config MSEAL_SYSTEM_MAPPINGS
 	  No specific hardware features from the CPU are needed.
 
 	  WARNING: This feature breaks programs which rely on relocating
-	  or unmapping system mappings. Known broken software at the time
-	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-	  this config can't be enabled universally.
+	  or unmapping system mappings. Software known to break with it
+	  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
+	  and rr.
+
+	  With this configuration option set, the feature can be disabled
+	  with the no_mseal_sys_mappings boot parameter.
 
 	  For complete descriptions of memory sealing, please see
 	  Documentation/userspace-api/mseal.rst
 
+	  If unsure, say N.
+
 config SECURITY
 	bool "Enable different security models"
 	depends on SYSFS
-- 
2.56.1


