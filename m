Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83549606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 19:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hapOxxC5
Received: by kanga.kvack.org (Postfix)
	id 526546B05B0; Sat, 28 Nov 2026 14:22:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D70A6B05B1; Sat, 28 Nov 2026 14:22:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C6876B05B2; Sat, 28 Nov 2026 14:22:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C02C86B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:22:18 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3280F16071F
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:22:18 +0000 (UTC)
X-FDA: 85485498756.18.1D59900
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf16.hostedemail.com (Postfix) with ESMTP id 4927918000C
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:22:16 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hapOxxC5;
	spf=pass (imf16.hostedemail.com: domain of kmehltretter@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=kmehltretter@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795893736;
	b=bucNXLq6KuFq582RfO9yrWZKXA2FziR6ASCLShgOpckJ/BlTNJE3bpBuxGNu9I1vhAaaxA
	0wBfVjsM4dQ/sIDxMckFC3QRef1cggdnYFtBivcpAJusZPJ0snN5/XnbDWxKPRUX0EESIl
	G7DVHwCQE8h2h7jE+2bwyi8iukPLdxU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795893736;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JETgnnuy/TYspCBqj3YJA1BqZ7//3+jC5nTRA+HallU=;
	b=fLjKSrCYhQHPMqVQ5YQDjey7tSGkVi9a1YiSlaApunX10A0x48mm5mqEjxfAJ3Fc72JLYX
	v4XS83PPJx7k4CFUuZ7YmTNnnabW+nlivYqtddJD3oZk3KFmbNn6wINyXmUAJDnKcuVU0P
	AKFiDxcwI2mkpewEe4PuAtuiCKtXS6M=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hapOxxC5;
	spf=pass (imf16.hostedemail.com: domain of kmehltretter@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=kmehltretter@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so93545855e9.3
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 11:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795893735; x=1796498535; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JETgnnuy/TYspCBqj3YJA1BqZ7//3+jC5nTRA+HallU=;
        b=hapOxxC5N2un6Y4mo1/Kpr2XTffhyY4xqJ5F3vTuXUVnfkKbI8pe/GKVUVivTkUzlT
         c+9mnV2oOdPbd7k1Ot8lC+4wVNC810JllBJEw9qBZltrVvHK6qDsR6dxlEqIZvOIcmOG
         zRsQHJ+z6UBNhCnLsnmWfqc80YiOCx4k3vQQFH6hy3SM2hBJu9ivfeEEH8ggbSmc28ek
         eUoKx04KQMu/jP3G77co9jkf8L5blYv8ijQ/GNDU+CiTl+PBmNbLsh47oDGeQtFS/JC5
         v98Rs18ObN+oKjBdh+ORmHBFhPKH9rgcP2KFZY1256tQwZpwwg3+rQ3YjkV5W5PqDvhD
         xFQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795893735; x=1796498535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JETgnnuy/TYspCBqj3YJA1BqZ7//3+jC5nTRA+HallU=;
        b=SigvCzkc13MufAiQuCrgyFavdVjca7azJGS+xVr3QXvH4EERfOejVfjNFfmrwNKlEw
         LLcHWHMzBKMxWPcXE0+0+INlIDrDjgs6BdE0Z+7j8G/LAWiZ6Yre3zx95sEgupV1M0uC
         /NLlxq9ptpIfGY09ppDGwWgT8DkFGqlTjdN7gdlkZk1vEWZ3oKZoNXiBiqIUfZ0eqgOs
         EWJxQr/jn/a/jJPV2OzVZ0RoFL1pOgTLk+3H5re1R+NXfRTzXJkWjRerUKJuifkSQwzC
         YTb535/hTMeruJbEfPTnVYeFqPVvpwBWlObqQ4w+uqVQQf0rd6sMChR4JUq6EEFYc7v5
         uNaA==
X-Forwarded-Encrypted: i=1; AL+hErGioUb+rt+n4tC1z+4r5DsepUzry53VRzQmWSp5fTCmkduZqfJMOc+sUaVD9rTZzAa1M6AwpxOSTg==@kvack.org
X-Gm-Message-State: APuU4Z8+/QacqmUGuqYummcNwyoFsl3GXmOxjVrTLO6LwQGW19hFSQQ3
	heDXWfVUBGGYl+/YUzqFlLpNFW4lJfMfxQ9PUJYKIC5rjviecWkmOhqA
X-Gm-Gg: AZFdTZfxL8l4pi4vnxDhlHjQqHRZ/BJP6x3c9N8dmShCxAGe0fcmoFSMNCAC5Q3Krza
	AyD16G7cUY4yiftlpmHiS12tIUJj7za94/WCSzQ2a6Gf9svMuRYOqnvOxuNS0tRDZSq1sjl5/k2
	FnYnsvw3Dh5qMybz13HS4FE64/9DifoKcrG2uKfzZEavk5cdQwWBMusMiHfng4jIzR74BCGPtky
	4vPbg6o10Pk0YLQNAVSjciMxJdTvZAmyHP5iJHFey3Ymn3bIX8d/XKtWiopjJPT1n3D0qaJHmZT
	Y1KUnB3w6a56UTPMHulv41qaIeQfphG0ddqhMLjEwis4n44G+RS2bkUF+mXoi+0CeXiVmarpPkE
	NaCjjKx6VVMMRhnTA2MzDNdr5ggHvD/swNuzab0G/ot130rQ42KQ5EpRcjXqLL0LiDDcBu7IiIQ
	xCZnuOcpxiDW7S3ExYDMSgZRaeuDu1+kEZPsuoONU+7bPUoMbM76aWQUUAnoVu23YxzZAbeI0Im
	6jZ5jdKwUO+ezUqEE66aOyTb+k0V+cQRKbr0PDtQOZ5h1J6uG23gfC/xI29q66djF5LHz2xPl7U
	H4ToCFnAuA2EX5jIcj08SmRtv5UiBECC0Ab791Gc63ObUOEE6Raj79ejkpmw/IIgoeugGyG1xJJ
	OkM7IsJoxzzTWnxkHOgSvGZgJpng4jnzqKss6j2T6XIJE3yzBHFzuw441LWDrUaBwkR6tnnV1W2
	C38SWzJ1lYpX00PEb2VHVHD6n5OUWLuo+L7pL3oQ==
X-Received: by 2002:a05:600c:4f84:b0:4bb:5f3b:25a9 with SMTP id 5b1f17b1804b1-4bb88820f39mr536768845e9.30.1795893734417;
        Sat, 28 Nov 2026 11:22:14 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a9a0-e301-d19e-76f1-f69d-bf77.310.pool.telefonica.de. [2a02:3100:a9a0:e301:d19e:76f1:f69d:bf77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b2c5sm779630445e9.5.2026.11.28.11.22.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 11:22:13 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	peterz@infradead.org,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	paulmck@kernel.org,
	boqun@kernel.org,
	shuah@kernel.org,
	kees@kernel.org,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	oleg@redhat.com,
	bestswngs@gmail.com,
	xmei5@asu.edu,
	xujiakai24@mails.ucas.ac.cn,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Dominik Maier <dmnk@google.com>
Subject: Re: [PATCH 00/17] sched/mmcid: fixes for execve, mode switches and affinity
Date: Sat, 28 Nov 2026 20:22:02 +0100
Message-Id: <20261128192202.93895-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <87bj79s11m.ffs@fw13>
References: <cover.1794932121.git.mathieu.desnoyers@efficios.com> <87bj79s11m.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 4927918000C
X-Stat-Signature: o6esxymzum7a55cfyd3ubo4c3ejcz66j
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795893736-255561
X-HE-Meta: U2FsdGVkX19kIqm8Jao6sSwrkYP3lWXhrYYtqSLidZtxSavmqns1ri0bwvixIHg1ao2anAbaFR67rG8MT8DHg0AMzyKbzwd0y2TfcQ7eDaydX5tqL9tOOv8BjpndMiyQbsd5DfGAEeRxw236tyukPytbMvDi5TYXhWujJLIf/tM5jueRcqMcqDyS3cYg0uEvhXT5Re2qZOo74EaYTAwrgD8q2J+FVG1dJePbqVXGJHLZbCLJzZtTnS5ti0RDnZ5kv6LbA4tLugeeNtO/+Mv1zKnvsIJ/T0vntVL4mmA8Roeg18IfWWoS1Cgyoq575RmZbShfs4VlFrlu+OXT4HPfaQ425lX8iOVWePQmso1L+5aTHUc93f4VQEg3OwGR9nfKBcRfqUuXhaw+CdDrL05hJEV4ZWs6WNvRR7q+pDe5vSEZvPGrmyTMohf8W1tSr39H6/bloRgBQYWti2ZAwvMQDXkUzrjaOUeSY1hDeMYtuMly+F51LcKHRE9Fnnof7R7I+AL3qG1Rts083GI3aUvybmTJB5MeIzoJ865IiyXdRC76QKSSoMTZrU6yh/ek1/7Wwax+QUzzNgV+4m4lGPvFrDgKe+Ob3WsYjcDpp+llA00jgtjdhR72vMocWctXcodK6scwgNffaolboFZ4F0uiT5QAWk9RxGhdbjhO+7SyPkAZi8LhEOg61UCVuZ8JMjCcLw7CyGKqQxcM+7AqASQRS4pbh5mwqAS70RObx8vcA7TPmK+qCoLhJN2tJEkRqVhSp8Z6NXPC2Y73vGIE2NX+nHPSnjDfM3REDV0tXoJ2u9hrf1bnCtmVIRutHA3XgLduvr+2in/dcEOVlX9oEuDJZZJTyVmAXbPt6s7MX+gKQksAhqgA3AUzEIpdXHyR8VdrikKenm4DZQM+ZZsp4aimFhvEMp+s19KExO2DpZTYJmHb4uBLT054Ib9mZWuiqnaw0rsf53zIICyeHGEikaL
 k1B0W1MN
 KpuqezkVLieiQCzzA+xc7Hd6PPEgl0LIoYA153R7GRnivhwJcmJNvTm1L/aSVf3QLNliaG9K9BeSZRk+diywnUJIokM+Spyx/7ImFU/h8w6w7II/gPxvnqH3CN8ECcXTjXUzOsRca513s6qaWxF7ZvdVBiBrjnq7FkaOnG27PG5SLzeYyLFWYAUOTgHdmzvgYyor/CPMBBBNYXCcULFyVlytoZ1A/9F6d+SV8II6r3pU9dlvyYxZwM1r2d8qwLEGZOVVvQl3nRBRCdboZuC52vxizOPyohhfkHLRWnQWmDq92DfcfWhIwiLgqO7X6BYskKZWBU1C9Rz3RdM4G8YJPu7sNSsePsZ2/7K6VxtqLjSUM4gde0qCGs6yh3CD/+bOhpJ54U8wTK2lFmVZM0vucIFVlkI+g5213ECugb/Jhg52v3jWuTQcE+iu6fHDAENSwVdqdQrXyHkfuwixZKHQ6HS+6/Eb328QjLa2eBq85Mg3G11aQq7iWaWwvGFxAq6xnYKnOGdecjyJFJLlTqgtrOPKDTKYL9oREySlJStXi2/3Op11OgpgyKvLKyeQKT/ysd7WPRw81O3BTde/ioM8YaaAWUDx8IDyWaP+tEQOfwdLHKbjfiOPO9KctVypZt3j64u+s4RJFleJ7UBZRWj0MVaJCVmv/l2H+whAID2AsaVJ4Auk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 11:28:05 +0100, Thomas Gleixner wrote:
> +	/*
> +	 * Reactivating MM CID is only required for the success case. The
> +	 * exec()'ing task deactivates MM CID after bprm->point_of_no_return has
> +	 * been set true, so any failure after that point will prevent the task
> +	 * from going back to user space.
> +	 */
>  	sched_mm_cid_after_execve(current);

That doesn't hold under ptrace.

bprm_execve() uses force_fatal_sig(SIGSEGV), so a tracer can suppress the
SIGSEGV with PTRACE_CONT(pid, 0) and let the task return to user space with
mm_cid.active == 0 and mm_cid == MM_CID_UNSET.

I reproduced this on tip/sched/core (arm64 KVM, RT and !RT). A traced
child unregisters its rseq area and calls execve() on a static ELF with
an invalid e_entry, which fails in load_elf_binary() after
begin_new_exec() has already run. 

The tracer catches SIGSEGV, sets PC to the mapped _start, and continues with
signal 0. The child then registers a new rseq area and reads mm_cid:

  baseline (RT and !RT):    rseq_rc=0, mm_cid=0x00000000
  your patch (RT and !RT):  rseq_rc=0, mm_cid=0x80000000

I also ran Mathieu's tests on the same kernels (2 and 4 vCPUs, RT and !RT,
PROVE_LOCKING=y):

- execve_test case 1 (07/17): fails on baseline (0x80000000), passes on
  all four configs with your patch.
- execve_test case 2 (08/17): fails on 2 vCPUs (mm_cid 1 on CPU 1).
- execve_test case 3 (17/17): fails on !RT baseline, skips on all four
  configs with your patch.
- exec_affinity_test case 2 (12/17): still fails on 4 vCPUs.

Thanks,
Karl

