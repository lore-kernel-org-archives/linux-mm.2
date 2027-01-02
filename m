Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5B19606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 07:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=h3VAhkpl
Received: by kanga.kvack.org (Postfix)
	id ED4206B05B4; Sat,  2 Jan 2027 02:35:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EAB0B6B05B5; Sat,  2 Jan 2027 02:35:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC2086B05B6; Sat,  2 Jan 2027 02:35:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B1EB26B05B4
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 02:35:59 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 42DFDA84F9
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:35:54 +0000 (UTC)
X-FDA: 85610726628.02.F9FD321
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	by imf05.hostedemail.com (Postfix) with ESMTP id 57771100002
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:35:52 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=tle.id.au header.s=google header.b=h3VAhkpl;
	spf=none (imf05.hostedemail.com: domain of 8@tle.id.au has no SPF policy when checking 74.125.82.169) smtp.mailfrom=8@tle.id.au;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798875352;
	b=oLTyxGEVgJGPCfUF/dK38na4018r7BUPHW8PC7k+F7MjI1pyC81qlHaVE1FW14nkdnLmr8
	/IneaHjjfjJBynekNM6Ci4EsMLX2X0VFXKHGkuzQ89Hkzu9iFMrqDPUlMR2ferHssY4dZg
	FQM3LyYVsF5PfXhQbqg8kTdNAtNrTVg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798875352;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QfYhAI+j+eo69YkKwuzXpsTyx19RqKQt9y4tiFQcKDk=;
	b=NwWd5aaxpgmEm/llrRGFNhETObJjwe4a5C/wNlOoMCxKUphHVIPMaVpjLr5eId9F7WSXxX
	0CKbdM3cJ8y74KqWNhy2+HEaBU3mt5KhLADsCYLBIsHVPlSf+UKpnwcBkEFpXuc7mV+2N2
	95ROMPWuPuwslHg2FgRreWZ671NwQbc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=tle.id.au header.s=google header.b=h3VAhkpl;
	spf=none (imf05.hostedemail.com: domain of 8@tle.id.au has no SPF policy when checking 74.125.82.169) smtp.mailfrom=8@tle.id.au;
	dmarc=none
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a456f1491so977085eec.1
        for <linux-mm@kvack.org>; Fri, 01 Jan 2027 23:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798875351; x=1799480151; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QfYhAI+j+eo69YkKwuzXpsTyx19RqKQt9y4tiFQcKDk=;
        b=h3VAhkpldVtUUXiB+ck8wv/FcDeiQO0i7ZE/DR3v3VlofWomB3N1gPcrpHNVkNFVSN
         PMnRz3sGAYgXK7r9jrCjA+/epozcJKHmQnCfHM4cw3JwWHTOeNaBpwmR5veOjaA4+urE
         I1KvEXFR/wGMqOga9A3Wv6b4bfYaAcP/8spcNU4GW+FQBnQco2a/og0HxQw/nIJEMc1w
         5FhkuwzRKAhirKLkwmV/FPh12lT5bTzAK775nM+mQd58tJsLdU0q7vGWkRs5+ml6hGGS
         PdUDA9+FXg0pHv0Lwkz7yY1XdudIzduk/AprTPGNhmpRvaQR0bHICeGfA+LQFfIX6RR/
         9szQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798875351; x=1799480151;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QfYhAI+j+eo69YkKwuzXpsTyx19RqKQt9y4tiFQcKDk=;
        b=wdIcnP7VRacPbhwK3CR+7LxheLGcuGE4sJHqGGGrB/V6C0EJNf7UhQfibgi9KLBElI
         BTtmw+jKvS0RiCqZALOgAvX+I6+XhGA8Qj5HzZXzJ/0BoEuhFw4pvT5/oSNn7MPiIhso
         uXufsKPbGiglG8miwdayqTZXenUaBH83kmAz/f1jfCUZ77mmD0qvOrmOkdoFh5ifrfgW
         iGh40yn8ob9sCbTD4BUeD+c6uMW7Z25jvlZPuuCIOamQVlJj2HPI5+YnxctqPqZnHywa
         e7KGamOaNBPL9/wn1HD98WA+79+RL/B6HccAyNsKYGyNSo6Yyu9zma7GkEwyJ3FArxcl
         kM/Q==
X-Forwarded-Encrypted: i=1; AL+hErHRfGqUDO6MPqpaCX+eVuOvF3p9tni0ZnCPU0LticiwthnpRS7qG3XXDFOSoARLbJ7X2YD6uBzOVg==@kvack.org
X-Gm-Message-State: AB4q+uFHygUuakgwEUQbG/Et5Pfw6brdgnGBt3Rpo1ELUN1Qgl4GtOx1
	YmGM2r+X6PwvM5lVyMFlSXHVFKGKNkXUq83fyHnmj1d8lJxOVJaQwODnX+dse3aXCcQ=
X-Gm-Gg: AZFdTZdGBXuES1tDoj7mkS87jny6qWcJS5VDz8+kwVpPA1iGBGbaOnB0aRiHz4U3nkq
	oPOSsqpjKvzKIJGYh9CVQenwzXlLLoosffe4fGR1HbbjRbTbQyKAf0rDdxGl5pX0IPzCbxZe/hu
	hTaMSjdxEIkZKjvpC8ts7jweJvfHlBN3sKa4FfGUwZLafnYrYi5Z6R004kP+DKzDPt2GLpTAs/R
	0Yt8enRDB/MGvama5WkM68rF/pi11B+Nb2qljafJRhQFv87PX3MgCKgwCQjcwFjrmjsEYkIfy3a
	kVJaOntmdSl/anzD49AL07GlZeOttkODNn4rOntN6wSfqewebPMRyb41bkoNCEgd2TtrGapyX3L
	wfdiCUedCUyzrsiVGB4hBzPNQNd23baBTWNRxRn/xQgAqw0xnGXCBjddQmMwSVRJcIH8K9Trz9h
	RSsHRZWRS5eEFc38+vDt0MD3dEZZHoDE6bbGcMTbZ4JgoSCaQWJCIrIYKri1L2/NmY/eKBUmVI7
	behUmtes4wCLxKI81n1u1fcAEz6W3v/YgzNnmcZGHBrzjFn0WHtgpeGNQVi9ikVEqouhLNQooNv
	Q0H2+KkDkJwU2l8Ct0NrB/THo5ccKNNJqe/2KKF7Xam59KQWld/fj/Ew+uq3QAdrB1zQmTkW8CS
	Cop23N2MQdspLIgJtLFxsOR6P/0SH8S6dpUuBPu7+f6jG4swuWyc2oOC/bOkLOL995Re3L0Zt/W
	KEd2xQozZoZIKnV6E=
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr47398855eec.23.1798875351142;
        Fri, 01 Jan 2027 23:35:51 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-20fc-6b41-4b2f-ea98.sta.dodo.net.au. [2403:4800:34cf:9200:20fc:6b41:4b2f:ea98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm90123891eec.8.2027.01.01.23.35.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 23:35:50 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	linux-pm@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 2/2] powerpc/64s: Tell the hibernation snapshot which pages KFENCE has unmapped
Date: Sat,  2 Jan 2027 18:35:26 +1100
Message-ID: <20270102073526.32191-3-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20270102073526.32191-1-8@tle.id.au>
References: <20270102073526.32191-1-8@tle.id.au>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 57771100002
X-Stat-Signature: ht1tg5dc9nrpq49b3iscze6u7ypymrgr
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798875352-427419
X-HE-Meta: U2FsdGVkX1+QVE5nVppLyvMnrWrHylELWI7a3tc44pVkwzklkv2oqLrwJtYqdq2NQSDC1olHBfNF4eKrbJOWdotfxhE6YJb4IcVUAD8l2JT32MnXIgh/IccNgYvmVL5YUa8gYiDlSxXcTFkhlTgfzsdJ4CwLhdT0gr7l5IaZVrWqlQzdfBmnNZ9pn30aAFtXnf8akRAgVFaHXEqmIZXVWuEOIG5e59C8pVqd6dgw1E3o3qHySjv5juk3pvH2+z+orEaGT8cO9RMtr2TtGIPALGUe0lLd5kL5Lv/QAmfWnLDpMAuNrKO42T8CEsilRvWgvYEgwK/PsEYGpdXLqcLw3BV9s9cCU2QI70jKZ2b3ulvJ1pVISHrDxPnRL1B699bNorQB36WmVJbPyhrZOeXXHBkPKijj7V28NpB7unJ3jLNPIkuGc5xo2V7dvyYieq284pugcJWyfjXAoHYfSEPe2CxldtfGrOo4UtDyQ0pRpeDtiEz7MNc73VmSM1ds8FMCDkjj7lc2SEsO+riHDwALz0DFp+cwvGR2dTQz4lMvEGeZXBLEVlAUgSZAtlooB5XN9QCwfP0vj8bYH61EzninM/tm+f0JlKtkX4vDJxvV0Rf2qYi3pzP3qMU5/Rjy7kiW6lLIjgDup90vyN69lPyTHcH9rdc3VURwdeRKh8tZzfMs3yoHiAsZmacbAsLgl2TKK1tjJUeMZq/kvm7asMYbb+xJ3kXB2b9LxKtv6PeeHi+eJna41+NM6VBFJvd7682huVAosgQIEkHBQ3CX1z6pWVSUOjf9nszDZRhAuJwIXTuxFFXNRF3xfgRQyhvmaiUp3XPx8nYJKFUHQLdbk4ZGAwvUiITPICSvhdt3U9mkxuidDTc2oGma5VqOoPSc68jQUcTgMGCyPmGXEQWyqTuzHnRnHtgm2Ye1JKnW7QjgLg4F4JoyCRwe+JeVba/vZbg6kTLM/HspHqzcpfWy7QN
 mFYEZ9+f
 IctTxBASAU1y/dJTU78/Y3AW9jLBkUNdlZC8onYnyqGkdJEr/SIyPktuFcGKVMeA4RpzwlyGK6CssFUuSp8DKes3/08W2QqmrCdToqyom86dwstTya/CFDucLKN0XA5ySK3TsTg6hjqNMSqmBl8Cx03XXYozmtGXpwd70/MPKv8gji6uCRyb7Y737FBB1K3EVuuoHnPotm7iMqZH2GOqX1enspsOLpay7SZ3MTmJqk4acOZWiV/gYtOk7oT60MCkthdxRyedYcstIAIcamnke3m6PjE8csH7wSBgEgPR+AMYT8iM9ntQXrfazpZS/ahCvspym2pFz5JPwVtZvTwJNLk1R5Zyk1Ax0ZsuCJLhESvasFUDc4yUphtfyzrvC6+vtkXlLzkAYRgXqgImEuFNQDtwgJZ6Y+1ppWapcYGhJPxWOgPNwqrcRby/N5o5QDPkDXTD6ZQYzV+vM413A9Oa7KuuZWZ/lMQ8dZFeENaOC5tOr29wsUVfBGgvK/ax4nKUPgYFT4QMtZ6i3GQj43utsoYRiDznojWXHgwmuqDZOQCRZuR+rj7vcj8c4hsjhxkGwsahGogSImTcvSEKeB1ftjTNHn5YoMxGjptwsG879tt70PHquzWCUFACtHC+5jVpQzT6GvbjlyiK5kDQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KFENCE takes pages out of the linear mapping: the guard pages of its pool
for good, and the page of an object from the moment the object is freed.
The hibernation snapshot asks kernel_page_present() before it reads a
page, but that is a stub which returns true, so creating a hibernation
image reads every protected page of the pool. Each read faults, and
KFENCE reports it and gives up the protection of that page:

  BUG: KFENCE: invalid read in copy_data_pages.constprop.0+0x2a0/0x340

  Invalid read at 0x00000000f847fac1:
   copy_data_pages.constprop.0+0x2a0/0x340
   copy_data_pages.constprop.0+0x2e4/0x340
   swsusp_save+0x1ec/0x2d0
   swsusp_arch_suspend+0x98/0xb0
   create_image+0x1b0/0x4f0
   hibernation_snapshot+0x1a0/0x340
   hibernate+0x38c/0x7cc
   state_store+0x84/0x90

With the default pool of 255 objects that is one report for each of its
257 guard pages and one for each freed object that has not been used
again, about 290 for one image in QEMU and 488 on a machine, printed
with interrupts off and one CPU online. Each of them taints the kernel,
and with panic_on_warn the first one is a panic.

Provide kernel_page_present() on 64-bit Book3S. Under radix it walks the
kernel page table. Under hash the linear mapping is not in the Linux
page table, so it reads the slot array that KFENCE already keeps.

The pool is reserved memory, and the snapshot leaves out a reserved page
that is not present, so the protected pages of the pool no longer go
into the image, and nothing has to map them for the copy.

From reading the code, the same now holds under radix for reserved
memory that is not in the linear mapping at all, such as a "no-map"
region, which the snapshot would have read through an address that is
not mapped before; I have not tested that. Under hash such a page is
still reported as present.

debug_pagealloc also takes pages out of the linear mapping, but powerpc
does not allow it together with hibernation, which is the only user of
this function.

32-bit Book3S and 8xx have KFENCE and hibernation too and are left as
they are, with the reports: I have no hibernation test for them.

This is not done in the snapshot code or in KFENCE for all
architectures. Those that select ARCH_HAS_SET_DIRECT_MAP answer the
question from their page tables already. 32-bit ARM has KFENCE and
hibernation without it as well, and so presumably the same reports; I
cannot test it, and a hook in KFENCE for the snapshot to ask would do
for both if that is preferred.

The kernel that loads an image has a pool of its own at the same
address, as far as I can see, and where it copies the image back through
the linear mapping, which is under hash, and under radix without the
series below, a page that the image has and that it has protected
itself would fault there. That is not new, and less likely with this,
since the pages that are protected in the image are no longer copied.
The radix runs below copy in real mode and say nothing about it.

Tested in QEMU (TCG) with KFENCE at its defaults, one hibernation and
resume per kernel, on top of PowerNV hibernation patches that are not
posted yet and the series "powerpc/swsusp: Resume from hibernation in a
radix pseries guest" (20261222230445.35663-1-8@tle.id.au), the kernel
without and with this built from the same tree and configuration.
KFENCE reports while the image is made, without and with:

- pseries guest, radix: 286 and 0
- powernv9, radix: 291 and 0
- powernv9, hash: 294 and 0
- pseries guest, hash: 293 and 0

The first three resume with both kernels, with their devices working.
The hash pseries guest does not resume with either: the kernel that
loads the image reports the same KFENCE address without end. That is
another problem, which this does not address.

On a Blackbird (POWER9, radix, 160 GB), with v7.4 and those patches,
counted on the console: 488 reports for one image without this (211
invalid, 46 out-of-bounds and 231 use-after-free reads), none with it
in four hibernations with a resume in place and three with the machine
powered off. All resume.

arch/powerpc/mm, kernel/power and mm/vmalloc.o build from
ppc64le_defconfig with KFENCE and hibernation each on and off, and with
4K pages, and a kernel without the hash MMU and without hibernation
links. The runs in QEMU were made before find_init_mm_pte() was given
NULL for the size that it is not asked for here.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/include/asm/set_memory.h |  9 +++++++++
 arch/powerpc/mm/book3s64/hash_utils.c | 24 ++++++++++++++++++++++++
 arch/powerpc/mm/mmu_decl.h            |  1 +
 arch/powerpc/mm/pageattr.c            | 20 ++++++++++++++++++++
 4 files changed, 54 insertions(+)

diff --git a/arch/powerpc/include/asm/set_memory.h b/arch/powerpc/include/asm/set_memory.h
index 9c8d5747755d..c7ca35a836e4 100644
--- a/arch/powerpc/include/asm/set_memory.h
+++ b/arch/powerpc/include/asm/set_memory.h
@@ -2,6 +2,8 @@
 #ifndef _ASM_POWERPC_SET_MEMORY_H
 #define _ASM_POWERPC_SET_MEMORY_H
 
+#include <linux/types.h>
+
 #define SET_MEMORY_RO	0
 #define SET_MEMORY_RW	1
 #define SET_MEMORY_NX	2
@@ -48,4 +50,11 @@ static inline int __must_check set_memory_rox(unsigned long addr, int numpages)
 }
 #define set_memory_rox set_memory_rox
 
+#ifdef CONFIG_PPC_BOOK3S_64
+struct page;
+
+bool kernel_page_present(struct page *page);
+#define kernel_page_present kernel_page_present
+#endif
+
 #endif
diff --git a/arch/powerpc/mm/book3s64/hash_utils.c b/arch/powerpc/mm/book3s64/hash_utils.c
index 555d79ba18cc..2146794c518e 100644
--- a/arch/powerpc/mm/book3s64/hash_utils.c
+++ b/arch/powerpc/mm/book3s64/hash_utils.c
@@ -507,7 +507,19 @@ static int hash_kfence_map_pages(struct page *page, int numpages, int enable)
 	local_irq_restore(flags);
 	return 0;
 }
+
+static bool hash_kfence_page_present(struct page *page)
+{
+	unsigned long vaddr = (unsigned long)page_address(page);
+	unsigned long lmi = (vaddr - (unsigned long)__kfence_pool) >> PAGE_SHIFT;
+
+	if (lmi >= linear_map_kf_hash_count)
+		return true;
+
+	return linear_map_kf_hash_slots[lmi] & 0x80;
+}
 #else
+static inline bool hash_kfence_page_present(struct page *page) { return true; }
 static inline void hash_kfence_alloc_pool(void) {}
 static inline void hash_kfence_map_pool(void) {}
 static inline void hash_kfence_add_slot(phys_addr_t paddr, int slot) {}
@@ -518,6 +530,18 @@ hash_kfence_map_pages(struct page *page, int numpages, int enable)
 }
 #endif
 
+/*
+ * Is the page mapped in the linear mapping? This is for the hibernation
+ * snapshot, and with hibernation only KFENCE takes pages out of it.
+ */
+bool hash__kernel_page_present(struct page *page)
+{
+	if (is_kfence_address(page_address(page)))
+		return hash_kfence_page_present(page);
+
+	return true;
+}
+
 #if defined(CONFIG_DEBUG_PAGEALLOC) || defined(CONFIG_KFENCE)
 int hash__kernel_map_pages(struct page *page, int numpages, int enable)
 {
diff --git a/arch/powerpc/mm/mmu_decl.h b/arch/powerpc/mm/mmu_decl.h
index b2d1eea09761..4a8e9445b3cb 100644
--- a/arch/powerpc/mm/mmu_decl.h
+++ b/arch/powerpc/mm/mmu_decl.h
@@ -182,3 +182,4 @@ int create_section_mapping(unsigned long start, unsigned long end,
 #endif
 
 int hash__kernel_map_pages(struct page *page, int numpages, int enable);
+bool hash__kernel_page_present(struct page *page);
diff --git a/arch/powerpc/mm/pageattr.c b/arch/powerpc/mm/pageattr.c
index ac22bf28086f..79e72f19ff9c 100644
--- a/arch/powerpc/mm/pageattr.c
+++ b/arch/powerpc/mm/pageattr.c
@@ -13,6 +13,7 @@
 #include <asm/mmu.h>
 #include <asm/page.h>
 #include <asm/pgtable.h>
+#include <asm/pte-walk.h>
 
 #include <mm/mmu_decl.h>
 
@@ -125,3 +126,22 @@ void __kernel_map_pages(struct page *page, int numpages, int enable)
 }
 #endif
 #endif
+
+#ifdef CONFIG_PPC_BOOK3S_64
+/*
+ * Is the page mapped in the linear mapping? The hibernation snapshot asks
+ * before it reads a page.
+ */
+bool kernel_page_present(struct page *page)
+{
+	unsigned long addr = (unsigned long)page_address(page);
+	pte_t *ptep;
+
+	if (!radix_enabled())
+		return hash__kernel_page_present(page);
+
+	ptep = find_init_mm_pte(addr, NULL);
+
+	return ptep && pte_present(ptep_get(ptep));
+}
+#endif
-- 
2.98.0


