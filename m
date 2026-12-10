Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB1C8606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsuvQ5aj
Received: by kanga.kvack.org (Postfix)
	id B48C56B08BF; Thu, 10 Dec 2026 11:25:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD2916B08C1; Thu, 10 Dec 2026 11:25:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C25F6B08C2; Thu, 10 Dec 2026 11:25:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 793946B08BF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:25:03 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F19091C4164
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:25:02 +0000 (UTC)
X-FDA: 85528597644.13.3971F24
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 41CEC80011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:25:01 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RsuvQ5aj;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796919901;
	b=pob5PuTQ06dIwhYlRuVjJom0rMVPxtq+PWSC4zFFTjiZ4naAZT6iMS+MTWbTlsvL4kjcFe
	sR3Th+VFMX/62asaF8FD8bL3ysy7oAd/3KbeQBTVT3wnvZoR2qJ3mV/3c9uQcRM6HXTeR2
	leIWkYbzmR+p1B9K8k9lCE8zgDTPkWQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796919901;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aW+aOncRsgzDXv89l7PspABXrZTMyLXaeGXU9TXUVIQ=;
	b=OOLi05qKjjt3CYwCnpXSqlEScdKCsZlIvrPVN71YvvK4Sbs6d/hZXI90/CIxeQiSiPZ019
	cWao0q49/DfQkf07mqdgE3VxiBZBT2qjoeH7vlUWn/GMpkJrABV957B22ZVqlgXuLrsLfA
	dt58YojzZRpiUZb8uu6pSB06vA7TC8w=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RsuvQ5aj;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7581140EAA;
	Thu, 10 Dec 2026 16:25:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEB811F0092B;
	Thu, 10 Dec 2026 16:24:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919900;
	bh=aW+aOncRsgzDXv89l7PspABXrZTMyLXaeGXU9TXUVIQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RsuvQ5ajaa9xkS4w+yuxrlaZ1tvwv9/EMvJveanECjYaJqFZqcrSTC+cUlvh5B/Rc
	 y5DAbYAO/MuvQJ9u189Wd3me95afHDZq/3BdRa+LwabURUZvIpTuQO/ZG25e+cO2EF
	 p9O4saHg3wJa5m5vrUG8O0n+3ytrFG4dz7VXkk2KXCA03NldMK4piDE79w4W/tLh6U
	 hqY/0cDXnyvzVMUEhHd5+WANCiwasyIMW9HIgxu/V2ANppvCBdi7/l7aZKzXsVWi6d
	 buhkh2C2g/XhPd98x4HTPdmDup8Hez85zr7KHtwMSTzB0dw9bIDjVNaOVejU/YZQXa
	 8x7L512NuEEOw==
Message-ID: <sashiko-outbox-261596@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/3] selftests/acct: cover TGID v18 fields in the
 retention test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bradley Morgan" <bradley.morgan@linux.dev>, akpm@linux-foundation.org
Cc: linux-mm@kvack.org, balbirs@nvidia.com, bsingharora@gmail.com, oleg@redhat.com, cyyzero16@gmail.com, thomas.orgis@uni-hamburg.de, shuah@kernel.org
In-Reply-To: <20261209162423.843454-4-bradley.morgan@linux.dev>
References: <20261209162423.843454-1-bradley.morgan@linux.dev>
 <20261209162423.843454-4-bradley.morgan@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:24:59 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 41CEC80011
X-Rspam-User:
X-Stat-Signature: 9fkzmy4uh7mbzdcfmb71ksut9roc8tmg
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796919901-733197
X-HE-Meta: U2FsdGVkX18zpscAaaPgEECiqIDXETbwrH++6bYaafsRtJ1jnLKYm1BCjDeGnEvjaSSmU1sb5MKDKQaO6kICILxYAtXCuROniLW5eLKsLUDBQVB3AsECD+dSTFsyob5nd7UjZc298Mn08uJf0JrBt52lI0gLY8EVnUvlviTsYKA1qq7lkmGBHd2554AjGQLNsck5BrD2yMKk2YEZAzphYvU89Yfgg7EEDpTeCq4xniKtmyhY48+u3p+mEZ/EuN0cNbrVwMEB1oymjQ3VGtAnfQ1059Wr5jASGyGFFrFdyyfKeRMp2iAJAmM2ywO3ycLx8qj++8Ct2wR40XUimJbZX284SaTgRHJcTQQbDTUJc2jwjzyCB+P3xNciocJ7oACVMvCbSVmJlZjxXMNJNm+Ls8vSrXLn5BsJ7MnrY+wqVrARoWtki3xdJtNqANRqj2eKcF1ayLcTkDs5BThOSEmZoXxDygAqGCiDGylqTrUiwSrDxTXq6uxzLqEO1JtY75XgDzeg6e9z6J+hOLiocLY4pTAlWBX3ZCoy2YYPw8N2TtDtZPZjUxWyPnF3yeLK0ytG3uE3yiFcCrIgw3g+ZjpvXcQvlAuhr78Pn8YIcS9pQUGV9Ed2E7yTZ3EoUYfpLStetAobp368KMkqtbtgARrNuL2Lp1Uv5femNNdEbRBtOd/VnMqDwbGJrUt0kdpVmzULBkNEaIf6Xot7qtWxJyhkwwrpMoegE8kynF8EP69kn0/xr5tRMZbc+I73nh8thAJh/EqfnnaKUWwa6ZuJNBrQhimqrG9DE51Nn+R2OlaBt9Ihm1GnJMhyFsboNtg9GTBt+Fb7740XvzWrPYbOIK7K30WtMZsZlz4A9LvVFh1KUvOffkc5RkSfZWD3Ta9qzrjNy5dwjm6T5dvt1KK5cyWkNPF2RZY+jMw3G0a0n5u6snPPonkQtKI0C6X0eOpPcjdNLXubpaA2YgFZpujG2LF
 QgwtEsI/
 +sD9fq2W8UirzlgHur8IBiIjyQk0vEe8vQu9sEWrpjmcrtAnt9zVocZ3EOsQTZ1xJ2t7VNX9s0r33a4oDm4K3gdqmK6YLgLQHF7BBBQNkjR5VLYEleC1XLqWzfwXxO3QHNzVG5ZvS8ORAcyL9YYpCoS0ObhX0YIy1Dt1m3+0jH5XuQuoaPL7sEPuOls026j9JusvEOD5KQUMoi+Gxt6qTlOaSz6isoJygPeCdzfIx624JbGVTRM8SERkyW27Pg6ng7oFfhmb4LI9TwMxG8OmX4dKh11J8uCjPSqhkrtX6x+TigdnWUyEPdlOShZ5/i6kUYo41dan1RqhH9QBltu0ceEdXxWo3hoNngI6bxyU6/Orv5Fut19av4tpZrlxfSfzmEj8DfGQb0QLDdONwwcG3ovaNr3/HS2fJArzQ3CyduO1T6TTDF9no8fu7BnAhxmUuSRU8pv47w3VkviC18TZAjgCUtuxpcmWFtiQFHcUEyhMfayZHJFBIWUt5ZhnAOUSyi+RTZYrGsJBvk8+xKmjiGEAmH4crlykUGtrGDMCEo5q9g0EWPABGvCCSu5tFo5YVAY9p7AoarJS1+klnhndAIj5pGE2kh0VF/UP5WY4CRmBjI1v1Q6VWOEZM0jLTS+l1tbmaUjrzWeCzHHlvnQST7Lzy0P6ZSLrWBB1MMH7wuyhIwOc80ViVUI68u0Fnbf3WVxy6TyYgAdRbCJOiETYaGNY+HsRSfSO8+aqtMD5JFRgPT2NdITcHsJOhsQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] taskstats: sleeping mmput() under siglock in
  xacct_add_tgid_tsk()
- [High] taskstats: siglock to alloc_lock inversion in
  tgid_stats_add_task()
- [Medium] selftests/acct: missing KHDR_INCLUDES/TOOLS_INCLUDES breaks
  v18 build
- [Medium] selftests/acct: race after pthread_join() can double-count
  exiting worker
- [Medium] selftests/acct: unbounded memcpy in get_taskstats() reads
  stack garbage
- [Low] selftests/acct: ksft_set_plan(4) before skip checks breaks KTAP
  count
--

commit 44eaaa929f8224df5c742d98f96f6f5a894be6d2
Author: Bradley Morgan <bradley.morgan@linux.dev>

selftests/acct: cover TGID v18 fields in the retention test

This commit extends the taskstats TGID retention selftest to print and
check the v18 version, lifetime task counter, and group walltime fields
after the worker thread exits.

> diff --git a/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c b/t=
ools/testing/selftests/acct/taskstats_fill_stats_tgid.c
> index 9a4c1554dee36..3fe622804d7ef 100644
> --- a/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
> +++ b/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
> @@ -141,10 +141,13 @@ static uint64_t cpu_total(const struct taskstats *s=
tats)
> =20
>  static void print_stats(const char *label, const struct taskstats *stats)
>  {
> -	ksft_print_msg("%s: cpu_total=3D%llu nvcsw=3D%llu nivcsw=3D%llu\n",
> -		       label, (unsigned long long)cpu_total(stats),
> +	ksft_print_msg("%s: version=3D%u cpu_total=3D%llu nvcsw=3D%llu nivcsw=
=3D%llu tasks=3D%llu tgetime=3D%llu\n",
> +		       label, stats->version,
> +		       (unsigned long long)cpu_total(stats),
>  		       (unsigned long long)stats->nvcsw,
> -		       (unsigned long long)stats->nivcsw);
> +		       (unsigned long long)stats->nivcsw,
> +		       (unsigned long long)stats->ac_tgid_tasks,
> +		       (unsigned long long)stats->ac_tgetime);
>  }

[Severity: Medium]
Does referencing stats->ac_tgid_tasks break compilation when the build
host's /usr/include/linux/taskstats.h predates v18?

ac_tgid_tasks was added in commit "taskstats: add TGID lifetime task
counter, version 18", but tools/testing/selftests/acct/Makefile does not
add $(KHDR_INCLUDES) or $(TOOLS_INCLUDES) to CFLAGS, and
tools/testing/selftests/lib.mk only defines those variables without
appending them to CFLAGS.  Adding CFLAGS +=3D $(KHDR_INCLUDES)
$(TOOLS_INCLUDES) in tools/testing/selftests/acct/Makefile fixes both
top-level make kselftest and standalone builds.

> @@ -177,7 +180,7 @@ int main(void)
>  	int ret;
> =20
>  	ksft_print_header();
> -	ksft_set_plan(1);
> +	ksft_set_plan(4);
> =20
>  	if (geteuid())
>  		ksft_exit_skip("taskstats_fill_stats_tgid needs root\n");

[Severity: Low]
Does calling ksft_set_plan(4) before the prerequisite ksft_exit_skip()
checks break the KTAP plan count on skip?

When ksft_plan is already non-zero, ksft_exit_skip() emits only a single
skipped test line, so ksft_print_cnts() reports a 4 !=3D 1 mismatch whenever
the test skips for lacking root, generic netlink, or CONFIG_TASKSTATS.
Moving ksft_set_plan(4) after the skip checks (as in
tools/testing/selftests/acct/cgroupstats.c) lets ksft_exit_skip() emit a
valid 1..0 # SKIP header.

> @@ -251,6 +254,14 @@ int main(void)
>  	ksft_test_result(cpu_total(&after) >=3D cpu_total(&before),
>  			 "TGID CPU stats should not regress after thread exit\n");
> =20
> +	/* Two threads ever, so the counter must read 2, dead plus live. */
> +	ksft_test_result(after.version >=3D 18,
> +			 "TGID stats should carry version 18\n");
> +	ksft_test_result(after.ac_tgid_tasks =3D=3D 2,
> +			 "TGID lifetime task counter should read 2\n");

[Severity: Medium]
Can after.ac_tgid_tasks read 3 right after pthread_join() returns?

In do_exit(), taskstats_exit() accounts the exiting worker into
signal->stats and exit_mm() -> mm_release() wakes pthread_join() via
clear_child_tid before exit_notify() sets tsk->exit_state:

CPU0 (main)                     CPU1 (worker)
                                do_exit()
                                  taskstats_exit()
                                    fill_tgid_exit()
                                      /* ac_tgid_tasks =3D 1 */
                                  exit_mm()
                                    mm_release()
                                      /* wakes clear_child_tid */
pthread_join() returns
get_taskstats()
  fill_stats_for_tgid()
    /* signal->stats has 1 */
    for_each_thread()
      /* exit_state still 0 */  <-- worker counted twice (reads 3)
                                  ...
                                  exit_notify()
                                    tsk->exit_state =3D EXIT_ZOMBIE

Because fill_stats_for_tgid() only skips threads with non-zero exit_state,
querying TGID stats in this window counts the worker both in signal->stats
and in the live thread loop, making the exact check flaky and exposing a
double-counting window in fill_stats_for_tgid().

[Severity: Medium]
Can get_taskstats() copy uninitialized stack bytes from resp[] into
stats->ac_tgid_tasks when this binary runs on a pre-v18 kernel?

get_taskstats() leaves resp[16384] uninitialized and copies a full
sizeof(*stats) from TASKSTATS_TYPE_STATS without clamping to
nested->nla_len - NLA_HDRLEN.  Because TASKSTATS_TYPE_STATS is the final
attribute and pre-v18 replies are at least 8 bytes shorter than v18
struct taskstats, the over-read overwrites the zeroed ac_tgid_tasks field
with stack garbage, which print_stats() prints and main() compares even
when after.version < 18.  Clamping the copy length to the smaller of
nested->nla_len - NLA_HDRLEN and sizeof(*stats) preserves
zero-initialization of trailing fields on older kernels.

> +	ksft_test_result(after.ac_tgetime > 0,
> +			 "TGID group walltime should be set\n");

[Severity: High]
Does this selftest hit a sleep-in-atomic bug in xacct_add_tgid_tsk()
introduced by commit "taskstats: fill missing fields in TGID accounting"?

Both fill_tgid_exit() (on every multi-threaded exit) and
fill_stats_for_tgid() (on TGID query) call tgid_stats_add_task() ->
xacct_add_tgid_tsk() -> mmput() while holding sighand->siglock with IRQs
disabled (and rcu_read_lock() in fill_stats_for_tgid()).  mmput()
unconditionally calls might_sleep() and synchronously executes __mmput()
when dropping the last mm_users reference, triggering
CONFIG_DEBUG_ATOMIC_SLEEP warnings on thread exit and
scheduling-while-atomic crashes or deadlocks if fill_stats_for_tgid()
races with exit_mm().

[Severity: High]
Does tgid_stats_add_task() from commit "taskstats: fill missing fields in
TGID accounting" also introduce a sighand->siglock to task->alloc_lock
lock inversion exercised by this test?

Under sighand->siglock, tgid_stats_add_task() calls exe_add_tsk() ->
get_task_exe_file() and xacct_add_tgid_tsk() -> get_task_mm(), both of
which take task->alloc_lock via task_lock().  __oom_kill_process() takes
these locks in the opposite order:

CPU0                              CPU1
----                              ----
lock(&sighand->siglock)
                                  lock(&task->alloc_lock)
lock(&task->alloc_lock)
                                  lock(&sighand->siglock)

 *** DEADLOCK ***

CPU0: fill_tgid_exit() -> tgid_stats_add_task() -> exe_add_tsk() ->
      get_task_exe_file() -> task_lock()
CPU1: __oom_kill_process() -> find_lock_task_mm() -> do_send_sig_info()

Because it_real_fn() also acquires sighand->siglock from hardirq context
while task->alloc_lock is taken with IRQs enabled across the kernel, this
order also creates a hardirq lock inversion deadlock reachable by any
unprivileged user on multi-threaded thread exit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209162423.8434=
54-1-bradley.morgan@linux.dev?part=3D3

