Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE909606A333
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jN+sjpu1
Received: by kanga.kvack.org (Postfix)
	id 0E9096B05BA; Mon,  7 Dec 2026 22:46:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C0ED6B05BB; Mon,  7 Dec 2026 22:46:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF20E6B05BC; Mon,  7 Dec 2026 22:46:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CCAA56B05BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:46:01 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 71303A89AF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:45:56 +0000 (UTC)
X-FDA: 85519427112.19.CC41324
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf29.hostedemail.com (Postfix) with ESMTP id 7FC35120006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:45:54 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=jN+sjpu1;
	spf=pass (imf29.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796701554;
	b=rn7nH7SPfU4Abkyz9D5X+z4XyNIZc+FdOIX1nqgAzBrF18/HHp/7ExU3KiHxv0GQzBSgtF
	lsJ2+VzDIslFSjtq64F/YU1PKvH4Qjvfd5PL55OWT2xEs8fq8/s0aBBWTer6geudxMzzV3
	PSn8ksH5YDOtCT1UKAhdkcLetFk/B78=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796701554;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZdlYxkipn3PsPzl5aBRgnIQ2sTs+HW+CnNFP5FoVfS4=;
	b=U+rCuQs4ogDaVrHsalHR6k48gpOGx0r8qtkiEBjTXxj53wneZCmW1D9/ZijpR5kMLCidFV
	6//dWh5kFKbPFiWQRjZgRJ3Cjhc+PftVU36il0vQEA5hJGISEWR6UEp/q1UPnoR65UN1v2
	7fBTZaLmn7ERekVe40Mdm/B9jBEFBk8=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=jN+sjpu1;
	spf=pass (imf29.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so25448055e9.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 19:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701553; x=1797306353; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZdlYxkipn3PsPzl5aBRgnIQ2sTs+HW+CnNFP5FoVfS4=;
        b=jN+sjpu1vWr0op4a3wnb73d5Ifj4DOqvAq7RYLY0+DeuhKbfrS+54Px2aOK2O/rcNg
         EbDWnITUwgzZCawEx/sKYXffwtqVcFVBRzsizSTsaFWsAc8KZZ7dsIuyEGXEk49gvn5O
         fAcgQTE1lsTgS5iaXT5nrej9f32LMsdI37v2w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701553; x=1797306353;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZdlYxkipn3PsPzl5aBRgnIQ2sTs+HW+CnNFP5FoVfS4=;
        b=ePl7/VRc+BMmffsgqsPyCx7WtgdXyW6kQhfHl+NfW89pLVM/RZX0WUxGZUMcCEu+je
         uJwvWfiLBlxVgAkFGfDsLmZ7DlnavK1LmLEAvsS/6vPd9K2JM6eJAyJEG8YIZC9a0kGK
         tf0l9+fTVA57PsdLCNU2D7OkJzQ41SQGk07flmxE35gZTf66ZDFAME+UWXqxMiGN3onI
         pDja4SXvRvP2jjUuouRLKygdCTwNEeXhuMlyncNocAxxZEu8NU1e0PbIxy+Sck1848ts
         hKDVxd93EBW6FN/PRwehrdvi+whzETBCtBV9cDnNz9OQ+ldX9U3ipAuoxciKWx6thauI
         QjyA==
X-Forwarded-Encrypted: i=1; AL+hErEnQehYc5iCbYTKQ4VjP3N3oVi0MUJZyEjVRdzEUkoCu507ve5x44TvcynXOatOeCZt4jayXvKDtw==@kvack.org
X-Gm-Message-State: APuU4Z9gLK1oahdFUsn5tJE8nn9tlBS2zVhid75fAC38CyAXf1BcEDB6
	6wiUpGrge0xlg2AllNDLvXFQY7n3QON/kYKCyzAPukptcIAF1PSClv2gEkHZRtaBHf4=
X-Gm-Gg: AZFdTZfAdSNk10d7n87pbRXHJpOph8aeiiPPlh48pD0LiMklo6oh1Z5lMkacsJwddlH
	VV4Cm9AI7WLhhI0zfXBGlczrD5o8J0sI+YDp2M5PGGtKWtgYAxb1W+fWhbZFJsp4Tu3j2vGldeU
	ga/5dD1ds6TkhjZ2ZZ5Qomx1fVosSA6Kpq86D60OrCdAQ13g9/21hnRFDC0KN1sZ0XrUioA1xrv
	DzujmF3PLCeRCEVZ6eGFaRGJdGMgA134CsxJwW4zLbTtJ36EOIcEPU/KZhOpfEUqzhGDkiQQMAX
	7Ue7SByh+R/OrPfJ/eG+RCL/WVx+ATDUKSQp0sTpdP4vaVzzDuO3+kTD46SpV+DSmLscMjjK+i2
	THE6dC+7pcIqY2vcinshO7v+ZH5H4oYJgfq6QWIb5UREGb9LF49X3RXfguh7PuQ6vqniwTifQlg
	2G3l2eI8s7hT01Wp9fBYh31jiuepToeht+ov77/JGTocw6DYzFvHGD6+SgZXR7KpmkKp/7RnXbV
	2eIRObwgoAQAId0AWEaXrjFXCcDvL8hwABMklU88HIVk+33u/BSVaihqtxsr7LAT3ZxIetbaNA6
	vm9rQdMsLI0os+eM0QBh6g+YtESypzelHCGpkKPJkyt8mz1rGB3rJ1eZ/D4hsqe7x8J5jv27uq9
	TtB012YsDoFenDTyJTyoAMZuAGl73nj1DheR3A+clqZ5qxMw/w1aOCLHbg2+apCwAedSqmh7syS
	JcWv9xiQ5qVILrJrFGzpGfjhDXS3wq42pgrY142/OjtSvM29Hi1NBEJYaF8JJS
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bbeb8ae760mr226794265e9.22.1796701552691;
        Mon, 07 Dec 2026 19:45:52 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c126fcsm32232635e9.4.2026.12.07.19.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:52 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:41 -0800
Message-ID: <2541b1f4ed333c38072c7f25823e039bb3de9ea6.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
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
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7FC35120006
X-Stat-Signature: j5bqtgsc6ks3gwhxz7aw55mkrd6uqiqu
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796701554-512231
X-HE-Meta: U2FsdGVkX18yBrkYTHqp6g1WFJsUcpDWA9lENeNix2n/0qiqH0nLzP6YYIq8kdn8jcuiPRu7k1b9e0H5gTqrbZi2ZDAi5phKmi5ghlD9TU/wpaaH3l43P+n1WfPNcyBnIMa/rwOOfKiFUf8qKARxIFPFToCCAVPpWpqUM6el7mPsLJ8zK1hskG/878uQwKVeWCz1N/xsyPVukD6kjEqjkwzSEQ+DoQxg+q30UltmL4S8ZUmJxTXrtrOEm/a2QeoslQiXvR4jBHMEbt29hTa4365Q07UnqYBC9CWVOYzbziRpqxRo/ZjckA52HkA+GsyGVftfuOBhnzcJSuELIvRBX+jRnPSxJaj9CSCTblole4/CWAHTZh2QHQJo1BYeqhGUuDuiveBSwVZ2R/fBzQJchIRtbqzYmeYf9E5LKdQGZE2S6bj+abbgBJmvaTz6ujKx971cJAYMxiWUMEMN4kK8hHfV9UcnOiF+KIWzi0YntrpY/ldnNZchEEb86+ESh9RhYNlBA8zLKJAL+ZJeg7+zHZlX3vu+iDnu4dHOKzQm/YA2gmScd2pJGgTJaaIiBLHXUrvWn85xUPm6JBGNtruEFalH65gsZpqKVHbG3keDK/5dBagHvvlabo70hrbaCR28n8kcI96T3oJRfTRF5GZIM5szDfwQk9C5kavF0DD/9n0QBu6TERI46X/rv+VMaYxriXNCx0QTzTv4BLIxYL1sDzqUVOkZBADOhGHRRf0MvhF8G0dhjF61TwzezZS+Igo7M1fPilyVZYHcCShT2yxYYmrx7kY3nf+n2W9Rr5wGMluRQPb0FVqt/wuMP2GYEJQ6Wq5GwtAyIKlBFpKx3JxSPH9bRnE0x+eYhj+ZHqQ/Lb2o9t8bsAsX0H7NeR6Hks/31f2hBpMm6F1avCDQkBkMdENAIzt7pcshqlJTdq6++5tBacpykLhlTqg//MTSivnN1B32WEFFpXMg+ZdVeUP
 1o/v6rm0
 sBiqjt0wMBCz3B3ml0iptwywas7cLrkLD4zIosR3psAhWrN8WW7j5drPLHKm1+F9Q7PDFcszZG3ukC3wOitHwlgTEOdqGR9RkxpVslCvSoN/Gh/bJcuREK5NlUuNMHL9ye1GETiUTHGOiYzAqZYw0SG7RXvuS/ogagpSMYeCci0OHZYWQUvOTN/rEcLu/+UFFJ1TcZtqX8yEmKP7X+X8p+y4eNIuT9XsYOhion+N6hzFEnjbkpAB9EZ9IfgEgtq6WZbyHb5VtFXxA5/qUQsov3yzBGbD5UW0bXD4sFIerb3iJkR+kXasMlTJ0cPZpkU+G3RPG7zDJokWhT2zOjWxUuNy3C/ylxzen5EcHZG3PYm8EuYhMRqpcv6ZouGg+g35VnNqjfnx5Ff8dS0YUffaClx04OfG9v3Qdz+z6sMwQ2ddXs655C/nbWOyhiDfFqRwVkUP44DDQ5DS9G5yGX5ZlV3yGD389M19b6W1RhXc/4X1mbrK+suqmIzCnJQRDthlCesfZM9pInshc79O1swMMCRtk7u+FmCjqaoEN/CKIaIY5Ob4wfPuf8LvHjbPaulvGUSI1Tb4/rPGAzcEra66ndL/l1O3nbQBntiO7fS5GY5sqY2ucx0S2TfJSAn8Mqg1ZhNOkduSWIE4GTaf5OGgIDcvOBvaFtzkP9qAuqaokhDudCVdrx9T4yczFrUHLHg07DEORMpETzJMrZp/EqJCWc/LUGFfYZDvEeCyVTL+JcrKHUBG5XO6mE2TMwk8s18qX5w02OecZn0SGraMKo3shMGkhMxPDCH7+2vMUc9A4qMyesGcuKkn86TmgcB9earmgSfn2cDi1pSDyTbLWI0CqUsVBd8h1pA5GvppqX/XLecJ4DaQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VM_SEALED_SYSMAP isn't really a VMA flag, it's an alias for VM_SEALED or
VM_NONE depending on CONFIG_MSEAL_SYSTEM_MAPPINGS. Every caller of
_install_special_mapping() on an architecture which supports sealing
system mappings has to remember to pass it, and it keeps those callers
on the legacy vm_flags_t API.

Let's instead have __install_special_mapping() seal the mapping itself
when mseal_system_mappings() says so. The callers still pass
VM_SEALED_SYSMAP, which no longer changes anything, so the next patch
removes it.

The only special mapping on these architectures which didn't already
pass VM_SEALED_SYSMAP is the x86 uprobe trampoline, which is now sealed
as well. The previous patch makes sure that's safe.

Since this seals all special mappings, the architecture opt-in now
requires that none of them are moved or unmapped.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/userspace-api/mseal.rst | 3 ++-
 init/Kconfig                          | 5 ++---
 mm/vma.c                              | 2 ++
 mm/vma.h                              | 5 +++++
 security/Kconfig                      | 3 ++-
 5 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
index c039d782f9f5..060c9829306b 100644
--- a/Documentation/userspace-api/mseal.rst
+++ b/Documentation/userspace-api/mseal.rst
@@ -133,7 +133,8 @@ Use cases
 
 - System mappings:
   The system mappings are created by the kernel and include vdso, vvar,
-  vvar_vclock, vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+  vvar_vclock, vectors (arm compat-mode), sigpage (arm compat-mode), uprobes,
+  uprobe trampolines (x86).
 
   Those system mappings are readonly only or execute only, memory sealing can
   protect them from ever changing to writable or unmapped/remapped as different
diff --git a/init/Kconfig b/init/Kconfig
index c8a7cfa60a6e..833b7f6c44ee 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -1956,9 +1956,8 @@ config ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
 	  A 64-bit kernel is required for the memory sealing feature.
 	  No specific hardware features from the CPU are needed.
 
-	  To enable this feature, the architecture needs to update their
-	  special mappings calls to include the sealing flag and confirm
-	  that it doesn't unmap/remap system mappings during the life
+	  To enable this feature, the architecture needs to confirm that it
+	  doesn't unmap/remap any of its special mappings during the life
 	  time of the process. The existence of this flag for an architecture
 	  implies that it does not require the remapping of the system
 	  mappings during process lifetime, so sealing these mappings is safe
diff --git a/mm/vma.c b/mm/vma.c
index da7f3b077007..c72567c5d087 100644
--- a/mm/vma.c
+++ b/mm/vma.c
@@ -3718,6 +3718,8 @@ struct vm_area_struct *__install_special_mapping(
 
 	vma_flags_set_mask(&vma_flags, mm->def_vma_flags);
 	vma_flags_set(&vma_flags, VMA_DONTEXPAND_BIT);
+	if (mseal_system_mappings())
+		vma_flags_set(&vma_flags, VMA_SEALED_BIT);
 	if (pgtable_supports_soft_dirty())
 		vma_flags_set(&vma_flags, VMA_SOFTDIRTY_BIT);
 	vma_flags_clear_mask(&vma_flags, VMA_LOCKED_MASK);
diff --git a/mm/vma.h b/mm/vma.h
index a74143bd2274..f519d13e119b 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -799,6 +799,11 @@ static inline bool vma_is_sealed(struct vm_area_struct *vma)
 }
 #endif
 
+static inline bool mseal_system_mappings(void)
+{
+	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS);
+}
+
 #if defined(CONFIG_STACK_GROWSUP)
 int expand_upwards(struct vm_area_struct *vma, unsigned long address);
 #endif
diff --git a/security/Kconfig b/security/Kconfig
index f7bf6cdc6229..a773985726a3 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -57,7 +57,8 @@ config MSEAL_SYSTEM_MAPPINGS
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
-	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes,
+	  uprobe trampolines (x86).
 
 	  A 64-bit kernel is required for the memory sealing feature.
 	  No specific hardware features from the CPU are needed.
-- 
2.56.1


