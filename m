Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8870606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=jwp4/37c
Received: by kanga.kvack.org (Postfix)
	id A80A36B05B2; Mon,  7 Dec 2026 14:13:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A31136B05B9; Mon,  7 Dec 2026 14:13:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 947656B05BA; Mon,  7 Dec 2026 14:13:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 704406B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:13:17 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 061EF80AA8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:13:17 +0000 (UTC)
X-FDA: 85518135234.07.84AAB4A
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by imf10.hostedemail.com (Postfix) with ESMTP id 6E120C0010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:13:15 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.microsoft.com header.s=default header.b="jwp4/37c";
	spf=pass (imf10.hostedemail.com: domain of ssengar@linux.microsoft.com designates 13.77.154.182 as permitted sender) smtp.mailfrom=ssengar@linux.microsoft.com;
	dmarc=pass (policy=none) header.from=linux.microsoft.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796670795;
	b=o3czY88eLQhIu9wsxq8LJuTtPg6yVYvf56KcDeI3Mv2f6WWKdYNtBUe3/Nmw/VVTpW/tQx
	xCYAVnbuA9IRwB4XTBrq8ySs/Q/W1mJCE0hQkYeDCW8mKLlmBM12lxCFdGdSk6ZcdYtHXk
	6GmZHIeA905D5EBIn+CI9ZDjv0YhwM0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796670795;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=ftbKZjjScAs0vPIwXV2r51ALF33MdOrh1EbfOH53mUU=;
	b=iQfUmelgqe0CY2daixy2MPqIL5KXxSmgSJIjEfRVm1YW80ZeXhNq/J5tXADbbmBQPBtkZX
	ATapjceVXLLGA6fpwImsfXyTAwAoylBwa3OQtIpZyRbEzc9qmIaj3vibuwod+ayq2Xd3Hs
	3+tD7cuqZBd/7P8fRKIW338fkG9y2EI=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.microsoft.com header.s=default header.b="jwp4/37c";
	spf=pass (imf10.hostedemail.com: domain of ssengar@linux.microsoft.com designates 13.77.154.182 as permitted sender) smtp.mailfrom=ssengar@linux.microsoft.com;
	dmarc=pass (policy=none) header.from=linux.microsoft.com
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id ED4F120B7179; Mon,  7 Dec 2026 11:13:11 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com ED4F120B7179
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796670791;
	bh=ftbKZjjScAs0vPIwXV2r51ALF33MdOrh1EbfOH53mUU=;
	h=From:To:Cc:Subject:Date:From;
	b=jwp4/37cm+Bi9fpuiCS8kYyrCK1ogquTvSY5l31BV8kEM5csbZDXPgwb7lKxbeeTr
	 QEWu+2R3s9aqXTGy+jhn0YuiVLYwHkO9goRYo0KOpymYtMM8svmFfZXa6utnUft9os
	 UlUb4rygY/pAusYOuANs9744vqcK1mPI8zdakyNU=
From: Saurabh Sengar <ssengar@linux.microsoft.com>
To: dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: ssengar@microsoft.com,
	srivatsabhat@microsoft.com,
	jork.loeser@microsoft.com,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [PATCH] percpu_counter: Compute the batch value only once at boot
Date: Mon,  7 Dec 2026 11:13:09 -0800
Message-ID: <20261207191309.625624-1-ssengar@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 6E120C0010
X-Stat-Signature: u41nhdaix3r4f6p3jhenmi1cxydk4afa
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796670795-78793
X-HE-Meta: U2FsdGVkX1+Cmk1oK08EZtyYiOcopf+dxbmuJuqEzyim9P739MWgfaFgw+uSYmtMKWhokVpsOkRS4RBhagf1ITywaYb9Hg0dVn2ywMNpUgIr2A7ZmHjoadh0dkKcwdL6Dqamw7GSGv1e89JR4K2vey2lt8M3zDpiFRuKtj/ua+TA+yBK9dllvqwGD954n2WSfBpjG+yhA4XZz61zHPOiYegD0FWkY4FH88Sck9o4fU+Z7PYwVlTZDZtj1+A/+eP7X6pQKt9jv5tKjMud6W8iMuDS3SNKhx/OgKHMaVAaf7h8tYDBjGkcq8iGJm4uqZ/RPiZuJs7Re+4FpJHnh5pXvzrkuZBLNhlAcNqB5gHJ/ge4HwpyiqTAHsN4UmH7K29AL5nPq1ZEUSBzPYWQZFHScpPBa0DQTr1+uX86GZQlvuVOUG9O/AH50Lnu6VwPI0L5rc7mXydx1Zpghyqd0fd8wyPd2kPUBAeStCe0QZJU+LHFE4H5rbZq4B+C+zw7WZ9Dx4aaPlNeCrPGZNvmp6i8IfyzKzNeXTjxR+bwJI9a+AdviH9O3RSWQsSMCVP7XMSMWoLBe/ujIDiyhFBqoJQBYqycs4+M1Rhmn4lj4kjJAJkn8WcrV/kIftkbxls0JyhCtsCNTGIDbSRsfYj7yaV2MQ/zUl4cDkDqGfoyJzGDnzU222485Wl78yGIqFDN3p+V1xb0HhMA2wKRJVAMY0Lvi980h3UNqEBGJ+fzlTmQxltP9uQmEsKIVtmVj90dQO1ZYelklu5jayBJjJyZAdYEnr70fRNrHOFtIgnNCp6Gxe4Nxm9FO6vmeB/JsGSs5plLB6vAoElVxtmOy+qSz/NDw4VVOozuq4kNQxklwM/psiEgYbzyL5RuRJw1Ok0JtfKM+VCzx3PYSBN1WufX3bKvD0jvS6mA+d3VDElqW0jO21JrNM95WZCvScXWdmBaYPdWmikDKI3KbyTeeK4UJch
 zCv2w9T1
 he8CJM3fL46ZG88IYnXsUN2ne3I7bSUUaySrWT0pO5nqKrQuKVdXc/STS0BoVhcuLJH37u10BGHA2qZHz7uxb9fu5EACHRWcYtbv1F3VBCQcQ/O5U1Q0xzpopnbjthqyoVIRIo0ORp/dpFXUI+CIX+3yvJylKibmCneESc01uVe2+pjdRLgxs6B1VPW703BXguFlL2y4Cj0n/IuEveAgmyTnCit+qy9Rb5WEXh60QbsPM4IR1C4QRKo4DPIwOug5XlGpdV1ZQHo2/EGXvOrsZW9rxmV+u7rQN7IIgEZpmgLSx9sQQ2hbtpMICD56fm+hyZFdT4FwZuhlVzMr2ibR+ARtaUNZFue+35rPmRVRc6rVsPZfb/rgBTijknMX1/72iBXBZzXNPeDdumMgLT1AtRQ/l6TAIoamrwJMhl15o5O/D57Sta70orlmM2f4ZA2ZVQoau
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

percpu_counter_startup() sets up a hotplug state whose startup callback
recomputes percpu_counter_batch from the number of online CPUs. Setting
up the state runs the callback in the hotplug thread of each online CPU
in turn. Every run stores the same value, but going through all the
CPUs one after the other takes about 40 ms in a VM with 640 vCPUs.

The callback doesn't depend on the CPU it's invoked for, so compute the
batch value once and set up the state without invoking the callback.
Hold the CPU hotplug lock across both, so that no CPU can come online
in between without the batch value being updated.

In the same VM, percpu_counter_startup() then takes less than 1 ms.

Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
---
 lib/percpu_counter.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/lib/percpu_counter.c b/lib/percpu_counter.c
index 87b261b87b0b..1b02ecf336c9 100644
--- a/lib/percpu_counter.c
+++ b/lib/percpu_counter.c
@@ -401,8 +401,16 @@ static int __init percpu_counter_startup(void)
 {
 	int ret;
 
-	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "lib/percpu_cnt:online",
-				compute_batch_value, NULL);
+	/*
+	 * compute_batch_value() doesn't depend on the CPU it's invoked for,
+	 * so call it once instead of on each online CPU.
+	 */
+	cpus_read_lock();
+	compute_batch_value(0);
+	ret = cpuhp_setup_state_nocalls_cpuslocked(CPUHP_AP_ONLINE_DYN,
+						   "lib/percpu_cnt:online",
+						   compute_batch_value, NULL);
+	cpus_read_unlock();
 	WARN_ON(ret < 0);
 	ret = cpuhp_setup_state_nocalls(CPUHP_PERCPU_CNT_DEAD,
 					"lib/percpu_cnt:dead", NULL,

base-commit: fd971297c11afb472a377ace9708fb8d84dc11b9
-- 
2.43.0


