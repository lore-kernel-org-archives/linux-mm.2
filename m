Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FB54606A334
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rn5Lsjsv
Received: by kanga.kvack.org (Postfix)
	id 094A96B05B7; Thu,  3 Dec 2026 15:18:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 06C526B05BD; Thu,  3 Dec 2026 15:18:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC4D56B05BE; Thu,  3 Dec 2026 15:18:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 616966B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:18:17 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 26F441C1461
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:18:16 +0000 (UTC)
X-FDA: 85503783792.27.BAF27E1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 7D36816000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:18:14 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rn5Lsjsv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sergeh@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sergeh@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796329094;
	b=XjmlO405ICuOtL++w2BTF8Bf8Wde9giwsRNkZnwc3GfvMQGEUpMWfwZqRyFsq79ygUMrrW
	BJdUmpBqKrtk/Dlll5tcExLS+ERrZM/IcUETNl8RHbxj22Vhclx65XAf5fwPQP57y8a3he
	/2IktrsDWSUO87aS4Dfg+Qtg+HrzJfc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796329094;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kHdOQZVz+Sb2H9f0nXCzcJKBpEy3BFShG64+qEjGuAU=;
	b=XqwFQbgg4kx5NdTT1BY9WEcWlX0rNL/anB+TFD7aZrs2H1Qtyq6/lt0AcRjBG4QWdOvg8x
	kR8ZmqPojARbwPEsGB7B086SBu20AUfOplnTWCgms4Um/MLwP9OJQZcpxHS0WZv/4SruTG
	AuwlCVNW0m7Hvl84i8dfmp//M4hIw+s=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rn5Lsjsv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sergeh@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sergeh@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AF2544355A;
	Thu,  3 Dec 2026 20:18:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 507631F000C2;
	Thu,  3 Dec 2026 20:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796329093;
	bh=kHdOQZVz+Sb2H9f0nXCzcJKBpEy3BFShG64+qEjGuAU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Rn5LsjsvuzNVZ8RR+wJW/fdHxM/+V+eSknHQC2kS4lOJ/Q4QK3Lr+mLzbMoE7IZ7v
	 IrYHIYBFMMYVJkNL8eFjIQdW0YMU5o3pZWbdx+g6yFLty84wbsF+aIQJBZHZ5KOkyk
	 tKxEl8hrpt6xaJ2z12/Qoew0labz2ypON88VbmvbMngkYmzjLjuOMkcs9WGTz9TqH4
	 WHzAFl+JYKI4ulyai5JO08rF1oYJGgBbWRak1oTLb5QEHd0mG0fXTFw1xlASsr6Tgn
	 XJUDtZP7zDH2kbVN8+me0urolnpq/oy6IcU3rEHRw5cOcJ7HV2fixYySEqDmijZWZY
	 Z/BPK6y62x8+A==
Date: Thu, 3 Dec 2026 14:18:09 -0600
From: "Serge Hallyn (AMD)" <sergeh@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Jann Horn <jannh@google.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org,
	selinux@vger.kernel.org, Kees Cook <kees@kernel.org>,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH RFC 01/19] proc: copy namespace link after dropping
 exec_update_lock
Message-ID: <axHOgQJTg7DwhmjU@shallyn-amd>
References: <20261124-work-exec-update_lock-v1-0-e489035395b8@kernel.org>
 <20261124-work-exec-update_lock-v1-1-e489035395b8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-work-exec-update_lock-v1-1-e489035395b8@kernel.org>
X-Rspamd-Server: rspam04
X-Rspamd-Queue-Id: 7D36816000D
X-Stat-Signature: uhc9kysgcow5m89resipnb4ekkxuqrhu
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796329094-999677
X-HE-Meta: U2FsdGVkX1+s/ujLfqo2ntciSZd825GO5jkS09UeaaCJWOQBJfPifdT3tK7EJrcDcji1M703I+GtEV2JqSXSRVNXUx3Px01xtTdbSIORX2QYgugbvh4N9eGbKA3oDPjWcNqWbDcpvsm7CRwBNae1Sdw5ZQnbOmmz81P/z9+GPmWGtca7Vbul3fdcXzdQ71tc9ZZo2oOA387WwZSIyYjy5Z8vLjrhh8ODbP6b3brX/l1XCaCjGgf8T4E3vwhg76mqw9p5x4JXNZ4emSejge6wbbLhXirhAKVwSxsSAiIBS7Q8wfiQzuQdwPCYa2jh5iGXytBJVWonBnsBNasfgMktnJIBjv3YR/yDbazDe+vsjlli0IQzoH2tDrUA7o+NraQ5VWDGIMgI8+q2IUiNukYBU0Xv6qbC50DLVT0YRTQlAHUpekxL4a9SNRG/aUo8xuR1RfuonsWHqFHkFJt8belBZABep+Uz9qkjuNemUw6ULynJcBRbr3rqJ1O9B81tClrmVc0xQd/2gQR2sp5sSrqamBmxbYjOwXrrTqWn5QSarkqsKQSJosuIDUJdRXxjh8fJ1JSDH2k4zLykyMXfgpCJzdoIRrSxARcXwU7pVEddmv7aTvTujhAQaQUV6MdTla3FRQ59e7Nn7HZmlLkCIKYNVi1+lDLfb2G0OmQuWC5c26Q3B6ow1lQ9qbAdiPX34TxZib4cZezcqm37mcpJl2aa30+x9v5riYKRhaKvvb7xGGNvhltblBXBduQOWNuTkhOXxbeRnapqcEv8aCha9Oe+sFy0t375QsqCdaNEiP9OAVDr7g6/6TEVyUQM8cwybQjZShq+f9KF1/U20tVf7l3eWgt2PeCe64iU1CVBQAu1AAyn6dO96SDkQuaexxbcWfy8kg15+6dGLU6HDsCKsu8U42Ol4Po+ZI3imGet0/oB9anEK3PD7GxbKn6xcsBHC93tMLqbjpLmWy1xx5fZcAK
 NuZf2T2o
 pDANfH9TDE4Sr+sBWZ/wpsf3UklTE6t2JXK9Pp+16f8qfhgQrPsxuLXHWMKMUk69WY1ZW3O7tW5+e9ct8Ri93FJeOQXeNet5P4YjKcgXQXM1gbMabxaHzcVNi2PVb0yPRhZJopxSzeuOPiIOnBPYUMD1tMHilIt+sXYIRKP1j2Q8giFOmeCOM7qXZzEzv8HeQG4Y6TityChdplBxqMwyhyTt3vma003SsbzkIK30rGIUuF2+THjcnHxY9tbP3KUDubzxLxIYegPmZIWwWGH+FRqLzmaOdrNpoat/rpkK28sPQNadL+xipdwqMJ/EdPdlz7mNY4DZ/mGvatvi0FybbvHroUZSbjFixafKPi4yrHCZWUDrAgRAemsfwCQInZk3DNdgFdPquuklsRTliLv+/czLGMYY6YsLvLT2J7GQ5ytj5xKdLxumHwDG9sLCpn3MiHVapWnZfGm2zJr1VgvtuqIozOKrnNvfPDw/SeCFEBXBFM3vkgWYp7YDxIO2DMBsr8B1Flu1ASgzoiwHD9UoCqlwRBHAUQ4h7Oh8sI8pbP51ZaEE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 11:58:24PM +0100, Christian Brauner wrote:
> proc_ns_readlink() copies the name of the namespace to userspace under
> exec_update_lock. If that faults the lock is held for as long as the
> fault takes. With a buffer in a mapping of a file on a FUSE filesystem
> or in a range registered with userfaultfd it's the caller who decides
> how long that is:
> 
>   locks held by ns-reader/230:
>    #0: (&sig->exec_update_lock){++++}-{4:4}, at: proc_ns_readlink+0x180/0x340
> 
> In the meantime an exec of the task waits for exec_update_lock past the
> point of no return. And everyone else who needs the exec_update_lock of
> the task queues up behind the exec. So a read of /proc/<pid>/stat hangs
> as well:
> 
>   task:exec-task       state:D pid:229
>   Call Trace:
>    __schedule+0x1691/0x4b00
>    schedule+0xe0/0x2e0
>    schedule_preempt_disabled+0x11/0x20
>    rwsem_down_write_slowpath+0x472/0x1820
>    down_write_killable+0x1ba/0x240
>    begin_new_exec+0xa4b/0x2df0
>    load_elf_binary+0x340/0x4af0
>    bprm_execve+0x772/0x1400
>    do_execveat_common.isra.0+0x3d9/0x540
>    __x64_sys_execve+0x8c/0xc0
>    do_syscall_64+0x110/0x600
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
>   task:stat-reader     state:D pid:231
>   Call Trace:
>    __schedule+0x1691/0x4b00
>    schedule+0xe0/0x2e0
>    schedule_preempt_disabled+0x11/0x20
>    rwsem_down_read_slowpath+0x5cc/0x10c0
>    down_read_killable+0xf1/0x5f0
>    do_task_stat+0x13b/0x2870
>    proc_single_show+0x110/0x1d0
>    seq_read_iter+0x2e4/0x1280
>    seq_read+0x29b/0x550
>    vfs_read+0x171/0xb20
>    ksys_read+0x111/0x250
>    do_syscall_64+0x110/0x600
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
> All it takes is being allowed to read the namespace links of the task.
> 
> The name is formatted into a buffer on the stack anyway. So drop the
> lock before it's copied out.
> 
> Fixes: 6650527444da ("proc: protect ptrace_may_access() with exec_update_lock (part 1)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>

> ---
>  fs/proc/namespaces.c | 7 +++----
>  1 file changed, 3 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/proc/namespaces.c b/fs/proc/namespaces.c
> index ea6ec61a0430b..4c91ccbed21ef 100644
> --- a/fs/proc/namespaces.c
> +++ b/fs/proc/namespaces.c
> @@ -92,12 +92,11 @@ static int proc_ns_readlink(struct dentry *dentry, char __user *buffer, int bufl
>  		goto out_put_task;
>  
>  	res = -EACCES;
> -	if (ptrace_may_access(task, PTRACE_MODE_READ_FSCREDS)) {
> +	if (ptrace_may_access(task, PTRACE_MODE_READ_FSCREDS))
>  		res = ns_get_name(name, sizeof(name), task, ns_ops);
> -		if (res >= 0)
> -			res = readlink_copy(buffer, buflen, name, strlen(name));
> -	}
>  	up_read(&task->signal->exec_update_lock);
> +	if (res >= 0)
> +		res = readlink_copy(buffer, buflen, name, strlen(name));
>  out_put_task:
>  	put_task_struct(task);
>  	return res;
> 
> -- 
> 2.53.0
> 

