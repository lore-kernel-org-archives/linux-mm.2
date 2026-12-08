Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8512D606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pp/El9ap
Received: by kanga.kvack.org (Postfix)
	id 1C1EE6B05B8; Tue,  8 Dec 2026 16:28:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 173526B05B9; Tue,  8 Dec 2026 16:28:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03A996B05BA; Tue,  8 Dec 2026 16:28:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C50566B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:28:28 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0D8DD12022A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:28:28 +0000 (UTC)
X-FDA: 85522104696.22.A1508A3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 0D557100011
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:28:25 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Pp/El9ap";
	spf=pass (imf14.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796765306;
	b=i8EP4HUrgW7JRQ5BGQf46YYof33jtW6HeDLtAUnX2byJISoRu+51SUHSR1ianzE0iG2yXw
	74BbJWwAf9FDhq233RTLvkTd3BiXydUCdZmycwl0gADA+mVj2Hx2ATnx3YDyl6OZwkN0Lz
	Fd/93tqtZ0+cJan9jgLlv5T3DxplbUg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796765306;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H4jMV7q61L/FouPqZQEi/2wHdTZmQ+ZJVBAn4i6vtcY=;
	b=L8bpnICrZ7O3sP8Ph4BBX9w9EXlA8bkJmGLPI5d5lGSFLnZP0UmgRJShlhecKQiuW3r0a5
	QprHbpon62ku5P2FLYyUtS2RoKf/Y5g5ZnY/tttYIg533pUGTg5vNiX9KMqQLB739oed5E
	Aq6+dzCZ9HSF2uMl6oquZpIzvlXFvNU=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Pp/El9ap";
	spf=pass (imf14.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1961A6022B;
	Tue,  8 Dec 2026 21:28:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D19C1F00A12;
	Tue,  8 Dec 2026 21:28:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765304;
	bh=H4jMV7q61L/FouPqZQEi/2wHdTZmQ+ZJVBAn4i6vtcY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Pp/El9apADluqjSYmdX1BRmdP5Gwj+V2vcMh8lZ/OlakT4FJX5GVk1AU2wf7kufa3
	 aoiE6x6K1BuhKUcb5PNmrf9hZdVq/fJdhZQqD57ZQRSmQKTdOIS1KH7KaYVK7bNBje
	 QRJw+ws/u0GIaDM6pgValEouK3ZlAtYFo7ytS9cJxaHlzfyW8j3NgNxh2xFB8YKb9w
	 lrGJ+EvdEQsELH0KMHYvVz1zmcJa+22AP0NDG5IehI+c8YxE9s2qVqDmhRUVbhCbIx
	 v+ng6xyMUMwYxarqeUJAkywKUJIKOk0wKDRurxKV7aL2O+1knlRrT8kqAH5HePCun0
	 nZqPmpI4/kmtA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id D9459780043;
	Tue,  8 Dec 2026 16:28:23 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:28:23 -0500
X-ME-Sender: <xms:d3YYa7gp5Pb_-KMVNwvYzIQd9jO65bENq7-8ObbZd29aS21d4Dx2pQ>
    <xme:d3YYay3nz_2FUUL4IrmcDnny4OyF5DLBUxaWSR1nShvlte6W5p5RtYAJZtuISikGr
    g47fJpeiM3-rJwdj0DlaMq6bOMYnOumlpCzkopaxT7fEC6R2cMzr_M>
X-ME-Proxy-Cause: dmFkZTE/iz5OJ5E3MjO4hyhU4avW30N0CXw57VdXhScMelOaPAdQdI6+JEcuIukBR0m46f
    MQim625Yjz7k5lPYu8NtQ2k6XKX4Ajvax6OjLbxHvPWQWOGnqp1jm80PzFJzGqRnm8j2tt
    I0DjM2jgjISggwZjU9BxMsfpuK6geqTgk3LUKbSDTRXPZM7vO4aEA4egSR2Xe2KrdKWQtl
    M4j5tOs1KzINV5noCVj3H01stGMGlRRs/71GSMeAIZyAT23pwY71EP6ywG0rO8YfVqx+iQ
    RnUOb4dgLRFmE3K5XsgqlLE2XR1Q2H0WmiXPSLOTTDIwrfXmkCPwj4QkRVIj5FYZr61pkS
    v30Aq5ojFhhu4BwPF9ssvwmApBlif5srUq5Hi3t3HX80bFux8ManLoOWIROKhc78+GSicO
    BhNc/2/4rNggFKFkTIulGQiyUWYXgLkpzuf8xiPFx9oCd40iVLmwtikVyablg94Ht8BmjT
    vTwt7ISUF81Kqqf2Z04DbTbdcvw8LoZLFL20c9YLZvZu1EmyYxOv2wD3Nqoq20r3V0l7eE
    Ca7CSJakSDIvDE+lDSTGm06dptARG5vsXrdoOw1EuT270GSQXVndc5CRVE8NstvxKWRFNC
    BJ4721ItExMih708b/s9MRDNBoJHr9tOW6kAM6oVM8iuAzFOEtu5iAjGbYzw
X-ME-Proxy: <xmx:d3YYaxuLtvAaIcOgUYlPwGtzM__-eX1mWYHI4Juym2rEoKa28N82jg>
    <xmx:d3YYa7OFCmdPrl8G3eZByDuRWvrSs84QvKQtGSNi1o3UvTJww1Ll_A>
    <xmx:d3YYa9ruYvzEwro3LovdK-gQ-kwp80Ww-KVh0k1tV9eRbR5_oFC-Ew>
    <xmx:d3YYawElTtv3hyBnS98RL9eCdeKfZ5tLaiNAQxTD8kzBeJAuy-4NZA>
    <xmx:d3YYaxHqQmt9riWfTTP2QD_UxCGkWIi4oWixjthM4AYUdZfDpyZttkiT>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 8D63BF60088; Tue,  8 Dec 2026 16:28:23 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A62GmMU3vmcs
Date: Tue, 08 Dec 2026 16:28:03 -0500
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
Message-Id: <20261208195337.14861-3-mason@kernel.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Subject: [PATCH bpf-next v4 2/7] fork: make init_task the parent of idle tasks
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 0D557100011
X-Rspamd-Server: rspam03
X-Stat-Signature: y5qwsmqmdep1iz4czajcxcf6ji6czjpi
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796765305-427063
X-HE-Meta: U2FsdGVkX1+CraXVAGK/OTTW2ceLYG6Ltg8daZIk8PTEmPC7h060PVDSuugVipGsAOMA/Wegd6LNS7wuA3Bt+ekzTTbh9K/+vOboQoxaOmtw/agBjciG1INhHrMfS0FvaJ5b2zlNFr1Xrlh0Cw95Qkw+8q2pcoVsBuG2mSEqgBOvWcVzKf+gG2ZXyN0lixLonJVxRkPzcodU8v+PoIk0GKUT6KqYM5XhZa7qhvpBKVCsH1TkhUqiXcUiUFI/LFmm2PBwjzIimSzaiQYrylHYAFM0sFpXQK7+iSbIPedOnXLiF3QCVE+RvuZK6D5fiM+siIzwf1KM26T392EFvKscgFHCnTlP/5AJUXNhUCIpwjy6G3gQcyZXVMDs71i35xV5VhmAl6ZLm7v+cDkpuM07UpTPIuH5mbCTgI7K1UGmzTEfoCwqAiJiLyzTGZxgInMeNlmWhlOt6C84g9BTvkCVMhA3cfzyQnoCBrBJkicyK1miVgOAna/icVaPPxA7D+OGTLG/tZk9giUrLdt9dmLygrRhxfdbM+oLuSP8xKD8G3YLmgXjqBh6wVdgjrXqiUzD788q7i1FPAa+35Qv3kJ5gxZX3X/2gtSaS/h1/oor86AZ0iMbdnpl+th4t5tPneWq1M9L+daHKUN/P5TaV5vdGWJsKCT6zjB54I50UYXgKTKuE6VPnVOMwyC42MvVa+FtRV10hJ9qYRwxQOrPXT1Dkamu5nAwq9yeDn+dTs9vT4IYPcEsMl8Igy1CgxKnX3QQi6umWNHpu5NrH/mOMJidUsCYnx1/NeS7+CekWkGwUHQ3Xsiucs/Jrx/ijB1wFNIOeKvPdmseG5GmlSCKPitIw9lJP5zEF8A6wrEeV1YHk96sMtEVVbbwKGjSNWmgKB1BQXEbzNU2RF3DqU0QdS/p6yE4ZyoCo9npgNogchI1Po3TzkW49F64y+1x5+iAZl68PG0+l858S4gYAR+lg0q
 ALp7JnsO
 dUdS14Yl01YuGe2AYy5WNIvvi/FlWC6cxE49Wec6JfJDgc5asxWu+emXJ6iHhR+8eTC2j5/WEqaXaNqqmt6kaXLEdyjKya8imfufSZYcPJa++PACGCGdPteowNBKvzCiSYxBGUbTj8I96SeQxatSj/M6DSwFB900NYVShEPPgqb41jzLX7m96Lb11x6J7/5M4fSozgx+8yfHorH9VPr0dI4bjy8Cg8HVnvF5iIXU+uHBgdtJFxpEr+Wz/m80oIH7zXzI17jXmL000bKhodT53gdbQZUnAmf8w+JU0/5HSK8LdFfNMztxPiJa+oUntAC2fxK/cTzUDtuga8xwaqQctEHGdA5S/vWUaFSQvGs4AgDN3h+RELK/fERLTWSGz+sMozhIwvGICRhT6E+Q0mL5K9aCSMnLI1OdWM2/KqkmplKTX7leOGviAoW/KqTPrUJINRlFH6FgwFnKmudqK0u7M7RLQOWAEsx8zUfNduH0UuxX9wrTxk30k5ZUnYlAi+D5aO89XHNVCaXEPQYEBm9lvnQ/3MQ==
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
list of children. So an RCU stall warning or a BPF program can read a
freed task_struct.

The stale pointer is older than git, but nothing read it before stall
warnings began to print the tasks of other CPUs.

The fix used here is to make init_task the real_parent of idle tasks.

Fixes: b637a328bd4f ("rcu: Print remote CPU's stacks in stall warnings")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/fork.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index d55a7d21a8fb2..23f1022189d67 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2719,6 +2719,8 @@ struct task_struct * __init fork_idle(int cpu)
 	task = copy_process(&init_struct_pid, 0, cpu_to_node(cpu), &args);
 	if (!IS_ERR(task)) {
 		init_idle_pids(task);
+		/* Idle tasks never get a new parent, so use one that stays. */
+		RCU_INIT_POINTER(task->real_parent, &init_task);
 		init_idle(task, cpu);
 	}
 


