Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94889606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 11:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InpDfB+L
Received: by kanga.kvack.org (Postfix)
	id EA73D6B05B2; Wed, 16 Dec 2026 06:21:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE2836B05B4; Wed, 16 Dec 2026 06:21:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CAA1F6B05B5; Wed, 16 Dec 2026 06:21:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9A1EC6B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:21:35 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 021721409B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:21:34 +0000 (UTC)
X-FDA: 85549605750.04.9850836
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 44B12180003
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:21:33 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=InpDfB+L;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797420093;
	b=p7E5BaAIMvMSgZFIO6HSDicqidXEilqMJ6VS/S39Pjh6G4yuh+XkcTKKQP1UerNiFi2BhK
	E7FMqGuOyd98hsqRwDujK4Q5Kr9EJj2GFQB48F8VmAkNWCoed5MLalkm2BnhnntA1lTub6
	GD9Dl01cX6XteVik1DNqTD25+WZanYE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797420093;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tNAv9gP3ZIfv3BpcdYHpav0j7AGcL98ab5M6WDaI1zo=;
	b=K3c9yGeXUyAGmAhgLEhTWb19Viw3ukpF0oQ5EPB6bXJB55Xu16wnCZnToZQ5lhnYKfBx60
	bfeyiOcRlDlGKjhMGyAMHPcs9WqEDEivKk19IirxUJqADWKfXos+E1mEzNfaQNpEywqsZI
	9bMDDVj+5RfV/2WwJy24S+9E388ROBY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=InpDfB+L;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CCEF761284;
	Wed, 16 Dec 2026 11:21:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 285F71F00936;
	Wed, 16 Dec 2026 11:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420092;
	bh=tNAv9gP3ZIfv3BpcdYHpav0j7AGcL98ab5M6WDaI1zo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=InpDfB+LomIloLwn766HLzGHUAQk5BPhPFbBDgs4BsQDvuhaonE3l/WrrrvVo9fsp
	 w7/ETRAhjHWTfDlH/o7tQYct91PNjdp2getqIiHAsZAx1U6QtsvkfV+flDPjMtr1wx
	 +opiCLf0cfuVvL/5bGJTtvnl1Y+WLCowXsrF6dW0HODI6XShUMD87g7Xk4rTWnDqyN
	 uGsmy14x6D9QXQ3OQjcZHyt1CqQml7W5WjZNn1iKWGeXvJoC1e3i0u1fb7mlNPbL1u
	 01Z/ZcghNsd3u79M7jF/qV1REC0nFkChb8PcrNhXCeihqBsPoli4cdjewGw51VxsIc
	 GDr4Z63VXwNOg==
Message-ID: <sashiko-outbox-272881@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 3/3] selftests/acct: cover TGID v18 fields in the
 retention test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bradley Morgan" <bradley.morgan@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Balbir Singh" <balbirs@nvidia.com>, "Balbir Singh" <bsingharora@gmail.com>, "Oleg
 Nesterov" <oleg@redhat.com>, "Yiyang Chen" <cyyzero16@gmail.com>, "Dr .
 Thomas Orgis" <thomas.orgis@uni-hamburg.de>, "Shuah Khan" <shuah@kernel.org>
In-Reply-To: <20261215112109.2101048-4-bradley.morgan@linux.dev>
References: <20261215112109.2101048-1-bradley.morgan@linux.dev>
 <20261215112109.2101048-4-bradley.morgan@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:21:31 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 44B12180003
X-Rspam-User:
X-Stat-Signature: uogyomadtm873nz351w6ox3szczg4jan
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797420093-645907
X-HE-Meta: U2FsdGVkX19Qq1BUvfPA2homgSyBeShUHZuHRX5UHNr/ExB+AQfUjfNzRJ65ycVmx58+gXfMoknXqhreCMLoNLlfPBV+DwEXv8xarRFzCbU1qIqxpSHMueyR0mlmK8hE1o6KH7AdFOXPK3aBcMIV7XHJ2sh7aQM7jf6WSrku2qNKom/OBJe/xfO4b/2f7h1ZVy9KQnLOUXZH3OpC51+yRyQGFsfwx0/VL1QS2F8ErB5gXsX/Yukw3Gn+6pvvIk08rA1EhbyPvvgFxWKcXOty4ea4pplW20N44PHdGd8Tl7znbTVqVupeFFiuCt73MHsK7axY6h1ScAw1xOQzD4n3ZPBHFCsZZW8ZkfZJQLI2d/44bX3z47u2RZHvW6xx6WDaA/QMfOXck6SA0X6XnFPJW+Z39JEpyVK+bTbcb1vDkiRe9lxhu6bYSmgI5MWbmUTyJgnO6DVzsdYJVzCkNWRhemNSnzzBVY4yh+s9oYJ35maTD2zJ8JkesQ0AI/qZr9kAfD0+wRywsr7/vhPGO081JTCe9yqHx8DkL0RwpSiPyKgDfsT0kKHpE5e4Upu3RjzS5ltimgJAU7yyWMhsagCvOzGToiT+oJUeadj5eAZCM+cQCn+1J39TGj2UQ1Bcyy/y9PxLl8gtubHhq4Nh3UtfwVGriWZ3iaL3MwcCwFN939hdoBM/vYSb00vyDvuE70BFOybyZgkKvL41WIqLqBO05XQj6gkyqeN9sQ1zHRxsthVCwixwpH9B80Lu2TBMmlLANJa7rTJkFFJHK98PlCveG0oMVf8vs5JDyxVmaNsJRdKzKY1zAXwJ2gyeatwwTQitZlS5M+/HgTwDn9plaKReHSjjorcEfOpTOz0E2rEzVIirzLrcYsCYP1EWqGQOgPtC16+Oyq9on1lO1PSUyCd3YUa9YxfSDo81Ul30QeoxJBL2/LVbzH+1r/tTPThAON4K2UUaBsf+chnmW/OlbKm
 faecWjzs
 9Q5VSSMEUu/CItzEKNrxhBSXzNEne+yFHvFyGTunXAqCVLGcrQGlkWwdxG1vdlYXHhwx1xUNMBdkEbUvcbLfwErHy6nKhnoi/UbbS4ZfODa037FmUjj8z7F1vMMrXObZyTY8WP8FoP4JYl1VPK/HIgDTKDlojQxbsWhBHb3VkrOIdEJ738u1nT2kp5L/fZWyEApMvMRo/3uKSXcClb3CxqwYi4uNC1xmD9jrcahnQVsJN6vQu1gG9XStMYujN6c7IaR3uiavU2TGGRIVjg71Nc4hzyVNrJd/nUS4hiWKa1K1npkWkRw1/NpWKBAjEFHqJjNbDasuKHwB33K7xRAe2bmEgxp48zq6wNOEgxcNV1eBqWJGNe2mtadO9JjZjcNrDdSvgPMcSEO9LjGwzef6T1V5Gb5NRShOC5zMzpgDHqgwIhNKkTYADklW8Il0jNpH/z2xlxkmhzXUpHHiwxQ7gUYLu2go22efWNFdxW+jIPn/XV/YtrGSzRranw3TRA5DX79m1s9MGKbkBznpWmmKRFP3nBU6XMGo86//O6EOZCaTEQBMKaIYL61A7wHkLCwDj3OjtXMuNlrGMBA/C07Eagf9q6ImJkVhMKFcycvNh4IncZBrk5EVbw6YpKj9/ZdWMU1M3/aA6tGp7dO0tdwNhUnq9deH3F2dJX3HUVkVGSzpDHaY4v6CruoPkHX+gQM85rvM/4WEhHJv6duDIhT3c62ijoBaPXk+Ro+e70QpG80SY8xlcsBxaGwoZ5Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] taskstats: fill_stats_for_tgid() calls sleeping mmput() inside
  rcu_read_lock()
- [Medium] selftests/acct: TOOLS_INCLUDES breaks standalone build
  without make headers
- [Medium] selftests/acct: circular post-join poll in main() masks race
  and false-passes
--

commit 442f4abea187514aa2c5a22fb20cc106204b685e
Author: Bradley Morgan <bradley.morgan@linux.dev>

selftests/acct: cover TGID v18 fields in the retention test

This commit extends taskstats_fill_stats_tgid to check the v18 TGID fields
(version, ac_tgid_tasks, and ac_tgetime), adds a post-join polling loop,
clamps the taskstats memcpy length, moves ksft_set_plan() after the skip
checks, and adds KHDR_INCLUDES and TOOLS_INCLUDES to the acct selftest
Makefile.

> diff --git a/tools/testing/selftests/acct/Makefile b/tools/testing/selfte=
sts/acct/Makefile
> index 93a11a28a6361..edb04bc5035ab 100644
> --- a/tools/testing/selftests/acct/Makefile
> +++ b/tools/testing/selftests/acct/Makefile
> @@ -17,3 +17,5 @@ $(NETLINK_HELPER_PROGS): %: %.c netlink_helper.c netlin=
k_helper.h
>  $(addprefix $(OUTPUT)/,$(NETLINK_HELPER_PROGS)): $(OUTPUT)/%: %.c netlin=
k_helper.c netlink_helper.h
>  	$(call msg,CC,,$@)
>  	$(Q)$(LINK.c) $< netlink_helper.c $(LDLIBS) -o $@
> +
> +CFLAGS +=3D $(KHDR_INCLUDES) $(TOOLS_INCLUDES)

[Severity: Medium]
Does adding $(TOOLS_INCLUDES) break standalone builds of selftests/acct when
make headers has not been run?

When $(top_srcdir)/usr/include does not exist, GCC searches
tools/include/uapi before /usr/include.  tools/include/uapi/linux/types.h
then shadows /usr/include/linux/types.h without including
<linux/posix_types.h>, leaving __kernel_long_t, __kernel_ulong_t,
__kernel_time64_t, and __kernel_old_time_t undefined.

When tools/include/uapi/linux/netlink.h includes system <linux/kernel.h>
(and taskstats.h includes system <linux/time_types.h>), compilation fails
for taskstats_fill_stats_tgid.c, netlink_helper.c, and cgroupstats.c,
regressing cgroupstats which previously built standalone.

> diff --git a/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c b/t=
ools/testing/selftests/acct/taskstats_fill_stats_tgid.c
> index 9a4c1554dee36..e12a04950f17e 100644
> --- a/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
> +++ b/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c

[ ... ]

> @@ -234,10 +241,17 @@ int main(void)
>  	 *   memcpy(signal->stats)   <- includes fill_tgid_exit accumulation
>  	 *   + scan live threads      <- only main thread now
>  	 */
> -	ret =3D get_taskstats(fd, family_id, TASKSTATS_CMD_ATTR_TGID, tgid, &af=
ter);
> -	if (ret)
> -		ksft_exit_fail_msg("TGID query after exit failed: %s\n",
> -				   strerror(-ret));
> +	/* Join can win the race with exit accounting, poll a bit. */
> +	for (int i =3D 0; i < 100; i++) {
> +		ret =3D get_taskstats(fd, family_id, TASKSTATS_CMD_ATTR_TGID,
> +				    tgid, &after);

[Severity: High]
Does this TASKSTATS_CMD_ATTR_TGID query hit a sleeping-in-RCU bug in
fill_stats_for_tgid() introduced by commit "taskstats: fill missing fields
in TGID accounting"?

kernel/taskstats.c:fill_stats_for_tgid() {
    ...
	unlock_task_sighand(first, &flags);
	if (live) {
		sample_tgid_mm(live, &sample);
		apply_tgid_mm_sample(stats, &sample);
		put_task_struct(live);
	}
	rc =3D 0;
out:
	rcu_read_unlock();

sample_tgid_mm() calls mmput(mm) while rcu_read_lock() is still held.
mmput() unconditionally calls might_sleep() and synchronously executes
__mmput() if it drops the last mm_users reference, triggering
DEBUG_ATOMIC_SLEEP / PROVE_RCU warnings on every TGID query and risking
scheduling-while-atomic crashes or RCU corruption if exit_mm() drops the
last reference concurrently.

Since live is already pinned by get_task_struct() and first is not used
after unlock_task_sighand(), calling rcu_read_unlock() before the if (live)
block fixes this.

> +		if (ret)
> +			ksft_exit_fail_msg("TGID query after exit failed: %s\n",
> +					   strerror(-ret));
> +		if (after.ac_tgid_tasks =3D=3D 2)
> +			break;
> +		usleep(10000);
> +	}

[Severity: Medium]
Can polling on after.ac_tgid_tasks =3D=3D 2 cause a false pass on a broken
kernel and silently mask transient double-counting?

The new comment and commit message say pthread_join() can beat exit
accounting, contradicting the comment just above in main() and do_exit():

worker (do_exit)                  main
taskstats_exit()
  fill_tgid_exit()
exit_mm()
  mm_release()
    do_futex(FUTEX_WAKE)
                                  pthread_join() returns
                                  get_taskstats(TGID)  <-- exit_state =3D=
=3D 0
exit_notify()
  tsk->exit_state =3D EXIT_DEAD

Exit accounting has already finished before pthread_join() wakes; the window
is before exit_notify() sets tsk->exit_state, while fill_stats_for_tgid()
still scans the exiting worker in for_each_thread().  If fill_tgid_exit()
fails to accumulate dead threads into signal->stats, a query in that window
sees both threads as live, returns ac_tgid_tasks =3D=3D 2 with non-regressi=
ng
CPU time, and exits the loop with a false pass.

On a working kernel, a query in that same window counts the worker twice
(ac_tgid_tasks =3D=3D 3), and polling until ac_tgid_tasks =3D=3D 2 discards=
 that
sample despite the commit message claiming to verify neither thread is
counted twice.  Waiting for the worker thread to disappear (for example via
tgkill() returning ESRCH or /proc/self/task) before querying avoids polling
on the asserted counter value.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215112109.2101=
048-1-bradley.morgan@linux.dev?part=3D3

