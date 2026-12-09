Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C037606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RByDa4L9
Received: by kanga.kvack.org (Postfix)
	id B7B106B05BE; Wed,  9 Dec 2026 13:33:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B52A36B05BF; Wed,  9 Dec 2026 13:33:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A68026B05C0; Wed,  9 Dec 2026 13:33:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 770E26B05BE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:33:11 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 01CBEC04F0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:10 +0000 (UTC)
X-FDA: 85525291782.16.8661ED7
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by imf08.hostedemail.com (Postfix) with ESMTP id 354A016000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:09 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=RByDa4L9;
	spf=pass (imf08.hostedemail.com: domain of 3454ZawcKCOYJOIZLWVOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--bgardon.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3454ZawcKCOYJOIZLWVOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841189;
	b=8cEtmXL1nu94EPN8nmYJidVt7upv44w6ucowzSJWA5o1rvfqz5XqI7E7JJptJgJ+syp5Ib
	V/B1vJGHJwtDyhP1VhrUBhFZlJUHynO+5bnKznPiocgIHShZsgjTDjgTpWOmZgQsiD6bQI
	8FXCD7hHt3Fw3ltHwNyq6Zvl23NiMjs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841189;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rHREN12NdLu7y3M0B/zEedQOwnbaQd91CIexXxL9/Pc=;
	b=CjpVpi83Z/+peoroIqxG5VNhpJQSbAppgyogG3x/v/PeyWMvGNdL5ioa2NfyfCqpeeuf9G
	u3e9era9g8cI4e0NnhT47LkbELiDOMhHNNh/Rtym3D4kQbP2gfJq/s3dzFvH69IJ+8/SB5
	2CKKNSk/WcybECJ1ZaIEHqvAmwL9a0k=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=RByDa4L9;
	spf=pass (imf08.hostedemail.com: domain of 3454ZawcKCOYJOIZLWVOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--bgardon.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3454ZawcKCOYJOIZLWVOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c467e19391so1728244b6e.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841188; x=1797445988; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHREN12NdLu7y3M0B/zEedQOwnbaQd91CIexXxL9/Pc=;
        b=RByDa4L9gNmJpSpwAxpOXn1aVpvGtDC6TCGdb9ufqDD/2rVTUDGhhmR6Qzk+t7kPA4
         hpX7r7iTykcFnxmpU2DnYMqfd7awJiqjqqU9O9lPUbpuJit52SV8azBXtu1slTtaOPAw
         IqoQqXRnkjN2NCxrEvi50co2UHghBy5E7oK9bGenUmYnJpJSqpdF0ME36xG5cqTJl9CS
         XOMgeRUds+MF6EfIeciutPwLZyLF6xWDzKGj6TopkWiOe8ebEQ0TScmx7kGpf/nx3SBc
         JS0M0KQ4/xu+hgILdgpOkn8ZJjr2V7WAET7VWUkJ+JTX1zhVPzgwb41isDVxNjODRiGc
         Dgdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841188; x=1797445988;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHREN12NdLu7y3M0B/zEedQOwnbaQd91CIexXxL9/Pc=;
        b=DxEe7+4wVet+0ZeEdLdJw06EbWx6ZPr/hrAS45sYgCLU3nv5MWUqaP0ZfNOivfYbIX
         KJ6iNBUHX4XNLky+0ivPIiUYVIYNwKRDTb1uAn0dEmRATNzoCjAQpI7N2rNw8WdsN9t0
         xSMzrPMyJJBZDK9U2518trKAlHrty1ixBq3+Y2EDrGAQey3XsszFa8IhMMd7OldHnJZf
         Rlem5FgXKRsouoiXPI2FfQkoBZdASl70uia46A36/iYgboneRGKtTwev905zEuQbOIBG
         aenlG87UyjgTbPhXEG8KTBtU1mg8AZBu8+nXtpb8rclzIIWANcwMyw2IhSA7QilamwxR
         CgtA==
X-Forwarded-Encrypted: i=1; AL+hErEqgNkdKfduVfAV2zpST5epufL+djR1SrA40kBUOF4PZXgu1Vi2USOdKXjSSdYnm3gX6D/Jop5qhQ==@kvack.org
X-Gm-Message-State: APuU4Z/X8g9uC/CuVwTUCfgc+Lo0jZrO04v2ruYtSOWaWrzNxYafKI2L
	k++DDAbmPCCPBR1+3Rj/gS7fasYIL9HtCJhenb8YfDpT/tLUB6766Y1ycSupY8wIdE2jFxD837P
	QYWMLMLh7+w==
X-Received: from iobgz1.prod.google.com ([2002:a05:6602:6701:b0:9ea:224b:fb62])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1984:b0:4c4:d8a0:2773
 with SMTP id 5614622812f47-57f93de89d1mr3320765b6e.32.1796841187954; Wed, 09
 Dec 2026 10:33:07 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:26 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-8-bgardon@google.com>
Subject: [PATCH bpf-next v5 07/13] selftests/bpf: Add verifier negative tests
 for BPF OOM ops
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: qj78csdqwy37oidoio1h8qcwhnoibshj
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 354A016000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1796841189-391633
X-HE-Meta: U2FsdGVkX19b0VZ2OI0sxaNjiMPdB6Qu4YIy75n0pUIweAKQaux3NDzR2S8967UE88i3wZL81BjXhw9/Zrh6InXNgoayPcnl/S8UnmtLU2p3Rv9YkChW1ex7krTrOmCGqqhUu2K7DcwptUF8S66wfCwusXYlSea0eLMvO/hgO1QaVZMqaU0fRrW2gkTL+UvxGhPdoHGVFAVSFBrREsiR4/9Mvywz9Kglv2mg0ufwJ7jAeSx7ero0JNnUloz0o8tutMg4S2f+1uwzIy2XTl40XnFAXmZBxKVXgR9oMQT4RyoNlpm2qT2b4ZiCLBDnhnxRq/nsUSPrQR6yUHP8Y1qYaYzTqaNohHflIjyv0jx/vNR4cC6T1wEjYI3QErXf2nywKszDIExvp2f5qY2Pqpu13GRObtwZ1bJKqLoQ/slbZO9CD5idBw35po6n+Z4rOZIxCwsFu511kQNCJBGAxSSWwyTyYu9WcqW7ODNcaPtqvBTElNn08/wHSUok3Xy95nGnfoHCa5Q8ESXNLSfYhxdgaYs+Z6gWCOy39eKuGX3A5rv9HTsaa8d61zR108dgMjAW3/eZT0Qf90XN40P3wD/B1wq7jkma4XiO6MkwKni3Yw8q1jhc5xJZQnDPaGC866pUhhTfHK0Do+xe5AAadL0Yu8zFjQBMDVJUUb2bJ24WIyRRp963ns1dpFm9xLZYxP6spWjpIrA2jWRMAs7xcVSvuOUM/Q4TrGhMlU75O4koZMJaDduI6/0JGNVj0ORYfR7VhejwVsYB6lEh8JldJ1Yqr9F5r50zTDwJuT0XmOZJIiA4WNKsRX0U8RuIgNCNC4FFweehWBQe+7zTxvIS/Gqnxs1chj11JB5OM2njQ7ioRX0p68qTZrPHEQtHhvROm/7S0l2pDxb6SKKymgx5q7S+NZfPBrZKyAL3eWB86+bkBn3M/uTlNDq/ww3GUvOVIsLIUfJkeLWWFZ7vPkQtSFk
 yno3OiuX
 01+N6SrfMjRBqMAO8Cb3Wm3o+q1PFSt33kbgKa2G/hJw/iEQBVLRkMCC0kYyWQFifOIV4/wnovXOkZpPCP8PU2qzfEygc1CO9du0FmxeWkAJPoAitYI/ED+3EqM27vg7t8ai0I7f42pM1rTKt5vfxxxxiTcjZIHKXY0pT9oCxrqSmi5DKaoA5YXWb2954+lWaMIYf47dgYIL6arA2Gmu1p9+j+DVwFkUhf91A7PAN09NXEyAeMu4ZAmL/7pmYrdPNR6oUR9enq30OgQpq2eDDxaMx3UgUDtf1u6AMVs8KzexCd/lMY4NHDGK3UrjUQonXDTo0q99A/youQzzoiwB4bYHAG3GHYdOiC/42SRE+NqHNT2vANDncqTjuLQB9OHV5539sQTZ1tmfuVJEMYp2lv+iqZ4Tuy/5o9+CiO3q5RrTepOgly2r8440MbvC6Avt0rCzfrnHvi2RQ5uynOFveExz3ZM3TlKbhs8X5r3/+qAOazBRdNDgVgnkmDLEkUtWdBq0Bxqu5+tjECtVWoBzskemeY7NRqBPhr4cPG0o0/C7udI2CvV6T1BkLHPnrPo6Ck1Ne6LZno7VCIV6fpR8rembea7oZwMfqM+x082ERmqExVD4xTMQMOUKYj6WwI99wSY4yiMTXhVwL9ZoOtr68kZFobt+jj16V/4G1qo364NAK4Uq5/R7QdF9kgtxxgAsyW0Etye5NlTMfhKr1jMVlAwGugpXQhnTDBlFEXv9nkwyq6dJKUO6df7ZK+Wpx3dG44x8ESdFRwjX1TvPOVofEvi4DoprSctOJFS1iYAGnEh8VLWTFXxVl6/wnDhvHG8zGzMoDMMsTig+Ovv+SjwV+Sr/2BJa0IDCx4M2fqkxL6jh70D8AeQq8qwK3zOlNYUPfffDg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add verifier negative tests verifying BPF OOM safety boundaries:
- bpf_oom_kill_process() is rejected from SEC("syscall"),
- non-allowlisted sleepable kfuncs (bpf_copy_from_user_task_str()) and
  dual-mode sleepable kfuncs (bpf_dynptr_from_file()) are rejected from
  bpf_oom_ops handle_out_of_memory callbacks.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
 .../selftests/bpf/prog_tests/test_oom_neg.c   | 12 ++++++++++
 .../bpf/progs/test_oom_fail_ops_dual_mode.c   | 23 ++++++++++++++++++
 .../bpf/progs/test_oom_fail_ops_sleepable.c   | 24 +++++++++++++++++++
 .../bpf/progs/test_oom_fail_syscall.c         | 15 ++++++++++++
 4 files changed, 74 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c b/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
new file mode 100644
index 000000000000..779c4dd0aa4d
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <test_progs.h>
+#include "test_oom_fail_syscall.skel.h"
+#include "test_oom_fail_ops_sleepable.skel.h"
+#include "test_oom_fail_ops_dual_mode.skel.h"
+
+void test_oom_neg(void)
+{
+	RUN_TESTS(test_oom_fail_syscall);
+	RUN_TESTS(test_oom_fail_ops_sleepable);
+	RUN_TESTS(test_oom_fail_ops_dual_mode);
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c
new file mode 100644
index 000000000000..8b927595f428
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c
@@ -0,0 +1,23 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("struct_ops.s/handle_out_of_memory")
+__failure __msg("calling kernel function bpf_dynptr_from_file is not allowed")
+int BPF_PROG(ops_call_dynptr_from_file, struct oom_control *oc,
+	     struct cgroup *cgrp)
+{
+	struct bpf_dynptr ptr;
+
+	return bpf_dynptr_from_file(NULL, 0, &ptr);
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops fail_oom_ops_dual_mode = {
+	.name = "fail_ops_dual_mode",
+	.handle_out_of_memory = (void *)ops_call_dynptr_from_file,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c
new file mode 100644
index 000000000000..e7bde123e01b
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("struct_ops.s/handle_out_of_memory")
+__failure __msg("calling kernel function bpf_copy_from_user_task_str is not allowed")
+int BPF_PROG(ops_call_copy_from_user_task_str, struct oom_control *oc,
+	     struct cgroup *cgrp)
+{
+	struct task_struct *task = bpf_get_current_task_btf();
+	char buf[16];
+
+	return bpf_copy_from_user_task_str(buf, sizeof(buf), NULL, task, 0);
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops fail_oom_ops = {
+	.name = "fail_ops_sleepable",
+	.handle_out_of_memory = (void *)ops_call_copy_from_user_task_str,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c b/tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c
new file mode 100644
index 000000000000..e6aa7017f500
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c
@@ -0,0 +1,15 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("syscall")
+__failure __msg("calling kernel function bpf_oom_kill_process is not allowed")
+int syscall_call_oom_kill_process(void *ctx)
+{
+	struct task_struct *task = bpf_get_current_task_btf();
+
+	return bpf_oom_kill_process(NULL, task, "disallowed");
+}
-- 
2.56.1.987.g2ec0ab4260-goog


