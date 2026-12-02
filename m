Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9578606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0GpIMxy
Received: by kanga.kvack.org (Postfix)
	id F0B0A6B05B1; Wed,  2 Dec 2026 16:58:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E95206B05BB; Wed,  2 Dec 2026 16:58:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D837B6B05BC; Wed,  2 Dec 2026 16:58:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 690E66B05B1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:58:41 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AE70D14050C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:58:40 +0000 (UTC)
X-FDA: 85500408000.29.6EF9A2D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 1980FC0009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:58:38 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X0GpIMxy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796248719;
	b=gRkhtqSrz1LhUhLTFwzayStqjsmVS3v8qoNhib0DmxuKmeKXlekl8g26vQscRksWnuP41v
	UBIjIEEG8tdjnherFyXnKTMrAAboensyxpvMRx6jbb8H5TXZMpcUHcHh0XqXBR6yEo0mrR
	0XUEhK6cT0Y+xKZilYbdjo8JaDLzxfs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796248719;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=byRBZwvz5fC+gJRBk1tzfEKk5MpTkwqM7UOlKCXmgZY=;
	b=SEG8kkSlAb8GuXXjr4DBX47iao08b7L7qopEu8YVw1jJg0IGsDYCkPCG+9EaEPGToemwjn
	YHfG7q3YzPoD+tHpSrTFjwKC/vCzEDDIf4zU054xK0vsYPxxvf7PwWCOQfpOvPi9HbVuLN
	qJlYyCzlbafI9zukLih5Ie26wsMUV1k=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X0GpIMxy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5ABB341B44;
	Wed,  2 Dec 2026 21:58:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91A7B1F00A18;
	Wed,  2 Dec 2026 21:58:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248717;
	bh=byRBZwvz5fC+gJRBk1tzfEKk5MpTkwqM7UOlKCXmgZY=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=X0GpIMxyeqBub3+e3uf+zSRG0V+8P+IiJPGO07b7wP/RJginjjPiGEi7uF0ljlIOY
	 4EBC7/khzdOc9KuO8ZEYJxkaolurfGnatC5JxaMGdpiI7LmMS3ua4gk1O7MV6WaACq
	 tY57BH7cGxidBFk4t3BkVIGVN1DnmkIfTBxjPg9IXLjyhHT1W76BKu8ZWUS1LhTqvo
	 WDr7bCQTp1nlRvRz+NaZDW0E7bB6FiZVCn67Ujd8GkIVbPncIStJHcirQNy7BgjLl7
	 tuKurTKjp/fnjgmncHF+5OQP9r3c+6byPpqZbWobOUsUGDkW06p3Oq+AvItVKxG+iw
	 fzLL8ikwvQdgQ==
Content-Type: multipart/mixed; boundary="===============2298378233508756346=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <827f58df06295c61fa047bba622f9b1b7fc9874d181bb5ff45cd4516c350760c@mail.kernel.org>
In-Reply-To: <20261202210415.517651-12-bgardon@google.com>
References: <20261202210415.517651-12-bgardon@google.com>
Subject: Re: [PATCH bpf-next v4 11/17] selftests/bpf: Add systemd-oomd style OOM policy test
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,shuah@kernel.org,linux-kselftest@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 21:58:34 +0000 (UTC)
X-Stat-Signature: ygkcwahm9wobskb6kdai6tz8m9b9ji19
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1980FC0009
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796248718-970938
X-HE-Meta: U2FsdGVkX1+crupcWbsAizksekIY/S2ZVHfpEIKNxooCM7cvzRt4Xb0Jqojq5mCbUKlXiHER6XiPC3v+o3JVEwNuGrB4u58ys4c65Kuvwg/6zXOlihGkZlS/sOPu7zBhRqytmq8YvXm+XOMi2fg70TDWmM0XfOfmeKDKtjJqHK48e6TdxL1zFjXbzctzFB8GBd3SN7ZQkB4D37C295kwnuMaJcb9POc2AEMR7zF4XNoK4+Lgrw1NFh38Ty+FKW+B3qYDlKBq1+NVWvqrO8eJO5xwVH1VYzMBz3YzKh1xyXLkhA8yAJs1MJSOTlwTvwpyYL/mDoh0ndQvUCzyGzON11FirXG2h7mk8ui8xOoa6C3vLLIZMpT2g+TNAjMv0vMp1Kx6+hdWC7Ub4oKe26DAi3EPODv63nluytjRNw7KOfDw4zA1drliK8HTggoRdNUd6AcKDK6xLK6Ih9caGp0uu07uIBtHnRY51vHOe0yehu3maaGQF6KYAfyEKGcBu1RbGteLj4N/dJje3wpA56HYJQVNjs9AzhXf+IfBCFbgRHr6OqvN+DGX+fGotV0k75seXq2Dz81JPh0EfvxX7yPC3cLA5Cb1mlrGKPvVDgm8UH6cQfBDfy8XQZj2cX/yKdiqgNKav2ZX1famNIL1YWQE7uhHCrCwSFcyxV4MtLQWunFOOQiXAtVIhwmnPDZZSqrmbVXaG+q+L7lpKC7nOHJ0xXo9lihcLu5VtqoenxykSN2h183Hqdt/dNoLBtSjZ8CxVlGE6+EHoGI5pl4bXsc0wZgO67Q2R0rP8epowdKlzb4+5LVW8jOk691c6Lx/Vz8GN8TpDsCo6/oMb5zZMeq/cgDhm3H1pyI1YVOhNi/VmCywX7VFs9aMW6QNyNzGCCzqjDVGfH5uCUVO7DamOojIBArSyU4ceTYw1H8heHt9LWH3OAFBoXd+hriIUFjv0hlVH8EtSo6ZOhsb9jlKCmg
 kFZNQxjt
 sNE9YXs//a2+sA2Wi6pSQRXi+hhPWHc/EqVrrS+O+/j4rTCyiRMKnNt/caDbYJOBXEAuVVnhFHnb7168TyFT6ydwXhGTgSzvTz1CcFs3o4npiU1mFVFIzYLxb7akAuZzEmg8DaDYC8BAzJp8SpHsjHla5CyOBbpzvUdRSi4bmr8FCo4/nQ/nQAPrNGde0VDU1b7KiqKrF5siahYkv++iK2M46TkrDtafMAaxxp7z6gZ0k7AFxcWdL0V/Vcn9j6tfv817m5fmSrdlotqCtAaZjNxG71OAPofltAQhnZdyOxpep7BOUnDLAxug5+U8HIWhXQfZz/D516hnNu9kw1hiOfOEhEXc61Dg0gsjLQepeE+RklRF2YSXPkNT3ADBfMRRJU3MhykWNhUsnN5amBdY+tLFkfjMRJJo9eBPg9cwSqSMfWl/zdTT201GwZLHqAH/LyBMWeBbzP6ldLVG38AsRrN96zs9KbfL73f3xYGJCNmY3FhGRQcOMx4RyhBO3bdpNw5jVQ2Q9gloTX8j2Muiz0F5iTic+MmwaQZhDdRRhq6fYQ7oCqGIiDlq0S49FJo2/5ot5HO1RT6bCju7cJ/FJWu6TipA3Z/me/+RABYsdvmsoK7r3aO59Rk2+mwjG/M9W6CuPjYj9jWKR7RpI72YWF9WG6D5kXfuT6qNBOdoLxZIEGY+RAXCRTk10qzqzG5NuOGzz3a4hJwsCY/PxFQ5nRtKNXg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2298378233508756346==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Add systemd-oomd style OOM policy test

TL;DR: Nits only in the selftest: setup code duplicated from test_oom.c, a
redundant task acquire/release, a misnamed cleanup function, and unused
decision fields such as swap usage.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd.c b/tools/testing/selftests/bpf/prog_tests/test_oomd.c
> new file mode 100644
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oomd.c

[ ... ]

> +static void reset_cgroups(void)
> +{
> +	int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
> +		cgroups[i].fd = -1;
> +		cgroups[i].id = 0;
> +		memory_holder_init(&cgroups[i].worker);
> +	}
> +}
> +
> +static void cleanup_cgroups(void)
> +{
> +	int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
> +		memory_holder_cleanup(&cgroups[i].worker);
> +		if (cgroups[i].fd >= 0) {
> +			close(cgroups[i].fd);
> +			cgroups[i].fd = -1;
> +		}
> +	}
> +}
> +
> +static int setup_environment(void)
> +{

[ ... ]

This isn't a bug, but reset_cgroups(), cleanup_cgroups() and
setup_environment() look almost identical to reset_cgroups(),
cleanup_workers() and setup_environment() in prog_tests/test_oom.c.

The differences appear to be the new cgroups[i].id field with its
get_cgroup_id() call, the rename of cleanup_workers(), and "worker" changed
to "task" in a few assertion strings.  The trigger/waitpid/WIFSIGNALED
sequence in run_and_wait_for_oom() and the attach sequence in
serial_test_oomd() also repeat serial_test_oom().

Could the table-driven cgroup and worker setup go into memory_holder.h, or
a sibling helper, so both OOM tests share one copy?

Also, cleanup_cgroups() kills the workers and closes the fds but removes
no cgroups, which is left to cleanup_cgroup_environment().  Is the name
accurate?

> diff --git a/tools/testing/selftests/bpf/progs/test_oomd.c b/tools/testing/selftests/bpf/progs/test_oomd.c
> new file mode 100644
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/test_oomd.c

[ ... ]

> +static int oomd_kill_task(struct oom_control *oc, struct task_struct *task,
> +			  struct oomd_decision *decision)
> +{
> +	struct task_struct *t;
> +	int ret;
> +
> +	t = bpf_task_acquire(task);
> +	if (!t)
> +		return 0;

[ ... ]

> +	if (!victim)
> +		return 0;
> +
> +	{
> +		int ret = oomd_kill_task(oc, victim, decision);
> +
> +		bpf_task_release(victim);
> +		return ret;
> +	}
> +}

This isn't a bug, but oomd_kill_memcg() already holds a reference on victim
from bpf_task_acquire(), and oomd_kill_task() is its only caller.  Is the
extra bpf_task_acquire()/bpf_task_release() pair in oomd_kill_task()
needed?

Could the bare block around "int ret" in oomd_kill_memcg() become a plain
local declared at the top of the function, like the neighbouring functions
do?

[ ... ]

> +		usage = bpf_mem_cgroup_usage(memcg);
> +		pgscan = memcg_pgscan(memcg);
> +		delta = oomd_pgscan_delta(policy, pgscan);
> +		swap_usage = bpf_mem_cgroup_page_state(memcg, swap_item);
> +
> +		if (decision)
> +			decision->scanned_candidates++;

[ ... ]

> +			if (decision) {
> +				decision->victim_cgid = cgid;
> +				decision->victim_usage = usage;
> +				decision->victim_pgscan = pgscan;
> +				decision->victim_pgscan_delta = delta;
> +				decision->victim_swap_usage = swap_usage;
> +			}

This isn't a bug, but is the swap usage read (and the victim_swap_usage
field) needed for this test?

swap_usage plays no part in ranking and is only copied into
decision->victim_swap_usage.  The test also sets memory.swap.max to 0 on
/oomd_test, so the value is always zero, and prog_tests/test_oomd.c never
reads it.

The same seems to apply to root_cgid, victim_usage, victim_pgscan and
victim_pgscan_delta in struct oomd_decision, since run_and_wait_for_oom()
checks only victim_cgid, killed_pid, scanned_candidates, skipped_omit,
skipped_unkillable and kill_ret.  Could these be dropped, or asserted on?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46974333971
--===============2298378233508756346==--

