Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 808A2606A339
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=JSsnZe4N
Received: by kanga.kvack.org (Postfix)
	id 42BBB6B05B7; Fri,  4 Dec 2026 20:25:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4037F6B05B8; Fri,  4 Dec 2026 20:25:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 319596B05B9; Fri,  4 Dec 2026 20:25:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EAFDE6B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:25:11 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 78DE8C05E3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:25:11 +0000 (UTC)
X-FDA: 85508186022.17.ED2320F
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	by imf13.hostedemail.com (Postfix) with ESMTP id 02C332000A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:25:08 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=JSsnZe4N;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf13.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.112 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796433909;
	b=n5/9lNdGmutfArfDLYbj2NyuNQJuV6fjePWAiU0lkJm8vIxcMiGht9O27t1A1kjeGiDDAI
	7h//IrFLj5jVIhXtEBdkh4U5CVy/neQpxGmafUl4GAgMV849DTfEy6vnoV6EewDxAj2YJa
	TMqUo88QmozSWFI//VMhi4OqKY3tsDo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796433909;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PuLtelT/9rkQmim+BYFK9Dypctueg+lGDKp6p561u9A=;
	b=LtUYI6jHWeO3Gkph+aM1XJxOJx+i3f6JGnQJLft7wQmy5PLLtAbxLSMzZsrcXwvz9DCKa6
	NeYO71OycLi03cH5Lc4aChgziy1P6ZoUp9KCVXBlr9kw/yCDfVGfWbRMRz0tHiILY9738w
	ThweJHO+NfOYlvwwpmcnLRW6Mqss26Q=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=JSsnZe4N;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf13.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.112 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796433906; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=PuLtelT/9rkQmim+BYFK9Dypctueg+lGDKp6p561u9A=;
	b=JSsnZe4N0zL7f7efqaaFJh/uxXDd/XE2ZHFVYISMHS9124UgHcYZixmdFuI8u9l58lqKc4X4c7khLePL/sApqGJzREPxktSMl2SxSKOh4cu/dkN3hYrfGcOUjoThZ8CSbn89E42frHPpyll9xsrdr3/YBw0rYNTnirGYzRvLZKQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=73;SR=0;TI=SMTPD_---0XGISF3U_1796433900;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGISF3U_1796433900 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 09:25:03 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	akpm@linux-foundation.org,
	rafael@kernel.org
Cc: mark.rutland@arm.com,
	james.morse@arm.com,
	robin.murphy@arm.com,
	nikumbh.adi@gmail.com,
	tony.luck@intel.com,
	guohanjun@huawei.com,
	mchehab@kernel.org,
	lenb@kernel.org,
	xueshuai@linux.alibaba.com,
	tongtiangen@huawei.com,
	tianruidong@linux.alibaba.com,
	tongweilin@linux.alibaba.com,
	baolin.wang@linux.alibaba.com,
	ashok.raj@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	ljs@kernel.org,
	surenb@google.com,
	shivankg@amd.com,
	wangkefeng.wang@huawei.com,
	xiangzao@linux.alibaba.com,
	ying.huang@linux.alibaba.com,
	linmiaohe@huawei.com,
	nao.horiguchi@gmail.com,
	ziy@nvidia.com,
	tujinjiang@huawei.com,
	mgorman@techsingularity.net,
	kaitao.cheng@linux.dev,
	chengkaitao@kylinos.cn,
	muchun.song@linux.dev,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	kees@kernel.org,
	andreyknvl@gmail.com,
	dvyukov@google.com,
	glider@google.com,
	ryabinin.a.a@gmail.com,
	vincenzo.frascino@arm.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	aneesh.kumar@kernel.org,
	naveen.n.rao@linux.ibm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-acpi@vger.kernel.org,
	linux-mm@kvack.org,
	linux-hardening@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linuxppc-dev@lists.ozlabs.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v16 2/9] ACPI: APEI: GHES: use exception context to gate SIGBUS on poison consumption
Date: Sat,  5 Dec 2026 09:24:27 +0800
Message-ID: <20261205012435.1406255-3-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
References: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8zigpofdqmdqs3r3g9zdt53wqymrzap8
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 02C332000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1796433908-127101
X-HE-Meta: U2FsdGVkX18zhJziNR77hw6xb/B3Q8RnwQhM7rd3P4rJnUCyLmoYhz9bhhw+lJn/eutmmEH0kDDViahmMF0xdtAH3H8sDNnV25SbfookjyQqcKMFKTDCEK+/m9sFCfmQdt57GSvvx2wPOFWHTkFYPNqn/VvRb4v1GlXAUMY7hSUI5CApMpN/Fm/xmACrjpf30/keW97EWmpSyeW2ARrFO8aPr1/cDoWziu26sTKPDJw+naLeC8ibfpW5UahrLQP9lNpkpjsREkft7IaKrn69JEnmt9A33KjjSfLAsnQb12nFmm1nrYkdU8R5Zv05kkqeWsDVeRxAIlCpj2kFJwYokGbAq2EBTens6cgnhUGfK5HHL790Np93KnFWO0ZzzWyhMQStTDAU5tMWjXFSSzMeQdYqHPuizI4uxv30Zx/vYdX9S0ipGsdv+mS1gbYMw7o7w1ce/9D3XyoUIgoq9m0muCjl9njvwducjS4EF/Cq3VTVnBoxr+Ff8KdLse+RM2/lTe5JgVMVbnkB6Xo2bodMQ0JMOfkesIDxY0MSAmQKZH9OPS6VjoesMJrcQACdN1sYfVfPj4kr+Vak+btrSRdL4DQ96ojDdJ6FXylV40gE6xs7sJ/ufsiWMzCzaz9K6UO6pisllsciMW4ym7s+UXPrPzytnbk2JkplZNNPp9LSNyzaVlpwDXViV3FjA0PrKdjtdun+Uk/Uzsyi/ZCP9JPM9OtsWRrJCRo/+nrfvC0lDDEqwEV9xXpjFGP4I7iwBZhBPQqG0q+Hx1Tf0j7aG4MaYGB1pVOvRztiSEdg+qe407qCvMOh1tIbGc8Eo0Tk4Oyjy+h2+sXVRRgVxxNmgjYSNC69oanhKbWPvkaSpcErhVRoO23XOPpJUMEUTeNYiTH9y36sAxYJYE8vZODK2K3jvCLNaZBXEJDzlh2RBFUFP9MUG15BAFKbUh3oaUBOPe10AiokmEF+rLsXVFqMz7R
 I/x1hqbw
 VtxRZdT60XRZNOVaxFwC142B/T+FerT5bQnpdjHl+GZBriHR3Ex4TVxnNW9crH5Zmhz63DqsNCHssrRSrKetAKo7wPNhhfIGjK/WVAg+Q/u/d6VBKq9nzE7FPich7XLotbTvcZPvFSzEc+8UuNSjhk4S6l6gqXG3uxJIUuRruBs0/pi9nxaCnxzvdWAnGG2KrPJDbughxuhD0h2FovTXFHk+ZM1h69tp7mmlrJckhP4Ax6wBJF7YfrwtdgRR9SRuE8hneP5bfv6i90pJQJ3amD6nZZb8PYv7MUhBHBC82sBysKFPhHq3BspVaIW9UW3w92YZ5j0Kq1L7wcwvC4KjE+l3RuWxA/qJkTp0BHYT2oPl6KI9Z7C+7RXbuE91xqy5Xftibup3445t6FSeH8c2q3rZAUSwSkkYRlb3HCnOGf7keMSGpo8C5UkPWUzcjXqqJ/cgW+dXxfXSpzvy/jY8isN9DeAtIgUR8epgQPlHU8+jLOXxh39JWHYLRNjBo56ihM+XbA2cmCEHYNxGhUQeYmaJ3gVEdVbNKjytm/cmt0tuF49Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruidong Tian <tianruidong@linux.alibaba.com>

When a GHES SEA (Synchronous External Abort) fires while the CPU
was executing in kernel mode, it typically means that kernel code
itself consumed a poisoned memory location -- e.g. copy_from_user()
/ copy_to_user() invoked from a ioctl() or write() syscall touched
a poisoned user page or page-cache page on behalf of the task.

The expected behaviour in that case is that the faulting kernel
helper returns via its extable fixup and the syscall returns an
error (e.g. -EFAULT) to user space. It is NOT appropriate to deliver
SIGBUS to the current task: the task did not directly dereference
the poisoned address, the kernel did on its behalf, and the kernel
is able to recover.

Up to now ghes_handle_memory_failure() unconditionally promoted any
synchronous recoverable memory error to MF_ACTION_REQUIRED, which
ends up SIGBUS on current -- regardless of whether the poison was
consumed from user space or from inside the kernel on the task's
behalf. That kills tasks that should instead have seen a plain
syscall error.

To fix this, the execution mode in which the exception was taken
must be captured at the arch-level entry point, where pt_regs (and
hence user_mode(regs)) are still available. The estatus node that
later drains the error in IRQ / process context no longer has
access to the original regs.

Introduce:

    enum context { ... };

and plumb the value all the way down to the queued estatus node:

 * Add an 'enum context context' field to struct ghes_estatus_node
   and record it in ghes_in_nmi_queue_one_entry().
 * Extend ghes_notify_sea() and the internal
   ghes_in_nmi_spool_from_list() with an enum context parameter.

Then consume the recorded context in ghes_handle_memory_failure()
and ghes_handle_arm_hw_error() for the synchronous path:

    flags = sync && context != GHES_CTX_KERNEL ? MF_ACTION_REQUIRED : 0;

MF_ACTION_REQUIRED is retained for user-mode and GHES_CTX_NA poison
consumption. The latter includes KVM's apei_claim_sea(NULL) guest-SEA path,
for which sync can still be true. Kernel-mode records use flags=0 because
the context is captured before the arch decides whether a copy fixup is
possible: a successful fixup returns a copy error, while a rejected fixup
continues through the existing fatal SEA path.

Also restrict the existing sync && !queued force-SIGBUS fallback to paths
other than GHES_CTX_KERNEL, preserving the USER and KVM/NA behavior.
Duplicate SEA anti-storm handling still returns -ECANCELED for USER and
KVM/NA, but a duplicate KERNEL record does not bypass the arch fixup path.
Otherwise a second read of an already reported error source could turn a
recoverable kernel copy into a fatal exception.

Qoder, an AI coding assistant, helped adapt the context handling to the
newer queue-aggregation and KVM/NA paths and review the resulting failure
semantics.

Signed-off-by: Ruidong Tian  <tianruidong@linux.alibaba.com>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 arch/arm64/kernel/acpi.c |  2 +-
 drivers/acpi/apei/ghes.c | 48 ++++++++++++++++++++++------------------
 include/acpi/ghes.h      | 15 +++++++++++--
 3 files changed, 40 insertions(+), 25 deletions(-)

diff --git a/arch/arm64/kernel/acpi.c b/arch/arm64/kernel/acpi.c
index 681aa2bbc399..32be5499ea45 100644
--- a/arch/arm64/kernel/acpi.c
+++ b/arch/arm64/kernel/acpi.c
@@ -409,7 +409,7 @@ int apei_claim_sea(struct pt_regs *regs)
 	 */
 	local_daif_restore(DAIF_ERRCTX);
 	nmi_enter();
-	err = ghes_notify_sea();
+	err = ghes_notify_sea(GHES_CTX(regs));
 	nmi_exit();
 
 	/*
diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index 5d888c82efea..eb4466aa87f2 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -529,7 +529,7 @@ static bool ghes_do_memory_failure(u64 physical_addr, int flags)
 }
 
 static bool ghes_handle_memory_failure(struct acpi_hest_generic_data *gdata,
-				       int sev, bool sync)
+				       int sev, bool sync, enum ghes_exec_ctx context)
 {
 	int flags = -1;
 	int sec_sev = ghes_severity(gdata->error_severity);
@@ -543,7 +543,7 @@ static bool ghes_handle_memory_failure(struct acpi_hest_generic_data *gdata,
 	    (gdata->flags & CPER_SEC_ERROR_THRESHOLD_EXCEEDED))
 		flags = MF_SOFT_OFFLINE;
 	if (sev == GHES_SEV_RECOVERABLE && sec_sev == GHES_SEV_RECOVERABLE)
-		flags = sync ? MF_ACTION_REQUIRED : 0;
+		flags = sync && context != GHES_CTX_KERNEL ? MF_ACTION_REQUIRED : 0;
 
 	if (flags != -1)
 		return ghes_do_memory_failure(mem_err->physical_addr, flags);
@@ -552,10 +552,10 @@ static bool ghes_handle_memory_failure(struct acpi_hest_generic_data *gdata,
 }
 
 static bool ghes_handle_arm_hw_error(struct acpi_hest_generic_data *gdata,
-				     int sev, bool sync)
+				     int sev, bool sync, enum ghes_exec_ctx context)
 {
 	struct cper_sec_proc_arm *err = acpi_hest_get_payload(gdata);
-	int flags = sync ? MF_ACTION_REQUIRED : 0;
+	int flags = sync && context != GHES_CTX_KERNEL ? MF_ACTION_REQUIRED : 0;
 	int length = gdata->error_data_length;
 	char error_type[120];
 	bool queued = false;
@@ -954,7 +954,8 @@ static u32 ghes_mem_err_min_len(u64 validation_bits)
 }
 
 static void ghes_do_proc(struct ghes *ghes,
-			 const struct acpi_hest_generic_status *estatus)
+			 const struct acpi_hest_generic_status *estatus,
+			 enum ghes_exec_ctx context)
 {
 	int sev, sec_sev;
 	struct acpi_hest_generic_data *gdata;
@@ -1000,11 +1001,11 @@ static void ghes_do_proc(struct ghes *ghes,
 			atomic_notifier_call_chain(&ghes_report_chain, sev, mem_err);
 
 			arch_apei_report_mem_error(sev, mem_err);
-			queued |= ghes_handle_memory_failure(gdata, sev, sync);
+			queued |= ghes_handle_memory_failure(gdata, sev, sync, context);
 		} else if (guid_equal(sec_type, &CPER_SEC_PCIE)) {
 			ghes_handle_aer(gdata);
 		} else if (guid_equal(sec_type, &CPER_SEC_PROC_ARM)) {
-			queued |= ghes_handle_arm_hw_error(gdata, sev, sync);
+			queued |= ghes_handle_arm_hw_error(gdata, sev, sync, context);
 		} else if (guid_equal(sec_type, &CPER_SEC_CXL_PROT_ERR)) {
 			struct cxl_cper_sec_prot_err *prot_err = acpi_hest_get_payload(gdata);
 
@@ -1037,9 +1038,10 @@ static void ghes_do_proc(struct ghes *ghes,
 
 	/*
 	 * If no memory failure work is queued for abnormal synchronous
-	 * errors, do a force kill.
+	 * errors, force kill for USER and KVM/NA. Kernel records are left
+	 * for the arch SEA/extable path to decide whether recovery is possible.
 	 */
-	if (sync && !queued) {
+	if (sync && !queued && context != GHES_CTX_KERNEL) {
 		dev_err(ghes->dev,
 			HW_ERR GHES_PFX "%s:%d: synchronous unrecoverable error (SIGBUS)\n",
 			current->comm, task_pid_nr(current));
@@ -1257,7 +1259,7 @@ static int ghes_proc(struct ghes *ghes)
 		if (ghes_print_estatus(NULL, ghes->generic, estatus))
 			ghes_estatus_cache_add(ghes->generic, estatus);
 	}
-	ghes_do_proc(ghes, estatus);
+	ghes_do_proc(ghes, estatus, GHES_CTX_NA);
 
 out:
 	ghes_clear_estatus(ghes, estatus, buf_paddr, FIX_APEI_GHES_IRQ);
@@ -1364,7 +1366,7 @@ static void ghes_proc_in_irq(struct irq_work *irq_work)
 		len = cper_estatus_len(estatus);
 		node_len = GHES_ESTATUS_NODE_LEN(len);
 
-		ghes_do_proc(estatus_node->ghes, estatus);
+		ghes_do_proc(estatus_node->ghes, estatus, estatus_node->context);
 
 		if (!ghes_estatus_cached(estatus)) {
 			generic = estatus_node->generic;
@@ -1402,7 +1404,8 @@ static void ghes_print_queued_estatus(void)
 }
 
 static int ghes_in_nmi_queue_one_entry(struct ghes *ghes,
-				       enum fixed_addresses fixmap_idx)
+				       enum fixed_addresses fixmap_idx,
+				       enum ghes_exec_ctx context)
 {
 	struct acpi_hest_generic_status *estatus, tmp_header;
 	struct ghes_estatus_node *estatus_node;
@@ -1431,6 +1434,7 @@ static int ghes_in_nmi_queue_one_entry(struct ghes *ghes,
 	if (!estatus_node)
 		return -ENOMEM;
 
+	estatus_node->context = context;
 	estatus_node->ghes = ghes;
 	estatus_node->generic = ghes->generic;
 	estatus = GHES_ESTATUS_FROM_NODE(estatus_node);
@@ -1452,11 +1456,10 @@ static int ghes_in_nmi_queue_one_entry(struct ghes *ghes,
 	/* This error has been reported before, don't process it again. */
 	if (ghes_estatus_cached(estatus)) {
 		/*
-		 * Return failure on duplicate SEA entries so that the
-		 * subsequent SEA handler invocation sends a SIGBUS signal to
-		 * the task to prevent it from re-entering the handler loop.
+		 * Kernel copies must still reach their fixup; retain duplicate
+		 * SEA anti-storm handling for user and KVM/NA paths.
 		 */
-		if (is_hest_sync_notify(ghes))
+		if (is_hest_sync_notify(ghes) && context != GHES_CTX_KERNEL)
 			rc = -ECANCELED;
 		goto no_work;
 	}
@@ -1473,14 +1476,15 @@ static int ghes_in_nmi_queue_one_entry(struct ghes *ghes,
 }
 
 static int __maybe_unused ghes_in_nmi_spool_from_list(struct list_head *rcu_list,
-			       enum fixed_addresses fixmap_idx)
+			       enum fixed_addresses fixmap_idx,
+			       enum ghes_exec_ctx context)
 {
 	int ret = -ENOENT;
 	struct ghes *ghes;
 
 	rcu_read_lock();
 	list_for_each_entry_rcu(ghes, rcu_list, list) {
-		if (!ghes_in_nmi_queue_one_entry(ghes, fixmap_idx))
+		if (!ghes_in_nmi_queue_one_entry(ghes, fixmap_idx, context))
 			ret = 0;
 	}
 	rcu_read_unlock();
@@ -1563,7 +1567,7 @@ static LIST_HEAD(ghes_sea);
  * Return 0 only if one of the SEA error sources successfully reported an error
  * record sent from the firmware.
  */
-int ghes_notify_sea(void)
+int ghes_notify_sea(enum ghes_exec_ctx context)
 {
 	static DEFINE_RAW_SPINLOCK(ghes_notify_lock_sea);
 	int rv;
@@ -1572,7 +1576,7 @@ int ghes_notify_sea(void)
 		return -ENOENT;
 
 	raw_spin_lock(&ghes_notify_lock_sea);
-	rv = ghes_in_nmi_spool_from_list(&ghes_sea, FIX_APEI_GHES_SEA);
+	rv = ghes_in_nmi_spool_from_list(&ghes_sea, FIX_APEI_GHES_SEA, context);
 	raw_spin_unlock(&ghes_notify_lock_sea);
 
 	return rv;
@@ -1627,7 +1631,7 @@ static int ghes_notify_nmi(unsigned int cmd, struct pt_regs *regs)
 		return ret;
 
 	raw_spin_lock(&ghes_notify_lock_nmi);
-	if (!ghes_in_nmi_spool_from_list(&ghes_nmi, FIX_APEI_GHES_NMI))
+	if (!ghes_in_nmi_spool_from_list(&ghes_nmi, FIX_APEI_GHES_NMI, GHES_CTX_NA))
 		ret = NMI_HANDLED;
 	raw_spin_unlock(&ghes_notify_lock_nmi);
 
@@ -1681,7 +1685,7 @@ static void ghes_nmi_init_cxt(void)
 static int __ghes_sdei_callback(struct ghes *ghes,
 				enum fixed_addresses fixmap_idx)
 {
-	if (!ghes_in_nmi_queue_one_entry(ghes, fixmap_idx)) {
+	if (!ghes_in_nmi_queue_one_entry(ghes, fixmap_idx, GHES_CTX_NA)) {
 		irq_work_queue(&ghes_proc_irq_work);
 
 		return 0;
diff --git a/include/acpi/ghes.h b/include/acpi/ghes.h
index 7acf209061ea..2cd97f700214 100644
--- a/include/acpi/ghes.h
+++ b/include/acpi/ghes.h
@@ -33,10 +33,21 @@ struct ghes {
 	void __iomem *error_status_vaddr;
 };
 
+enum ghes_exec_ctx {
+	GHES_CTX_NA = -1,
+	GHES_CTX_KERNEL = 0,
+	GHES_CTX_USER = 1
+};
+
+#define GHES_CTX(regs)	((regs) ? (user_mode(regs) ? GHES_CTX_USER \
+						   : GHES_CTX_KERNEL) \
+				: GHES_CTX_NA)
+
 struct ghes_estatus_node {
 	struct llist_node llnode;
 	struct acpi_hest_generic *generic;
 	struct ghes *ghes;
+	enum ghes_exec_ctx context;
 };
 
 struct ghes_estatus_cache {
@@ -139,9 +150,9 @@ static inline void *acpi_hest_get_next(struct acpi_hest_generic_data *gdata)
 	     section = acpi_hest_get_next(section))
 
 #ifdef CONFIG_ACPI_APEI_SEA
-int ghes_notify_sea(void);
+int ghes_notify_sea(enum ghes_exec_ctx context);
 #else
-static inline int ghes_notify_sea(void) { return -ENOENT; }
+static inline int ghes_notify_sea(enum ghes_exec_ctx context) { return -ENOENT; }
 #endif
 
 struct notifier_block;
-- 
2.47.3


