Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2613D606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 07:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=5IVrQZox
Received: by kanga.kvack.org (Postfix)
	id C430B6B05B1; Mon, 21 Dec 2026 02:06:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C1B4B6B05B4; Mon, 21 Dec 2026 02:06:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B56B66B05B5; Mon, 21 Dec 2026 02:06:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B10176B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:06:03 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 306A91A13A4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:06:03 +0000 (UTC)
X-FDA: 85567105806.18.2CA2426
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	by imf07.hostedemail.com (Postfix) with ESMTP id 999AF40015
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:05:59 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=5IVrQZox;
	spf=pass (imf07.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.226 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797836761;
	b=SLgP3LQvrZDELOWS8amFG4/kdkDaIzzwO3Huj6Yl+uy3fCF709b+eWUHUxrkX1vViq2Lu9
	Q5GuG1TGxEzyvTfk13QSovJDmgfAnRf35+g/mQBiFdfM8xmbhyQYq4z7RlO9FT1c0JIZUL
	LH82CKJFyqCMGsvbbB68NdY3YUSi4Mc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797836761;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zBYtgRVJH/8NRS39pOaaw9v0rfXNvylYEWKOnYiMeJY=;
	b=IU5pTchKhjcLmMWtVQnMXV3U1mFWEh3flQb9tXseZSerFKO5ziqH7JcKCJL2QPJgQezoJO
	fiQ/TAsBG/NJE4elqDtfep2AjXA1NxOsar131ysa4uHMWE5mxz5JCJ1UzDit5o7w8v6Evg
	tuTDsGFGhqBJaq6YmfcIH5BfR/z5Tjw=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=5IVrQZox;
	spf=pass (imf07.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.226 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=zBYtgRVJH/8NRS39pOaaw9v0rfXNvylYEWKOnYiMeJY=;
	b=5IVrQZoxcVDkrQBlfLF8TKX1QKJwHRK9OhMI/3531zNsA9/LEsSt04B7tk+4QEaASB0fDbwgM
	GIsGT+8wdq7HwtEA9QseR0SHwG5AFkFJmIFaBHOOEMKM0V/wl8WXFQrmT0q1tqlq/nmCvtltgAl
	ArckIyzr0XpYRnKERGwAR5M=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jt8Ps06DDzKm5C;
	Mon, 21 Dec 2026 15:04:17 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id C7FC040590;
	Mon, 21 Dec 2026 15:05:53 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 15:05:53 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<kees@kernel.org>, <shuah@kernel.org>, <maz@kernel.org>,
	<thomas.weissschuh@linutronix.de>, <ebiggers@kernel.org>, <tglx@kernel.org>,
	<kmal@cock.li>, <yeoreum.yun@arm.com>, <linusw@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <linux-kselftest@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH 1/2] arm64: Add support for Syscall User Dispatch
Date: Mon, 21 Dec 2026 15:06:06 +0800
Message-ID: <20261221070607.1793569-2-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221070607.1793569-1-ruanjinjie@huawei.com>
References: <20261221070607.1793569-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Stat-Signature: 1pajq33gxpn8cpkjk1m9c9pizgxkhz5r
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 999AF40015
X-Rspamd-Server: rspam01
X-HE-Tag: 1797836759-425922
X-HE-Meta: U2FsdGVkX1/RkQ3ZaOXtH9PE01hfQUByOxYJn+JIXPh4sChOpKGfklU7sftMjxSByYjcUw6QMB78lXRfsMCMp6GqFdgPbr15boT6hDsmJxmIobzvZu+yhI0BD0YbS/5KWWPI8sE8RkezmC8dGCM5EZJeO0RVrdHmSVBXv6PAjr3HMIRF7agZ8dR7yzvrrzxalOPQn7wXLHfQxE3VK/yLQZtAZ7TceKDg8bKNzl49+ttZZONHFRw16oF2LSYEE7Gp2Z+8/HzHwPql8oRF05tFetB8a1nZQh2zKwlNZw7VjLtB9XIHA995zAbC7xTzd4AT8VrtmPsW29bNLRod29Vmb6e8icI4ohZt0Uva+JSI5g703jryegM84myRkdfnGXhbaCRSxbpG6H5iRPvQtpYkXOjh5DJLm09ZQLQPQJwum+0ueifJa0DcCJK7SvHLQxcpLcGHbr86TxaStVX/uTc+F+2oq5lX4ZOTE/hL/TK6HR3nqVkrC7lmWdsnpgVHiWT9UxLbty3WGHqdNdMqoJwmELD2AZF0os5GAW+P01gMfNLO8Lwlxo6wsudA/HuoYiKFm7A77LW71Nps+xr0jeyGZkkkFpbNrAXY5D1vgz4aef5wqV8tgK/qtuJJA6/rft7/VaOa5FdqKQfLWuBfUE/KWIWTuzywkN78ZOJwKRlEHlKEU/aN3eUs9qz+ZCVtRTTGq9BOPM1lNInDnqQF7qv2HGFMuiaowMwuotkk2Socsf/7FIngDCDFb5cZwiheCxW/c7z41Uc+8PQsv2ye8I5npN5qFjnzfMwrpDhd0Syl+wnocM6ZxlKIdR6459bcmnhFeypptTP/B3toCdPlzC3DW0rj1joDG3wDpuAqxKNv208hiXdKkQ8Rd41pJLB8rhxfzUdKYaFVHVKsr0mi819s37fhqIaaZQMrssP9PNfDeT6/Tzr6YNHnO1qavc1+FGNyBgExtiPNW2Js1vGJfO8
 0sJ9FFxC
 KRcdH5kubySf7sNTo0yh8M82o3fe4SrJdNgnIMyQF7ExNIEBPgUeQ7t3dC9q3YW+kZ3yQs6JVMrju/xeT7I51/HJJCH0RmmHugHseyuHlMc7xIKhHjT2H7zEHBBgKUzUGgcTm/xZf56NbRLz0N1VScQcwkLVhqVt/ebUlRH5lO3PIX52XNIXIvWpeWK/9wr+anNvoetrPIcFatYLQdcwAdjUQ3WRPwyv1xeNvUQv0ULQZfJS/eT8zUuQjG02OeOBBzL1ZnzzM9hbCRwBGBVorfKelpSfdhtxSibyA4kMl03NnoGHI9PyaD5s3cg3FkwxLUIWthSRPlu/hFWZ0Vd8Qd64eQLV8TEXdqjffckTmdbtZqQjdEm/DnodqJBHh3PBCcSkjUcr4hcJIfOdq+GeDihapntSsQBOQ4j0rmmjokRERCb2CIw2iiC28gKr7gZVi/RfjnR6DRnYf17fuOXA0tpuXbWf7V001uXSKlL7Ss4xiTepc1xltne7HSHxYBo5IA0qzYVdlqRUrKuf5U8KPSdpfxg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Syscall User Dispatch (SUD) redirects syscalls issued outside a
userspace-specified address range to a signal handler. Returning from
a signal while SUD is active executes a syscall from the signal
trampoline, which SUD must not intercept: with a locked selector this
recurses infinitely into the signal handler. arm64 therefore needs an
implementation of arch_syscall_is_vdso_sigreturn() that excludes these
sigreturn syscalls from dispatch.

For native 64-bit tasks, match the current PC against the 'svc #0'
instruction in the vDSO sigreturn trampoline and expose its address
through the VDSO_sigreturn_landing_pad symbol. For COMPAT tasks, match
any PC in the dedicated sigpage range, since compat signal handlers
return through that page rather than the vDSO.

Select ARCH_SUPPORTS_SYSCALL_USER_DISPATCH to enable SUD on arm64.

Suggested-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
Suggested-by: Kevin Brodsky <kevin.brodsky@arm.com>
Suggested-by: kemal <kmal@cock.li>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/arm64/Kconfig                 |  1 +
 arch/arm64/include/asm/elf.h       |  1 +
 arch/arm64/kernel/vdso.c           | 16 ++++++++++++++++
 arch/arm64/kernel/vdso/sigreturn.S |  1 +
 arch/arm64/kernel/vdso/vdso.lds.S  |  1 +
 5 files changed, 20 insertions(+)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 860d8ae035de..9d8c699ba34f 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -87,6 +87,7 @@ config ARM64
 	select ARCH_SUPPORTS_SCHED_SMT
 	select ARCH_SUPPORTS_SCHED_CLUSTER
 	select ARCH_SUPPORTS_SCHED_MC
+	select ARCH_SUPPORTS_SYSCALL_USER_DISPATCH
 	select ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH
 	select ARCH_WANT_COMPAT_IPC_PARSE_VERSION if COMPAT
 	select ARCH_WANT_DEFAULT_BPF_JIT
diff --git a/arch/arm64/include/asm/elf.h b/arch/arm64/include/asm/elf.h
index 5a0bd3d38b1a..a9a9a32f584b 100644
--- a/arch/arm64/include/asm/elf.h
+++ b/arch/arm64/include/asm/elf.h
@@ -281,6 +281,7 @@ static inline int arch_check_elf(void *ehdr, bool has_interp,
 	return 0;
 }
 
+extern bool arch_syscall_is_vdso_sigreturn(struct pt_regs *regs);
 #endif /* !__ASSEMBLER__ */
 
 #endif
diff --git a/arch/arm64/kernel/vdso.c b/arch/arm64/kernel/vdso.c
index 50596dab23f9..315f86fc902e 100644
--- a/arch/arm64/kernel/vdso.c
+++ b/arch/arm64/kernel/vdso.c
@@ -342,3 +342,19 @@ int arch_setup_additional_pages(struct linux_binprm *bprm, int uses_interp)
 
 	return ret;
 }
+
+bool arch_syscall_is_vdso_sigreturn(struct pt_regs *regs)
+{
+	unsigned long landing_pad;
+
+#ifdef CONFIG_COMPAT
+	if (is_compat_task()) {
+		unsigned long sigpage = (unsigned long)current->mm->context.sigpage;
+
+		return regs->pc >= sigpage && regs->pc < (sigpage + PAGE_SIZE);
+	}
+#endif
+	landing_pad = (unsigned long)VDSO_SYMBOL(current->mm->context.vdso, sigreturn_landing_pad);
+
+	return regs->pc == landing_pad;
+}
diff --git a/arch/arm64/kernel/vdso/sigreturn.S b/arch/arm64/kernel/vdso/sigreturn.S
index 0e18729abc3b..8d2d413ff45e 100644
--- a/arch/arm64/kernel/vdso/sigreturn.S
+++ b/arch/arm64/kernel/vdso/sigreturn.S
@@ -73,6 +73,7 @@ SYM_CODE_START(__kernel_rt_sigreturn)
 	mov	x8, #__NR_rt_sigreturn
 //	PLEASE DO NOT MODIFY
 	svc	#0
+	SYM_INNER_LABEL(__sigreturn_landing_pad, SYM_L_GLOBAL)
 //	PLEASE DO NOT MODIFY
 //	.cfi_endproc
 SYM_CODE_END(__kernel_rt_sigreturn)
diff --git a/arch/arm64/kernel/vdso/vdso.lds.S b/arch/arm64/kernel/vdso/vdso.lds.S
index 6334ca0a7673..9b10c07fbf13 100644
--- a/arch/arm64/kernel/vdso/vdso.lds.S
+++ b/arch/arm64/kernel/vdso/vdso.lds.S
@@ -111,3 +111,4 @@ VERSION
  * Make the sigreturn code visible to the kernel.
  */
 VDSO_sigtramp		= __kernel_rt_sigreturn;
+VDSO_sigreturn_landing_pad	= __sigreturn_landing_pad;
-- 
2.34.1


