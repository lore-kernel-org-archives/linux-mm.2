Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EB51606A683
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpNKyBGy
Received: by kanga.kvack.org (Postfix)
	id 5156A6B05B9; Mon, 28 Dec 2026 20:30:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49E246B05BA; Mon, 28 Dec 2026 20:30:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3666F6B05BB; Mon, 28 Dec 2026 20:30:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B1D906B05B9
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:30:47 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 174AC804D1
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:47 +0000 (UTC)
X-FDA: 85595291334.12.CBBF3CE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 5F18D1C0011
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:45 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LpNKyBGy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507845;
	b=TQ3yyWDFWTaALzDSWD/Tbkp/gR4NIp2j9lz3Dv6YN64rL/654+406K+9C6tLONGxI01xUW
	xkT2fsHuikgOWrfSkOt/lOz9wBPkNeH5Pj0yx+p4V9hDeuf47k2uoocdC8Mm4hgizy2SnO
	SIMDOpAFqlPvPu6eG8nCuxWAZV3CODw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507845;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WIFPy4pCDaVsz+qfDAney7ALOZoXay6Wo0vrDinl1VI=;
	b=MdBMt03OTqE8VQrgSvJwI+pm+9EqbNbXBRplOsF86yKnNWihDZeSvuLX0RVnBgRxW+oyzg
	wVcCt5WxHriP3zGUqY6CtqCXiU8YKSP+h1P9gLTAK7J7DvGxzL5lrKwISRlIQ6eWVqtM7G
	f15gy+a71fSqyp3CLcLgb+VLeQ5055E=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LpNKyBGy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B3CD443606;
	Tue, 29 Dec 2026 01:30:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FE291F00AEA;
	Tue, 29 Dec 2026 01:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507844;
	bh=WIFPy4pCDaVsz+qfDAney7ALOZoXay6Wo0vrDinl1VI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LpNKyBGyLUZ94GyQLcwd7Xs2+Q/FVDGyXDnPfxvvpHbBz1ReubM78TIIwpXBC8ZLF
	 yDDUnR2g72kC0xmnbgNMDB+zERuihH04YwJhczNYOOZLB72LI9blnP/8LJO9QLeIBl
	 +sYEuxxzS/2aCrqBsyubv3Z4EsDn1rwEokhGIjnhz8O31L7a/BOIqbnW+G9OrV6Vjj
	 573JT3uKaw8vRcD1wsixsYqRnAgDn1GkxttClfczKb5DsgFtXFR3TsX2oz7AV/hr8f
	 PKPAkSnoKbwQ2ZUh3YK4LGWiUjeKb/OHPZQYVbXkS3jSMU8kZmW2wJJ5/gPhxIiDI2
	 kY/DFUpMRuyfQ==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	artem.bityutskiy@linux.intel.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	dmatlack@google.com,
	graf@amazon.com,
	juri.lelli@redhat.com,
	kexec@lists.infradead.org,
	liveupdate@lists.linux.dev,
	luto@kernel.org,
	mingo@redhat.com,
	pbonzini@redhat.com,
	peterz@infradead.org,
	pratyush@kernel.org,
	rafael@kernel.org,
	seanjc@google.com,
	ssengar@linux.microsoft.com,
	tglx@kernel.org,
	tim.c.chen@linux.intel.com,
	tony.luck@intel.com,
	vincent.guittot@linaro.org,
	vinicius.gomes@intel.com,
	x86@kernel.org
Cc: bsegall@google.com,
	dietmar.eggemann@arm.com,
	eddie.dong@intel.com,
	hpa@zytor.com,
	kprateek.nayak@amd.com,
	kvm@vger.kernel.org,
	lenb@kernel.org,
	liam@infradead.org,
	linux-acpi@vger.kernel.org,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	mgorman@suse.de,
	mhocko@suse.com,
	mtosatti@redhat.com,
	riel@surriel.com,
	rostedt@goodmis.org,
	rppt@kernel.org,
	sheng@linux.intel.com,
	vbabka@kernel.org,
	vschneid@redhat.com
Subject: [PATCH v3 06/19] x86/smp: Flush deferred WBINVD before system suspend
Date: Mon, 28 Dec 2026 20:30:06 -0500
Message-ID: <20261229013019.4014719-7-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 5F18D1C0011
X-Stat-Signature: 9hr5wccr5wonzzi639xjgner1btj8z3e
X-Rspam-User:
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798507845-143471
X-HE-Meta: U2FsdGVkX1/KKmMnlR6Kd6v2SbfB5PCB+F9LbeK82k5UX1pF4HeyUrS/zTmtFqxVQATQyZmpgnOHmyQo4tXARvx6G/ai34uPVQjL5pSPbqur42tjFeWZR+CXv3YBGub3JXXmwSKY5r/xpjy0BthvKDAh/BoP1Pz0bkaCIF6Gi16jsxRuS7Sj2nR36goruzn2rLARisu+i1cyqaIM+tx5kpxGLq4rMh38JRC7WE3vie7WOyXVrxE2VhVesjIGeG2oJk6u6pYpchwLksEyIbEbqMeszJuz5kyS6Xj7DlMlM4BwDQmRc+Ln7O3M+1G5ZvTpoEY+/fh8qednb/LCPwMRIa1LWBzSXjlWXu9HRszFxwj5dl3q6HjBonTVgjSXKwN90j6m/aGd8NTi3OsaH+a0QVd9RirlRhcEGijRnjB8W5vAR2r5vhzi8/TByTTYEP4qzuXwM+/U8dZXH8nE7ug1phEWKAueEL8fV3+37xfDZoyLqYbjdxreFS48K79Vwq66a9/EEILiNJqeft9xqP/JAE8K9naP+C6MQ9H3RfRXwGyvOaqigQA8DBAveixnF8tKlyk7x9B7B9TNNKUXhVH8VdVldxbxlHc82YOh3mQE6BYLVrbHAeei4iEzZJomwmIL2jibO2nwbxjHcjEOM7PUrxtjSANzWa5xaNuwaTw2IUjh4GjDeSyKhKuWF5dB5gplhut9NwyalyapLrvuAZsWP+9wlXxkRZHB6RuzahZFmJ8n9QdLj5YkLiWTY+y0/dfDOVRZQkQkP8V7xqGR1I3AxaJpr0/wFc9hpZHE9jh6LDPptydS1m3XB7bTOtEt1fmJdG3ykT7Vc5XccntjYBZLzKiOm228YEgnvR01meOTSg4O+yAY6k3UPnlv6em15bwgW9ICUTNfpi1JZJJBlUtCRvv3Qbwa4endhaQ361lWdJgxpabpzEB3eiQisNdQu68DgVtJqaz4taZ2dDZEx4Q
 QQhVrLlv
 m+RvhYHRKQgBKxshvoCYCVK/sfgc7f7nukT8TqhR6TvoBU5wIfUth9EGvV2G3N7BzxWghojEMIze5oRdweLolGO043P3AENIcKWN3CdwMCLJNPJm3NO3s5YrEvTk3KH9j6z0mnlKoii1oUEU0if4orzZPaksTwtJKgpSJBEzqYDd+Wiz9mkoxO2GMJ2Po67wXF/uHrbyL2gMNvNecchA0WqC9kb5IJ4zgohbth3CP4ksFsvpuCCejLdvlNVheupbd5j4OtrBqdD28vlpGRAYgiioVQ85CrezQurJT3QUZJXBFSiVt7Nn0aEEsKDLv/z9cOu+gu9jh57Imi76C6bdVxdf7TdOI8AlNY+3D4rToNnarjRiIWSflEB7c3pQEuixxIDGG4ds7jA8qs9QUtvnrhMQXcGQRRJwRKBGafoXhxfdn/+jIJ2pcKgR4atvEytTwMFDF26MKeDy7zfz1DEDoQllIuH1F5Lq9Vi9qotwizgAABfv1lfzQPFgNhw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Before the system enters suspend, offline CPUs parked in MWAIT must not
retain dirty private cache lines that could be lost across a sleep
transition or missed once firmware takes over. Although the offline
hotplug hook skips deferral when cpuhp_tasks_frozen is set, that only
covers CPUs taken offline during suspend itself; CPUs that were already
offline beforehand (such as via sysfs or nosmt) stay parked with WBINVD
deferred.

Register a syscore suspend callback when deferred WBINVD is initialized
so any remaining deferred offline CPUs flush their caches before suspend
proceeds. Using syscore_suspend() also covers hibernation and
CONFIG_KEXEC_JUMP, running on the sole online CPU with interrupts
disabled and propagating a timeout to abort suspend.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kernel/smpboot.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index aff74511d019..c78eee9cc8b6 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -67,6 +67,7 @@
 #include <linux/mc146818rtc.h>
 #include <linux/acpi.h>
 #include <linux/rwsem.h>
+#include <linux/syscore_ops.h>
 
 #include <asm/acpi.h>
 #include <asm/cacheinfo.h>
@@ -1685,6 +1686,20 @@ void arch_cpuhp_online_unlock(unsigned int cpu)
 	up_write(&mwait_dead_rwsem);
 }
 
+static int mwait_dead_syscore_suspend(void *data)
+{
+	/* Sole online CPU with IRQs off; no lock needed, polls via udelay(). */
+	return __smp_wbinvd_mwait_play_dead(NULL);
+}
+
+static const struct syscore_ops mwait_dead_syscore_ops = {
+	.suspend = mwait_dead_syscore_suspend,
+};
+
+static struct syscore mwait_dead_syscore = {
+	.ops = &mwait_dead_syscore_ops,
+};
+
 /* Called only once intel_idle registers (Intel-only, always mwait_play_dead). */
 void __init smp_mwait_wbinvd_init(void)
 {
@@ -1698,6 +1713,8 @@ void __init smp_mwait_wbinvd_init(void)
 	    !cpu_feature_enabled(X86_FEATURE_SELFSNOOP))
 		return;
 
+	if (IS_ENABLED(CONFIG_PM_SLEEP))
+		register_syscore(&mwait_dead_syscore);
 	static_branch_enable(&mwait_wbinvd_supported);
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog


