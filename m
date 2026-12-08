Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11D8E606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5fF3Q7U
Received: by kanga.kvack.org (Postfix)
	id 7DE046B05C0; Tue,  8 Dec 2026 16:29:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7901C6B05C1; Tue,  8 Dec 2026 16:29:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A43B6B05C2; Tue,  8 Dec 2026 16:29:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 41EF76B05C0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:29:02 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D1EC31A0180
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:29:01 +0000 (UTC)
X-FDA: 85522106082.22.DC6D4EA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id BE1AE1C0004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:28:59 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T5fF3Q7U;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796765339;
	b=ONjbUzCxAXhD6m6zA8Fp9kMo+DT7PRIppYjeTKGLHMpocNeH8wCwTkVKaTlekkf8jZcZog
	jRkzvkuEacUCCbsZsQfS2mAnqQYmGDjHyCLWef0icSwQvaP3zI+zUw/ckN1uNKccSfEvQB
	Ru8amb/lXR0uMi1oUjFLCfxVfjxIV38=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796765339;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jDBxDm1HLkz7+voTc2XvhLed28TaUs0eBgc75TwJ45Y=;
	b=kWH9SIrxm6rS2Czc9swmqzXYmu9P+dXIK4qPFfgAe0oR9zzAnpj/tFJsP9NTwJ4Qbm/oTX
	Cq5UuS5EaV1M0BkDGwcTrr1jEqUKfw44Oq74xkQSpJoFuy0yhfkUP131uTOOtvPRG/aLD4
	pkTbB+zlI1yDtLNi2Ua5waqBoXM4Bt4=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T5fF3Q7U;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 12BAE45929;
	Tue,  8 Dec 2026 21:28:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F8981F00A07;
	Tue,  8 Dec 2026 21:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765339;
	bh=jDBxDm1HLkz7+voTc2XvhLed28TaUs0eBgc75TwJ45Y=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=T5fF3Q7UihXOgNiPLHos6+x0D1esRLw2rXrvISOzrJw8DVcHPuvaMpZHvHhevbxq/
	 Df6o9XALyTD4curdr7ygrt4mdTsJ/qpU/REpJdFWvYRIHlM3oA9UczHH2rP+k/09kC
	 3GNlsUx3VPzN/8WrZedA//sr5WhIBpwH4yx15aqdx3T5RapOIHWIY+pYsNuyPISrSX
	 qaRdiiQ7h3JQmOW8Q9dtYdG/g9GCpobSumoZ5Mr484KehHrNdHj6i2pHVQt2Yr6wdp
	 +sTEV/FjaOiPmtZwJYLruAFVSDvRROSligAklS3XF3oqZ+MoqDn8Kcj7gOwdrXqHFk
	 Eh1/hHtCfPGQQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 27432780043;
	Tue,  8 Dec 2026 16:28:58 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:28:58 -0500
X-ME-Sender: <xms:mXYYa6NHb166hXAk8UjNUyqnRyJUyrwohrxZZiAg-2ycCqsLsrljAw>
    <xme:mXYYazzGkG9_sWHDHvnzU3ppHWzZwMzGXyF3dY_Cw_UXC_wlVzfvUU4S5h4ahy7fi
    uz2l6muwnZJ74UUl6QabWSmzAMEsJ5TUYZBqomCbPxWci4PMAaJ0e4>
X-ME-Proxy-Cause: dmFkZTEIFCQqlyqK6TrlgrQ0k0GYCZ9KGsUifZK1g5ceTfVhsINUfBythkKt+3xOF0O3AB
    q3sZ3U3CBlC3T98sV/b6bB1b77Ulsb7y/GruKRpUKcxu9+qPBXO9YbdPGa8gINyDh+2vLV
    Yi3BThI0hRzTED3DyKCrg4ofhMG9Ox+N6OtRlaYE6kUcHFt+3RxpM3/LJejSsXzXApIwUF
    NXUkMDWtPxFsje4j3xlwQLftdbpoMjRhQ1DGKOqqIAUYDwUpPohjiD+cZ8/EbXiLSDAk1c
    mkfOb25DXsnZo3ja4b9PWXY/hTsvqkJcIqTlNCL+T9YoGD1sbLe+gPY6EQMGh5SAbRgoeP
    YADtwMamtLTM5l0O5C9Bf7a4ud4jseaULOHm/ehokoxh/ynO1uszuqy3vTA+HHWwQchpMD
    R4xwOgjdo3exXVsvYUknt6tzrOBmPJZNG1Cmx2oTipuWfYJ0gc0Xllj7NAy+hrJDGRPJfX
    m+2dwBLgk0s/0/mv4ghvEajPPCYz1hf3NQUx4K+kZ//HkRxg4dVlpiTbTzT4OdkpIoX+aZ
    rXkbaN38qVjd/UQTE5q9CriBTAKB8EmbUWGJ4rqTbCSjW8RdL3N1nJrOi8AcMfJ1YiTsVr
    4ttnlukqrKYrz9xyk8ATlaDwjGLEKXY2/TGz+6FjDTNxl/+zLCdRoDULFd7g
X-ME-Proxy: <xmx:mnYYawbS4I4gLpwA0X4WbgILcMFLA2NdQErM0yWQOZeM8AHyoGW1BQ>
    <xmx:mnYYa8LZZeWYzpL_WzUvVkaOTk80VsLa-MO1x1gMIzA9JRvv2q2QFA>
    <xmx:mnYYaz0zn1aBheJ3mHi2DT9KTDwsPlQgO23Kfu4WsM5T-9esQxI16g>
    <xmx:mnYYayg1rFGO5RVYSWpWLXMHsxFGvZMPPKstc7RLEPt_p_QE8lzYKw>
    <xmx:mnYYa6zUxgld_A_zeMMqpX_gMIPois8wCKxtbD9k68LB0YQVLlq6RbGJ>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id CCE17F60088; Tue,  8 Dec 2026 16:28:57 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A62GmMU3vmcs
Date: Tue, 08 Dec 2026 16:28:37 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>,
 "Rik van Riel" <riel@surriel.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org
Message-Id: <20261208195337.14861-8-mason@kernel.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Subject: [PATCH bpf-next v4 7/7] selftests/bpf: test bpf_task_real_parent()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: BE1AE1C0004
X-Stat-Signature: h43y54s8wq1g8bdnnudxtts1jhktgbm8
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796765339-802166
X-HE-Meta: U2FsdGVkX1+Qg7xW0yRzzIZj48L/doNXrMKU5NPnFdXjBAleH1L0Y+RMNxPo2fjuZgIQz8szEBaKb9qHB8T8OXvczY6ZYBgcsPsWOe6K7xGAUBXjkIg0goZ6jniHHE9h+KljcjKoq9Rcpin9aWYUiFJhtPvhQjBHHJk1r+bMrdy614UYA4MROb8wU+VLDvUwXXb3Y6jMY+SiSVZOuqBzD/SIvJhXsYyXEVJdTa4H9c9u+OszYV2mUX4saJ+c8kveN4n2a8HusALF0woksMtiV1mb1b9kVDlCWWzrnb9CQi9jMb430AO4clyEiVZM50SsEFMO2nmV/BIrompg5vy+B0UMk/gRaJdcMUGFcdkn+rxkDU361J5uVwMt1giIp60dOAHeeQF90rLOfjk2mT9oCUfNMqgLURiXyWvbJRBmXeBM0iEJnNJx0jX0QWtsqX/xUeEENBK57zaP+zEO+OzUQkRRbZCcDh38bDouFYlvY6jUlgbojAL519do+bVa/s5XKODzZbNt6dyA6n5p2ao/zLPiw81fiN35TztFBYREG/ClwxZtWpsEySsetMaj3+yqIC9er77TcxAD7THJZku8GMfeJm/Y2tdoNSCGVcZlqV8ZL3vFZTKp3FXXpPCOKfaBzTv726UFnHZxvkEBeCXnFkbNWEECWrRLJ3be9/jhal2UivOOtPSHYUBP/F1U1RRYtBQE2twSzfVOZl42NmzKsdUUC73eP/hVlYj05qS/32wiZXVbuW+sKAB+DLzmybU+vqkq1MR5mWd2TpY6Rax3kTzUa33LBWGANcvK+xTPzFWrJrRPemEWoZxKpYe+t+iXkiZaAOF5MLAnMITGnbTrf6oNF0c3TO+7TJe2ny5Ea4oCwhhpEVnzF9zT3hRB2uhFmXUDEqBP9UzWjEqM7LENHisw0vmglN9zUuHpCjgPqQSzDCV+B+OUos5pM9H6X2unholo9BKbRSIwGbn3u3/
 QrB1I1xF
 jY7RiruDEPsMtadNCl/rC7JzjCu+4xlBeVBEFU/z7K5f6lnhV4hq6t5TQE+EYoHshCaAY9GW6tkmUwH10rBHGtppVRShufEE9GBHZq0lxuE+m+0qcQJB7N2gKul5sH9ez1ACOix7UMflZyr59Mo2kHIozQwGtakn78mJH4X8AJiDQ1h4nnk1ukzJn6NZFrPJ2JC6sFRGxLlncOopGVGcmdxvsfteMZDfOihpscDEkGAIdrsEXN6OFANE+AXbKPgmhZIOyfD7f4ceqi/Tl+c4rtCCsq15ncIa685xL2sPGNEaL+SnZyevyiRLB8p6jj3AIhAGWNzhfNsd6Sy2dVT0rTPRUGgBB8bsSk+S1/SP03b2DiZN7cHMLJKW+p4e3ml4R09StnbzjtuxZ9dPz1yZAslLWG50dIgs5tV+D7cpNu0KMG84aoP/0Cw9Zj8lRHPAh/1+a2C+1nLOKnlPed2CIuea3D8QFaaAlNNBdiWpEK1A1XfXKSAZhex5jZqoBrwgv9KPHdjm2BSYc4ng0P3KgIwcUM9ok+QSqP1lF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that the new kfunc returns the parent, and that programs can pass
it on.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 .../selftests/bpf/prog_tests/task_kfunc.c     |  1 +
 .../selftests/bpf/progs/task_kfunc_common.h   |  1 +
 .../selftests/bpf/progs/task_kfunc_success.c  | 23 +++++++++++++++++++
 3 files changed, 25 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/task_kfunc.c b/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
index 30d403028f984..b2be4701d08f7 100644
--- a/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
+++ b/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
@@ -175,6 +175,7 @@ static const char * const success_tests[] = {
 	"test_task_from_pid_arg",
 	"test_task_from_pid_current",
 	"test_task_from_pid_invalid",
+	"test_task_real_parent",
 	"task_kfunc_acquire_trusted_walked",
 	"task_kfunc_acquire_after_spin_unlock_non_sleepable",
 	"task_kfunc_acquire_after_spin_unlock_explicit_rcu",
diff --git a/tools/testing/selftests/bpf/progs/task_kfunc_common.h b/tools/testing/selftests/bpf/progs/task_kfunc_common.h
index a0c599b58c290..a0e39b2ccd594 100644
--- a/tools/testing/selftests/bpf/progs/task_kfunc_common.h
+++ b/tools/testing/selftests/bpf/progs/task_kfunc_common.h
@@ -36,6 +36,7 @@ struct task_struct *bpf_task_acquire(struct task_struct *p) __ksym;
 void bpf_task_release(struct task_struct *p) __ksym;
 struct task_struct *bpf_task_from_pid(s32 pid) __ksym;
 struct task_struct *bpf_task_from_vpid(s32 vpid) __ksym;
+struct task_struct *bpf_task_real_parent(struct task_struct *p) __ksym;
 void bpf_rcu_read_lock(void) __ksym;
 void bpf_rcu_read_unlock(void) __ksym;
 void bpf_local_irq_save(unsigned long *flags) __weak __ksym;
diff --git a/tools/testing/selftests/bpf/progs/task_kfunc_success.c b/tools/testing/selftests/bpf/progs/task_kfunc_success.c
index 6545b124dee14..7e2d9397ceec8 100644
--- a/tools/testing/selftests/bpf/progs/task_kfunc_success.c
+++ b/tools/testing/selftests/bpf/progs/task_kfunc_success.c
@@ -351,6 +351,29 @@ int BPF_PROG(test_task_from_pid_invalid, struct task_struct *task, u64 clone_fla
 	return 0;
 }
 
+SEC("tp_btf/task_newtask")
+int BPF_PROG(test_task_real_parent, struct task_struct *task, u64 clone_flags)
+{
+	struct task_struct *parent, *acquired;
+
+	if (!is_test_kfunc_task())
+		return 0;
+
+	parent = bpf_task_real_parent(task);
+	if (!parent || parent->pid != task->real_parent->pid) {
+		err = 1;
+		return 0;
+	}
+
+	acquired = bpf_task_acquire(parent);
+	if (acquired)
+		bpf_task_release(acquired);
+	else
+		err = 2;
+
+	return 0;
+}
+
 SEC("tp_btf/task_newtask")
 int BPF_PROG(task_kfunc_acquire_trusted_walked, struct task_struct *task, u64 clone_flags)
 {

