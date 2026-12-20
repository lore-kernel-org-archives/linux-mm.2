Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70C7B606A332
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 17:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ovXz9yS0
Received: by kanga.kvack.org (Postfix)
	id 38C436B05B5; Sun, 20 Dec 2026 12:27:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33C7C6B05BA; Sun, 20 Dec 2026 12:27:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18BCF6B05B6; Sun, 20 Dec 2026 12:27:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C4FB96B05B6
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 12:27:36 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2A4761C4E11
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:27:36 +0000 (UTC)
X-FDA: 85565043312.19.64B558A
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf23.hostedemail.com (Postfix) with ESMTP id 43E0D140014
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:27:34 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ovXz9yS0;
	spf=pass (imf23.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797787654;
	b=SfsxF/bzKEe/sVd5HJcEb5bUa4bBFSHkwFKIsBfp42b3pGIgfQAn9dZUVY0GneMe7ys52x
	+Rn8TAxSipZMDxJlay2gCJEr4RgJ559z+erHQVj/fjzfjzgAUIye242zjnPSh/J8Zng7fw
	NbGnQmh7D7NOc4O3orsFiNJfQg1F2uU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797787654;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Tk0PvN6n+RJ3HYbmxD3WLqZaoqst0Q+UmF8nc8xOGrU=;
	b=ouB0B9D6KdZQxmYFDE9b5FZrO7RGmoKn4WJNkYUMjn3ueHcGM8ofAcJjIVcCgZGr5XurJk
	uZf7pFh28un+CuiYRE79GB7bSrj+CJp3p89NLqpLKVIP2kOpDx1YVo+xagVHtJAn+7qoN5
	woPLxpTANIHjOPdVpOzNZ6CRjLMOZJ0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ovXz9yS0;
	spf=pass (imf23.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso18577685e9.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787653; x=1798392453; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Tk0PvN6n+RJ3HYbmxD3WLqZaoqst0Q+UmF8nc8xOGrU=;
        b=ovXz9yS0ziN6x3yYvGyNmFCQN5rGNKhDU7X05EBjSQ9/tqtF05O5obfHBM413TzzNq
         NVct4fZhJ9DmWKb2Uzue7yXgFmoIesbpkHZvZqWABg7y/JNkBvNmahB7AIGdoI/Vaqq7
         xcJUi5j1cQc5fWaifVwdNZepIQbwKuNtuRWqk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787653; x=1798392453;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tk0PvN6n+RJ3HYbmxD3WLqZaoqst0Q+UmF8nc8xOGrU=;
        b=DN0A4ivEdhucyR7rAODMYE5zySRp76OFXFbxoc/CYDU6+6cMOIzQiUiFg2rmXLT2qC
         SML4eS+ikaz4iNglRYttsWrpfO25Wn1xoU30m/4NhqsoqJRWg0p26wY7KkVNx94ghZAz
         1ibyTJcmLMgEbXVKJkTXcVMTRfCpg+c5+zn0D/Ga/nQoJj5mADQaIV2DlTvbHUS9YsH2
         P8Rx6nWdQ0S7du7XZnw4nDAcuBAOHi+Lk6sHHRLzFdi7bJOa/qq7c6XNNZUVQiphw7Yu
         1C1o/TmohjTbjGerXjv5zQShc2u0i8Jt+UgEvDCNJgudLYwjxEqxHSm6DI35KMxorxRE
         Igkw==
X-Forwarded-Encrypted: i=1; AL+hErFG7feDbsGL+e9IuYWVKQvHIfmcdDV3w4AArRQd2X0nwWSd8IpIH8t9naloLurH443rWnmBlEHrMQ==@kvack.org
X-Gm-Message-State: AB4q+uG7ba4ZS/bMzf5Sanb6pe1SdP7caS1h0i5PxfXDr/bXCwxpj+/U
	MX0s6ndJnbVpAYQqTou5OncU7/su+pBL9HUhno5q5d6U5/FheDYPcIpeebok2MwNEws=
X-Gm-Gg: AZFdTZfnENQP/gGAslpyqs/ZNu7ARBx/1dZ/49YOLNjMUr4hxJvfiVAhACvKKQoPW52
	FFAk56ywL6OzNGGvs28RmfNG8kH1EGwhov1k5JUy+HvBcBhuOHlAFpksLoTKsDDqBtSw+/2Jueb
	BZqnK/jte+UDfR+zWUbUtZqIiVZs3UbrJOV51uqdm0kxG1l4gV9h4p+fHXgdvfAA6hCcubje+g9
	gi1WlmoZzzPkKG02WqQhfeM4bFfJ6/2ATKhMHtC2g/NsnbDpY9W2pk/BfEkJdX+6wpYLEZj2Q8/
	P+QnTghY2acqV9mBzfJHKLB1QX6Egfml2VwoeLcjJnwaVx6DfENSEL5HkhpQb5jGKfF8Qn23YNT
	/8Q3jGTEfjWpYqOULjr/9FjvGtN4+AD3zLGa9BHEQoRwxmbUqSkWZ2f4anLqCMW/osZ8VIbCBh8
	eYTTZlIILH1DuY29N4n/SCzK9cGoc9H2J2nzOPt0cxPds0Y1tb4xTEnDxBi1n/L3lbOYtt63U58
	BVdOkMR/9d+ExquCE9EConcN2SvSUzdd4vF0uN0Ojz369/7DJNST52sevGXsfMLmFg0rJ7JB4Pq
	gtFLieJtEiPZ++aeNhrF4G5BVWxt4+dFMu0VqZrS6a50XMY+UwozoFxAEcI6ydgitvnsf0h2Ozk
	L6fzINEHg46pxge2zRhGuhQ2VEumsuYOnLjVH/sQ2+9q1S3pBaIZahTWQJBCeWh99iqrXSQMh26
	IHIuAMFS9e/7kM/3/fji0VUBrMmfLKoBoK/7oqsnmIJVyyl3HfsZ5ooycxVUEvcuarsut62+Co8
	4TyUQm3f6udPEED1LSpeE+BctrFW36v+OifKbhGBPnH58HLBFwzZoxyCRhRpSan
X-Received: by 2002:a05:600c:4183:b0:4bc:231a:e655 with SMTP id 5b1f17b1804b1-4bdade3dcbcmr74216125e9.5.1797787652933;
        Sun, 20 Dec 2026 09:27:32 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm11260094f8f.50.2026.12.20.09.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:31 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:29 -0800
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
Subject: [PATCH v5 4/5] mm/mseal: remove VM_SEALED_SYSMAP
Message-ID: <76c2bd69b470104eacb7bf3191a3b154dc77803b.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: 5mqb5meaafcccxajyxzg1mdb3pzinmgh
X-Rspam-User:
X-Rspamd-Queue-Id: 43E0D140014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797787654-925794
X-HE-Meta: U2FsdGVkX18D2lpu25VTYEoGKLLlKGnfb7Bd6Bi4jckbDxszvToFBeWLcK4KeZLaVAxsiztTcCuaHkm3G+860mVaQmn4iGcBpRgckbRv/LnIcEhPW3DEjyMemH0rAhdUbQAY5JvAWOsj8/FekhFUWtKHDIydE0cY9eV5X+Q7tpuTBD0+d8zPOy6piqRkoqu0dBiaUgNIUAgxN4C9J1QBPNWt2U/1MB9HUAtD7mwh52weHE1ZJbHKG1CQ3nHYejd2qcna6vxxNQlVFOA+3XxIMTgr+zZxcXGHan60BElX2hdBXICDk5oYYMWcd5K4Z+tEqw7XjPd/EllWlAw9gWc8kmSITMKandUffZvglZ7PuwaV3uE+qaqa4nBXBnoY1XPJz7NW3oRpLJdGmmrhzoLk3JGyC7VuBisaOimiRYMRSd8n/NQjcpCTANlBeU/GfhuI00xyt+Sjo/mKS31i2LzFn94pr2c4cC4Uqmjx3Lkh/zKwomTCnOz0E4R8zgiobe5VXrthimOawNrrQ7gYoRqtEN9gLzkqD1RWMh0zZU2hwSvkc+7sqc+yJ40VYsdIReDU2abe5/NdgInrcFneB531DI1vL5grOCJNujq06EkSXwVNeSc3/CFlVVEc/Y9zEpIsuZgvavMIk/9YqWuobeN7WGbGH6TFhtZtfS4wF7kSIgK/pdHwmv2j7DNB738B2qq/cj8eEC+ZfHaALp0o2O8I4UQ4j/2wE6q/CE6nCIIQAfI9uFXPmpoyIvNAAZfx6A+7ZGlPFZU1uXPQSfjX1SsjS8uLy325wBfSVrycOhY+G9Tx5okunQzkkfBGL+okw66ZZpXjd2ISyOb82cEV41uGlj8rQeGg19gHF85egJUuvzpeSjp/141YRPzlcCjjzxexJLcrrjgSHZv6DyD3ZFONr72SVfZECvxuXApEUkWc2vrScNB7GSlkcAw9K7OfeNJBzhExxc2MxjjtR2f6Lkp
 qzfR9WpA
 bw5m/pBHEN5BXqMvGesXlVvLqX7JhhOntjGi2YZDkw4alx4gWUlNr3BFV1B+UMZ3ujgF7KedORzmXptSx3rTLCb18zDfdxEcLlFO7in8JdXr/Wr3C35GeC9baLXvZU3iom1iP6X/kc8JR6NBXyS1Iai7F0cv9VF19+hP+f2nqQdHva9RnUYlQpNFFrDihC5T8HLTbHc7Qses95rJOMSKdl0PORetB72i9HaOW0CVAhPQG/QPe/NZlWlAO8eL9HScr5iAfk8HVRE5CbdAsozfMo4KpPcSrrVL7/sGie/rJGjeeZkOpX78gN6Iwljd1ksQ0njwObMxzxcq4VsmSE5NAuX7Ou6rR5NkH84go9iimaiIjl3ie+L4RGQVxduOby7v7z5lGhkHiIAEOKOI/rDMOj4iie1BOiHuFT0FHW+f6YDUSN2Ssc9sLeJ2LRJGeoPnaXp4LqvjqPAb7qBYy/XSlF4iHF9kj705cldfzd+3Y/uykwDs/qjOI6qFrW0S5m6blFE8MMniPBeJR1HEuhODywt/9BIWPcSsUKUQ1yuwtHoY7H3Ok/krOsgWg74BUxTJTLdTJsQGo0O0zYvfQ2ht/WxeF4vHzj/z2Y7EKBrKU2Myp1l8eJfn5kXetDwUF9tfezPJv42/AVm7sb5vFZgER1HUM4rF5ParyXXN1tlNsqzEC6HD9EeuE8dsHNEOJ09haRwL7UOO7nvgG2ofOYlWGVTskBUyGD+vGUjAZlwHra7fhIGc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__install_special_mapping() now seals system mappings itself, so
passing VM_SEALED_SYSMAP to _install_special_mapping() no longer does
anything. Let's remove it from the callers, and remove its definition.

No functional change.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Acked-by: Will Deacon <will@kernel.org> # arm64
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/arm64/kernel/vdso.c     | 9 +++------
 arch/loongarch/kernel/vdso.c | 3 +--
 arch/riscv/kernel/vdso.c     | 2 +-
 arch/s390/kernel/vdso.c      | 2 +-
 arch/x86/entry/vdso/vma.c    | 5 ++---
 include/linux/mm.h           | 6 ------
 kernel/events/uprobes.c      | 2 +-
 lib/vdso/datastore.c         | 2 +-
 8 files changed, 10 insertions(+), 21 deletions(-)

diff --git a/arch/arm64/kernel/vdso.c b/arch/arm64/kernel/vdso.c
index 50596dab23f9..542adc47cd02 100644
--- a/arch/arm64/kernel/vdso.c
+++ b/arch/arm64/kernel/vdso.c
@@ -127,8 +127,7 @@ static int __setup_additional_pages(enum vdso_abi abi,
 	mm->context.vdso = (void *)vdso_base;
 	ret = _install_special_mapping(mm, vdso_base, vdso_text_len,
 				       VM_READ|VM_EXEC|gp_flags|
-				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC|
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
 				       vdso_info[abi].cm);
 	if (IS_ERR(ret))
 		goto up_fail;
@@ -254,8 +253,7 @@ static int aarch32_kuser_helpers_setup(struct mm_struct *mm)
 	 */
 	ret = _install_special_mapping(mm, AARCH32_VECTORS_BASE, PAGE_SIZE,
 				       VM_READ | VM_EXEC |
-				       VM_MAYREAD | VM_MAYEXEC |
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD | VM_MAYEXEC,
 				       &aarch32_vdso_maps[AA32_MAP_VECTORS]);
 
 	return PTR_ERR_OR_ZERO(ret);
@@ -278,8 +276,7 @@ static int aarch32_sigreturn_setup(struct mm_struct *mm)
 	 */
 	ret = _install_special_mapping(mm, addr, PAGE_SIZE,
 				       VM_READ | VM_EXEC | VM_MAYREAD |
-				       VM_MAYWRITE | VM_MAYEXEC |
-				       VM_SEALED_SYSMAP,
+				       VM_MAYWRITE | VM_MAYEXEC,
 				       &aarch32_vdso_maps[AA32_MAP_SIGPAGE]);
 	if (IS_ERR(ret))
 		goto out;
diff --git a/arch/loongarch/kernel/vdso.c b/arch/loongarch/kernel/vdso.c
index 1edc8fb720de..c9ffc124bfb1 100644
--- a/arch/loongarch/kernel/vdso.c
+++ b/arch/loongarch/kernel/vdso.c
@@ -109,8 +109,7 @@ int arch_setup_additional_pages(struct linux_binprm *bprm, int uses_interp)
 	vdso_addr = data_addr + VVAR_SIZE;
 	vma = _install_special_mapping(mm, vdso_addr, info->size,
 				       VM_READ | VM_EXEC |
-				       VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC |
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC,
 				       &info->code_mapping);
 	if (IS_ERR(vma)) {
 		ret = PTR_ERR(vma);
diff --git a/arch/riscv/kernel/vdso.c b/arch/riscv/kernel/vdso.c
index 5666cec180ac..4213de6afb9a 100644
--- a/arch/riscv/kernel/vdso.c
+++ b/arch/riscv/kernel/vdso.c
@@ -140,7 +140,7 @@ static int __setup_additional_pages(struct mm_struct *mm,
 
 	ret =
 	   _install_special_mapping(mm, vdso_base, vdso_text_len,
-		(VM_READ | VM_EXEC | VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC | VM_SEALED_SYSMAP),
+		(VM_READ | VM_EXEC | VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC),
 		vdso_info->cm);
 
 	if (IS_ERR(ret))
diff --git a/arch/s390/kernel/vdso.c b/arch/s390/kernel/vdso.c
index a905f989f910..a9dd3876e7fd 100644
--- a/arch/s390/kernel/vdso.c
+++ b/arch/s390/kernel/vdso.c
@@ -65,7 +65,7 @@ static int map_vdso(unsigned long addr, unsigned long vdso_mapping_len)
 	vdso_text_start = vvar_start + VDSO_NR_PAGES * PAGE_SIZE;
 	/* VM_MAYWRITE for COW so gdb can set breakpoints */
 	vma = _install_special_mapping(mm, vdso_text_start, vdso_text_len,
-				       VM_READ|VM_EXEC|VM_SEALED_SYSMAP|
+				       VM_READ|VM_EXEC|
 				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
 				       &vdso_mapping);
 	if (IS_ERR(vma)) {
diff --git a/arch/x86/entry/vdso/vma.c b/arch/x86/entry/vdso/vma.c
index 4bd3b22beea9..e49d4e4d7b67 100644
--- a/arch/x86/entry/vdso/vma.c
+++ b/arch/x86/entry/vdso/vma.c
@@ -178,8 +178,7 @@ static int map_vdso(const struct vdso_image *image, unsigned long addr)
 				       text_start,
 				       image->size,
 				       VM_READ|VM_EXEC|
-				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC|
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
 				       &vdso_mapping);
 
 	if (IS_ERR(vma)) {
@@ -198,7 +197,7 @@ static int map_vdso(const struct vdso_image *image, unsigned long addr)
 				       VDSO_VCLOCK_PAGES_START(addr),
 				       VDSO_NR_VCLOCK_PAGES * PAGE_SIZE,
 				       VM_READ|VM_MAYREAD|VM_IO|VM_DONTDUMP|
-				       VM_PFNMAP|VM_SEALED_SYSMAP,
+				       VM_PFNMAP,
 				       &vvar_vclock_mapping);
 
 	if (IS_ERR(vma)) {
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 94fe03e968d6..f55316b14974 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -569,12 +569,6 @@ enum {
 /* Temporary until VMA flags conversion complete. */
 #define VM_STACK_FLAGS vma_flags_to_legacy(VMA_STACK_FLAGS)
 
-#ifdef CONFIG_MSEAL_SYSTEM_MAPPINGS
-#define VM_SEALED_SYSMAP	VM_SEALED
-#else
-#define VM_SEALED_SYSMAP	VM_NONE
-#endif
-
 /* VMA basic access permission flags */
 #define VM_ACCESS_FLAGS (VM_READ | VM_WRITE | VM_EXEC)
 #define VMA_ACCESS_FLAGS mk_vma_flags(VMA_READ_BIT, VMA_WRITE_BIT, VMA_EXEC_BIT)
diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 6015289fd92c..e1d08f68f646 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -1729,7 +1729,7 @@ static int xol_add_vma(struct mm_struct *mm, struct xol_area *area)
 
 	vma = _install_special_mapping(mm, area->vaddr, PAGE_SIZE,
 				VM_EXEC|VM_MAYEXEC|VM_DONTCOPY|
-				VM_MIXEDMAP|VM_SEALED_SYSMAP,
+				VM_MIXEDMAP,
 				&xol_mapping);
 	if (IS_ERR(vma)) {
 		ret = PTR_ERR(vma);
diff --git a/lib/vdso/datastore.c b/lib/vdso/datastore.c
index 1426bf4e0c12..e8933ff44aa4 100644
--- a/lib/vdso/datastore.c
+++ b/lib/vdso/datastore.c
@@ -124,6 +124,6 @@ struct vm_area_struct *vdso_install_vvar_mapping(struct mm_struct *mm, unsigned
 {
 	return _install_special_mapping(mm, addr, VDSO_NR_PAGES * PAGE_SIZE,
 					VM_READ | VM_MAYREAD | VM_DONTDUMP |
-					VM_MIXEDMAP | VM_SEALED_SYSMAP,
+					VM_MIXEDMAP,
 					&vdso_vvar_mapping);
 }
-- 
2.56.1


