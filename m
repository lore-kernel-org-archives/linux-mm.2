Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44573606A684
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQsnakV4
Received: by kanga.kvack.org (Postfix)
	id 262ED6B05D7; Mon,  7 Dec 2026 16:47:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 214D26B05D8; Mon,  7 Dec 2026 16:47:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 103E46B05D9; Mon,  7 Dec 2026 16:47:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E14936B05D7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:47:19 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5236880B16
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:47:19 +0000 (UTC)
X-FDA: 85518523398.05.CEB960A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 48D0A20004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:47:17 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SQsnakV4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796680037;
	b=ebZIef+OwoFu7ZXIpNvjWM15LCkWDQrwa+taEK+QefweYsbw6ykB7mhMHCQ8qedKnyoUpZ
	SAvUF75xZbpCfA1MDd+INMUZfA3meUAvyPzumMH6lUuHCYr3P9wllWH4KhuE9LQXvXHktx
	zae9u6/kkakOtuRfohDKrtv/019Tmms=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796680037;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VH+/WYCrB853QNYCoqYxBIleGITD8fJ9CJrVI4xRfcM=;
	b=IrEZ7vH4YCTnsbXBkdPMei53DdBkQTo9q8tgUKkD72LZQkPlodOPf9wpBk3umq6ijEopwF
	viAYgV16BmXkEMTKLGzDeLOUvAsXCp1RDJQ1kukuffxeXMj62pyHi7FGOnKhDH9Jf4pbjZ
	u7qewy4adXEifB26L4BeDCFq5fTdgs4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SQsnakV4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 99F02438B6;
	Mon,  7 Dec 2026 21:47:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B7691F00A10;
	Mon,  7 Dec 2026 21:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680036;
	bh=VH+/WYCrB853QNYCoqYxBIleGITD8fJ9CJrVI4xRfcM=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=SQsnakV4sFKNS9OOOhnGVLUxGk5YZlh3ZCf2KfYDIpReG0YFyniO1wve0msvBcYmZ
	 5VZzmFUInWqPsaPAJRaoRGXKmJCXxU4ruHe7ZocW/vzv7mF68ExEIZ7yxt9UkHHHtK
	 0ykLrxL6xSdIIE+HunUoZ8wnwIus3r6CaFbALsA5QcM4Kg2GVtvYbByKwShZ5dfZd+
	 KSQhf9XwiGKUhHm1YJc6QPgj68s3A50sLwzWZWzrbw2csMkuly6rTwf1mwDA90iE6O
	 TCtBfEcdOdEglB+Ggw0zuta9Q3fZzk6ksU0PPC9L1p5236gki+/ZfpJAPAksMhpmnE
	 aFdrOLGKVo2Qw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id A4033780043;
	Mon,  7 Dec 2026 16:47:15 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:47:15 -0500
X-ME-Sender: <xms:YykXa7RQH6U1QpKlKbBVDUtXbMy4LcEHCR9IweKbY-p4zjENtJ3byA>
    <xme:YykXa3noVcqUwAoQGt_LZj0KFxqkSSNaCxghYr6tHuonJzWl4LJAbIDo0XhmiFF1Q
    IwdnuBa0ARSYrho78NTHBjG0Tm-GB1wUvF5MBqg3ilHayPfoA-2u0o>
X-ME-Proxy-Cause: dmFkZTEpnKPBEjegt+j4+JNPnoIfxqV0hcmq/JO/nQv2Tgt8WO26Ku4JWaY5+plYjow71X
    cVjyQVJtcB6WJZm2ecKbPrMh9YIISFdhJ4kyuMmgtvzNT5DL6gV8fHol6IXu2esdqlvYXZ
    z1Pw87jHr7xWT63yTKxDFlHJ1xyqQN+Yvorq/XNQFN5hzAoEn2QlCNMrWpnFbf/6GI4+fy
    NYp7CtPoGwOnIyhZdKSQArKejaJ/UncSJGVcyRVtxa5YCZP07+ACK8YDuGXeY1PgBw8mw7
    6Uhfyy4M3zvZmLah7Z8v+8ahAH80gYiqK70V5n56ibRWWiloPUQa193B9Mc6L3wxOFcSQU
    XKflvmbotYZkaFNGgiGGOCPS+6N1FUqs27DFWej0X7/9GMKWoJSHs1ZA4J+H5JGpj9DzG0
    LfXxh2HtrSyIKZKZaqCk7bd/CWW7CDc7NMVFoDSN3o6wBZEJnr3OtqvEIk7wgHJB2+Zxs4
    Mvq3Yzb+i3ipiENgmIr0zb9Bc2d1/MxhPkYtSrmlksr4AGtFvYaLGBpz5QBCrb3zfXF1Qw
    TXoYJeGrPPsWaZuD+puUEUIrFTQn3bmm+nk47wwZo8a8s7yYz2fu5DezKOPxpifIHATq84
    Q/XQqXBF7dqxS3jrcfLtE02TPJrGHTeTtk11F0kUE+7KzHSvsaNgcPFfjYzA
X-ME-Proxy: <xmx:YykXa_8KhRsTe5BPRk1ORo6mMOmqUZy1j_8hwQ0vmnNb_fnbdVwYIw>
    <xmx:YykXazb4X7JEseopB94bunrnmuhKBUbSFmToreN9Az5DgCNGslZz_A>
    <xmx:YykXay3JQxcdeyzt-tXEmr6aMhbE4QeCxkpshCaKVIVOzRLhT24N1g>
    <xmx:YykXa81Y6SRlvzmsT2PItVM5gWoyUZXADGhnSdJmtU7-X8jHCpGg_g>
    <xmx:YykXa_5sMldUU-iFiOUcK3Ye_ckV5eAwVhYAv9qDQf2ZXO1BZeCBS3eU>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 73D9FF6008B; Mon,  7 Dec 2026 16:47:15 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AIz4UmlSrrao
Date: Mon, 07 Dec 2026 16:46:55 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org, mason@kernel.org
Message-Id: <20261207195925.14861-3-mason@kernel.org>
In-Reply-To: <20261207195925.14861-1-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
Subject: [PATCH v3 2/7] fork: make init_task the parent of idle tasks
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 48D0A20004
X-Stat-Signature: ww8rhdrqc6t5gbrt6adwz61hsjeeaapm
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796680037-859182
X-HE-Meta: U2FsdGVkX18LTWHiKEpVvqncp3GWjvUF9su6kegbFwr9QwLBMIGjGSvbMKgQXpds3VuaI9vAtXzgiCZjaSYyf7JgrCLzHT6u8ao49/X4ZNSJH8e5WpTQVIUYtxvL8d1YbzfNXM4njFkxXzwbsqF/n0D/Og8Fy7KEsuyL8LSHYkO+jLMMu1Kq/8fHKMc1rHaPwEzAyAGFicj0b8xrC8UxgiuvxemBdFdu/1a8CZ/k7z/ZUfIp+3W9QQuFgACIapxEdtVWB+wh33TDTjOXtXbZqR9inS4UHAs/x5b6NQWZG+MqkjEYsVvIuI3PryfLkxCvNFLFWTqMp3ypvYOWo6GPlURQTKYz2IogqVNrONMQvvaYcdTz4kBDzf8eh/M7Xz++P4tzYfTEOJzrDtgs4CTf9U1uMNIHFBra53HJQWZnXO71DxZW/inscdARjRBYqFOAL4vv/txifTpdHCEyRIQfccTddzEDg8muQ6xmSf16N7uhSDXTkrWQ27622XcOpEfqXCuteYxqCC4eN1h7wMGz2ysCXd3uVErTCcIKLs+T4EQ6Op9WqZlzLZ5kf+YAIy9SlmPhVHOjhsc1MYIEPsc64DuqOmZ4rq2aSymLM5HPzhyHU65zd47OKBDekDp2230V0oDDucZZ3kzLLTUxBsiAs8bYlBjgXtuYkFXxM3EHw9EWFtCd9ZGjE1NuslVu46lAPX5QRlBT6+fWulYTafSmGFlTVeQ8tSmku2yPL7aiZjlMGfCC0cleh8CrtgfEbTYnBa5XTp/fptm1B6YnZHtqqO+7LodEzP//iUpG+MFtsKHQCvlPdlkgAw3QwfTXbplJJ9rrkL8agaseMX+AwLBhvSjNPa1GT2IOdDPq/3mzoLRdHCjoT4qHi+mABh0cDJa8mcPv1pMNM3O7ONYKoBqZ3dzOXzD5eTnp5J3YVNaIydx4leYjDV9/yHv0X952Vw73MBiBxSBZCb8+iBoLUC6
 dVYD0tKI
 cP9bw7mb/ixUOk8S42o0ffgvnuo5Q0UbA4sEQhJrhYMyog8X+vNvksKkzTp6H/rxqo9V4eJ9zBIVQS5Ju2dq7ZIfYnjThFdVD40GTXmk46C4RNA0tut2b2Vez2toGWrR4nqKwYPkTGxVXFOq4EQmxZaJovOLfiZu/lwxCfk4LouIfFPmdUuNe8wD1ne53bBDMTzKp/4Hy7QHpHpx0JgD3sUhn4uWzCFZ34rZhZW5nX/A65gRwLEuXPjyngWmRKlqRoVI086PqqiS7QJ/y/Zs6pbTrC0xSFuF8UD4A5fPu1GoS9RqNQkcqNMYAYR9BrcWyyI94foM2fhhHG+0VO4R5Pq6bZZx+4jp//VFMzD3NoQteCmR6F3yc+CX7XnxqMfvlV7pG5OYmDuGtMsvN5+95KcUCUSE0rSCYrqKjioAsVwVxEuOuLJXDE5VjGSCfAskYW8bzFEuhwWwYcpe0Cxw7ced8sClJYa3ewT0/iNq8o43hdUi97JSIkDlPVCHiCEk6bUy9B9jPIfY2k2SSeN3L9nw9PQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The parent of an idle task can be a stale pointer.

PID 1's first thread forks the idle tasks and becomes their real_parent.
If another thread of PID 1 calls exec, the first one exits and is freed.
The idle tasks don't get a new parent then, because they aren't on its
list of children. So sched_show_task() or a BPF program can read a freed
task_struct.

The fix used here is to make init_task the real_parent of idle tasks.

Fixes: b637a328bd4f ("rcu: Print remote CPU's stacks in stall warnings")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/fork.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index 000afd2450fd2..da45d00472ab7 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2709,6 +2709,8 @@ struct task_struct * __init fork_idle(int cpu)
 	task = copy_process(&init_struct_pid, 0, cpu_to_node(cpu), &args);
 	if (!IS_ERR(task)) {
 		init_idle_pids(task);
+		/* Idle tasks never get a new parent, so use one that stays. */
+		RCU_INIT_POINTER(task->real_parent, &init_task);
 		init_idle(task, cpu);
 	}
 


