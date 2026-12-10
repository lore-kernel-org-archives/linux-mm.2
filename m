Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1896606A69A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 00:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=SqWax0i/
Received: by kanga.kvack.org (Postfix)
	id 097216B05CF; Wed,  9 Dec 2026 19:33:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0477C6B05D0; Wed,  9 Dec 2026 19:33:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E29E96B05D1; Wed,  9 Dec 2026 19:33:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AF9666B05CF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:33:03 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B5BA9160599
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:33:02 +0000 (UTC)
X-FDA: 85526198604.09.220E6BA
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	by imf20.hostedemail.com (Postfix) with ESMTP id C854A1C0002
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:33:00 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="SqWax0i/";
	spf=pass (imf20.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.174 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796862780;
	b=YiBE4DaANNC8QNGgMzUXtecPl8HZKKbnaskoGBDP1tMcKQFw0r4fGqRDkah7NJuMVVreTD
	lNlSCidgn+ZHFyxCbRaKCl/o6+yjNyMX9G3gv3F18j3WBzsVFEJZxeh03xQJY0frQ6iZow
	CMn2PPC8ZnClDh5Qyguk3pdqDAL8kEA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796862780;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7NjPNRx7XIg7YbH7Qt7rbaESD/o1PdtVyodUccB6GHU=;
	b=XRGo2eFKGVOhBtl61b2oiYgTiIwGr+PAhaFJD9amW2FzySYj+3O1Qf3H1BnKNyKtu+TaBZ
	m4rHkza9aVwmS/6UhcjS9KTOQh4BSX2WE+g8rDfuG5FPzJ+YYgTMWxc8mc94YKcIS9pxzm
	1WoU+HjLNWJYWU4y/FTM2sIi0rKlBQs=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="SqWax0i/";
	spf=pass (imf20.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.174 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4f4095a7aso16134867b3.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 16:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862780; x=1797467580; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7NjPNRx7XIg7YbH7Qt7rbaESD/o1PdtVyodUccB6GHU=;
        b=SqWax0i/AFHhHmQYaKi1sgkb+QF+/hA3K1UWcgtUmJFCo+TXcf8JtW2L8JL9LDSZFn
         ReDXElG3IuZAHp3viTUvIeqeRvYxVXnqYJuMYP5POERv3w1s2+wBwPmef32qeyEmXPO5
         ECWWqVQDmQe/dT0a3598bvmv3+uuKX8X/NtFI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862780; x=1797467580;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7NjPNRx7XIg7YbH7Qt7rbaESD/o1PdtVyodUccB6GHU=;
        b=eD/gKNIK8FcDn/smscV7cSkG98rM/Uur5tjaBTJPxEglinccjqBgpf6W5u9ScTtWgw
         4dAn7+mJZ858faVaNBJk24RTPEzRRdieK6N3lFIEDKqX2mGwDBr4/IcFhSSePfed7kuz
         mgnp+8hakhzb2sqv6BC7vc8p8+8mR31Sf9wxrpZjWGxz9w/MxH2BtIFZNnvGsncAZtmQ
         bbG2xgFzzOJd/KRLa9f7UaJhL7ql397IQX33nEcu8C7tvVz2e4krE9kfUYwj94zVBMkV
         RqkZUpY/GZxp87MiYKZ/ypMGNrB01kHxZ33j1Hu1KYIqf/fFo2V4RMKzAhTl/aP6CjGp
         NloQ==
X-Forwarded-Encrypted: i=1; AL+hErGpjFaP3ZcyRynls0sOBxsSFHnsDU6fRGb3h4PzwG0aZlfdeh9dQ9CLgqbhkPQ0TWVk3LOQjVn1qA==@kvack.org
X-Gm-Message-State: APuU4Z9HjmSbfAXymN4fCjjX1MpJKK6EBnBZD9nRQvC70cNDpnqW1Dpq
	fDcD+8zLuEx3vJ+vHguH+hn7kFVXDUZEGtGESnRnUcez4aaAwpHkl7ol13QeAPKkYLw=
X-Gm-Gg: AZFdTZd8HJAuMvSdwX0TJFW8W6/F7ov3RmEySdQ8qTD34Oa+UjSIU3VN8OdWmSiPIc+
	1B0yhpAgJ6wEWM5nsJuFbSzHt110eNTD6w9luA/cbYSVenfVP+OmqVOts6q3mdZ3ZCBzIFq02A7
	Mx/PbQLTMBqmbCt6Pl/ItF0sueUummULUd10zqhrWWRpHo26bUswdYmuCmIgUytJNZpfBWaEw7f
	Cibgp5AL1HbvCOnPzzA2dvaUauF1XnSHeXeu34btNOBGqi32a/9DWtUZ3gGdkcXfHbmGLGXpx2+
	P7xAZioDviA/hAQTHFowwMSVTfgR3pAxwoPKeLqwVhQi1tET7OMnon668OaMakEwxWiE1Q5Vg06
	lQSxjvLyXEH5RFrSJeETnhm3puRceYYNBtohvZoPrdZj1ak0pOZG972oSpdJVZ6WNNfCF0Kwwey
	s1gvTNEGG9wj3nrOoe1igK7fiayNYa2KcOFIsz+Za86YtfLKUuKEjXSDNix6hgBhlU1vXz7BeG/
	RB4oM1pPPB0tMzcDqgDN1osYWZKCAPdfNOgSEtXTGHo4IXZQAXVoa67p233x/uboxTu7+pemTUe
	fywmRx0yNzvQJ356Vsd9d2fhmr0/oe0th3vtlldKyunTKIUmF4CIS6mTRKpoFXXGfns/Ir0e9Z3
	MSeOsMVolEzGGNHZIqya1oRgfC0uomJA0FFtIdHGhFMrVD5XXtsa979blptUaLuGG3qmhYQfE0A
	UNt/WQ3tt98Km2ukXJ6dpqjFFYe7cHjywvyS8Z+NewBXCJikaGySGky2UrshIH6B47VdveMbtbA
	RXHVwq2SsbBoOezGj+L8nUSzjqUxkgWoA+LTXQD
X-Received: by 2002:a05:690c:ec3:b0:8b3:33cf:1fdf with SMTP id 00721157ae682-8b7359e5589mr28250257b3.14.1796862779898;
        Wed, 09 Dec 2026 16:32:59 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73681f308sm17151857b3.45.2026.12.09.16.32.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:59 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:57 -0500
Message-ID: <a3b06d7b21b13b61fad5d3e36079f4871842e8ed.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 3/4] mm/mseal: remove VM_SEALED_SYSMAP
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
X-Rspam-User:
X-Rspamd-Queue-Id: C854A1C0002
X-Rspamd-Server: rspam03
X-Stat-Signature: mo8ngta1nh4ua9mthyn3ez6kjnbjy87b
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796862780-23735
X-HE-Meta: U2FsdGVkX1+cPgvRW5IipDIXjNUhj7Sgf7ESOc+XvfhvuM2IsPiqIlViMTmQBBsth9m23B+BytCLtP/MsLdAZh0oubsDIkVk8tL1BtunH8rBsM08jvrmRPM5g8uzsWXA4EXLgfqaV01OnNGFL8S2DCQHk9Ek9cOmOrncySSHtqPfPq4tx/cFH9mIv87Qa5eDboEG00WWt5irGOT4ybh/KQiLrxH4iUY2QkHz5lXNCIFLq2Fy/QvqNfsGJO167zPg07ajUL1/pv6iBE+pFkk7snaE+h0HI4AZ48HL/4mRdd0oUPZNqhk1Z+a9khqyAyr7riiwOz9YF0dForKbKAjJdKwlajAmsqX1dlSNIKOAEQyKKlQxdD+/bi9tjAbqyYuQAP25bjvDmVpRK2wDMsMx/Rku99+450IG0sM/SARJPDw0WFbd3ThLAoivDooCIGANg4aTB+AxW8uK0uGivYQ4jvbB90InLpJ00CMQkmjAPQPALGZ0mx198jPz2Z2kbbvJ/dwBnKBc+7F5sgcv+HfymgBb1D5wrxgAMW1flMV1kTZI4jxUi4TI9n16JSozSimKljoEjjOfrxf89xDZIEupvY9pxr/cf8lJiSAjBrCXX0EObmn4GDenKVVCMmafMk+hSx2lWhMwMQPS7n4gbcDYEkppZm/MgGOvoD+QST9+cHWCcK9BjWUDUfWhnea5ULrEoKdsmcRzhxk3w4cu3wyb8YJE6C7vdOSpaY+tBhQdDgs6SJxY4tRzgIyuALxSIpJnEd9B2OPdP6r6lio4Y84bnJKJW9ku03cOu1Ulw2nFEuSlaRokj71DgTPHD9o6QKbSpgU7K2zvfUlzRATqj1Xuj9nai1HZxW7eL7CJQdcNgL8jlVxci1q2c5HoEcPOviEMeaWiiuqVU2hFeSb29nZvLaRMncwydyWNv4dUgVV8EcvzX1xeudLZIhqwr0pGCxC17jCL31bOG6XPJ53okuy
 JvOVtY44
 E4lyqnEzU1otuP/yXv6xstMkb/MoqISalKm62oy2uLkmtMFzPHXX708ytczGY+KHLu1wi5gHaN2b4bf/VLtFb21QJwR0YY7PzBv2Ps8SBZH3gt6Wrw6YehlSKSzT4dAG+wEal5D1dBLwFrfq2MS/AeoZcm+GMVGAGjU6hk0vRKnVoFjRqdYtM8ugtrONGuflYJlr8nhCeC00Z1uhcD1zQExEeeqAmbtIlL9F+HTEyXs2gS2v5RCPZKirb/5HnpJNj6suosobSarNmD/S4DiD5X0R+7xb5zGL/Skgm+EmI4QrhUvLpSXuNGIU5IathkkG25jc8/wDQoDxNYBzUF0GCbi/tihCguyV4MMqkSsXsgSYn3LnhTG4be+tCj5oK3H9NuT59CvyTSVPpRrQ+A4fwE71ZOt/KZQ4wKahC3uvHATzD9U8XmmtzELrBZ4nOy+GM/p1HGoNewXcvqiEgljB2XAQ9qMapC9BN1SkY8vzZP/tbDHYBlJTaFqisA+bSjtO57nnv+H+u/HjxnjpfKt/Kbl78iLj0fnq/gvEucMTPC62oFW/8c1CCm9Mfr/F2q3zIDqVkVkelkK3tD3MoYxQs/4PxkGJa3RXyO+gq4A6eY7Vitc3sezctp8D0GeSXWYfxsjWq6ENgBVEkx2XFqwJyNfiRp7ArtU4CjekNmzDxsBC5nCZwNGTKrs9nDqYwHD5K7UfJEIDBAES/ydDUqv1YU90bWWEZ//CTroaAMUwXJnO6hcgs2l8z29aFgV1DZaWlz/O9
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


