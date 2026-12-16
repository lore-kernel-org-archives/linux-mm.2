Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5EE74606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 04:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fi3rr0nd
Received: by kanga.kvack.org (Postfix)
	id 7118C6B05B5; Tue, 15 Dec 2026 23:28:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E8716B05B6; Tue, 15 Dec 2026 23:28:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 624F66B05B7; Tue, 15 Dec 2026 23:28:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3C9936B05B5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:28:04 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C32F41208AA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:28:03 +0000 (UTC)
X-FDA: 85548563646.22.AAC0014
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 323801C0017
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:28:02 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fi3rr0nd;
	spf=pass (imf18.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797395282;
	b=2BdNjerDTae7xDiGR/mWue+WRJFoOfP5H2DpzRuzLc0n9NA9Pe3khqhoJr/P4aTY0MM8xj
	6HKttguZ1QeEaiEVGhupDRdg5Ho6eIj0mgjk3XIsS6CuovBtmeV5Wg0KBr3IeOhToetHCo
	F+FvhC950MySGj9uJc7pyUENsUi45V0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797395282;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5M6hDJmhjfAcKvomAfTVd12AYbedCfqPE0ZOj0bz5Z8=;
	b=QnM0TcVMJjIXEH8b/114MY2POkcpVc+yKWllVKZZfWBDKpL8WcIKW/GSg3X+RKfSRXY0lN
	pAsCHVbjrGaa7I1zZ6evVYnFJYfKwwEmKVY8W37QOSKP6sE3ZwYWIWM5VMk4WGksjaUPHU
	DUBQwQfZwEeFuZdv2h8MLgD7qR2JpSY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fi3rr0nd;
	spf=pass (imf18.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9F9D460621;
	Wed, 16 Dec 2026 04:28:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7BBB1F00936;
	Wed, 16 Dec 2026 04:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395281;
	bh=5M6hDJmhjfAcKvomAfTVd12AYbedCfqPE0ZOj0bz5Z8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Fi3rr0ndFXatbpvVGgLcbinZM7kIulet+coMDYdWqSXf6ijx9GJAuKy0SI+BHgII+
	 Z7XuQXMdzqvbbvHxpFWSfCJp9PaniSqJOFi84uoXe6vFuqh0znGDlwEG4f/YoQ228V
	 jSvZUF6FkdIkPQUBi7vFrCi5VB4qlaF7XFLGkSqkjC1XtWZhSe4Uv1kRnPud2cRuKk
	 BAW88kUWfXkfolh1w1RJbaMPorN5JaJ5JBhB8IjN6EgyA10/H9pOB2s1MPwYtaDuhL
	 73ojSmIopja1cwMS4XD3oOoAULrbOoDYL2T6aG8lH7+ac/F1UGwOXc1hP8yj+3iaND
	 4Z6/UHjzeXrCQ==
Content-Type: multipart/mixed; boundary="===============5806181763994620647=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <c1a3d948f48c2ec42be7d6660a154da9360b47d5ae63367659974878e086468a@mail.kernel.org>
In-Reply-To: <20261216034126.786115-5-jp.kobryn@linux.dev>
References: <20261216034126.786115-5-jp.kobryn@linux.dev>
Subject: Re: [PATCH bpf-next v2 4/4] selftests/bpf: Test uprobes and fork() with busy mmap_lock
From: bot+bpf-ci@kernel.org
To: jp.kobryn@linux.dev,bpf@vger.kernel.org,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,oleg@redhat.com,peterz@infradead.org,ljs@kernel.org,jannh@google.com
Cc: alexei.starovoitov@gmail.com,eddyz87@gmail.com,memxor@gmail.com,mhiramat@kernel.org,jolsa@kernel.org,akpm@linux-foundation.org,liam@infradead.org,surenb@google.com,david@kernel.org,vbabka@kernel.org,hughd@google.com,kees@kernel.org,mingo@redhat.com,tglx@kernel.org,x86@kernel.org,gourry@gourry.net,martin.kelly@crowdstrike.com,andrey.grodzovsky@crowdstrike.com,linux-open-source@crowdstrike.com,linux-trace-kernel@vger.kernel.org,linux-mm@kvack.org,linux-perf-users@vger.kernel.org,linux-kernel@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 16 Dec 2026 04:27:57 +0000 (UTC)
X-Rspam-User:
X-Rspamd-Queue-Id: 323801C0017
X-Rspamd-Server: rspam03
X-Stat-Signature: w8bga3q74p9eojfsqmujezgr8tzsuqhz
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797395282-618239
X-HE-Meta: U2FsdGVkX1/szR/rGxCPk5E1O2HsB0TUfaTigFUUM/xkpOFXVCwbMHFxvpbS+J6SVCrKjmRVMTglFTsbzO4ajr86J/uXE5n8PhKhZJB99N9eJLJ5KK2GwDHeNNvnXCDFYpJjWPr1PKZzCSWhf0x6UyTtqkA9i91nfnBgCRkVJn0xCy5WZWGUXXk3JmGuwK+wD1gOig1lHY/sATestiKKX7caZU5xjUROKr4IL3A+n5spor+E2/z4zWjKMQpYAUeOveo2HaClf1iMA4uiI9yGw2cqWWtM5OXJo/lnw7qJ8ZGo8CC8Q45T82VBFno9pjZPVYgs9OcleXBjnd+Q0FzGsBKpD8yUbYVk9TU+CMYJoQwI6mIdN3ibdDli9cBVjJBeokZTy6j8cNL+p89djAb60GUce77+H9iczCTQ2NqTYb1pKTIGjFll2SvjizfjwIqvSMGMMAKrdEfDgKC20w2MIxnvxS/tdOxIX1bFdZxUTE6kQW6CngdO5zwH2ORkulzEUoEz1mUGVz++mrFzVkXDxXHzCe87bUfdpkcYSlZMEL5RARFUf+kpkXdjJq9XRxR65bu+0BR5qBnez7tKgyqRUdzM3V0ByHGOP4hhQkkjx4ov4xhxmRr6MnM+HAq3vZ+0TbzerAES8/8vT3GrW0+ha4EPfXSxZHf0ND9CsDxN2zT+IpDOIyBkbqSKappv4b9KvHDAj1LV3CHQ6p+boScy6UvHNTg8/r6QWVMCmR8NxGLmMCil2eaIj5D/im7Kr8tXm4vhZ1IfhO3BkXucgUtv7NEMxWzkIDtALF0o7yYFgc9Cku/xaR0lzm/CLoiPSevT2DLXhX9XxK3XXmy8y7LOFCbz/blN2DT+1fso2B/s2wGvVD80WWglzHz+aH8x2gh/QZFZKBFBZUsIJZWMneHIWv/HWtNF6UTE581DObkblGDmJX0fyv787pitahD7vRV6NeUqwoIRj+TBnKIxYCs
 r3hmzc2y
 W50SA1Pf1Pkp7/MbBzAYBeQqwT94SN4GY1JOvHyaDgawIKa+Nu8+m6p/np5kQw2nbXkTImdrD2sJ+jFoPvB3MCCnEUg/JuKL9iRmfqb0mH5l9KDCjCDjT3jBak3KBkcqtYqKRsPkWrCk4uKuuOrfLwHkguXN3xNd30iMo5BZAuvtfsOG/XRnhR0g8Fv6gzoBLQ5xBYkGyj1bJAG76LaJHzgiqffZ7C+/2DDzYns2sIlHZI7n+nlKTGuCdq5xp/X08adc9906B3NcxLexW0GiENUe7txPBrpDNctU6zd44DC7vKtsqlc5oXH7xlzPf1h12cdw+mkpqx8K8LrOZEovSYRfli9/oJE8QYfz/UKCeklulFjb9R4UF9WIG42IqIG2x9WGgh6CM9heQGLzzquFlnfqCWeptr2f/zgmnxDQxjyK3FSdBmRHvi+UCvHUDeAtltOnFLeDVHv77Fuqqmf7vVHuiEVD6sKQMp9L2XAeG0XIoVFFXUDK+jPErS+zL/3JqiWkx4Tf5nbt1I1hxCXFcCo6wUJAqcVz4SYY/N4mJZCkCm6RN+g+AyO/+ZpBYc3H+JQuUlWcqaIY6cWQafbK4rEuOvgayG9MQ38lEqFGdz8oeW7vW7/LwuIrgM8OLncu+E6jKO6cVnwBUALisXSHylvZwMFBw86lvrpkhC+9RvaqauCOpLgpJ30wMdLSoIm6ff4AklRD+QDufuWn+6GDXYiDl0G3TunFl2xkO5FrLenzBJDGonvzzbdO3XPK6uMSxZQRr/nq29hwPo0E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5806181763994620647==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Test uprobes and fork() with busy mmap_lock

TL;DR: Test issue: the fork_inherit subtest may deadlock, freezing fork()
system-wide, on kernels without the dup_mmap_sem fix, and rarely on fixed
ones, instead of failing cleanly.

> diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c b/tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c
> new file mode 100644
> index 000000000000..b82f80d17e99
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c

[ ... ]

> +static void test_fork_inherit(struct uprobe_busy_mm *skel)
> +{

[ ... ]

> +	detacher = fork();
> +	if (detacher == 0) {
> +		struct uffd_msg msg;
> +
> +		struct pollfd pfd = {
> +			.fd = uffd,
> +			.events = POLLIN
> +		};
> +
> +		/* Wait for fork() to stop at UFFD_EVENT_FORK. */
> +		poll(&pfd, 1, TIMEOUT_NS / 1000000);
> +		bpf_link__destroy(link);
> +		/* Resume fork(). */
> +		_exit(read(uffd, &msg, sizeof(msg)) != sizeof(msg));
> +	}

[ ... ]

> +	child = fork();
> +	if (child == 0) {
> +		uprobe_busy_mm_func();
> +		_exit(0);
> +	}

On a kernel that does not have 2df4875c5ca8 ("uprobes: Replace
dup_mmap_sem with per-file synchronization"), for example an older kernel
or one with that commit reverted, can this subtest deadlock instead of
failing?

The parent's fork() runs dup_mm(), which takes percpu_down_read(&dup_mmap_sem)
via uprobe_start_dup_mmap().  Before the old dup_mm() reaches
uprobe_end_dup_mmap(), dup_mmap() ends in dup_userfaultfd_complete(), which
sleeps in userfaultfd_event_wait_completion() until the UFFD_EVENT_FORK
message is read.

Only the detacher reads it, and it first calls bpf_link__destroy(link):

bpf_link__destroy()
  bpf_uprobe_multi_link_release()
    uprobe_unregister_nosync()
      register_for_each_vma()
        percpu_down_write(&dup_mmap_sem)

That waits uninterruptibly for the parent's read hold, so the
read(uffd, &msg, sizeof(msg)) that would resume fork() is never reached.

The pending writer also blocks every later fork() on the machine in
percpu_down_read().  The test_progs watchdog sends SIGSEGV to the main
thread on WD_KILL, but main() installs crash_handler for SIGSEGV, and the
TASK_KILLABLE wait in userfaultfd_event_wait_completion() is not woken.
The run hangs until something sends SIGKILL to test_progs.

The same structure can also hang on a fixed kernel in an unlikely case.
If the detacher's poll() times out before the fork event is queued, its
read() returns EAGAIN and it exits.  The parent's uffd keeps the context
alive, so the later fork() waits forever.

The fork_not_blocked and attach_not_blocked subtests fail cleanly when the
behaviour is wrong.  Should fork_inherit also resume fork() regardless of
what the detach does?  For example, the detacher could run
bpf_link__destroy() in a thread and read the uffd message after a bounded
wait, so that an unfixed kernel gives a failed assertion rather than a
system-wide fork() freeze.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49714871859
--===============5806181763994620647==--

