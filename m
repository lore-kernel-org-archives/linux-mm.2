Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A958E606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 21:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LxSi9y7h
Received: by kanga.kvack.org (Postfix)
	id B35846B066B; Tue,  1 Dec 2026 16:19:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B0D0C6B066C; Tue,  1 Dec 2026 16:19:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FBF36B066F; Tue,  1 Dec 2026 16:19:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6B64F6B066B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:19:39 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F08598010F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:19:38 +0000 (UTC)
X-FDA: 85496680836.12.629DCC8
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by imf24.hostedemail.com (Postfix) with ESMTP id 4635218000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:19:37 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LxSi9y7h;
	spf=pass (imf24.hostedemail.com: domain of 35zkPawoKCPYhrfmsefrmlemmejc.amkjglsv-kkitYai.mpe@flex--jthoughton.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=35zkPawoKCPYhrfmsefrmlemmejc.amkjglsv-kkitYai.mpe@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796159977;
	b=kgsycaulKa4ljBXHUPAGPBxDA4WeMvt23wcVoktDF55A4KsFAYBpiDOK+pVcjavckAWXBR
	mF0YTbUV50NhpB/mymbBDiRXZE19tKJ8nFnqUfo6GW2wbqZvz30hz8KrKWNwm8nDIpXy2B
	pkFQhCFJ+fGG1xOVLDWQRVY1acrpNG0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796159977;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=R++RAFKwc5YxlxeKm8JDzsG/mxpHnqtj+2TGtYIl1Ek=;
	b=YBiwWv05IBRrrR1QA7u1g5k4c+ZMDfBCzGvFiJAYtueww/cAgXWtfCKxnTfEl7p90uM5t0
	a7xEINYsler4Uepj4joziBijkbChxl22fYR3EAfgRmVMYYxlqt98SaJ3RswTR998zLR/wx
	aut/J19cHp8jhNhCvvth/0vkMa54HCU=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LxSi9y7h;
	spf=pass (imf24.hostedemail.com: domain of 35zkPawoKCPYhrfmsefrmlemmejc.amkjglsv-kkitYai.mpe@flex--jthoughton.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=35zkPawoKCPYhrfmsefrmlemmejc.amkjglsv-kkitYai.mpe@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4ea2c058e67so13052416b6e.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 13:19:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796159976; x=1796764776; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R++RAFKwc5YxlxeKm8JDzsG/mxpHnqtj+2TGtYIl1Ek=;
        b=LxSi9y7h0Oj8XukklJHu/o5Vbqc81AInPru0Fyt0fMTTvNt8x/1CG+7B2akymoaR/t
         TIyIre8FoGrVhvI83LcPqf32YsFR11t3eiCNb/FPP8uDRzEgIpa6MuYfG7BC8On89iYW
         giY+s3R6u1wXaIiDVDtkbk8oXnecqGn1kmZevOioTUKWCOTdiIJMUWGDFUbUe/JGcCoH
         vAyfC29PbQRQcjV05nH8N+5bXAP95tYJLoTAYWTg/deiJ6zRUxbTllW1643Mw28OTVb+
         e2vKpnCZWZffI8pTsL4xNgZj/VBGu3fkvO3gqjc5kngBRnF6AsiQeqY4e65Nhu/pfwzC
         CAEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796159976; x=1796764776;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R++RAFKwc5YxlxeKm8JDzsG/mxpHnqtj+2TGtYIl1Ek=;
        b=juREV/fBVDy3jOKKe6J4quc5GLsMbX2rolfCf60rLDM0K9AleIyB1htHf4o5X/ZB9p
         3hZMrIW9C55JBsmK5nQUNwwvuSmmzbuNNJYmNPjBGKpaxFWkTpK1bKA+MGZ35ck1AX+K
         yiHVQe4cOA9t9m1kg9kC705E81dp7Rq8mUa0TAGshCrpJSXpIvDmBhrUcXRwZYzdX/nF
         Ee+Y/BVMMoe5yiKv/MzMomwDvUMzv0Pus2JT+8xq/xwLPilEvAy5PBPFYOu+HyoAWRfy
         i3j5Mi0/x0c9lxT2QXQ5v8URBJx8oG8LOcbaYPpen0aVyRLN0PjcX1MpoHagg5cU/+es
         cjug==
X-Forwarded-Encrypted: i=1; AL+hErHzLXXwzNxCqx/qJfGtRU/5OEnEGVCJ1TSdhWpPQvwkY/MDHV7VO53uSI2riNRgxkChW1ChPgZFQQ==@kvack.org
X-Gm-Message-State: APuU4Z9osro9qq3snG7BVW18Tl2YGkkJgZFMH/AMy3Xue4AhrEEoiHcM
	d6ak0qDkdjzEbETgWDo6C9ouS+BDRLj9h2XMEdabPkTBDVEXvW6C9opJISJqreqc5fggG+i6y3C
	jqAx2vx3WTph/Vw86OQH/Cg==
X-Received: from ilei3-n1.prod.google.com ([2002:a05:6e02:61c3:10b0:520:6d86:da98])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:f08:b0:4e9:7d56:846f with SMTP id 5614622812f47-57a0b041513mr41403573b6e.41.1796159975954;
 Tue, 01 Dec 2026 13:19:35 -0800 (PST)
Date: Tue,  1 Dec 2026 21:19:26 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261201211926.3463573-1-jthoughton@google.com>
Subject: [PATCH] mm/maccess: Check nmi_uaccess_okay() in user nofault helpers
From: James Houghton <jthoughton@google.com>
To: David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: stable@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Ingo Molnar <mingo@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, linux-mm@kvack.org, bpf@vger.kernel.org, 
	James Houghton <jthoughton@google.com>, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4635218000D
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: dof95pw8aedgh1uzcp6g8ru54yx8wggm
X-HE-Tag: 1796159977-901116
X-HE-Meta: U2FsdGVkX18gWt+TTEULu43vkRpniFIZyz+qOTOhTm7P6m777XNFSf/izPPx3kqv94juGTke+xt3eM7BAWzXOtrIogITdMSV+/I9PIJnyRelm2nZJHB2lrwGuGdWZa39zf1AcImutC/D7qrYZMVWwJci5gvHZinr6yAyu5HAVpWuUN5eKr2zn7vQ2fJVqNk8GAwdxm7fkJtsdyGgnSXkTdjGOmLzmbb4Vs8AZmRePRZDk44xCvUxkBjq9oTaUBsk9O6HP//jglhcwjIGzsPu2DndMA7h1EAoq0z7+Ct5PdYG6fA7cIeck8OwW6NBi6GuQMd+B7qk5byPcH1lBgzB0N5fPOCbE4E7iW5/taKoyiAVbkwgnKcd1aTShELMdf9yf6fDLVKzBAjwMCzEKfLcRFE0jEPUW5Zj9hMQCsDIlycHfBQJ/sjh4Sw6sOUEYZTYFWxeQm/FTqPJxZdzYPb5cHFrrVDEAxI9wgVrxoRJeCOUIevPt9K42QUDHv7YCaf2ApCIc4q3OcepOdqSKb2yn8cohs2JpwYjiFDi/sQftoRE68/8q/dFKj6KSC517I8DbRIp7ZmmFPxUz/M/zKcJnZeO4SqsyRDDyz2RvcBC39CatXP8lqePoasPDbS347POLSLcdMHbXr3JnboPPDn5howFYx6gmgSgA4tBhtDWbub20Eo5WWnCL21mKky1SXCGDMUSbgbLn9NPAvzeyCYJNlFCbHevY/4iCmxdIUhbKCyElRsd3oFlXt3UxBC7m/sCWFi+na9POpi8wDytvSHmA09ngzwUOwXtCFwNlgaWKFtY8yhspW9Sltol6/asKp8NvKdaV5B/eT3vZINdCBKhggB3wnqOCfqPJgvjQ8Q5YmqfmPfPOBZJOFeZZ0htjgRNgNTU1eGtIq8SUOcZ6APrrwjijtl+dAA5jjhaRgDiAyt7dDLlgrvuLS4P6k2+ChXxVWPP2XDBd7mdnZy41Un
 YI2tNA3Z
 UBGBlgeKAudx3601Hz6VPq26CzerIDXpiLWEgA316e1J7mulot2Q4j8gMw3ATT9O63nGEmGjIQPjJgr9+Yv1sJGddza7gkypk73uzVuZDqrseGv5Jzf9fjnlr8l7S2th7zqURwK02BJ5o27C4pMGOcuEl3K2gfEvLH19W+QaaxkYNn8Ia5JjifkagssRl0ZGnPefNBfGPtox2rkYzKhkVC5+uOA7xuKkP0cdhzrb/iC0+L/wlzOSwVZLOugLFGRgSfoChcLiwJfvy5hzE+L7Gk2nvn4tsJ2l+PwUyE/LB2PuGQAFKJEG5An+2QZuoRZ0VZhhi1ciRcKpglzfU9gOxNZrRvrcHhQszzVlePaYjGBlTv6Dbp4YxwABSpUFZbUQFTRJu4Tchrs4TVp0zEppA17TK6aaip4HQIcmNnKCzvHjT7GQdOvCa+zCJtFBQY2hscYT6uPy5yJ/AQIgoKnakCmc/U0GLX7z5ctVo440Qp3dLCtHQGYtkeIJ/uCJ+cWgrJZZbiFSHugL0bFkgBppNlY5RJNeli0kGtTE7x4EQGttIv32GI3Z8PonusnfI5f1f/OFI4w9A9BZRfB9W28g5kNwRmqaCC8eRRjIXbsaYJMaH259K4Q5uZ5fTUjkO9V24Da7Pkl2zc57cBCsDsoAsh0ftn0v6gGRRY8HvnBkhPd14yMS+l5ryabF5WcziOxiBMz080NyKxLmmpeQE/KlRcSa/FD/l8i0nxosSf53bVz1epVAnClOGdHrUK+QLAMe41+qBRqrdNCWlRlQhQAE2Uepgdm1pfJDaUo1fQeMwrEdyfAS69gqcdcVzSSB59z4uF+SV2TYUMzhjwG19bl7HYpNnp0mzTIaH5ZApPYLPJhjPa2M204xTt6kThlI5fSuYA4iSrDUPQOiyl4Ig3xvPZW6UHtLBKUEtWr762DTXX/+TqgU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unlike copy_from_user_nofault(), which checks nmi_uaccess_okay() before
accessing user memory, copy_to_user_nofault(), strncpy_from_user_nofault(),
and strnlen_user_nofault() do not.

On x86, nmi_uaccess_okay() verifies that cpu_tlbstate.loaded_mm matches
current->mm. Even when current->mm is non-NULL, the active CR3 can point to
a different address space in several windows:

 - during context_switch() between switch_mm_irqs_off() and switch_to(),
 - during kthread_use_mm() between assigning tsk->mm and completing
   switch_mm_irqs_off(), and
 - while a temporary mm (such as text_poke_mm or efi_mm) is loaded via
   use_temporary_mm().

When an NMI, kprobe, tracepoint, or BPF tracing program invokes
strncpy_from_user_nofault() or strnlen_user_nofault() (for example via
bpf_probe_read_user_str() or fetch_store_string_user()) during one of these
windows, the access proceeds against the wrong page tables. While
bpf_probe_write_user() already checks nmi_uaccess_okay() itself,
copy_to_user_nofault() is exported and should provide the same guarantee as
the rest of the user nofault helpers.

Check nmi_uaccess_okay() in copy_to_user_nofault(),
strncpy_from_user_nofault(), and strnlen_user_nofault(), failing with
-EFAULT (or 0 for strnlen_user_nofault()) if the loaded mm does not match
current->mm.

Fixes: 3d7081822f7f ("uaccess: Add non-pagefault user-space read functions")
Fixes: 1d1585ca0f48 ("uaccess: Add non-pagefault user-space write function")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-5fcfa8c4-b00c-4ee4-95c6-4b24ec497bca
Signed-off-by: James Houghton <jthoughton@google.com>
---
Sashiko found this issue after looking at the uaccess hardening series
I posted recently[1] (v2 coming soon!). Some discussion about why this is
not a big security concern:
- No cross-address-space write primitive: bpf_probe_write_user() already
  checks nmi_uaccess_okay() and in_interrupt() before calling
  copy_to_user_nofault() (since v5.2, commit c7b6f29b6257). All other
  in-tree callers of copy_to_user_nofault() across v5.10, v5.15, v6.1,
  v6.6, v6.12, v6.18, and mainline run with loaded_mm == current->mm (or
  are powerpc-only where nmi_uaccess_okay() is a no-op). Thus there is no
  in-tree path to write into text_poke_mm (W^X bypass) or another task's
  mm.
- Privileged readers only: all reachable callers of
  strncpy_from_user_nofault() and strnlen_user_nofault() are privileged
  tracing/BPF interfaces (CAP_SYS_ADMIN, or CAP_BPF + CAP_PERFMON), which
  can already read arbitrary kernel memory outside of confidentiality
  lockdown. Unprivileged perf callchain unwinding on x86 uses
  copy_from_user_nmi(), which already checks nmi_uaccess_okay().
- Under kernel lockdown (confidentiality mode), bpf_probe_read_kernel*()
  is blocked by LOCKDOWN_BPF_READ_KERNEL while bpf_probe_read_user_str()
  remains allowed, so reading text_poke_mm or efi_mm lower-half mappings
  is a minor confidentiality-lockdown gap (and reading efi_mm 1:1
  EFI_MEMORY_MAPPED_IO ranges during an EFI runtime call is a potential
  stability hazard), but still requires privileged tracing capabilities.

I used an LLM to help me audit the callers of the broken uaccess
routines to see if this bug was truly sensitive.

[1] https://lore.kernel.org/linux-mm/20261026215226.3713941-1-jthoughton@google.com/

 mm/maccess.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/mm/maccess.c b/mm/maccess.c
index 486559d68858..7221cd7b98c5 100644
--- a/mm/maccess.c
+++ b/mm/maccess.c
@@ -150,6 +150,9 @@ long copy_to_user_nofault(void __user *dst, const void *src, size_t size)
 {
 	long ret = -EFAULT;
 
+	if (!nmi_uaccess_okay())
+		return ret;
+
 	if (access_ok(dst, size)) {
 		pagefault_disable();
 		ret = __copy_to_user_inatomic(dst, src, size);
@@ -188,6 +191,9 @@ long strncpy_from_user_nofault(char *dst, const void __user *unsafe_addr,
 	if (unlikely(count <= 0))
 		return 0;
 
+	if (!nmi_uaccess_okay())
+		return -EFAULT;
+
 	pagefault_disable();
 	ret = strncpy_from_user(dst, unsafe_addr, count);
 	pagefault_enable();
@@ -222,6 +228,9 @@ long strnlen_user_nofault(const void __user *unsafe_addr, long count)
 {
 	int ret;
 
+	if (!nmi_uaccess_okay())
+		return 0;
+
 	pagefault_disable();
 	ret = strnlen_user(unsafe_addr, count);
 	pagefault_enable();
-- 
2.56.1.911.g883d8bcb20-goog


