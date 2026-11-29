Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3BEA606A327
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 20:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CJ4GvgKy
Received: by kanga.kvack.org (Postfix)
	id BCE206B05B1; Sun, 29 Nov 2026 15:22:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B57D86B05B2; Sun, 29 Nov 2026 15:22:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A1F856B05B5; Sun, 29 Nov 2026 15:22:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3D93F6B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:22:14 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 66B5A1608FC
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:22:12 +0000 (UTC)
X-FDA: 85489278504.11.54B15AB
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by imf19.hostedemail.com (Postfix) with ESMTP id AB3301A0009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:22:10 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CJ4GvgKy;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 3cIkMawYKCBUDFCz8w19916z.x97638FI-775Gvx5.9C1@flex--surenb.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=3cIkMawYKCBUDFCz8w19916z.x97638FI-775Gvx5.9C1@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795983730;
	b=Eaqrj3f7X8+9FaL/fyq7OMuSlh9qSd9VE2WMpnTHHDQuvykLu5L+Yfu5xgyN4FmrWPEyhS
	3lYz2E2jHhzNVNrud1YXcbyQXg5J/EsSxXegQKLtjNXKWmGh4B5nrBsRJr0Y4qLoIoRr1e
	ejIj4GHdJJnWYSOpOwj1huKjWfLfaMM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795983730;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CHKBFWl9b3wYYmTM7OhHnzVQ2NjhljiITP8oBlnjhcc=;
	b=FyJ5+zkzTBl0RjXLlwNhqYdxVHnr8DIojmHY9YgZHGRc5avtzXnm7/q7liv9QGWldyh9rX
	JCTevijE4s6ewHbD4mtNKZHgNgOZaV0/3hK8QSBqiwXzjG+d3m9j7jwL0ziyn1S6+tV/cZ
	GubmbP2U1CL1jIh+X0I1SFPxlXYePkA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CJ4GvgKy;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 3cIkMawYKCBUDFCz8w19916z.x97638FI-775Gvx5.9C1@flex--surenb.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=3cIkMawYKCBUDFCz8w19916z.x97638FI-775Gvx5.9C1@flex--surenb.bounces.google.com
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38531c1a566so8123558eec.1
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795983729; x=1796588529; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CHKBFWl9b3wYYmTM7OhHnzVQ2NjhljiITP8oBlnjhcc=;
        b=CJ4GvgKyS+Cd7OJkztFT+IAsIHSeh67F4NDq3wqarukMRVtQ09tkvPasfcyZDSaQD9
         +tx4A36vUhyQyoWJES4SHirAyoZXr1y/LupRR4Y83uFvgpfAE6ZyY/Yo8Alucguej3rq
         h0U64NWRddFktj9ZZrbtyJMHLFoCUHrsU/PhN8+a8WOi61c2lKO7F/h1zi3XaZMKXsr1
         mAU6vKfFq/Vks6AzlCKYmAk7PjOxtsb0FYDhe2lNPdEbS9c20O7m7tyJCk7f8K2LtBnJ
         Gu7LSLuSq63eQQH6W5dD9yldS5BIHVWYqPxpWOFsgqyFu3gRNNgTiIeUdfkaO+DKVEYS
         vuMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795983729; x=1796588529;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CHKBFWl9b3wYYmTM7OhHnzVQ2NjhljiITP8oBlnjhcc=;
        b=jnEdgHoigkhNaZn0iF3H52xOFJumdcteyUuC+Jws9aIcMj5Nwe1hQCBO/drLM6x5GI
         8dYT935mRpJWVHc9eN00Iys9cOLtFvgo793ZWen4brW4PILbhp2fNtWsKWJr8u/pnG6D
         FYtl7dBeRdQ/CpFY0hIJF2utQrdz3pukOJM0ugGcIuu/oQEM8dvoSqrQ1oYcrPVLfu2W
         neISc8eb66AKDXnjOmJUu690izh4eW7kw5yuOF+5JxtXxppWoXthKzgYHLWxHrwKKVny
         5WyRRltKpY7n3vaCOEPVbXAuXmq47KBJxfptoSxBtDmr1Q2XBrxmIV5rb6FCHhQp6pWg
         U/9g==
X-Forwarded-Encrypted: i=1; AL+hErESqaC6CPXo6HfNlN3+mMmgaS2bRtE2rW9SwtBG4ni9btnKzwXomqn5SuKVVFWsNx0v/uwSzKh2dQ==@kvack.org
X-Gm-Message-State: APuU4Z8cNHUW6errv97LnY6Hh/nNcvke+kA3yCrNsmMuEa5Rg8AQLjSG
	2YYF5sEBf9f8sKyRFrN95vG5S5VrjpddycoLje/iDnvnv3CjSkptgNWAmtlXI9chDrCn1Av1fJD
	k6zVLvw==
X-Received: from dyrp21.prod.google.com ([2002:a05:693c:69d5:b0:36a:e67:fbc2])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:c3aa:b0:385:c28b:a4d5
 with SMTP id 5a478bee46e88-385c28baffbmr32205191eec.17.1795983728731; Sun, 29
 Nov 2026 12:22:08 -0800 (PST)
Date: Sun, 29 Nov 2026 12:22:02 -0800
In-Reply-To: <20261129202203.1183277-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261129202203.1183277-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129202203.1183277-2-surenb@google.com>
Subject: [RFC PATCH 1/2] mm: introduce should_retry_mm_fault() helper
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, willy@infradead.org, ljs@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, rppt@kernel.org, jannh@google.com, ziy@nvidia.com, 
	baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com, 
	dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev, 
	usama.arif@linux.dev, kas@kernel.org, muchun.song@linux.dev, 
	osalvador@suse.de, dave.hansen@linux.intel.com, luto@kernel.org, 
	peterz@infradead.org, linux@armlinux.org.uk, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, 
	kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	agordeev@linux.ibm.com, gerald.schaefer@linux.ibm.com, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-doc@vger.kernel.org, Suren Baghdasaryan <surenb@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: AB3301A0009
X-Stat-Signature: 8hhf7731w9zm4rx6jfhrs77ehb99h6ur
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795983730-708218
X-HE-Meta: U2FsdGVkX1+H3fZjnH8ofCwIfkM5PTtWFXIaOPa37qBVcDukVdbgm47DdUH5f35b9E9innVOO+eUR4HEu1c9D4rIwctB0SSk7kSqeJ+jc83b+ghGRNvdfgiEpX9RG02I8USGSkGBWRswk62zojUCYkoeaP+6qItRa9/qyCLJwcoelKweCshpNToqDFVymfAGg768g+i6uxs+f+sesX8uWNsR0heAQ/RHrg6speA24gfHWPohR6GDzHN4UTDrmJDSoYbpyG7DWUuf8C58nmZ6yrEKgkFjZJuH4+n5/dsXcRveAUIvVr5bxfl9i3fwjT0zS9QMDcxtsvWvjilhNtlPZubqcC5y2Q0P9OUW+UpomOuiC4lGjSSb/iytfUZqAJRnLiHlVwB0hVrmknaWYvLEtktTqSkAQ+tUfz2yN18eHkJ1iND4ajKPFM3/Y52lT8B+f/BYnAQDRqW8VLyX68QtbzMu1kenmd8KevizvSmOQ38CX8CLcG6Nl8W+A5fB/MrtwVbMGzSpixLerIBO7wdPtDMz+vpkayz3S1vVzinuO0ieDGpdKrHdGLFBPhzcOfADK8ezAQO0mlu6GI9/ElCyPECgkthnRkExW0+O5GpNoqojvEKCQCoq5LLL3iqsm4DL1W89/TnQg9u6cS2LDwkZPFFFtdkNBp7z742J4ocVj+g79n9iYVyl6GpbZmFo4IEjNq+aBgkJp15217rKeI1fwssh95yEy7th4GhTFg9eQOzSieNjqMYFLsExT8XH/4kvf2judv3Fp4/4ZK5S1SRoNL9HRbGIPhJi2O/GnVLfm6wo0W0kZ3+xGDzaDjRU5K+JM2ZywtcvNtH5wJwHw8HhsjRUnhM1RooYwTzOf5HnX/0Gg8JJzHUCUI5SXmpweq3WO0b6eBNVffFtOHQgIy85hCLyQkJ56vYPrtkIRYAMezVTgKeeBr4bkugaSmZWbu5/OZwq4UA4WMIq/koI9UG
 JvkDyZ7G
 DHa+6YShOgGU1WCoCasaLN1MjD3xkLAhsmeiG3HTbOoSttDId0JHKOXMaJpJnnRTCWz0CFSuUpKm8mlmr4FS331GHc/eCfWb6f7vP3sV04We47PzhoVj08s3RYbO1BLJaMqfypjdkBNA4LPzsG2OtaMCBHUC/jcsiGMtXMCoCqExF96pS1yKeqpV3rJhC8YZIo7yqNUH+z1bCGyTWLRH4/2bYKWJOYD5O7I56WzZwSZk8v93x28IWxNcHnH3t6W6eCEbiIE0eLxEqc4lNp+8KZyWx86WMtfyIKzLlLlWTM9rVzbikhn+1BFxVRtUOvt0n77N+A15n+GsITLKDDKAm0gOxww54UjVjJmKWMuHZpFPsszOMhMJcHegkVsK8iISx4Nxtrp/g86sFqUCukLC7cuhFU1WvUazLyRdzW9zSVvSa6ZqccigCpc3OAgCOkJhHHg3eDbLvfGywa2yuiCp3TpC0nzjl4xTLMDm98onTI4m4KliqZ4VY84BAwVlQKxCSlRweoZJudNhFNf3OoZStJyaCnxOZhas8I08326o8GwUpkTU6SFfHrYLFg0qXZXviwqA6w5p4Yp49Nv91fnt5XRGOjsaA4zNWuObLqyr5aLf0qa1rn/ndz/78GyMzxVQFe/6mfF7FeA8AsdunlRiZekET1yKiRHIlZeSB6mo/07GRcbCtRs9JJyrkOloMRe2oTuhxOtsdjaIjZRxNEgYdG2B7wClz2fhXuxmLuXPlsxeiL5B3zGY2jfjXntcQ1k3L9gjCP37lVE1P1oBwec6rOv6p4p9GOaO3yfgrR36UyOxm+ESouJF3BAuWn0DLuoy6lYveZfZz78dKqx10BQvrWBXRYDpxJR3IWmfR6f21+DOQ8vvwreD9wyTcXOrAkq3cqX78
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Page fault handlers test VM_FAULT_RETRY in the result of handle_mm_fault()
to decide whether the fault has to be retried.  For a fault that was
handled under the per-VMA lock, this means falling back to handling it
under mmap_lock.

Introduce should_retry_mm_fault() and use it for these checks in the
per-VMA lock path of the architecture fault handlers, in
fault_signal_pending() and in mm_account_fault().  This keeps the set of
fault codes that request a retry in one place, in preparation for
splitting VM_FAULT_RETRY into separate codes.

The checks done after handling the fault under mmap_lock are left
unchanged.

No functional change intended.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 arch/arm/mm/fault.c          |  4 ++--
 arch/arm64/mm/fault.c        |  4 ++--
 arch/loongarch/mm/fault.c    |  4 ++--
 arch/powerpc/mm/fault.c      |  4 ++--
 arch/riscv/mm/fault.c        |  4 ++--
 arch/s390/mm/fault.c         |  4 ++--
 arch/x86/mm/fault.c          |  4 ++--
 include/linux/mm_types.h     | 12 ++++++++++++
 include/linux/sched/signal.h |  2 +-
 mm/memory.c                  |  2 +-
 10 files changed, 28 insertions(+), 16 deletions(-)

diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
index 0a09d4ff7718..48e2aa4dbb63 100644
--- a/arch/arm/mm/fault.c
+++ b/arch/arm/mm/fault.c
@@ -407,10 +407,10 @@ do_page_fault(unsigned long addr, unsigned int fsr, struct pt_regs *regs)
 		goto bad_area;
 	}
 	fault = handle_mm_fault(vma, addr, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..41165beccab0 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -718,10 +718,10 @@ static int __kprobes do_page_fault(unsigned long far, unsigned long esr,
 	}
 
 	fault = handle_mm_fault(vma, addr, mm_flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/loongarch/mm/fault.c b/arch/loongarch/mm/fault.c
index 2c93d33356e5..edbf700af18e 100644
--- a/arch/loongarch/mm/fault.c
+++ b/arch/loongarch/mm/fault.c
@@ -247,10 +247,10 @@ static void __kprobes __do_page_fault(struct pt_regs *regs,
 	}
 
 	fault = handle_mm_fault(vma, address, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/powerpc/mm/fault.c b/arch/powerpc/mm/fault.c
index 806c74e0d5ab..eaadb8023eb2 100644
--- a/arch/powerpc/mm/fault.c
+++ b/arch/powerpc/mm/fault.c
@@ -503,10 +503,10 @@ static int ___do_page_fault(struct pt_regs *regs, unsigned long address,
 	}
 
 	fault = handle_mm_fault(vma, address, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/riscv/mm/fault.c b/arch/riscv/mm/fault.c
index 04ed6f8acae4..742b2cc3b495 100644
--- a/arch/riscv/mm/fault.c
+++ b/arch/riscv/mm/fault.c
@@ -360,10 +360,10 @@ void handle_page_fault(struct pt_regs *regs)
 	}
 
 	fault = handle_mm_fault(vma, addr, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/s390/mm/fault.c b/arch/s390/mm/fault.c
index 46d828926009..3056b33496ec 100644
--- a/arch/s390/mm/fault.c
+++ b/arch/s390/mm/fault.c
@@ -303,9 +303,9 @@ static void do_exception(struct pt_regs *regs, int access)
 		return handle_fault_error_nolock(regs, SEGV_ACCERR);
 	}
 	fault = handle_mm_fault(vma, address, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/x86/mm/fault.c b/arch/x86/mm/fault.c
index aa88370ce739..23edca8f0555 100644
--- a/arch/x86/mm/fault.c
+++ b/arch/x86/mm/fault.c
@@ -1341,10 +1341,10 @@ void do_user_addr_fault(struct pt_regs *regs,
 		return;
 	}
 	fault = handle_mm_fault(vma, address, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 4c576e24ce42..7a80c904eab9 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1739,6 +1739,18 @@ enum vm_fault_reason {
 			VM_FAULT_SIGSEGV | VM_FAULT_HWPOISON |	\
 			VM_FAULT_HWPOISON_LARGE | VM_FAULT_FALLBACK)
 
+/**
+ * should_retry_mm_fault - Check whether a page fault has to be retried.
+ * @fault: The fault result returned by handle_mm_fault().
+ *
+ * Return: true if the fault was not handled and the caller has to retry it,
+ * false otherwise.
+ */
+static inline bool should_retry_mm_fault(vm_fault_t fault)
+{
+	return !!(fault & VM_FAULT_RETRY);
+}
+
 #define VM_FAULT_RESULT_TRACE						\
 	{ (__force u32)VM_FAULT_OOM,                 "OOM" },		\
 	{ (__force u32)VM_FAULT_SIGBUS,              "SIGBUS" },	\
diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 0adb51ab1542..9e1334379296 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -448,7 +448,7 @@ static inline int signal_pending_state(unsigned int state, struct task_struct *p
 static inline bool fault_signal_pending(vm_fault_t fault_flags,
 					struct pt_regs *regs)
 {
-	return unlikely((fault_flags & VM_FAULT_RETRY) &&
+	return unlikely(should_retry_mm_fault(fault_flags) &&
 			(fatal_signal_pending(current) ||
 			 (user_mode(regs) && signal_pending(current))));
 }
diff --git a/mm/memory.c b/mm/memory.c
index 90fc7c395124..e0f1aeed713c 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -6876,7 +6876,7 @@ static inline void mm_account_fault(struct mm_struct *mm, struct pt_regs *regs,
 	bool major;
 
 	/* Incomplete faults will be accounted upon completion. */
-	if (ret & VM_FAULT_RETRY)
+	if (should_retry_mm_fault(ret))
 		return;
 
 	/*
-- 
2.56.1.839.g22a8290db9-goog


