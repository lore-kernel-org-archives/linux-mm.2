Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11C06606A68B
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEtIiTq7
Received: by kanga.kvack.org (Postfix)
	id D5DBE6B05BD; Wed,  2 Dec 2026 16:58:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE9926B05BE; Wed,  2 Dec 2026 16:58:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD6136B05BF; Wed,  2 Dec 2026 16:58:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1A5676B05BD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:58:52 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 849E6A0510
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:58:51 +0000 (UTC)
X-FDA: 85500408462.09.428A29B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id E07E9140007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:58:49 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OEtIiTq7;
	spf=pass (imf23.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796248730;
	b=HzMehH7ffY2zKGVhlbpVvKY0k8YWqKkChz9c6o4WscFPoMAHt7nYmiP6HBux3giDxPR36w
	gJTyjkX+J+f2MohN2W4oQBVfDIpza/aZst59ApvoK1y8Yg9I1mw434eKTli2eTzAGw/6b0
	+g0D8FsYfVMzlyTQ1w8VRCxD62SZQiA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796248730;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fhOiSa9j9J0FfuS/NTUGB3xwKx7FnlGHY2NxgGgfO0c=;
	b=KK4E9h17fjB67tlKaSQGEx3p6aTcOE0uPMnixidH4C0zX7EPmhbqiOGWM/Q6b6U8d56Mhb
	bwlOhTKnq2Xy4Ko2qgTCp6rlAGV0wsOkJOK4Emwrks/wKlgPn3kuenEsDg3JP9UWwPMfr0
	c0f55rpwq1ZZfJ5McJv8Mb5KgvbnEk0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OEtIiTq7;
	spf=pass (imf23.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3C1024101D;
	Wed,  2 Dec 2026 21:58:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2BF21F0089C;
	Wed,  2 Dec 2026 21:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248729;
	bh=fhOiSa9j9J0FfuS/NTUGB3xwKx7FnlGHY2NxgGgfO0c=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=OEtIiTq7z02b34rXOmdjpRILB0iUBMAyF9UPuliRgoaY1O0F0+AbEug29uRGFg2vd
	 NAhSzCWc8e521K4aCZN4EtmdgaFLQWNTYtvfEptaqvY45eAm5OUzi8gnzv/DUu1R24
	 2X8ceMjhpDVA7xnaiSqU969N3kJgPYVBvPYUv3b4yeFLz6kCDQAl43mmeHqS4Zkuzi
	 nF8h8sWfFokW0jL+T3BSmGY9bBrJKSKsN7WA/7OBJdaidj6EeZ8Qnqvc2JLZCWW03v
	 uuSUN3ZBZtsePtn5LpRmh7y6T6K6+Nu1649rNctnL3qreeim7Yl814izWogiS3c2DX
	 8o8XNIroWyp/Q==
Content-Type: multipart/mixed; boundary="===============3413186373310783299=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <1b32a0a4bbe62cb2ff6335450462becf094e1740c78a7a2bbd35fc44c6a7e366@mail.kernel.org>
In-Reply-To: <20261202210415.517651-15-bgardon@google.com>
References: <20261202210415.517651-15-bgardon@google.com>
Subject: Re: [PATCH bpf-next v4 14/17] selftests/bpf: Add negative and verifier tests for BPF OOM kfuncs
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,shuah@kernel.org,linux-kselftest@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 21:58:45 +0000 (UTC)
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: c6chkwdyx6yg9iqbboug4qxndb1m416t
X-Rspamd-Queue-Id: E07E9140007
X-HE-Tag: 1796248729-635523
X-HE-Meta: U2FsdGVkX19SSLBNxKB0Jf/rEAtcGKx7UEhIWq3ymG1mah6hgUEEHMDxdp6fH+rMtHoAx7VwcVV6ccZbyfpmXYMjFqON2KEdf1tUyJLyW+KVISBsCGycqvnsTTq1E1XbVH7Nnue4wy6oZWU1I58yyfA1Xe05N79Mvhzsuum1pdfax80ptxmqWabexZXEc9+aNWX22NFyyGVDThq7+MQjOIxFJRJgWqiaBDy4i4OVcIhxtHhCOACiZ1jWZDlcRC2OSYhOYFeFXjqGMDNOhoSQC2oPT2xo6fx17UoCd+ichpVjERSG/1kyNvV2XUb/pmHKHZ3qarR4hdn0/AdnKfeA20kgZwkmF/VE+jNpGC/E5dbW3uzhgdEt04bIu5Qrv+msuGOBi6LwABVGJfjg41k4kY7+1qo5b47VnjJ8gDRB//xv37IezQQ7zkDNrFLJj0AJ99ibYaFPVnwjFxQhVOIhF8sXAlmhPYz8LZdVTuldAc2PKeipmOde+0mo6vWC/Qh2hFRGzBM+kOLXglcHHCwIgLtbXEBLLTNt9r//vN/pM7iou2uvpEgYyqBhJUOmVBzVXC99UGw9h1IyGaGpxrp2mVBGqCayqGOwY5ymfoDRaR7ZmiYkNH2hSrYN3qz3FuK9OzVIIopcpCM4UWlCDEKCWZDHJ4CXEtivuy/G8ELqPLp8c8CBBz3fj/5yy8pxLtft7zYaiNSjxdBEZ63G1SuJcd4qj01rRxqzPGVEuwbHUuWO1MQb8IswBrtK4XoG2Dxh95/TSSLLyn7ZbHLFVCwtWdxhf2TAX+Ww3/5dYNQ5V+u/06C/DYn+/Q7iuaqPkHikDb93PK17nbMHb+VYHXzwNGfkXk+1W7S/GchTDmXtlyCAQ1wJ/J7AAYYhwt7SKWz/suof+ckgBwCeY0uYLXBbP70yRR3w9w0T4uIVx2wHB84yYwkOMnKChtFYoFLFvBpCG04cMajGI+hshihA6mV
 UYa/y8Iz
 lKiYH4yPyK9xawiCK25hvFvy7BHMNpAfECA8klMZnwiRjygzI9pr543Y3c9iFNp4pDp7eh6H8eS9QAPZiCyNJAICclan/0Ga7x3Jbu/USZF9pWkLsUgTZJDC0nY36r4ZexvD/jy0Hcts6F0NeojWD+W8fQnaE+N5CqlVg2qwRZtux3cR42sxVYP8ZQtCNVgFXv8YSl5XGp0Iv59mmtoyNIaM+Q4cpbdFwS1z8aK00E1z6ANkUedGc9v+WfXVoJNsOMrjgKvKyub+Wuf8nNVeiud3evOz22dv2gM+5EYVK2lWZ4WtQavjOinQ4e9fwjBqSjycySxw5g/FjlKtbuXuWTqz+S2gA0dxEi4OaUK2svEyNRPLTErlA0Jj1QMe4Ka9xQt9Rq0cVgFDDOaIPZz/YMVDvRVCbJmHcaF2RmzbJI1Gt9waT1EsxhzyqcES+woWwjJx10lOeIVEjaXD0l0+YFp19N9f6RprKvkb5u+B/fHe8TdAwSsaSFz9oM2c87stZ4CaxKIJrXZxDPGDJWHlEXX477VxGEBHcreYl9/U47U6q/S+3Z6EapjckKirv5RLD5ZmeFL3STakwrH3GoH0UQmh37D3tqp+mS18ruL6EXB6aRMWjF6EcaoKtnoLhvf+Zh5IagwanOhnl9GtlAMVDqM++9yIXd6cO56LHzYnBG8hR7zX8JfCFyN2j3tKY/2bb7fU4B9Fi9deXm4LznvCQQ7PTwg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3413186373310783299==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Add negative and verifier tests for BPF OOM kfuncs

TL;DR: Test issue: the global proactive-kill selftest may SIGKILL unrelated
host tasks or whole cgroups (test_progs included) outside the root pid
namespace or with memory.oom.group set; the worker also isn't put in a test
cgroup.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c b/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c
> new file mode 100644
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c

[ ... ]

> +void serial_test_oom_kfunc_neg(void)
> +{

[ ... ]

> +	memory_holder_init(&worker);

[ ... ]

> +	/* Global proactive kill (origin__nullable == NULL) must succeed */
> +	args.cgroup_id = 0;
> +	args.pid = worker.pid;
> +	args.flags = 0;
> +	args.wait_on_oom_lock = 1;
> +	if (!ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_global") ||
> +	    !ASSERT_OK((int)topts.retval, "global_retval"))
> +		goto cleanup;
> +
> +	ASSERT_EQ(waitpid(worker.pid, &status, 0), worker.pid, "waitpid_global");

Can this global kill hit processes other than the worker?

With origin == NULL, bpf_oom_proactive_kill() skips the
mem_cgroup_task_in_hierarchy() check, so only the pid lookup and the
bpf_oom_kill_process() checks guard the victim.

proactive_kill_prog() resolves the victim with bpf_task_from_pid(), which
uses find_task_by_pid_ns(pid, &init_pid_ns).  worker.pid is the value
fork() returned in test_progs' own pid namespace.  If test_progs runs in a
non-root pid namespace, such as a privileged container, whichever host
task has that pid number gets SIGKILL and the call returns 0.  The real
worker is never signalled, so waitpid(worker.pid, ...) blocks until the
watchdog fires.

The worker is also never moved into a test cgroup, unlike test_oom.c,
test_oomd.c, test_psi.c and test_oom_proactive_kill.c, which call
setup_cgroup_environment().  It stays in test_progs' memory cgroup.  With
oc->memcg == NULL, oom_kill_process() calls mem_cgroup_get_oom_group(victim,
NULL), which walks up to the root:

    for (; memcg; memcg = parent_mem_cgroup(memcg)) {
        if (READ_ONCE(memcg->oom_group))
            oom_group = memcg;

        if (memcg == oom_domain)
            break;
    }

and then mem_cgroup_scan_tasks(oom_group, oom_kill_memcg_member, ...) sends
SIGKILL to every task in that group.  If any non-root ancestor of
test_progs' cgroup has memory.oom.group=1, for example a systemd unit with
OOMPolicy=kill, would this kill test_progs and every other process in that
cgroup?

In the usual vmtest setup (root cgroup, root pid namespace) neither case
occurs.

Would it make sense to place the worker in a cgroup created with
setup_cgroup_environment()/create_and_get_cgroup() as the sibling test
does, and either skip the global case when not in the root pid namespace,
or have the BPF program check that the task it found is the caller's child
(or use bpf_task_from_vpid())?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46974333971
--===============3413186373310783299==--

