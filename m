Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33BF6606A335
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sqY0OhuH
Received: by kanga.kvack.org (Postfix)
	id 4B9AC6B05BB; Mon,  7 Dec 2026 22:46:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 491676B05BC; Mon,  7 Dec 2026 22:46:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 380206B05BD; Mon,  7 Dec 2026 22:46:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F3CAF6B05BB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:46:07 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 45C16120635
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:46:07 +0000 (UTC)
X-FDA: 85519427574.26.60E9F9F
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	by imf08.hostedemail.com (Postfix) with ESMTP id 6A337160008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:46:05 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=sqY0OhuH;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796701565;
	b=t1gPfR7QykxJ8yFHLLtW3Yf+Y+ZOJIn9+r7b5OG4eBG7+/3wX7TDituQ1llu+cFcc4L6HS
	BWbrXbKW3KNlok4t0iSAHp47hlYw0Bn3P/hX9Bt+9nvZqtnHI3C9ZYTWDhyXIBMVK6sCNp
	/vu6ZYu9Arc8Eo7Zl6mLDlRBYv6nSoo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796701565;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=luU9zIZldZrbeNRaGe0REJcj4vpCgO0p20D5zm7dcO0=;
	b=jqfAq+12asWLT0xsCn+L3DoZDy5V+193/7o7zxKsOdfG54B8f4YBhPia2mXTKerEW6VTvi
	qsjcFiX3c8Yyah42jLGVQXK+hmJ3diygB4FZnHmBvpsKvIsRJW17iWwt+Azb5Tc4x1nAr5
	oPt81iJzJMVlkZji3mbj0nHZJvmC0Ow=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=sqY0OhuH;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso253661f8f.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 19:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701564; x=1797306364; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=luU9zIZldZrbeNRaGe0REJcj4vpCgO0p20D5zm7dcO0=;
        b=sqY0OhuHwuB+b921iEd/g54fjSvVV7mRcUzlSQsoesFeL9NXdN40yTQCbdOFZSWeCX
         9/yn5vF4FbqMQwUJ+IzDiFIhky6NtGL/DDwhbWWDHCQBMrAIpBB/xjGY5fOzYfr5G6nc
         fxsBVszxjfgf1RjCqEwcKvSWz8H6ANjO+6QOk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701564; x=1797306364;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=luU9zIZldZrbeNRaGe0REJcj4vpCgO0p20D5zm7dcO0=;
        b=kfQfx3gJ/NBn/+67NXjTd8NOExeZVSBuM2BF1zUqkGL3JdsAGO/y2sEeyF2UYw0pjo
         0sck+lX0vY+4cJtl45caKtTxYxVkawU6xT7QD5mWUkbP1iVZZcRQ3L/cjjvqgnYaGjfe
         SHMP7z+ysUVD4hCchYYvL99T+AFXDoYIypGdDx1l6S5cHY6avKPNZkbPA5BRzavVO4A7
         GYrzZwvQtb9StTbElk+zKbeznZRKQeNpXedUfD5HMEj9WO4njN7aaBedKTRk0zK2HLP6
         EJNQMCMYpLmmplxpV6WV5Vx0kz4hlVPXd6+EcIIBBHy9gDyl411eiPBRvG5rZWSCqpQ6
         M2og==
X-Forwarded-Encrypted: i=1; AL+hErGp9P15sttAjVCpl44h3TQa6EcXzZna0o8boiX3Yv1duWkwdDkZd8YiLdDEngwELAEES8H03KUqLQ==@kvack.org
X-Gm-Message-State: AB4q+uEOKbgWTCgVwd68K1dzGX5PXVu7soIvbivGUpu6rcK6tKvMMPcq
	5fImkAeYGypCcKiPk3Kh8sas5cfRzv5Xlqe/akEY49Mo6pvIItQCHjki24jNC1GqrJI=
X-Gm-Gg: AZFdTZc/hyqy4ecWo8MtKS9GGrbUAJclKCrlsNhf8G70La6UvY5VasJwzR8ihQtQGAC
	vMFrhClXe1503mCM/6MCPf085JD887p90GLefLNDbJ8w1kYyFOWAWudOmzFMTxl6TvJ02Z5rVFU
	yQtaol9DLKu5I4tz/LRcCAAiOYgHybdwulRzpjv1kWMQ8xbvf1HiIQHcQQkNCK2mTP8GIoMqt5M
	6JiCk09M4ap1eiYWnHIPBOz+pm8Ao7nLOAt5vyZL++aJKAWdOmT6bC6J/BenX/dsXYkiQ7ZVggp
	nAhi5z5/63n+xNCAjrXodd+D+xvxjcsK0dmHR/PeKVtdfAngktGWGXeeo2H3rJHEJqc3m6J2eGS
	1DLuTKCrdQcn8Z4KbVt1x/XymuROvNhtipHty1oJ+dxVnFoQ4I2nU4P67gqxYTuXZNqADsaySrk
	6SGsGy7334OBD6h2cIJqVEwB9crkjoUbkLyvx5fKmFEuo87qo8kfKg0uq2yof9ZcLZi+KMgpUYf
	Von1bYQORPXnn5EvYi8GZzc50T3Ks3I412csVvahwf3dpA/xlbW6nwCX0FiTu9x3vFXSHnI3Ko1
	vVqREezZBxFzK6hi93KELVWUcV6GRBQ+BbVMnT8xDlwkR8Z8ynYjmQDbVJyyJpb5RIvKJX7CDI3
	GhHRkrmoCfkMjs0yc6Qo5WMM6rvkLRtFGnt9daBJleQ1adF5AeIcvI80sgE157ALMUQScCS5fzh
	Krsh07mYe57pwReJtoMGtGI53DhNVVDuNxWPAIU2+yGTjhjvGFC25O3O+MAhkKwfrf8MUCwoYBr
	SzhpcVucQ==
X-Received: by 2002:a05:6000:4310:b0:4a9:6c58:178a with SMTP id ffacd0b85a97d-4dd81a59c7amr2776264f8f.12.1796701563470;
        Mon, 07 Dec 2026 19:46:03 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d6asm28557193f8f.25.2026.12.07.19.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:02 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:51 -0800
Message-ID: <bac553d5e37a66a8be2aa20714b8767230b442ef.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 3/4] mm/mseal: remove VM_SEALED_SYSMAP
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
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: ra6aqc8q1b5h4ipose75hco5itpufiud
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 6A337160008
X-Rspamd-Server: rspam07
X-HE-Tag: 1796701565-221191
X-HE-Meta: U2FsdGVkX18jNn2AmDCbYLB71BmmN25ZdpuOEeUMUXUBfRbr9n3agfFky1mW1gRwbCNp/qsopV0m9z7jn2+stRTkaHSQWaSxnnU/eGqQIELQW3KrEoKXInmy9BoTVGp3qoKlug0vc76O196TLiJyAFzThy60JiN2QSfOPDOe94b6e/DMYvWiQ2CaYjx4fQElFz9dInnM8NDMc105iqkWhpYn9QB8J8t4fhcKwL6kVprA4LEE09Lq4Occ6N4T7smKnalpGj1druMKq+n64wTGIRDjvTSXWfuE9SnUH1qxzcD5JEWx4KQALf2JPtqNqT0IQT31iHwwbMJ9dbWrN/KrETMBXw3EBZKkwPhLE8saDx+z61fQjbnWsbZWTUGyW2/SIOmDyAuPriYRZrOJc3j4Rkub1NjwJpLm8LhgnmY2mMS70+mawtZcG0oBT37Ls1foZvefI3TFroXIbskVsPPknYmn5QGEvQbZS7NtaQTW1kt3VWGW80khbyy2Ac0RS4TZUtRIg9CZhbzWPTu1HloCh5/N1I4PPK2AySVTsSyfn+w0zq6gz8W//NOAEM6o4HirVE9g8Dtlrwdv5EJVIOWqJHmOl7EQVj7X8v0mrb8WvuXOtn/EjKN3Hd4EGuhtcMMbGgLnhy/9xzdWZdafEkY0Y+P1mv/8XwEYZ7n2aq+bqEovP770IlcP97iewPa/CG15rRCfT5EH2zxE2x+StfwEK7jLff9Q0qTh3+YJN70PBlLGli1mvWjhcBajuiAdiWzUDm/2lhwaA1NJRms3G1QhJp8Xej0MNvs8VhY1zlkzoHHqkJPx8E+XfUGWFxMsUuH5NVNqRRRF7G63+PZbiNgpNfbpFl+gIzX7/K5S1Fbv8PjHEF56G1LZmQ3kXMvET64VdbNhEYAM69nxlcNvnfiL1CHsko43gqwlQrqZxFQf5sajWOtYOGCOAJGOrI2sEx5puDiSBnxWuHlVF0ovhym
 EpwfyleY
 OsHilloKd8A4M2DSmhAupdhfRjCyYGfbimMejMLnGwRLE1Qzg37+TXXmWuGDf5mhh/C6yhVtqklClctStdVD62stFCu4nh08Gl4VmcE8sRq8KVB4Pdg1VPCPHl3Bayt/bQ25Md5BTZSI+n0xCWSsm7qE39G29uk2wkfAgNRHSFsg09jxQOTX8MJAYDrmaBc5QwoCJOmMinu33xJMBtob5Ggr+/qMaMKRM/OUuGYxoSSZoYSbQdI+mkdINb66Umorzn50HQwTyiAtocYSJIi/7WYqstjkgxjzI6oaqVwnPUDlVv44kL64N0zNqlufV9jNNOaxB2YdvsgP4mlBZ+V9wUv/R89h1ojWvYMDfX9M0KAqcNPK71CeCt4/UG4zExKk1oCZkqfgvx6gBZ0LLwg7o1aApWgknURMs7Wszb9t7jYY8IIsd/39hOXzRDRbx8FBiCAa60CwsfEBdSuWge8pjHo2dxjYJviu4gm9C6fPwV/EJCFgzmq2Tba539MN6z21sWV3qky34cgfTvvPMBDV5lsHsfdz5Q/O2OrZixy8TUZYhmZJHBfSG/ZGp+eYvrhrpLYYSWZ3LklObShNmdemFlgztlCvojW5DAp5Bvm1ubP8i3GDqfiup7GfxMhgq95WswCXDkTWDJFiDXQJeKSfQA5UanA3CKNPQsBGkwivW02a7sV1QChnhkSGZqxYITVnopwPpdzHQOmLOJOm5aeVkD8BmX0PhgXadw4PrfmIMzIvmIiPpHEuKg9hlYKbQKVERRb6HGQnP7OvnCaOJJX5KDRlBK9YPCBc2cycUhXHofCEVb1Ng7tlY+x5D2csQ3eUrkZ+5lnWZ4Su7SYTZL32ZhSYop7OYQNwEkLvHVn1z8rxl9Ig=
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
index abd427c13640..e0d230456a36 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -568,12 +568,6 @@ enum {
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


