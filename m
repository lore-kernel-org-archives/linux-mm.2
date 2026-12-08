Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8157E606A69F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYO1/CiZ
Received: by kanga.kvack.org (Postfix)
	id A2F756B05C2; Mon,  7 Dec 2026 21:50:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A06ED6B05C3; Mon,  7 Dec 2026 21:50:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F53E6B05C4; Mon,  7 Dec 2026 21:50:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 686806B05C2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:50:20 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6968B160B49
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:50:19 +0000 (UTC)
X-FDA: 85519286958.18.A0C945D
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	by imf03.hostedemail.com (Postfix) with ESMTP id 917A220003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:50:17 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="lYO1/CiZ";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.135 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796698217;
	b=IkaTGRBhlki9wgWMmBsz22CanFlkWrbE0iPBjnSQ4Gsi95qQOg9y5vVLT77jfba3XF0KeA
	/H6smWCwtZ/9hcHpL6n9Crw0oBBy1aTNT0L6GXeuPf2FsBvi0EaGa8VuLOVsYK/dh9KG8W
	Kf6vIpt3uHwLdoagqarugpYolt0JeT0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698217;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rsgagqZ48Fp56btvuhIXw4Jxwlw6ssXYkTMNzBv7coA=;
	b=TtNnjP3TZ6gpkC9kkOWeXNL0cdnsljvUB56nmJXfFOoYta/FfEKwXuGuIMeS2bVB5Hz6qH
	qHwHLLMxg3KGHBQI7xBa9BWQuVH7LRNDgOTzrsBTesbhmPZYqWhRpYUx3+aavyqfAiZYhe
	X5FmZrZ7R+SCreFXsc+MWxZ5SPqgfq0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="lYO1/CiZ";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.135 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso1910249a91.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 18:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698216; x=1797303016; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rsgagqZ48Fp56btvuhIXw4Jxwlw6ssXYkTMNzBv7coA=;
        b=lYO1/CiZQjfJKqPyqdPx8rOia3A2TudgGJ9SXFef/zwYBy7sZnbDUvUvcUAQV1ih/9
         lXKfIxfzs4zn2Qc73uRkZHev8iFD2XvhR4X6TwQelDm8ykeIzn85RpfRsgbzTUMsOSIA
         JePShbwMX1OKa8bNvpOya0/zc1s969SQ1YJNcqu4GznonT4XLjqh41RvsuxrCjjn3nhF
         4uax/VCC5pt8Kym8NXmgEyQoDMNRxVA8ebMfL/Prk82pux0PYbny5lFWDqzRZ55uHY9J
         8fwIbq4htiQU4fZ2YY5CLRHBPaya4dietEJ1VoFibnK6+mm0yDeYA1JU6WRo6Op6FI5B
         7QUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698216; x=1797303016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rsgagqZ48Fp56btvuhIXw4Jxwlw6ssXYkTMNzBv7coA=;
        b=um/mrfVoyepyUEcWKTi0D87m/r/aegSQKGcYbCxR00dk1KrSdzQg02KRXr4WgQKGlU
         FS6sgtbGDPIik1FMAAS9cRST/daCtcahIJ8lLPxGmgmOac8yFBQJ3rVkRihfwh9eQ4Bz
         Hx5k8j5PuvoRrgDyhInoKke/NeFd4LQ8bAytSMh/JHE1WHf3EkEMmKFQsVzzPCsYb+Hb
         Ixof/EUWHUmyTstbU1nx4dUZPUpHbz7KoQzSVqAIpAhpIsFAdQjIDXrpUCqFOzcXHPnc
         3SSq/7OkAbcAH+Bpy0d3slMvqzhKCP8oNxOQQkNOT3ksdpZkOQ3io2rhcOlYbbzxpaY6
         hfHA==
X-Forwarded-Encrypted: i=1; AL+hErHGNTOajKx99jDx3gyZ2kWnurGUlCPf/RKZeJ3x+DUXDs4/WnCo3G0wvregEPG3sLVgppsYyXl4+Q==@kvack.org
X-Gm-Message-State: AB4q+uEsaeaNPpTUneakueD6pnL24owM41iIdzdoTVxEDQC8dU63jXSC
	pRL3ebk9Tl/ErYbn6oIKzfw2/u+VCT6peWX8wrfscogIxCkqprvTDTRB
X-Gm-Gg: AZFdTZd0BOEZRCkcB7ALuAKg/qGFbLEz+noyXIQTMx35TRJKZ7anL7Ragd7LZlqGguP
	pLIOAm+BuNM8C7+Iuuu3aZ52DCaZh/7EwtUhfmdAd3qAR3VEhtIrp5p8dfe+ZJWZ1epTd+ouzom
	RzJiwoqD6RLiFmrs2RLP2auXiIzueW9znWrsDmHK7R3qk7Wif6DCQVL7TnRj42+6AqFgRD+K9Qn
	tTD9MKbt8zhxuMxMfQJs8DndSDLgY5yl+GR4Zmmfnr38v2bwvHaEml1iALDQwMPEvuZv9IuNhFC
	Y+OgAkZdLLP2oICeDU6Vj+RSwvOTQy3/GDJBcFAfaKfzJ1THsINER9TBpFLXBkgKlg0S4VCzW5Y
	PAxEiNHcAm2zlWCzHN2Uc8wLdMlrAvNpovkvu/b9t3ndKOzn63StXSXMkvfvzawFKkmtp3JnzgG
	TS4cp9Th4Yeq6fPs3F/yD8xesygx7Nw4wAzlO1ZInGYFrsbRxYoeC822i+UhSBYlzh/XTqfrXpC
	QjjPaIxMcvXC5vebVHMlZPF6NDfQzKLtfis31sSKKW4lR2oPsH7RPYg1KZqe67OjD82hVa7P57J
	HDhqjJB4aQ7J7rcgJ+hhQL+tHvsLIgXHvBl3BkF4kyk=
X-Received: by 2002:a17:90b:1a84:b0:3aa:6b5d:a00a with SMTP id 98e67ed59e1d1-3b5e069989bmr12086305a91.53.1796698216372;
        Mon, 07 Dec 2026 18:50:16 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:15 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 2/8] crash_core: fold duplicated memblock arch hooks into the weak default
Date: Tue,  8 Dec 2026 10:49:26 +0800
Message-ID: <20261208024932.2843062-3-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: kzsfkhd8ke6ofdqgr8ydoz8t9hnry7q3
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 917A220003
X-Rspamd-Server: rspam07
X-HE-Tag: 1796698217-248629
X-HE-Meta: U2FsdGVkX1+S5eFsMw2gzsYIkjFITX2fWbFdyXGQBKE+qQ0uBLd8uGPgqGAGNYtxiGmc07QO0UMwL7eodc+HjTCx1+X/0bXbaZ2SpxjfwukV7I+QjDIZ/Ww6VgvNiFEBRf3VLtvzUpdrh2G3zkiMIVcb6XOjAHyNpLY5/7hjZHNKML6YACVqfmpSBhD9z1CXtafKEQlqgAZbSnXqaUxOQW/HOjPN0QSX802v97OdSbTMsT5Mcg6HXK5OraIMFWfSDf2SFLSICGjz36Ya72v19YwyVh6JybkPwpY3tYqNfYc1oEs2BhX4cPh7t5xYZUpxrIU0sjz5KlecU9BJjTU9MCzS0QLKXWP+n6wIW4Xr0iOjSQV2Gr4C00bv87kvU6QgC+SGG+GGQKgCdv1+ciaKQVKX1iOqO5mk+brceD5KpMrXd2bnAVbI+nC2IGKrSt5eily69NBqnzzewp03DfGuqITs2IHdDo92wM9Q3EFzN6rhppeuunuWBLZerJKzZtE5T3ivYue6DNPraSvadH4vefy+Xvb92Rv/IsnQTN0HGCk8iYDxIRUx+24NbTCK7k6eG3nDyOpzeZArmmoYtHI80uQCHUcW7JOIY690pHcXaRVOc79SbXZBXsEibUubWNvtJ+oPbKwmLIgVuA0rzwwgMHmSjbfnDXA/o/KemVUb6iwuw4JVTnrFg/03FI6Em/pWV+Ctw3UndZEvgqeZHs/Qo6bohIJkdBIqqaTDW01ZV2oppI8YQIk1mYEsNPzJT3X071JDEORDS87JLMUOkreUZgmctqfERrZDvPN2FwnP+g4lL8v0ooGH0Crwp0eqebgxrrUbJhCW+CsYIpyHJcv0G/2n4FK5Sovb7Fs4jDAiAzsaH3KDOJaI5wTDwmAlu11bIyrjhkrj4Z845/kDbgeyQFaGhm6XjLyf4mYGsZYGhr4WOrorVe1bPV7KeSdutAm5amj/PYZlGhdGU+S1evJ
 36hj4IOo
 FCRc2S5J9fk9NoFcZ6AK+H7q8zkOkRekynXMxaUJK2Iwmbmz7eW5fH8w7Eilj5vqLWxs/IiZjvL6+wcFCZwMShhLep6IWIrWNr0fgYkRVBMZy/wEpHBElvdcUEwcDR026vUlPvBaGzSXr298th4s8/5jSke8+ZVrMmJata5eFaccyxnPnZs9GrrNsUzWF3rGbykurmkqohDylxlIGk4jaZoeYwJPrKWAToIcgzQEK3aim5xfErSWiepQNf1qQxcvbAimkITFYvaLeRcMH8GPJlVaGldFu40jQSl4JdRj59wqpLeBQ7HGEJDyH/DTFjl05ukOCkaM021Rz6jNLiUANxstrBqxhmDjyTOP0SB1anblnEx2w+jwFSjqmkrPHBFqB8T571Mzk/uruuU5LSaWwcK3wr95YSRtkZ1T94M1YXn9JN396SSsnFnO0llq7TiMiLued6dRScKIIstiIP4KYcNic5v2qa4OyJ8H/eK5+Ybl4wnYadGu9s/zSZtV5oWywF9Agp1BJ8uKp7TkycvHnRZf4fTaSyDZw/7LO8B6D201/YFdrMivn9nx+f5KjkITgpUI09DX6RixqSHr6v8NOz6DQkz8zo9WXXzIDjLW39g/JXlpxr0dMUa/uWOce1Db3unykNYFPvGXRy7r40tReRymOTCOuC8UKSUNm39duiq97TZO2YVXRV7xk53rnk1GTTteaSEgMAMHBARH/BIJb0Jq7232S9SwlGcfctBdYLq/6alY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

arm64, loongarch and riscv open-code the same memblock walk in
arch_get_system_nr_ranges() and arch_crash_populate_cmem(). Move it into
the __weak defaults in kernel/crash_core.c and delete the arch copies.

x86 is not affected as it overrides both hooks with its own
resource-tree based implementation. nr_ranges is unchanged on loongarch
too: its copy started from 2 without crashk_cma_cnt, and crashk_cma_cnt
is always 0 there since loongarch has no crashkernel CMA reservation.

No functional change.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/arm64/kernel/machine_kexec_file.c     | 29 ----------------------
 arch/loongarch/kernel/machine_kexec_file.c | 27 --------------------
 arch/riscv/kernel/machine_kexec_file.c     | 26 -------------------
 kernel/crash_core.c                        | 27 ++++++++++++++++++++
 4 files changed, 27 insertions(+), 82 deletions(-)

diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/machine_kexec_file.c
index 14f453dd0946..18695f01043c 100644
--- a/arch/arm64/kernel/machine_kexec_file.c
+++ b/arch/arm64/kernel/machine_kexec_file.c
@@ -14,7 +14,6 @@
 #include <linux/kernel.h>
 #include <linux/kexec.h>
 #include <linux/libfdt.h>
-#include <linux/memblock.h>
 #include <linux/of.h>
 #include <linux/of_fdt.h>
 #include <linux/slab.h>
@@ -39,34 +38,6 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
 	return kexec_image_post_load_cleanup_default(image);
 }
 
-#ifdef CONFIG_CRASH_DUMP
-unsigned int arch_get_system_nr_ranges(void)
-{
-	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* for exclusion of crashkernel region */
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end)
-		nr_ranges++;
-
-	return nr_ranges;
-}
-
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
-		cmem->nr_ranges++;
-	}
-
-	return 0;
-}
-#endif
-
 /*
  * Tries to add the initrd and DTB to the image. If it is not possible to find
  * valid locations, this function will undo changes to the image and return non
diff --git a/arch/loongarch/kernel/machine_kexec_file.c b/arch/loongarch/kernel/machine_kexec_file.c
index 0fe60907b97f..bef459287683 100644
--- a/arch/loongarch/kernel/machine_kexec_file.c
+++ b/arch/loongarch/kernel/machine_kexec_file.c
@@ -13,7 +13,6 @@
 #include <linux/ioport.h>
 #include <linux/kernel.h>
 #include <linux/kexec.h>
-#include <linux/memblock.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/types.h>
@@ -56,32 +55,6 @@ static void cmdline_add_initrd(struct kimage *image, unsigned long *cmdline_tmpl
 }
 
 #ifdef CONFIG_CRASH_DUMP
-unsigned int arch_get_system_nr_ranges(void)
-{
-	int nr_ranges = 2; /* for exclusion of crashkernel region */
-	phys_addr_t start, end;
-	uint64_t i;
-
-	for_each_mem_range(i, &start, &end)
-		nr_ranges++;
-
-	return nr_ranges;
-}
-
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	phys_addr_t start, end;
-	uint64_t i;
-
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
-		cmem->nr_ranges++;
-	}
-
-	return 0;
-}
-
 /*
  * Add the "mem=size@start" command line parameter to command line, indicating the
  * memory region the new kernel can use to boot into.
diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/machine_kexec_file.c
index dad7f02365d3..fdc6695e8588 100644
--- a/arch/riscv/kernel/machine_kexec_file.c
+++ b/arch/riscv/kernel/machine_kexec_file.c
@@ -37,32 +37,6 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
 }
 
 #ifdef CONFIG_CRASH_DUMP
-unsigned int arch_get_system_nr_ranges(void)
-{
-	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* For exclusion of crashkernel region */
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end)
-		nr_ranges++;
-
-	return nr_ranges;
-}
-
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
-		cmem->nr_ranges++;
-	}
-
-	return 0;
-}
-
 static char *setup_kdump_cmdline(struct kimage *image, char *cmdline,
 				 unsigned long cmdline_len)
 {
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index d0bd2d0cf899..faa0f22dbb41 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -281,8 +281,35 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 	return cmem;
 }
 
+#ifdef CONFIG_ARCH_KEEP_MEMBLOCK
+unsigned int __weak arch_get_system_nr_ranges(void)
+{
+	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* crashk_res + crashk_low_res, +CMA splits */
+	phys_addr_t start, end;
+	u64 i;
+
+	for_each_mem_range(i, &start, &end)
+		nr_ranges++;
+	return nr_ranges;
+}
+
+int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
+{
+	phys_addr_t start, end;
+	u64 i;
+
+	for_each_mem_range(i, &start, &end) {
+		cmem->ranges[cmem->nr_ranges].start = start;
+		cmem->ranges[cmem->nr_ranges].end = end - 1;
+		cmem->nr_ranges++;
+	}
+	return 0;
+}
+#else
 unsigned int __weak arch_get_system_nr_ranges(void) { return 0; }
 int __weak arch_crash_populate_cmem(struct crash_mem *cmem) { return -1; }
+#endif
+
 int __weak arch_crash_exclude_ranges(struct crash_mem *cmem) { return 0; }
 
 int __weak arch_crash_exclude_mem_range(struct crash_mem **mem,
-- 
2.43.0


