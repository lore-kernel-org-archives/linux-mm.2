Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56CE6606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iLVI+4MP
Received: by kanga.kvack.org (Postfix)
	id B20136B05F8; Tue,  1 Dec 2026 19:20:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AAA3C6B05FA; Tue,  1 Dec 2026 19:20:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 971626B05FB; Tue,  1 Dec 2026 19:20:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 57D646B05F8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:20:33 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CA69C1C15DD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:32 +0000 (UTC)
X-FDA: 85497136704.12.9C4A964
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by imf03.hostedemail.com (Postfix) with ESMTP id 0558220011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:30 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=iLVI+4MP;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of 3TWQPawsKCLIkmkWWfVjSfTYggYdW.Ugedafmp-eecnSUc.gjY@flex--suseendranb.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=3TWQPawsKCLIkmkWWfVjSfTYggYdW.Ugedafmp-eecnSUc.gjY@flex--suseendranb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796170831;
	b=tvqqDjpNGzhzxRgdOXvC/sEIn9/Ug/9QpNU9E5GhA9Sx1kqphmOQGei9w9l4Ixmq5SC33X
	lkxpnfegpSwGJNVTMyHp6EL07/bTkv5fpj74LDDcplJG1Q7Psm68dJEoBiNpH79CNHrIV8
	rWzX2E8bmixd/nODLVe+5EL0mzykxOk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796170831;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OeaPsNRjLS5VDUHoUN7Pj9v3mZW+wuhdmrkI9CEeHLU=;
	b=Z1yCjLtlnSnShhUVVGZlcZKU0frgL3+QNO+bl512BaZkaT9hnYmMj1RIXdcC9hE8iUKTtn
	+y5qhwIgUEJ9Mr2MSYHTgNjfs8qsNdoF59Xv4TIZdnnkq6oRjtAN2adtF/6eW0/NG+4D6W
	3IDpccppFGAr3K43gVCQAsL7MW46nrs=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=iLVI+4MP;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of 3TWQPawsKCLIkmkWWfVjSfTYggYdW.Ugedafmp-eecnSUc.gjY@flex--suseendranb.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=3TWQPawsKCLIkmkWWfVjSfTYggYdW.Ugedafmp-eecnSUc.gjY@flex--suseendranb.bounces.google.com
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f08196b148so97577395ad.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 16:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170830; x=1796775630; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeaPsNRjLS5VDUHoUN7Pj9v3mZW+wuhdmrkI9CEeHLU=;
        b=iLVI+4MPqmP3YxRJjNNZfEXhFLn7k2oXSjQFXwW/OztKEEWHrS2fzrFp9jG/nr4XHC
         vYAAyTUrtLMccQU07mML0yYJTyY7Wunp5TUBGSvl/hwCp23+pYv45z/NLarj7oGnILKq
         oB9ARWNKTampN26kB0loydA7vtwYV8O6cqOthREMG0ecZtkzi0Ruidn1lj9emMqg4o7U
         Ws0zydO3Che2mFH5Boh00i+7nNnkvG845gm/5u2Sqh+61+E8VDxa0LrkklNOyLRsecsv
         OGX/L/kb1/r1AnTDmiLDLj0XWkiG0ybvj2YvGxfvjidzUri0btBIKkyN6vwmfbXFXCQE
         hZwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170830; x=1796775630;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OeaPsNRjLS5VDUHoUN7Pj9v3mZW+wuhdmrkI9CEeHLU=;
        b=eGI9tDci+/38t3oSBbqCiJ6ESHXTNfc3fjFA6COr3t8X0USrezy/YyMbJs3M+3tpu1
         lrlqioN1n8AB2cQ/QrdZq6WqI2Zicwf7cfgM/rOsNv3lsH51SuEhlS39mBdBcPIzxY69
         evUp5YqDbcekf37fUO53s9JOS4rYQ4Xdt/TT/9eq5/J+2kOZ5QzLu2ZeZiPTeydl+kXR
         VF8tsle9jv+3wR8ZJqb3B9z1jVImmpxSdfgHMs4NKHYAHN4tBrQvqtYv8HggfLfOquAz
         x9+2Sn87Z0C6u/gh5GEIbKCg3bsC0goIrCb1SVTwdfaOqRgf5R0Iu/tca3Mpkhib3rUH
         Chpg==
X-Forwarded-Encrypted: i=1; AL+hErEisHrZncWbS5u42iPjprtBu0J08cme+VHXyame99w1iriRdoppSswmueL2Z6dmknd8xAsI1QS7tA==@kvack.org
X-Gm-Message-State: APuU4Z+MaCKC+77L1LHZGqHRP35Eapf1Rm9x563hLkakuOZYfajQY2xr
	i94MNFthhpF4538upak+D0nnfL6izyNRzu1ALOhLvbwbHZ7HVB1QmdcCOs6vJFekagku7yRVDys
	dVTBJUqbQd6GhZcSczai/5Juv7Q==
X-Received: from plq14.prod.google.com ([2002:a17:903:2f8e:b0:2ed:1d20:a33a])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:2c50:b0:2ef:e20f:3edf with SMTP id d9443c01a7336-2f03f17d2b4mr389574585ad.13.1796170829571;
 Tue, 01 Dec 2026 16:20:29 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:46 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-12-suseendranb@google.com>
Subject: [RFC PATCH 11/11] mm/extmem: preserve carved regions across KHO kexec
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
X-Stat-Signature: hiuasw3uzmfegma83a764xwyooud3dfk
X-Rspamd-Queue-Id: 0558220011
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796170830-222105
X-HE-Meta: U2FsdGVkX1+FPl5mVrApjEtUwE2H3CM+GjNnmUoYGCuueQHQ7RqZKYZ2I1p5paVZ7osbiC/mUCCvKoeVNUXNGzQDZ35ta91ZD+3Z5u5idgx+fqXDff4XVGbB1jBChDz2nlM1sJvyU+ZsddAd4cJYcUGKksr0DI889AB9/aufk5+WuJyjhgRnYTxCVXGO4alEraDFfMk4lS2q7mR7KK6KuvE2I2ycOkTjH7LYtvnzpryc5doSkODdf8JydG9mf/dfFebQwkPEUAxiKJQDz9jyCPzH5AYTtXSH3BcnP3RtsFtAazV0VP2LXXM8Lq6dQIV9hRY15N81/p3PGaTgxMLP18BpCr8W9HBuErmDYo/pXvf31jEiS+oM6DnzKN0sRnHKfmM8xgLvWhksHcDQgOm21SW0ntz8ZiLWY09LYarT4U9rnqvkezZWZdO+tu5ZjTzUQJGFqp6Fd6cAVEV++w2ScjvDOgI2bsKc9E7/tvL8Oq7HEQ/x6UEfYV2gCWNCO+i6W/L76Vf4c8ByfrumQGyxMBa3h+whbniavTjY9MmAXkfH4ww/LL0L4hBrFTwNtDNtKq5BOMNERB7Ta7fxPMU3g2l8w1/eMwI/StiTYOf0LHNCMseKg7a1Ozzgswu6OWBTK3lxtQef+Wf/tYywVVvzseYrz1Zch/A64MsyW75XzK1cOjwsKigOQ9RqR6CPo+oBE4HHHR5cm3OtxTSe6I1lySB6Tbdibdmxuv76n/iW44osy3yjaNWr0OdgtzfS7vhI7jjolwQ1ZSMLEKYh5/DbCVcZ+D2nWN3POnaGjysTZueZZ6AT+BRmUMTNfP9q3Nxf0nDCWuwTiYOszhYvbT2BUvr2zKSADs8wIY5SoOYIH1/OfZLD+JG7zWy5d1XhYXbSyw2yiK408NZGqHXf+qfL7rroAIyEq7OKrbQOZAF5vZ3c4Qf7uMqcZ99FvzE4EyrdPIdKQM5pvdBFM86+/AF
 gaRa/x/Y
 FyQTvs8k96ql/Q8ysY/fFnEmOGjB9suSIzShhgySSE52JvRU/cPmw72Gnu2oyLCQO/4QNl8YaBblyM0p3Ad7jSqxJa0kUsJ0xf7Ard2IEbwZtrPkSXREQ8tXjt1W4TL6vqzajLEGFxvxODCIyzrF2ibpu8Y0EOHA4Z+7ntq9SVjlQq6fkHclgMkr0uoZZbtllTL/T32KXqrFsm2Q7lLVK/wKajM4Lkt0g83xsStgDQRW7nh0qz0UhsZb1HNJqcWU4qhmlHweS0tSvzmQEABXmeSWJtJjKmxAy5wCLW9HwuP6TxJKYAaUcQ9WWxKeEeVP/+CbNk1ylBDgpiR0OoVa2dH46OUxVqhZgtGmg0bBzPncrxX9sHbVlbbHkbTL2ZMCmNlGtZX89hHIditlPru7TQqyUccsxZA2JY6/v7E2NSPPEiBdLzYX6zEJurFfgCWEzlfCZ4THGEP8wYhG4A6xmVV7zgbV4kzSlENc5OyguKYSNilSjUmduIxzHZHcgg/cR/kjAMdL92+ME72/vZpNYOY6G31kNrb1spiUYSuk5fURmtjnIOloweQpsfSgX5L3ehnsoW1Jpj6zOjrRCWLumhM3FfsKtsM6qdPJT/doOMN5jbKtfzVnmDyeyZMfOF7cH3neGFKccKzrP3EkgD6Uql02yzOniXQq4SXdKXKJrkKULDK50JKX/V/6pDHC4WajBwLHFFFGOtMOuVlKDO+HfCXyWLwD3CoiPKNd3CUrtb/xL+fim4K1zk1ZXioTdW8cGqzRxLW6J06WHKzd8Vt9DZ8Imb70ODzEKVuzMEtyOBpf2auwPhVE+TgBGnZXQBywnF15xAFdQJLyNTpmMIQqC37jhnBXkMw8Kc7U7uZGeVRAvTyvec5Bh1F2UVsEKeev8zKoPoTBGfZ0FihUqJId5Qhj8vWCv3hRIXEkuEfbAsfQNrOag2fFNeCvnxhe4W2ulnzuo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Across a Kexec HandOver (KHO) live update, ZONE_DEVICE DAX regions
backing guest VMs must keep the same physical ranges, alignments, and
contents without tracking payload pages in KHO's preserved-page radix
tree (extmem ranges are removed from memblock.memory and have no boot
struct page arrays).

Add KHO preservation in mm/extmem_kho.c and document the "extmem" subtree
ABI in include/linux/kho/abi/extmem.h:

 - At late_initcall, reclaim any incoming preserved descriptor folio via
   kho_restore_free(), then save each carved region's base, size, NUMA
   node ID, and alignment shift into a kho_extmem_ser descriptor table
   registered with kho_add_subtree().
 - Add kho_early_has_subtree() using early_memremap() so arm64 map_mem()
   enables boot carveout handling on KHO boots only when an "extmem"
   subtree is present.
 - Before kho_memory_init_early() runs kho_discover_noprsrv(), validate
   the preserved table against mappable RAM and each region's bounds
   against mappable RAM above 4 GiB, then remove revived ranges from
   memblock via extmem_commit_regions().
 - Ignore extmem= with a warning on KHO boots that have no preserved
   "extmem" subtree instead of carving out of KHO bootmem or failing
   under kho_noprsrv_only.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 .../admin-guide/kernel-parameters.txt         |   2 +
 Documentation/core-api/kho/abi.rst            |   5 +
 MAINTAINERS                                   |   3 +-
 arch/arm64/mm/mmu.c                           |   4 +-
 include/linux/extmem.h                        |   8 +
 include/linux/kexec_handover.h                |   6 +
 include/linux/kho/abi/extmem.h                |  55 +++++
 kernel/liveupdate/kexec_handover.c            |  31 +++
 mm/Kconfig                                    |   3 +-
 mm/Makefile                                   |   3 +
 mm/extmem.c                                   |  33 +--
 mm/extmem.h                                   |  29 +++
 mm/extmem_kho.c                               | 188 ++++++++++++++++++
 13 files changed, 353 insertions(+), 17 deletions(-)
 create mode 100644 include/linux/kho/abi/extmem.h
 create mode 100644 mm/extmem.h
 create mode 100644 mm/extmem_kho.c

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index d25265bb0095..6c1738c3828d 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1713,6 +1713,8 @@ Kernel parameters
 			"max" carves all aligned memory above <keep_size> and
 			4 GiB (or all memory above 4 GiB on an explicit
 			secondary node <nid> > 0).
+			When CONFIG_KEXEC_HANDOVER=y is active, carved regions
+			and alignments are preserved across KHO kexec.
 
 	failslab=
 	fail_usercopy=
diff --git a/Documentation/core-api/kho/abi.rst b/Documentation/core-api/kho/abi.rst
index edeb5b311963..e05e3eab8869 100644
--- a/Documentation/core-api/kho/abi.rst
+++ b/Documentation/core-api/kho/abi.rst
@@ -33,6 +33,11 @@ KHO serialization block ABI
 
 .. kernel-doc:: include/linux/kho/abi/block.h
 
+extmem preservation ABI
+=======================
+
+.. kernel-doc:: include/linux/kho/abi/extmem.h
+
 See Also
 ========
 
diff --git a/MAINTAINERS b/MAINTAINERS
index 306707fdfd68..3cf834dc15ed 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17567,7 +17567,8 @@ M:	Suseendran Bhaskaran <suseendranb@google.com>
 L:	linux-mm@kvack.org
 S:	Maintained
 F:	include/linux/extmem.h
-F:	mm/extmem.c
+F:	include/linux/kho/abi/extmem.h
+F:	mm/extmem*
 
 MEMORY MANAGEMENT - GUP (GET USER PAGES)
 M:	David Hildenbrand <david@kernel.org>
diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index e99c8b21f603..5e6acfee1994 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -10,6 +10,7 @@
 #include <linux/export.h>
 #include <linux/kernel.h>
 #include <linux/errno.h>
+#include <linux/extmem.h>
 #include <linux/init.h>
 #include <linux/ioport.h>
 #include <linux/kexec.h>
@@ -1209,7 +1210,8 @@ static void __init map_mem(void)
 	linear_map_requires_bbml3 = !force_pte_mapping() && can_set_direct_map();
 
 	if (force_pte_mapping() ||
-	    (linear_map_boot_unmap && !cpu_supports_bbml3()))
+	    ((linear_map_boot_unmap || extmem_kho_early_active()) &&
+	     !cpu_supports_bbml3()))
 		flags |= NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS;
 
 	/*
diff --git a/include/linux/extmem.h b/include/linux/extmem.h
index 88fde6f26e64..32e8f852e89b 100644
--- a/include/linux/extmem.h
+++ b/include/linux/extmem.h
@@ -2,6 +2,8 @@
 #ifndef _LINUX_EXTMEM_H
 #define _LINUX_EXTMEM_H
 
+#include <linux/types.h>
+
 #ifdef CONFIG_EXTMEM
 void extmem_init(void);
 void extmem_unmap_regions(void);
@@ -10,4 +12,10 @@ static inline void extmem_init(void) { }
 static inline void extmem_unmap_regions(void) { }
 #endif
 
+#if defined(CONFIG_EXTMEM) && defined(CONFIG_KEXEC_HANDOVER)
+bool extmem_kho_early_active(void);
+#else
+static inline bool extmem_kho_early_active(void) { return false; }
+#endif
+
 #endif /* _LINUX_EXTMEM_H */
diff --git a/include/linux/kexec_handover.h b/include/linux/kexec_handover.h
index ef2b188c8ed0..692a159d1b1c 100644
--- a/include/linux/kexec_handover.h
+++ b/include/linux/kexec_handover.h
@@ -32,6 +32,7 @@ void *kho_restore_vmalloc(const struct kho_vmalloc *preservation);
 int kho_add_subtree(const char *name, void *blob, size_t size);
 void kho_remove_subtree(void *blob);
 int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size);
+bool kho_early_has_subtree(const char *name);
 
 void kho_memory_init(void);
 void kho_memory_init_early(void);
@@ -118,6 +119,11 @@ static inline int kho_retrieve_subtree(const char *name, phys_addr_t *phys,
 	return -EOPNOTSUPP;
 }
 
+static inline bool kho_early_has_subtree(const char *name)
+{
+	return false;
+}
+
 static inline void kho_memory_init(void) { }
 
 static inline void kho_memory_init_early(void) { }
diff --git a/include/linux/kho/abi/extmem.h b/include/linux/kho/abi/extmem.h
new file mode 100644
index 000000000000..513db284897a
--- /dev/null
+++ b/include/linux/kho/abi/extmem.h
@@ -0,0 +1,55 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) 2026, Google LLC.
+ */
+
+#ifndef _LINUX_KHO_ABI_EXTMEM_H
+#define _LINUX_KHO_ABI_EXTMEM_H
+
+#include <linux/build_bug.h>
+#include <linux/types.h>
+
+/**
+ * DOC: extmem kexec handover ABI
+ *
+ * The "extmem" KHO subtree preserves boot-carved external memory ranges across
+ * kexec so the target kernel removes the same physical ranges from memblock
+ * before page-allocator setup. Payload memory is omitted from KHO's preserved
+ * page radix tree; only &struct kho_extmem_ser is preserved. Any incompatible
+ * layout change requires bumping %KHO_EXTMEM_VERSION.
+ */
+
+#define EXTMEM_KHO_ENTRY_NAME	"extmem"
+#define KHO_EXTMEM_VERSION	1
+
+/**
+ * struct kho_extmem_region_ser - Serialized descriptor for one extmem region
+ * @base: Physical start address
+ * @size: Size in bytes
+ * @nid: Target NUMA node ID
+ * @align_shift: Base-2 logarithm of region alignment in bytes
+ */
+struct kho_extmem_region_ser {
+	u64 base;
+	u64 size;
+	s32 nid;
+	u32 align_shift;
+};
+
+static_assert(sizeof(struct kho_extmem_region_ser) == 24);
+
+/**
+ * struct kho_extmem_ser - Root header for the "extmem" KHO subtree
+ * @version: ABI version (%KHO_EXTMEM_VERSION)
+ * @nr_regions: Number of entries in @regions
+ * @regions: Serialized region descriptors
+ */
+struct kho_extmem_ser {
+	u32 version;
+	u32 nr_regions;
+	struct kho_extmem_region_ser regions[];
+};
+
+static_assert(sizeof(struct kho_extmem_ser) == 8);
+
+#endif /* _LINUX_KHO_ABI_EXTMEM_H */
diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 42c6609a1766..9eb78e994d93 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -98,6 +98,7 @@ static struct kho_out kho_out = {
 
 struct kho_in {
 	phys_addr_t fdt_phys;
+	u64 fdt_len;
 	phys_addr_t bootmem_phys;
 	char previous_release[__NEW_UTS_LEN + 1];
 	u32 kexec_count;
@@ -1694,6 +1695,35 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
 }
 EXPORT_SYMBOL_GPL(kho_retrieve_subtree);
 
+/**
+ * kho_early_has_subtree - check if a preserved sub-blob exists early
+ * @name: the name of the sub-blob passed to kho_add_subtree().
+ *
+ * Inspects the incoming KHO FDT via early_memremap() before the linear map is
+ * established. May only be called after kho_populate() while early_memremap()
+ * is active.
+ *
+ * Return: true if a subnode named @name exists in the KHO FDT, false otherwise
+ */
+bool __init kho_early_has_subtree(const char *name)
+{
+	void *fdt;
+	int offset = -ENOENT;
+
+	if (!is_kho_boot() || kho_in.fdt_len < sizeof(struct fdt_header))
+		return false;
+
+	fdt = early_memremap(kho_in.fdt_phys, kho_in.fdt_len);
+	if (!fdt)
+		return false;
+
+	if (fdt_totalsize(fdt) <= kho_in.fdt_len)
+		offset = fdt_subnode_offset(fdt, 0, name);
+	early_memunmap(fdt, kho_in.fdt_len);
+
+	return offset >= 0;
+}
+
 static void __init kho_mem_retrieve(void)
 {
 	const struct kho_radix_walk_cb cb = {
@@ -2034,6 +2064,7 @@ void __init kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
 	memblock_set_kho_noprsrv_only();
 
 	kho_in.fdt_phys = fdt_phys;
+	kho_in.fdt_len = fdt_len;
 	kho_in.bootmem_phys = bootmem_phys;
 	kho_bootmem_cnt = bootmem_cnt;
 
diff --git a/mm/Kconfig b/mm/Kconfig
index 95dfdd192909..3f4c0cc536fe 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1546,6 +1546,7 @@ config EXTMEM
 	  Allow carving out NUMA-aware, section- or huge-page-aligned
 	  physical memory regions at boot via the "extmem=" kernel command
 	  line parameter and exposing them as "extmem" platform devices
-	  carrying memory-region metadata and IORESOURCE_MEM resources.
+	  carrying memory-region metadata and IORESOURCE_MEM resources,
+	  with Kexec HandOver (KHO) preservation across kexec.
 
 endmenu
diff --git a/mm/Makefile b/mm/Makefile
index 0542953db072..98ed50761d7a 100644
--- a/mm/Makefile
+++ b/mm/Makefile
@@ -152,3 +152,6 @@ obj-$(CONFIG_LAZY_MMU_MODE_KUNIT_TEST) += tests/lazy_mmu_mode_kunit.o
 obj-$(CONFIG_VMSTAT_KUNIT_TEST) += tests/vmstat_kunit.o
 obj-$(CONFIG_MEM_ALLOC_PROFILING) += alloc_tag.o
 obj-$(CONFIG_EXTMEM) += extmem.o
+ifdef CONFIG_EXTMEM
+obj-$(CONFIG_KEXEC_HANDOVER) += extmem_kho.o
+endif
diff --git a/mm/extmem.c b/mm/extmem.c
index e5be9fcb6bbd..7e1bd3d2a511 100644
--- a/mm/extmem.c
+++ b/mm/extmem.c
@@ -13,6 +13,7 @@
 #include <linux/extmem.h>
 #include <linux/init.h>
 #include <linux/ioport.h>
+#include <linux/kexec_handover.h>
 #include <linux/kernel.h>
 #include <linux/limits.h>
 #include <linux/log2.h>
@@ -29,10 +30,10 @@
 #include <linux/sizes.h>
 #include <linux/string.h>
 
+#include "extmem.h"
 #include "mm_init.h"
 
 #define EXTMEM_MAX_RANGES	8
-#define EXTMEM_MAX_REGIONS	64
 #define EXTMEM_MIN_ALIGN	BIT_ULL(SECTION_SIZE_BITS)
 #define EXTMEM_ALL_NODES	MAX_NUMNODES
 
@@ -43,18 +44,11 @@ struct extmem_rule {
 	phys_addr_t keep;
 };
 
-struct extmem_region {
-	phys_addr_t base;
-	phys_addr_t size;
-	phys_addr_t align;
-	int nid;
-};
-
 static struct extmem_rule extmem_rules[EXTMEM_MAX_REGIONS] __initdata;
 static unsigned int extmem_nr_rules __initdata;
 
-static struct extmem_region extmem_regions[EXTMEM_MAX_REGIONS] __initdata;
-static unsigned int extmem_nr_regions __initdata;
+struct extmem_region extmem_regions[EXTMEM_MAX_REGIONS] __initdata;
+unsigned int extmem_nr_regions __initdata;
 
 /*
  * Parse [<nid>|all:]<size|max>[:<align>][:keep=<keep_size>]
@@ -158,7 +152,7 @@ static int __init early_extmem(char *p)
 	 * so early page tables stay in low RAM rather than fragmenting the
 	 * top of a NUMA node before extmem_init() runs.
 	 */
-	if (extmem_nr_rules) {
+	if (extmem_nr_rules && !is_kho_boot()) {
 		memblock_set_bottom_up(true);
 		arch_boot_carveout_enable();
 	}
@@ -185,7 +179,7 @@ static int __init extmem_find_keep_end(int nid, phys_addr_t keep,
 	return -ENOSPC;
 }
 
-static int __init extmem_commit_regions(unsigned int nr, const char *verb)
+int __init extmem_commit_regions(unsigned int nr, const char *verb)
 {
 	struct extmem_region *regs = &extmem_regions[extmem_nr_regions];
 	struct memblock_region *r;
@@ -294,14 +288,24 @@ static void __init extmem_carve_node(int nid, const struct extmem_rule *rule)
 
 void __init extmem_init(void)
 {
-	unsigned long orig_end_pfn, new_end_pfn;
+	unsigned long orig_end_pfn = PFN_DOWN(memblock_end_of_DRAM());
+	unsigned long new_end_pfn;
 	unsigned int i, j;
 	int nid;
 
+	/*
+	 * Must run before kho_memory_init_early() so revived extmem regions
+	 * are removed from memblock before kho_discover_noprsrv() scans it.
+	 */
+	if (is_kho_boot()) {
+		if (extmem_kho_revive() == -ENOENT && extmem_nr_rules)
+			pr_warn("ignoring extmem= on KHO boot without preserved state\n");
+		goto refresh_end;
+	}
+
 	if (!extmem_nr_rules)
 		return;
 
-	orig_end_pfn = PFN_DOWN(memblock_end_of_DRAM());
 	memblock_set_bottom_up(false);
 
 	for (i = 0; i < extmem_nr_rules; i++) {
@@ -329,6 +333,7 @@ void __init extmem_init(void)
 		}
 	}
 
+refresh_end:
 	if (!extmem_nr_regions)
 		return;
 	new_end_pfn = PFN_DOWN(memblock_end_of_DRAM());
diff --git a/mm/extmem.h b/mm/extmem.h
new file mode 100644
index 000000000000..d73f3729745f
--- /dev/null
+++ b/mm/extmem.h
@@ -0,0 +1,29 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __MM_EXTMEM_INTERNAL_H
+#define __MM_EXTMEM_INTERNAL_H
+
+#include <linux/errno.h>
+#include <linux/init.h>
+#include <linux/types.h>
+
+#define EXTMEM_MAX_REGIONS	64
+
+struct extmem_region {
+	phys_addr_t base;
+	phys_addr_t size;
+	phys_addr_t align;
+	int nid;
+};
+
+extern struct extmem_region extmem_regions[EXTMEM_MAX_REGIONS] __initdata;
+extern unsigned int extmem_nr_regions __initdata;
+
+int extmem_commit_regions(unsigned int nr, const char *verb);
+
+#ifdef CONFIG_KEXEC_HANDOVER
+int extmem_kho_revive(void);
+#else
+static inline int extmem_kho_revive(void) { return -EOPNOTSUPP; }
+#endif
+
+#endif /* __MM_EXTMEM_INTERNAL_H */
diff --git a/mm/extmem_kho.c b/mm/extmem_kho.c
new file mode 100644
index 000000000000..53d83fd8b84c
--- /dev/null
+++ b/mm/extmem_kho.c
@@ -0,0 +1,188 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Kexec HandOver (KHO) preservation for external memory (extmem) regions.
+ */
+
+#define pr_fmt(fmt) "extmem: " fmt
+
+#include <linux/align.h>
+#include <linux/bits.h>
+#include <linux/err.h>
+#include <linux/extmem.h>
+#include <linux/init.h>
+#include <linux/kexec_handover.h>
+#include <linux/kho/abi/extmem.h>
+#include <linux/log2.h>
+#include <linux/memblock.h>
+#include <linux/mm.h>
+#include <linux/mmzone.h>
+#include <linux/numa.h>
+#include <linux/overflow.h>
+#include <linux/printk.h>
+#include <linux/sizes.h>
+
+#include "extmem.h"
+
+static_assert(struct_size_t(struct kho_extmem_ser, regions,
+			    EXTMEM_MAX_REGIONS) <= PAGE_SIZE);
+
+static phys_addr_t extmem_kho_in_ser_phys __initdata;
+
+bool __init extmem_kho_early_active(void)
+{
+	return kho_early_has_subtree(EXTMEM_KHO_ENTRY_NAME);
+}
+
+static bool __init extmem_kho_is_ram(phys_addr_t base, phys_addr_t size)
+{
+	phys_addr_t end, rstart, rend;
+	u64 i;
+
+	if (!size || check_add_overflow(base, size, &end))
+		return false;
+
+	__for_each_mem_range(i, &memblock.memory, NULL, NUMA_NO_NODE,
+			     MEMBLOCK_HOTPLUG, &rstart, &rend, NULL) {
+		if (rstart > base)
+			break;
+		base = max(base, rend);
+		if (base >= end)
+			return true;
+	}
+
+	return false;
+}
+
+static int __init extmem_kho_validate_region(const struct kho_extmem_ser *ser,
+					     unsigned int idx,
+					     phys_addr_t ser_phys)
+{
+	const struct kho_extmem_region_ser *r = &ser->regions[idx];
+	u64 base = r->base, size = r->size;
+	unsigned int j;
+
+	if (r->align_shift < SECTION_SIZE_BITS ||
+	    r->align_shift >= sizeof(phys_addr_t) * BITS_PER_BYTE ||
+	    (r->nid != NUMA_NO_NODE && (r->nid < 0 || r->nid >= MAX_NUMNODES)))
+		return -EINVAL;
+
+	if (base < SZ_4G || !IS_ALIGNED(base | size, BIT_ULL(r->align_shift)) ||
+	    !extmem_kho_is_ram(base, size))
+		return -EINVAL;
+	if (memblock_addrs_overlap(base, size, ser_phys, PAGE_SIZE) ||
+	    memblock_is_region_reserved(base, size))
+		return -EBUSY;
+
+	for (j = 0; j < idx; j++) {
+		if (memblock_addrs_overlap(base, size, ser->regions[j].base,
+					   ser->regions[j].size))
+			return -EINVAL;
+	}
+
+	return 0;
+}
+
+/*
+ * Runs before kho_memory_init_early() -> kho_discover_noprsrv() so revived
+ * extmem ranges are removed from memblock before KHO marks unpreserved RAM as
+ * MEMBLOCK_KHO_NOPRSRV.
+ */
+int __init extmem_kho_revive(void)
+{
+	const struct kho_extmem_ser *ser;
+	phys_addr_t ser_phys;
+	size_t blob_size;
+	unsigned int i;
+	int err;
+
+	err = kho_retrieve_subtree(EXTMEM_KHO_ENTRY_NAME, &ser_phys,
+				   &blob_size);
+	if (err == -ENOENT)
+		return -ENOENT;
+	if (err) {
+		pr_warn_once("failed to retrieve KHO subtree: %pe\n",
+			     ERR_PTR(err));
+		return err;
+	}
+
+	if (!ser_phys || !PAGE_ALIGNED(ser_phys) || blob_size < sizeof(*ser) ||
+	    blob_size > struct_size(ser, regions, EXTMEM_MAX_REGIONS) ||
+	    !extmem_kho_is_ram(ser_phys, PAGE_SIZE)) {
+		err = -EINVAL;
+		goto err_warn;
+	}
+
+	ser = phys_to_virt(ser_phys);
+	if (ser->version != KHO_EXTMEM_VERSION || !ser->nr_regions ||
+	    blob_size != struct_size(ser, regions, ser->nr_regions)) {
+		err = -EINVAL;
+		goto err_warn;
+	}
+
+	extmem_kho_in_ser_phys = ser_phys;
+
+	for (i = 0; i < ser->nr_regions; i++) {
+		err = extmem_kho_validate_region(ser, i, ser_phys);
+		if (err)
+			goto err_warn;
+
+		extmem_regions[i] = (struct extmem_region) {
+			.base = ser->regions[i].base,
+			.size = ser->regions[i].size,
+			.align = BIT_ULL(ser->regions[i].align_shift),
+			.nid = ser->regions[i].nid,
+		};
+	}
+
+	err = extmem_commit_regions(ser->nr_regions, "KHO revived");
+	if (err)
+		goto err_warn;
+
+	return 0;
+
+err_warn:
+	pr_warn_once("invalid KHO subtree: %pe\n", ERR_PTR(err));
+	return err;
+}
+
+static int __init extmem_kho_init(void)
+{
+	struct kho_extmem_ser *ser;
+	unsigned int i;
+	size_t size;
+	int err;
+
+	if (extmem_kho_in_ser_phys && is_kho_boot())
+		kho_restore_free(phys_to_virt(extmem_kho_in_ser_phys));
+
+	if (!kho_is_enabled() || !extmem_nr_regions)
+		return 0;
+
+	size = struct_size(ser, regions, extmem_nr_regions);
+	ser = kho_alloc_preserve(size);
+	if (IS_ERR(ser)) {
+		pr_err("failed to allocate KHO buffer: %pe\n", ser);
+		return PTR_ERR(ser);
+	}
+
+	ser->version = KHO_EXTMEM_VERSION;
+	ser->nr_regions = extmem_nr_regions;
+	for (i = 0; i < extmem_nr_regions; i++) {
+		ser->regions[i] = (struct kho_extmem_region_ser) {
+			.base = extmem_regions[i].base,
+			.size = extmem_regions[i].size,
+			.nid = extmem_regions[i].nid,
+			.align_shift = ilog2(extmem_regions[i].align),
+		};
+	}
+
+	err = kho_add_subtree(EXTMEM_KHO_ENTRY_NAME, ser, size);
+	if (err) {
+		pr_err("failed to register KHO subtree: %pe\n", ERR_PTR(err));
+		kho_unpreserve_free(ser);
+		return err;
+	}
+
+	return 0;
+}
+late_initcall(extmem_kho_init);

