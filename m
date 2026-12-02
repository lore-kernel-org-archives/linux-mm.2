Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96F73606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TppfBjn7
Received: by kanga.kvack.org (Postfix)
	id 04B4E6B05DF; Tue,  1 Dec 2026 19:20:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F16CC6B05F8; Tue,  1 Dec 2026 19:20:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DDE316B05FA; Tue,  1 Dec 2026 19:20:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AAFC76B05F7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:20:30 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3BE4EA0002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:30 +0000 (UTC)
X-FDA: 85497136620.12.0A509CA
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by imf28.hostedemail.com (Postfix) with ESMTP id 81D6CC000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:28 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=TppfBjn7;
	spf=pass (imf28.hostedemail.com: domain of 3S2QPawsKCLAikiUUdThQdRWeeWbU.SecbYdkn-ccalQSa.ehW@flex--suseendranb.bounces.google.com designates 209.85.215.199 as permitted sender) smtp.mailfrom=3S2QPawsKCLAikiUUdThQdRWeeWbU.SecbYdkn-ccalQSa.ehW@flex--suseendranb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796170828;
	b=U7J4SacA5uEPsquluq+fooAd7pk6pfowuUlqR7wouqLL4yNQNvBYhAuxrqbnbIztot9YWO
	kfAFzV77uczfQmD3qumvp9SWIM3313uY48h4/haTLMI8utLh220PEj5EcxKyB7uhHyqCb3
	1JGXKZC8U3pbKHGPFFzJJcasLSfc820=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796170828;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OOTR7VVik+8d3AWLEzzmeQhvJPXVL7UuzYPEGX1b5Kg=;
	b=CYLx2xjmncWK8RaKdWtjD6J3BzyozYh4oy8b4ehXAQH6azr4IjqBFHMNpqZa/cOq8E+YVr
	cg3aFGSgDGd6H9JShpGiH5KWlvcs6QPIrUC+YoldgUvoMeLJOm6AaM9rpFOfEltPWFCqTM
	f/k9f2v06i5r7tKl3GpSvhBPg+1Ddmo=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=TppfBjn7;
	spf=pass (imf28.hostedemail.com: domain of 3S2QPawsKCLAikiUUdThQdRWeeWbU.SecbYdkn-ccalQSa.ehW@flex--suseendranb.bounces.google.com designates 209.85.215.199 as permitted sender) smtp.mailfrom=3S2QPawsKCLAikiUUdThQdRWeeWbU.SecbYdkn-ccalQSa.ehW@flex--suseendranb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd65070d3feso6610657a12.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 16:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170827; x=1796775627; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OOTR7VVik+8d3AWLEzzmeQhvJPXVL7UuzYPEGX1b5Kg=;
        b=TppfBjn7OnCMi3G4JBUMEkJ4dOVs2o185tGYX1GGxWranLD4uoz1vQfBa+Ly5z06Z6
         RmTs51RYZcm0SNRaSYPiDpN+0EmBZZOENTPZsZ1axZqRTSIUi6F9BToQTxePk/G2Rf8S
         M9gFBUSz/4RAJot7gj3teHKjPyOu5Cljm2cBuIWQlC4cEstnTE1aOhwINsQ3dr/AODOp
         Fyt9d8f2ptm3XU6+ZwNAp0df+zgSey4Ne68FRTmlMLlu9zjCmGCYlflK2A9eQ8P47F59
         5DLGsn0NS4znoX346Y9kVnhSgAFlBJH4e3zKu3Sv1dzLumwt7q8QKdT/1nq04PH2iM11
         DZmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170827; x=1796775627;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOTR7VVik+8d3AWLEzzmeQhvJPXVL7UuzYPEGX1b5Kg=;
        b=kJ+eGe0YqYdtjm0bRRd2Pk8ti5flAC5v7rsA1gwYzN6dabR06DiKV0qW9YOe06lzRg
         Naztlez45kALM8bAYDwBs7lrkrrD3N+ungLYkKIKglSCwl+NPry3MffzroxTb70f0RJd
         CePZa1Sp4ET4otHYM7e+H6Q2A+UJgY5v2dPcCCTzXyutzJT9ht9gdavYwOtDV4vOSP83
         OXd53QCnRS6D02wyJaAakJpTtWUzIuRU38A9R2QSVgYMs1GGaXnM1+xR06Pp+57B2hrM
         zjxnaStMvpOKbI6sH3/PtivjnXrFx/FmOd6ZRWbf86yXLo03cBVTG2Lo4MDTOGOu+Nye
         zY9g==
X-Forwarded-Encrypted: i=1; AL+hErGU/HTwJ2ZmjT9V1SvW+RqQ1rZwafe6wpprdpNOnXESZroF7FzWwY4NIafcN014RuVfzvhF0JN5NQ==@kvack.org
X-Gm-Message-State: APuU4Z8QYgp9cBq64JMvsv0IKZIfJLPlUtWnr72K9qR2JJPMh5/AfLPL
	BxQ3v8FT96JUZ8Asr5p3EyCzLmj53i1IUmqG+rfhBLFjHvF5vSUopChjyR74kwXHEw3oNYTQcB5
	TJr6i5QdchVn4q0LFE0vbPgXv7g==
X-Received: from pfbld1.prod.google.com ([2002:a05:6a00:4f81:b0:88f:f68e:660b])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:a4a:b0:3fa:c74c:756c with SMTP id adf61e73a8af0-4014e45e611mr30249926637.35.1796170827061;
 Tue, 01 Dec 2026 16:20:27 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:45 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-11-suseendranb@google.com>
Subject: [RFC PATCH 10/11] x86/kaslr: avoid placing kernel in carvable high
 memory when extmem= is set
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Alison Schofield <alison.schofield@intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Changyuan Lyu <changyuanl@google.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org, 
	Suseendran Bhaskaran <suseendranb@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 81D6CC000B
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: e5hx7dwmtddho8sgiccfa7n9n348wo6x
X-HE-Tag: 1796170828-340674
X-HE-Meta: U2FsdGVkX197DaBUqGbc/72TDYMR2Xe+U09z4CTWxXghKqu/Ig0vuFIcyfs3h5fdmJFFYi1Xi+hVhy+ohctRWNY9BgdHxPZHIccU5KIuE2u2ol0HJtE4y3jRXpgnYoQSiLrSkHuAKUjc344ig/9YZI9onK2wDT6pmKw+oECPwIm55XUDFfy3atsBfYYBrOGIOIi7k8yqNu2W378QLFP8kvR+TSmkAqobEUlGKeDxJymtqMAI12A65kHvxqAe1UwBqrAV+QBqD9xtzXrjSck2jjIsiLW+2AgR6F49x+eurQNut02zUdc+JQFWh+pFQ8Ng6jv+lDuhp0rUZuFIMNg2dgK4iQCiHkDtSoBHjADMucWVuk52P3zoc+47nXtoXQgqB94WbWQ3ZPGc/tGCXNQOOdk/Kdus/quHKeQ7GzCE09ji+znDQJLkN8epZALEG+Mo1o9b+GG/7/6LnNPxu+itN5QDWppEj+xkTFIOYeEB+hfuAxSNZQA3JN532OkRXVWgqX8Kz4haA/XszPQPWKNLhByoXNA/4zKfGCcnc7gfzyjnsrRIRJe8o8qWb7+pCI9OnSjlBwjmfAy4bxi0f25nMdc9P6sKSlh4OAHTBfoBnEepQfNl7omGCjMAGYxH3+82zUc/oFyrkn7aVoPMJsh3jtjxzHngc1uCLgIXKy03bXneGqLRidVC4vWRPufmr3eySKqkRVhfKSN57Vcdm6YxRMZ4thoikMxtEKRz0NwNM4d5QPgJGjX42NQLgddbPJqxPx2nfrBFaILH11b8SLchN7ufAVEH0BVX1Z58FkIdMnCsEFHFVRFlFr4YfZKM+F9PmSxqL9Hsto3S3QL+kJQWQVTyejQZX0a0U4s2IpPJ4K/whdvcl2US7SZdf+0WEqN9osyCdvJupkyEYnVpoQ1WIec+bLvgyJufHsom45oc/qJrQE6q3Qtrdp5H/nTs/29LMZZPiaqgF+Po4rLgCMj
 W4uKnGvZ
 MqyjZYX2HVeAXAtSx7igkxvcB+XZEAr/ahzt90URRR9ccRtU2WpYfbYT53jxGAFYh3GtkJtzPRa8zqo4ul5ZqK+cn4Yc73aoR6OaeK1pWkuUkfFkLuVVtxiAed9u+CPR9+H/GrGtyCz4TQcnuNvrO4uGi0DIqxdxL6jEh1drR/dpoG6y1Tf2u7icOt/7Hn32jQsS213kCx5NoJ7rJWYToa421sEW2P8lP8xFo+32UTKEMz6+YHD8G5HVOsoqteCwk99UMFb60S6qOm5AwSoKkLohYpVkUHS8aH7XrmLz688252V4PadIt4UuAs1+HtBiY3K8HNXTwqqraxAkYkoedHoIIYapo4yAhttNvRmjWLCdVNlKJWQxHg/y5aIMhRh2r6BDi37e+MqVk8NX3aVTGhZkHz5pKwrn0eQuN4BHUXprgwmAJwdnuXwk0gKLPrC/pcj1H0PvlI11accJf5KFRziv3biA074Q9fx7fRd4n0K0bThbn2d6RjHeaipZiBPnl0eNCaTPBFxDEG/IQbCiChisikpJ4o+teV1HfYTEpCcjPgrix5ncRfd3+l1S6rgLFoe/hcoc2txad8IjhzkLAdO4Pp2ywqBy+rz5TN0MHm24hlNhxnHFeVwRUuxpG6rRZF/ogiBdLJTRzX3KPulls4XQcdswOdvFudgLUoybZ556fearFi8oDnsX6I2SE6DKNg0dRmLoUXdHuV/ijRXNEmV9OhSWD6Uqo+GzMQoXnIzr03nvfGE/jjTD0YNEaQa0Xur6/KHSleHW3Qnmgxxz0n7/e5zsTzmlXiRc2tKKhaWdHKbvcMrYbeklYaQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Cold-boot extmem= switches early memblock allocations bottom-up, placing
direct-map page tables right above the uncompressed kernel image.
Physical KASLR scans all RAM without checking extmem=, so placing the
kernel above 4 GiB lands the image and page tables inside carvable high
RAM -- breaking 1 GiB contiguity, preventing a clean max carve on
secondary nodes, or causing fixed-size carving to fail with -ENOMEM.

Prefer physical KASLR slots below SZ_4G on cold boot when CONFIG_EXTMEM
is enabled and extmem= is set, falling back to mem_limit if no slot
exists below 4 GiB. KHO bootmem placement and virtual KASLR are
unchanged.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 arch/x86/boot/compressed/kaslr.c | 30 ++++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 290153818d0f..73c672d6f2ae 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -33,6 +33,7 @@
 #undef _SETUP
 
 #include <asm/kexec_handover.h>
+#include <linux/sizes.h>
 
 extern unsigned long get_cmd_line_ptr(void);
 
@@ -74,6 +75,7 @@ static unsigned long get_boot_seed(void)
 #define MAX_MEMMAP_REGIONS	4
 
 static bool memmap_too_large;
+static bool extmem_cmdline;
 
 
 /*
@@ -271,6 +273,9 @@ static void handle_mem_options(void)
 
 			if (mem_size < mem_limit)
 				mem_limit = mem_size;
+		} else if (IS_ENABLED(CONFIG_EXTMEM) &&
+			   !strcmp(param, "extmem") && val && *val) {
+			extmem_cmdline = true;
 		}
 	}
 
@@ -823,11 +828,28 @@ static unsigned long find_random_phys_addr(unsigned long minimum,
 
 	/*
 	 * During kexec handover only process KHO bootmem areas that are known
-	 * not to contain any data that must be preserved.
+	 * not to contain any data that must be preserved. On cold boot with
+	 * extmem=, prefer slots below 4 GiB so neither the kernel image nor
+	 * bottom-up direct-map page tables land in carvable high RAM, falling
+	 * back to mem_limit if no usable slot exists below 4 GiB.
 	 */
-	if (!process_kho_entries(minimum, image_size) &&
-	    !process_efi_entries(minimum, image_size))
-		process_e820_entries(minimum, image_size);
+	if (!process_kho_entries(minimum, image_size)) {
+		unsigned long orig_gb_huge_pages = max_gb_huge_pages;
+		u64 orig_mem_limit = mem_limit;
+
+		if (extmem_cmdline && (u64)minimum + image_size <= SZ_4G)
+			mem_limit = min_t(u64, mem_limit, SZ_4G);
+
+		if (!process_efi_entries(minimum, image_size))
+			process_e820_entries(minimum, image_size);
+
+		if (!slot_max && mem_limit != orig_mem_limit) {
+			mem_limit = orig_mem_limit;
+			max_gb_huge_pages = orig_gb_huge_pages;
+			if (!process_efi_entries(minimum, image_size))
+				process_e820_entries(minimum, image_size);
+		}
+	}
 
 	phys_addr = slots_fetch_random();
 

