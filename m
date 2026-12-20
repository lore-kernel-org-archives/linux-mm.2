Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5AA5606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 17:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=e0UaCK8E
Received: by kanga.kvack.org (Postfix)
	id 22C2C6B05B7; Sun, 20 Dec 2026 12:27:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1DC9F6B05B5; Sun, 20 Dec 2026 12:27:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0A38E6B05B9; Sun, 20 Dec 2026 12:27:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C28836B05B5
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 12:27:36 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9CAFCC1256
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:27:32 +0000 (UTC)
X-FDA: 85565043144.19.36AC8FD
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf29.hostedemail.com (Postfix) with ESMTP id AD1CE120005
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:27:30 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=e0UaCK8E;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf29.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.46 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797787650;
	b=KJLmvUafp9rCNVEs9LAMttPd4JZko5bx/M1M10uTt9bfVoUf6gOyZfllNzQsvCYiey4n6C
	oUxO+DJfrNIX+ptQxAqYrSWrCsOPNZa6xVWqodpDKPxOZeCT+qhqutKcCS/5ETB2mZ3e33
	vjWonIvBwqG/2ZsdYngaUV6+hnIwP9I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797787650;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t06hrNrwqPJj1fd4gswuPpZDS1mIe8Rkn9i+ayZXp9s=;
	b=V7dvOngajeH7rId3RKVT3TP9Gn72LPP0PvUTyPLeCtG6+mMDq4Sd9FvAVbR2t4sqA12oec
	xMn5Nt+2z2vvyM08LYBUjGIGZML+AV2BN2owgWVrNlVU3n3+wOBnf+58Rwozl59Xed/IS3
	bZwdNXExJYD+Ceik5mxXnsMMD0JSVrs=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=e0UaCK8E;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf29.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.46 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so24794535e9.3
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787649; x=1798392449; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=t06hrNrwqPJj1fd4gswuPpZDS1mIe8Rkn9i+ayZXp9s=;
        b=e0UaCK8EkFCoeejXErFXcXg8reZ9pJ1MAoZfJ34uho+aYujO9vF2bqFqijyc+hARmk
         VhrnKeSqZSZQPdDYZsRyEcluQowUbriB03nv/Hv2cG3DbBHe/Hty/6+SSN17/uswxelt
         eg+I7E0XVcsW6MYHVHL7ATPCar3AS+1+FDFvk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787649; x=1798392449;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t06hrNrwqPJj1fd4gswuPpZDS1mIe8Rkn9i+ayZXp9s=;
        b=cktGdBPrwuwz+M8UX1I6Nc+ehgTengf6mEGZcdhFH3DCwP9v97dE823ft/mXOWjsh+
         ba8IMiPq0nBHbwJNMXrWYYMJmpxI47HUI5DDAVPx18LBKlkFypkuVvOSiSch99sdqCWl
         dScchbarINct87SXqZKQhX3RB+iHGzL0Bj7JxlVozBO+HbzJ8Fu3FG55lnGtaZFS2NqM
         zQQ2/7yacZ47eva3MzfWCLMNSX1+t4SRf/ha+qUWAqXjfh7+Uqlr8HBu45D9B34/wE/d
         1eEhZPYhAKhRH8Gb5MFEAiQxq/eKVzIliipkSp+zS8dv2wmdMkyxCZLZpWnthNbsSqap
         SI5g==
X-Forwarded-Encrypted: i=1; AL+hErGHwBAgBi/dJ3CCbBIDGuT6sH2mWbKxOoexzXHQ9KzGshAyWLhEKQKwrIkSr8EKHHAjp1dwUmynaA==@kvack.org
X-Gm-Message-State: AB4q+uEXaf/J226E5na/DAFl8iDtFmnkJzPIfN40t9EqlwQoGJNxrqk4
	9/iW6eMIHLmfAmasnTNOvkt1kyN1H0+5Lk5wOu45Ew47IzJ5Qh32pyYSP7on5DnLMIo=
X-Gm-Gg: AZFdTZeC+APIntPVEAepOSpcXG1TL5Xo2UJ/83vGxy3lwsuBnN15bCokmkeZruvphpd
	oTupHpa4CF0mURjJWw/5cbkn7HT3AYVkKVJ1iMrVw5QRfAXtHVF7BbCNPI8YkCIMsf7x7bq+SzB
	7zgVW0y0HmnUtBKdPG6hrM1vB93UmO6ASy9U3HLsaBOs6KSaoUFvLeSA1KmhOyc+cHBd7Qvxgo3
	kSh+vgEPqtqk6fPZgBZP34yXGCpwxxfppAtP+s24UwKCC0v82kR+NSEF1gwFjvg5UrYS6q/Gr11
	71fYjvPlh2zS616mZ+bdpSJpc6I/pXtKAPjOnw+nMQw7kF3vbxboVcXjYjRbGrpnM8XtaUQA9iz
	AOHYDvhm4BrQr5jUTBe5oKJ3gLIZmGVYBGwmA132biDBJGF4CkcsvAL4JxSqVPgvtMFDRBPyPV0
	KO0BGUoIJaPlu5E4aUqDFU/9CXduS5ZfIT5fXobtAN5hai6CFCm7TJ+hkizPUp98fS4096E/gog
	4zIEy5AwcqSY5mVIU6cwwAeB0A/HrbggV7azxjYCpFElE3V8I8QfPD1SZhnKmsKkXuECehfswrh
	VE+AExqsxjlUTiSchvxx2dDza4qYQcOb9QHj/xVJiGRBi7CbqbXiTHCZhm2/aGGNaeLzlVk6j4z
	Hyy1kib5zVOoA9LsiKJ/Bm/bUqXubv8VBBUg7hJvFTgDDgh7xvSO2JO0Tlx0yrwYhyIpZqqbIs/
	VGfsx4n+G0arpvx5DhRPdo/k7e1XzVaBe73ayMtqCI+JMeHB8OHoulraU/qpINdz+utNjNB/H1u
	V5Dnu1OFGrrkby31aHVrLPl16Ly6gKyPcMY+nlvSNoDJTtIsQPWq91wUv9KpyeJZA==
X-Received: by 2002:a05:600c:3b20:b0:4bd:c1d2:ef1c with SMTP id 5b1f17b1804b1-4bdc1d2f0d9mr17012615e9.32.1797787649365;
        Sun, 20 Dec 2026 09:27:29 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm131810395e9.0.2026.12.20.09.27.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:28 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:26 -0800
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
Subject: [PATCH v5 3/5] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <212de1ec48fba19e9e4ecad374fd2fdbe263ec7d.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Queue-Id: AD1CE120005
X-Stat-Signature: ytn5odhkjs61ypye5fnkteb6ppe5gj9o
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797787650-517982
X-HE-Meta: U2FsdGVkX1+mfWbzAiRsa7RdPxrvh6XISK+uOGJ8MvtLjiFkx2U4wO4kYuGiy/YlVjhtBuZf2syrSneb8OlhwduAIpwnnOF/RIJAkk7PIfGOdUb30cGuERS31Aybg8blBGG/KZA0E1Brny36/KG7/iOYu4bYkoMQihTrr9So3BEh0hVHstQx8XoKb6yBsHffbBHh4bq4lw1H0ng6FMKDiEOutjDCYwO51M07mRBh1UWda0UscR8LFdCN6rdbDYo7wIK1v7GjulBQkipvlhuwqWR95Rj3NCWAfS8JTMPU2iIz/yD2oZmZBgRtXmVSgLSWX0ClIfhch9fO7qr9ugYWWfxyzzJZJZI4dxe0pL3x+PueMvbg/CdErg77yQ8e64QySephhLlfaMYNLsRhqgRtuX/x62D1LWqRyWJ/Z8qcs8kmvmxAfDh4RwRgNXSRY1O4OO1TTf0DMlnW/dziNmN4tXtYmKl11OL3XCxoZxWngqMxMpZm9AU5kqsCoMdVt8GKflB7wblxGfkLTuoy5gyNCLWPrZ1qcpHAbD20XrwMwe86VaKEjqhxxsRIIuknSseEMq81oqy/Yy3bq2zyMkKEXUqBwAB7z4zNw7zjKdGNyzhWlo3uJQt/wGc2ErXk9CEgg/QN396U1bYQLB53LvgWOeLuf5ikqf5t/TXBrZDsVLu5vjpeUuFIeCxSgJrU/bIO2lr5VQuuXmDZfITPUAN9OAw+D/vxxNKYSuRUEbZo5YEP21lCSFVfJNA39yXnjvOi9ybi0kzdDPMgtfSpq6is+nRBVXYZ7dp1tXaIqlNl7EdagW+REo250El/ys+f2pGe6VtM2+AZjjIsQd/rHtRCKO11bnq0OU6rWtlIjeYlMi+LNzxObkG7QPCQ8B44/R6MjTRk6ITFiTqKIJrbGu/UvqAim/xaaQEIJAauaGnWFnTXgkYFVvKZx66DYIBXA3Fjq31RmcRgcdZ948c7lZa
 nLYARsOH
 ZasgBvyaygb8lexoPlwcd/GibbWeAiaqO/hpoLSmMbntSKEMGkChuzDrX/u6E+UWcabyVes0AbXJBo0Z7s+D8egbz9TR1oWsAB7vOfPBeA4CZHNS0QRmSoxwQ6cDGoiIuNg2psCAqzOJLq/E8J7ulBzcE5Kq46gU+M6JcVCs9dGczsu8EbOQmLaZfJjXOELOa20VQqtCK6OB7CQG+xXeRntkNMBbTH7IPmjsBcmz6O9ecSYaCvuTx583N5G322B8osnscxLcMveJ7wpM6JmovoCwBtE2fAVs5gcMxyzzqkXKDaq9lz5LA0OyP8lUBLz51zhcWubh3MPZ759PnJvelqh6Dr/N8GqobvnXy+KnX0cc1K7HycghBnJOgoIprQhLttr7CVOgUqH6SaOFYPiM3yEItwng4aOpsiN3L+89a8WLPB13O/i+dBT+nuqioXWxgQpTUIVK5570VwRtBOdrQrb/ob1A/yv1tDCMvgswS2UNu82eUlOaxrHeEh9Odu6nQsONuKWPB4d6UfooPyGSfm3VkDT6a19HuQMSvX3UQF6MgE1kpfOtGBOyvi8BZ2dtecA5bXewQVdQTegtxbkQxhLjbaLfutybT3D2bgnQpciZj9SbkXjDfHWv9RDwozrESMyctadUdUzM8npkTQ4Y8e0PWrhjyo7gnS7vTpMF9Aki5PeiCPPM35ftxVZZBqfiAKrtjf8aJy2BEB6/xQBTw1vnf9Q==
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
system mappings has to remember to pass it, and it uses the legacy
vm_flags_t API.

Let's instead have __install_special_mapping() seal the mapping itself
when mseal_system_mappings() says so. The callers still pass
VM_SEALED_SYSMAP, which no longer changes anything, so the next patch
removes it.

The only special mapping on these architectures which didn't already
pass VM_SEALED_SYSMAP is the x86 uprobe trampoline. It can't be sealed
when it's installed, because __arch_uprobe_optimize() unmaps a
trampoline which it has just created if optimising the probe then fails.
Let's add no_seal to struct vm_special_mapping for it, so that it stays
unsealed as it is today.

Since architectures no longer have a flag to pass, update the help text
of ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS as well.

No functional change.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 1 +
 include/linux/mm_types.h  | 2 ++
 init/Kconfig              | 6 ++++--
 mm/mmap.c                 | 2 +-
 mm/vma.c                  | 4 +++-
 mm/vma.h                  | 7 ++++++-
 6 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..24e44ef707b6 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -623,6 +623,7 @@ static struct vm_special_mapping tramp_mapping = {
 	.name   = "[uprobes-trampoline]",
 	.mremap = tramp_mremap,
 	.pages  = tramp_mapping_pages,
+	.no_seal = true,
 };
 
 
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index cd742c4dc5f3..9276865caa86 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1792,6 +1792,8 @@ struct vm_special_mapping {
 
 	void (*close)(const struct vm_special_mapping *sm,
 		      struct vm_area_struct *vma);
+
+	bool no_seal;
 };
 
 enum tlb_flush_reason {
diff --git a/init/Kconfig b/init/Kconfig
index c8a7cfa60a6e..c5ea7077099d 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -1956,14 +1956,16 @@ config ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
 	  A 64-bit kernel is required for the memory sealing feature.
 	  No specific hardware features from the CPU are needed.
 
-	  To enable this feature, the architecture needs to update their
-	  special mappings calls to include the sealing flag and confirm
+	  To enable this feature, the architecture needs to confirm
 	  that it doesn't unmap/remap system mappings during the life
 	  time of the process. The existence of this flag for an architecture
 	  implies that it does not require the remapping of the system
 	  mappings during process lifetime, so sealing these mappings is safe
 	  from a kernel perspective.
 
+	  All of the architecture's special mappings are sealed, apart from
+	  those which set no_seal in their struct vm_special_mapping.
+
 	  After the architecture enables this, a distribution can set
 	  CONFIG_MSEAL_SYSTEM_MAPPINGS to manage access to the feature.
 
diff --git a/mm/mmap.c b/mm/mmap.c
index 43e2a1ede9b8..a5bbc4b443be 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1491,7 +1491,7 @@ struct vm_area_struct *_install_special_mapping(
 	vm_flags_t vm_flags, const struct vm_special_mapping *spec)
 {
 	return __install_special_mapping(mm, addr, len, vm_flags, (void *)spec,
-					&special_mapping_vmops);
+					&special_mapping_vmops, spec->no_seal);
 }
 
 #ifdef CONFIG_SYSCTL
diff --git a/mm/vma.c b/mm/vma.c
index da7f3b077007..d433b73252fa 100644
--- a/mm/vma.c
+++ b/mm/vma.c
@@ -3706,7 +3706,7 @@ struct vm_area_struct *__install_special_mapping(
 	struct mm_struct *mm,
 	unsigned long addr, unsigned long len,
 	vm_flags_t vm_flags, void *priv,
-	const struct vm_operations_struct *ops)
+	const struct vm_operations_struct *ops, bool no_seal)
 {
 	vma_flags_t vma_flags = legacy_to_vma_flags(vm_flags);
 	struct vm_area_struct *vma;
@@ -3718,6 +3718,8 @@ struct vm_area_struct *__install_special_mapping(
 
 	vma_flags_set_mask(&vma_flags, mm->def_vma_flags);
 	vma_flags_set(&vma_flags, VMA_DONTEXPAND_BIT);
+	if (mseal_system_mappings() && !no_seal)
+		vma_flags_set(&vma_flags, VMA_SEALED_BIT);
 	if (pgtable_supports_soft_dirty())
 		vma_flags_set(&vma_flags, VMA_SOFTDIRTY_BIT);
 	vma_flags_clear_mask(&vma_flags, VMA_LOCKED_MASK);
diff --git a/mm/vma.h b/mm/vma.h
index 0dacecb7ba27..8ed50a9813a7 100644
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
@@ -895,6 +900,6 @@ static inline int mmap_hook_validate(unsigned long orig_start,
 struct vm_area_struct *__install_special_mapping(struct mm_struct *mm,
 		unsigned long addr, unsigned long len,
 		vm_flags_t vm_flags, void *priv,
-		const struct vm_operations_struct *ops);
+		const struct vm_operations_struct *ops, bool no_seal);
 
 #endif	/* __MM_VMA_H */
-- 
2.56.1


