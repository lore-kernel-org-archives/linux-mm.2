Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80D02606A6A3
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 17:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Q1I6/kwg
Received: by kanga.kvack.org (Postfix)
	id D27C76B05B3; Sun, 20 Dec 2026 12:27:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD84A6B05B4; Sun, 20 Dec 2026 12:27:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BEE6A6B05B5; Sun, 20 Dec 2026 12:27:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 524246B05B3
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 12:27:27 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B4C701603E6
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:27:26 +0000 (UTC)
X-FDA: 85565042892.07.EA6137A
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf15.hostedemail.com (Postfix) with ESMTP id D3426A000B
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:27:24 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="Q1I6/kwg";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf15.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.53 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797787645;
	b=NrinOzhko8mRYe7FcCLAtzqu3RNMvNOIYx+wGMYLv0Q6CtFjgEnNjDoePrnIA5XkO2fluq
	RYK/y6sgS31gfzo4s9vdUtnDqd/6jBjbziBwPgB6oqsh5fyRD8cFsDk9g3ceQSxHb4/hhf
	W61K+qizzRTSVu84GU5kIbVttdVr9uc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797787645;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
	b=4UzJ5z4x2eojoX3pT2D8/p308LsxUTPhb6MLLz2waONfiecoGr3Gf8+hFsn2ZHZCQHTWoJ
	6TO6TLKEEx6yG17y3FBPYpX2oBQS7kYWrxCEr5N77QI8ZqIkkRenX9fld4TeQ20ElzR3x1
	JLY1/kvpf2HclefNmH/3XuYy+z9K8oI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="Q1I6/kwg";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf15.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.53 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd81927addso27443655e9.2
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787643; x=1798392443; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=Q1I6/kwgiYzfrlFcwqLUHcnuw6G6f281KRkv0T33KTQmPOd6x+wyD81gRmObs9TE6t
         D9ljXNtOgCBJAzuh5WULuTU0/U4/VDJIisVChc1TNV6Js0mvOWiAqv0qv4qxYI6dv9LY
         QdG5d8gVj1AvShID825/yGOS17+Vyc1rdJBVM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787643; x=1798392443;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=kZ09OvedD1mrfK+vPArW3Ri891yukMilyTXe/PAkvH1PyoLsV/es/Tp5BqyYXAlcFf
         tx00250gKi5t1PBeg9wYpE2FscwG+yTfeQd1zbguIyGKv7GmMviEYLOKffEFUWjmgDeV
         wP6Wzue+MB9XanSAW/uZ3n468IEa7GdWhwP9H8k1eP2BgqmH+ZptZ3HZS/o7EXDvvRu6
         CG4vFBLPRF7yxgDFUF80nY+jm/EHjCj7Li0IPAqWMD5rSFQTSdZ58j7wR+FshNzLp51f
         PeUN+VSCgxis8GNlkxnlG2Mcm+V38CLVdYVAPZrh+RPAurzjhbOX1LJSLny+PBF6LZyN
         cjgA==
X-Forwarded-Encrypted: i=1; AL+hErENWwK4Em/bHk9zUr3lbnA444/N8mTwiqe5Us0KtuVqTMIDzyiMooylcEibv5NOKxbpWnKnCuuVBg==@kvack.org
X-Gm-Message-State: AB4q+uFSSvRLj3IbYvzH2s9RJxvjTJ8IOFYLlBYgcPf/pj8BuJHJeD7X
	iCewqsP0Heu51+u8lwx18CMobZ21Z415FV3stzrI8mfaS+c2ukoQSWZe3L94wy+I4sg=
X-Gm-Gg: AZFdTZcv84iY+e8HJY76thLZtAGe8gNOlj4fbyKQinUPhn6OrajmhUUO9z+5t33mBH8
	HmOTl5X9XylumLJnybN6drkaI+OX4u/hq6F50iZA5r7aShW8cQ7Iol42/KlQT7eYbxQWYMKksyw
	aF0Ut4bVzVHPdA5fIGAXA3ZUIsRbRm1ABVXg4d7s9EbL5oBfRF0s2NC7wlkWyblHVlW6U9wWaiu
	f+4czSbn0fU9WdmNeUN+1Z1SZkGxn5089Gc/ewM7rq7WfHRwdH6pmdL95iOpuktDgkNhAzz51xC
	fIXrcEm4ogwBuZcPG1vk/q9vHnJyYmaweZDx0yV1t7YIxB8DU3yaIU42jJCmacP8jBToxxLsquL
	YU8iHWiAbe5HI5C9bm8rG7AM2zaulGSFyL5O1nA0SSMN09eCqgtH+Nkwz58/KuF935ZNC7OLkQh
	+CYaV+ZscoijYQgK1HgXXaWNz6kfBSM/y2PWueAYNhf4dcmZ2HrWQUCBZzEWlIapf/2q9C2YCVr
	5TQab1xlAx3MTj5Avdetyjb4IqVKdlvx6K+qzML7yW5cgCgybgdxAYFvKgWaxpdYjn7eiPiK6lh
	U74dbKAzDBauqhHl3QtzfOYdfsvmeTYbC+xpevOAnjHqz1jvcSfI576WLJ9SKK1cX6/Xq6yfGKh
	5EHJdNhiD6oWi8mn2jiqRL6/VuApF0MdaLEOdagwghRgOFL3U67nCZ37Fz6MVbUYFCbnFgV5HGY
	ojTMwT/Hh0ofjlacHavAgjrL5wMGpR0bM+U18XqUiIR3GWupuBY+6jIR5gusr02op6h3LrPF0C+
	8gWHtek7tTr+2B4jc69zxP4BQOgOzaSkUNrRJ6VRQc=
X-Received: by 2002:a05:600d:2:b0:4bd:bc2e:8bcd with SMTP id 5b1f17b1804b1-4bdbc3dd15dmr26898835e9.11.1797787643438;
        Sun, 20 Dec 2026 09:27:23 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm64234695e9.1.2026.12.20.09.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:22 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:20 -0800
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
Subject: [PATCH v5 1/5] mm/mseal: move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig
Message-ID: <bf54fdd073a21193179849c7d952830960c993dc.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D3426A000B
X-Stat-Signature: n56dw33dk3ry53iqkk94u5cwr8yubg54
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797787644-294586
X-HE-Meta: U2FsdGVkX1/clKzH+tyuo68WtuHqfZP3cB3pJ1TmLK7pDUfNZZgADWDLuWkVXuAmAbdbzlY7vN1CNNwHFQBjCmhaMttd9qh9HpX5nsB3t6OrJxf8XNGOqpd8PYkIxHyvQXoCCQvVCfBGDjP9auR587T2XHFIGRy4SBrqxGxAXQru+CM/TVJxJHbtdRv0TUIhMLNWIpby+H8+oehGKg+lzTqnqIVLrXm6jsh3vDSLHFB4FicJBI3iXUCEfzSFaP7Efu6GjlD1/oH8oZQCXoZyT7StJ87wMbdCS39k2nsfZv/L00oN45VogqicZqUme+hX9VRrwK4Z4AXLXnndVR6Eh4SD8oP4FqLX6tZA6C4ac8GWTWyAn26XePVmRyadlREOgBQk2dy+jjVv/v6TJUTInFzwHpZNechrVvIdnFZcg6/9m2jrj1jKdYSaeG18HLknDJigork2UI3TCogv3MO/4QWmhSuM9UdoISmjnsEIjxhygmH7IO+1eYF3AMr1J14d3xkVpJpgIH2yeeInD+OblHEn9f6aoF//auHkk+jw5mA4+xC3G0NXe7oVRO/hO1zMQ4YBKSi5gC+sbKAzUnSlM/6PICPE6Y0a1y35WOI++lVLqHdarAUsSZNh+J5VW9fbK3AKiy2rrPjaWZcMoOWEkIwAUNLeiV5OjCFV58W9aVIgvxJUfxR5Irn8YrrUcuXBCzpxrL/Il9JsGFlBrV9Bh7ZYpfucXbmaiPij/dHqSZPzVgDFbbvkPXRS1KcgtAvMUDItmP20KliK6QK0a/Ks3N7fPFoj+QSkrjhIyYqsrBsuArnlAxFTkINTHbun5AS1Rv/2bmJAW01T2lO5iytuFLccbOZrUK66J7NQNCnRm2an1P8AgfXilhNYmiF5MSDnfS2+FuHfllLY+zI9HnXyMBkANMZd58oyPYprnLAjdCY+/dFyITFqlpYlOqADjAt1dW4tPOSlW4VW2B+yIkt
 neAeiPf9
 isJcOl+BUNoFj2zTwnOW2xFBjuTQrwQXrkTUFsPvgnyq2LvsMnHftrP7YhHOL/6BQPqt6ixnWB1O7+Dd3m0e+Q/XVB11afZNly+9lZDxAMCrDmoAcHjPVfWRe1CefxmuXuaUAUTtALDoO4Ix1wvcTXygb8A0ljN69hZteH26x72iLUBFU/QTkHRSJZc29muRum1zKeyNTgZcpt8J4GgtAK5bO2OtpRNPaCNriQUCmTisBOixb/8T1sxzOgAV/JY9IfW03y5Glh+NmJ3w2PT9HSw/wWSn/WFNitT4x6aGDUcskM+dDAEy01TVLDkMGF0CcVTqp/w/WvmC7WiyEup+kSPHntpcXiRsXW0nI1X/7Y/pv2wf2028jHezoMtdpsMFwJKT6L4TlQ/VZV66GD2xU+Wfu2qcnoxUNGwAQojdlKGXxtyegzdjwrxZWJOKSx4P6tezWMHb+jJT1xtPLD5BurxeNeIvKPpKEORUKU0ec9Csc40HiXNwwwrAAnWtmQOP3pAttjn4kii60r+TgWgCndqLVMnhybzdZX9bnVQP6qRjPwpqcOuTLg6YdWoTc0RXKcOTO3TJRVxSUKYoNx77q/ZcWnAiZEiiiUe1h1aAI6RFXur5aVMY1vTz/iG0/FS12xatnc3aF0A/cooWcny+8G2dH8+15HtX54BP537VkBg/Z9HZ6CKsw1LFSH4NJOjkeSFwSebUK0XRuncA+5pA3XZRwgx7ENEsTFPtH/mhMaWrWI64=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MSEAL_SYSTEM_MAPPINGS is in security/Kconfig, but it's an mm feature,
it's implemented in mm, and changes to it need to go past mm.

Let's move it to mm/Kconfig, next to the other VMA features. No
functional change.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig       | 21 +++++++++++++++++++++
 security/Kconfig | 21 ---------------------
 2 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/mm/Kconfig b/mm/Kconfig
index b0b8bbf8d9b6..ceee5d051882 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1346,6 +1346,27 @@ config ANON_VMA_NAME
 	  area from being merged with adjacent virtual memory areas due to the
 	  difference in their name.
 
+config MSEAL_SYSTEM_MAPPINGS
+	bool "mseal system mappings"
+	depends on 64BIT
+	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
+	depends on !CHECKPOINT_RESTORE
+	help
+	  Apply mseal on system mappings.
+	  The system mappings includes vdso, vvar, vvar_vclock,
+	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+
+	  A 64-bit kernel is required for the memory sealing feature.
+	  No specific hardware features from the CPU are needed.
+
+	  WARNING: This feature breaks programs which rely on relocating
+	  or unmapping system mappings. Known broken software at the time
+	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
+	  this config can't be enabled universally.
+
+	  For complete descriptions of memory sealing, please see
+	  Documentation/userspace-api/mseal.rst
+
 config HAVE_ARCH_USERFAULTFD_WP
 	bool
 	depends on 64BIT
diff --git a/security/Kconfig b/security/Kconfig
index f7bf6cdc6229..1679e8d009c3 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -49,27 +49,6 @@ config PROC_MEM_NO_FORCE
 
 endchoice
 
-config MSEAL_SYSTEM_MAPPINGS
-	bool "mseal system mappings"
-	depends on 64BIT
-	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
-	depends on !CHECKPOINT_RESTORE
-	help
-	  Apply mseal on system mappings.
-	  The system mappings includes vdso, vvar, vvar_vclock,
-	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
-
-	  A 64-bit kernel is required for the memory sealing feature.
-	  No specific hardware features from the CPU are needed.
-
-	  WARNING: This feature breaks programs which rely on relocating
-	  or unmapping system mappings. Known broken software at the time
-	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-	  this config can't be enabled universally.
-
-	  For complete descriptions of memory sealing, please see
-	  Documentation/userspace-api/mseal.rst
-
 config SECURITY
 	bool "Enable different security models"
 	depends on SYSFS
-- 
2.56.1


