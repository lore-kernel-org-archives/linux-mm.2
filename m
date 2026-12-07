Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B03C4606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 01:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeZM9N5o
Received: by kanga.kvack.org (Postfix)
	id 4C1706B05B1; Sun,  6 Dec 2026 20:40:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 499136B05B3; Sun,  6 Dec 2026 20:40:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3ABC66B05B1; Sun,  6 Dec 2026 20:40:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0AA1B6B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 20:40:34 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8176B1A015D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:40:34 +0000 (UTC)
X-FDA: 85515482388.05.2FF3A13
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id D0330140007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:40:32 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WeZM9N5o;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796607633;
	b=qNmqkftSTFpcX1cV5Le+S025z0KKVNNt1ZEQMJyF3lQ0eBvHI/mhpJOcBzGo5lLT6P4A1E
	GsJvkng5+NvG0HVITTU82EzdclVNpdoJeP7bi2FbzZ54Xvy6x4r6A8pgi3yykdz/KNvkhc
	ThM1+4GJfsOk4FKYAdh0gAKuYdkJHsY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796607633;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3xaMZGABRL0gnMJ0ndEZlp6OMHhdWi/SvKSegPlwl+0=;
	b=eZ5w6seE4hJ1myAP1NwW9OInWMEJXMWnpQIH1nl8jh2dsa3Vf2w8e9rqyacGXwbTLaSB8d
	dJFqWR9fxG3FU4CnwxJIWNjPmQYKbm4yrneuJDa6UM/vdpXDseiI9hbNe9lL12PHf12c86
	CsRvzpYyQNTOKtOkwyEZZKgzIg6LKYE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WeZM9N5o;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 34B16429D6;
	Mon,  7 Dec 2026 01:40:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46E6F1F00936;
	Mon,  7 Dec 2026 01:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796607632;
	bh=3xaMZGABRL0gnMJ0ndEZlp6OMHhdWi/SvKSegPlwl+0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WeZM9N5oCrL6HmMiKIvTV1l+ibKE1EJ3E0AfbXCSa/vbXiNCGWQ4JTPRf067K51sI
	 zNcNqPqdqBD4Gy+PxPzneLQC/A9ZKsq88xDfsGvXBE1mpfP9gGldk+gPFBFNEeeeQI
	 2vEbn34vOd2J+hV2pUpaTNJDDAAkjy18+hv9Jca9e+coEtCgnFq3cBnmnONchJtZhX
	 TAFI9KxjvMJhQizYcmEuICAO0YGqlZFrf6Idw/6anu8GxAL0hDSh91CFXclcephBK7
	 ISfEb2sWnVAiMgfOMZaQWB/vPaYqKjmPBDw/aRf0YWh8cnv3kjkl1yqe/hFC6wkh4A
	 JAy2GYBNPViTg==
Message-ID: <sashiko-outbox-253095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 5/7] sched: Extend task command name with
 TASK_COMM_EXT_LEN
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261205-tonyk-long_name-v9-5-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
 <20261205-tonyk-long_name-v9-5-98244983d8b3@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:40:30 +0000
X-Stat-Signature: 91ene1qerkarzm3tfrm4gngwcszhbe8j
X-Rspam-User:
X-Rspamd-Queue-Id: D0330140007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796607632-880396
X-HE-Meta: U2FsdGVkX18Z6KYFEUF0XEr0TP7UdiNxzAy41Y6phQpcZcJeWylBhdVcgWpk4uieZnAaNjYq3TG+9L/UI7MIJfdyxhWN+/gqe7M//v4TqJLKH2NWGK8S/KNvUa2MZX1qrjS2O7fzrcEZiymCV0d3+4sFv4cGtxJP5stKjj1d93gPLqse4z1KwG2FFqGOt8eBa1ABbUw1ifXd8rBDFYr9m5nQ0PIO+LY+wWgS28UBbXSGT+Ww6QK2OlHIVtH9Q3lykqVHj/7XcBHh4zB/hUDwK8Wpdf4/Ntj1moG67rBoTZ3d1Zm6ONU+oWqh1Yh+uok77nir7BGIQyCtE9pwk4srDUeOBAiaPgslwWUBrfNY6uRYkXJmxfdcRJ+fNopETdiq9uKXBkQbkBcPdbqKzFUSqMqLbjpZpfgYavxeX/tnh+ixatrcJFcQC5i+qK02YBtkp5ghX41Lsn483XtTt4U9bWagCwQX+gQDAIxUH1AfKyXpZ8PV3ja0RcgwuOTSk0WK7OzLmb7AlhfxoeSqZoaP+bQLEHZWbZz2hdxdRPqkXpAkQpWhavfNULSej0OKlitpKfwbFFC8jLJnVcxmM3BnpbBd4t2kcau5Bs5eqcYy2lCUJ61WZrmTlQzQfScWIwZQZHRTExM8pNM186YnO9wU8NrcA9RS/UxvDM9y4JQlWCcMJupgmUC4V/aGAkp5copEnUzktKIGpD73mmfMIjm5Epg1uGACPnfULHfni7rMtS4/+47R1qX2l9eN9ydObSYLbZkY8RFBvBflR2MUBeW9ARSHC/Cmbx+rsI0oBCkiFsTBW2Y9KjNOz1vAk/raq5IPVIglFwK/289i7s9a9+XlMFdzuqJeqTQZKQUKm92iSiKSJTaWe+cyhwDyqiBcH/0wV/NH2SZV8pyg9lqwUyjcu63/i2H50N98o0W+U6M/0E5AwqGYctpiGWvL8SbxiHzO22Et9FPDZ0ibHEsfLEf
 kKJNM+7I
 0VNvWZOdB49EyMXgmmXvvCFTfilJ51A+ouKrt4UJZFQzf36FjRZw002coQeEMuVV6z01R3q9OIk1fQPxDIRekd+9gq8KmiVdWpj6Oi+XyKToVs+Xz/yUdbxJVoGAAftGZfNP+w8SYffD5NiRRlqrOunIemGLHlz3Je+NiECpYyT5Vu7dfTjbRRZz9Ln/iSe0chRKi2fRlvdwSgynrs/PEeGsZj9rhKHF5kcnvXUr/YHt+oD5mkPueOH4hiLBLKEVZPCgtLs7nM3K+Om1iqro2lQeL+XP5O7HWGW8WID9J08iiolvi5X7MqBa4CnQn2O5bCkXc0WJfbSAIuBQcxFWGPI2O9nR3u1VmOuUrXdTvZSv9QowbGCimTPT/45pk0vFbeUtS+GqdM89wZQh/QvXYXEyXvroG1rO5xo9RI3brR1be3Y+NfDfAnizYBIHg+5u/+fPDEiS9KUFlHt6ZOu+befsbeRgyXO4P6l/5x2RPg1wnXsr5kK6dLLU2pg5fsuQXIKuFFCVhvRB51H4fCLPFbrGO74U/xvgi2hliquudnI2LSjmU9SunY3VffkvJ1mG2pj4M1aEswQ92KSiWo+Khq03ntqsqXERbkTlwhOAnRC0icMKCu5gQ1qyCMp2E0D3/O7NL3eO5qwyCs+SVcc3aNYiQv3k89LlNCTxmmfBK/BFngpQ3jXCZn+2kfPxbwr1bAWgVQBNWOdXYxawTpzNPF2qbTzEagNEW//OqE3TBl96+smMP0p5YFWIWztzjCKa33FPBIgEweli8EGoIolV+8AUhTkyzKMsliYhb/rXe4PjFqJCiq9Z1BG7Yw7NZvRGHZ2HR97Ov9bZp0ukH5uu57SAiAQ4fstaYIX4Z8hzEDJ3zyXs/4QTZOfM8EtTWB1aRl7l5yDhoRQGe1tAl5up++HVm+4QKrgJxKpxZnUCAjqFwIlZSHduwK7dNWHahQAmrHdZC4hhtJ27ylYtquY6belWKR5Jp
 26BE9+6X
 z8G5qTkSr1C7Fv3NzDU2lw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/i915: uncapped allowed_task->comm in
  intel_display_driver_check_access()
- [High] stm: missing current->comm argument in stm_char_write()
  strscpy_pad()
- [Medium] selftests/bpf: negative verifier tests fail with 64-byte
  task_struct::comm
- [Medium] sched: existing userspace APIs expose uncapped 64-byte
  task_struct::comm
- [Low] lib/string_kunit: string_copy_task_comm() keeps TASK_MAX_LEN at
  16
--

commit 7bce6f501da736f6bd984badad834c1cf8bbaa59
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

sched: Extend task command name with TASK_COMM_EXT_LEN

This commit defines TASK_COMM_EXT_LEN as 64, expands struct
task_struct::comm and copy_task_comm() to use it, and caps
proc_task_name() and prctl(PR_SET_NAME/PR_GET_NAME) to TASK_COMM_LEN.

> diff --git a/include/linux/sched.h b/include/linux/sched.h
> index ecdcf501b28a1..02cc6f0691e09 100644
> --- a/include/linux/sched.h
> +++ b/include/linux/sched.h

[ ... ]

> @@ -1194,7 +1195,7 @@ struct task_struct {
>  	 * - set it with set_task_comm() to ensure it is always
>  	 *   NUL-terminated and zero-padded
>  	 */
> -	char				comm[TASK_COMM_LEN];
> +	char				comm[TASK_COMM_EXT_LEN];
> =20
>  	struct nameidata		*nameidata;

[Severity: High]
Does widening comm to TASK_COMM_EXT_LEN trigger -Wformat-truncation in
intel_display_driver_check_access()?

Commit "treewide: Prepare for expanding comm length" capped current->comm
with "%.*s[%d]" for current_task, but left allowed_task uncapped:

drivers/gpu/drm/i915/display/intel_display_driver.c:intel_display_driver_ch=
eck_access() {
    ...
	char allowed_task[TASK_COMM_LEN + 16] =3D "none";
    ...
	if (display->access.allowed_task)
		snprintf(allowed_task, sizeof(allowed_task), "%s[%d]",
			 display->access.allowed_task->comm,
			 task_pid_vnr(display->access.allowed_task));
    ...
}

Both drivers/gpu/drm/i915/Makefile and drivers/gpu/drm/xe/Makefile enable
-Wformat-truncation unconditionally, so this breaks i915 and xe builds
under CONFIG_WERROR, CONFIG_DRM_I915_WERROR, or CONFIG_DRM_XE_WERROR, and
truncates the PID suffix at runtime for tasks with long names.

[Severity: High]
Will CONFIG_STM fail to compile in stm_char_write()?

Commit "treewide: Prepare for expanding comm length" dropped current->comm
from strscpy_pad():

drivers/hwtracing/stm/core.c:stm_char_write() {
    ...
	if (!stmf->output.nr_chans) {
		char comm[sizeof(current->comm)];
		char *ids[] =3D { comm, "default", NULL };

		strscpy_pad(comm, TASK_COMM_LEN);
    ...
}

Two-argument strscpy_pad() treats TASK_COMM_LEN as the source pointer,
breaking CONFIG_STM builds.  With this patch, the stack buffer comm also
grows from 16 to 64 bytes; sizing it to TASK_COMM_LEN and passing
current->comm to strscpy_pad() would fix both.

[Severity: Medium]
Do the BPF verifier negative selftests for task->comm need to be updated
for the 64-byte array size?

Because task_struct::comm is now 64 bytes in vmlinux BTF, the verifier
accepts accesses that task_access_comm1 and task_access_comm2 in
tools/testing/selftests/bpf/progs/task_kfunc_failure.c (17-byte reads) and
kernel_btf_array_out_of_bounds in
tools/testing/selftests/bpf/progs/verifier_btf_array_access.c (variable
offset masked with 31) expect to fail as out-of-bounds, causing those
tests to fail.

[Severity: Medium]
Are several existing userspace interfaces still exposing the uncapped
64-byte comm despite the commit message saying existing APIs are capped to
TASK_COMM_LEN?

begin_new_exec() calls __set_task_comm() using sizeof(tsk->comm) - 1, so
execve() of a binary with a long filename immediately populates up to 63
bytes in task_struct::comm.  Beyond proc_task_name() and prctl(), existing
interfaces that still read or format the full comm include:

- audit logging (audit_log_task_info(), audit_log_multicast(),
  __audit_log_nfcfg(), audit_log_task(), audit_log_lsm_data(),
  dump_common_audit_data(), and ipe_audit_match()), while sibling paths
  like drivers/tty/tty_audit.c stay capped at TASK_COMM_LEN
- coredump %e expansion in fs/coredump.c:format_corename()
- taskstats ac_comm in kernel/tsacct.c:bacct_add_tsk() (up to TS_COMM_LEN)
- ALSA OSS process-name matching in sound/core/oss/pcm_oss.c:snd_task_name()
  (now matching up to 31 characters instead of 15)
- kernel/bpf/helpers.c:bpf_get_current_comm() when given a buffer larger
  than TASK_COMM_LEN
- /proc/PID/sched in kernel/sched/debug.c:proc_sched_show_task()

This breaks existing userspace consumers such as ALSA OSS configs written
for 15-character names and creates inconsistent record lengths across
audit paths.

> @@ -2050,7 +2051,7 @@ extern void __set_task_comm(struct task_struct *tsk=
, const char *from, bool exec
>  static __always_inline void copy_task_comm(char *dst, struct task_struct=
 *tsk, size_t len)
>  {
>  	const char *_src =3D tsk->comm;
> -	size_t _len =3D min(len, TASK_COMM_LEN);
> +	size_t _len =3D min(len, TASK_COMM_EXT_LEN);
> =20
>  	if (!_len)
>  		return;

[Severity: Low]
Should string_copy_task_comm() in lib/tests/string_kunit.c be updated to
use TASK_COMM_EXT_LEN for TASK_MAX_LEN?

Commit "lib/string_kunit: Add test for copy_task_comm()" defines
TASK_MAX_LEN as TASK_COMM_LEN (16) and BIGGER_LEN as TASK_MAX_LEN + 3
(19).  With copy_task_comm() now clamping at TASK_COMM_EXT_LEN (64), the
bigger destination buffer subtest passes 19 < 64 and no longer exercises
the clamping branch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-tonyk-long=
_name-v9-0-98244983d8b3@igalia.com?part=3D5

