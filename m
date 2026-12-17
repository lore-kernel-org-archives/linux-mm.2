Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D89E606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgDE4wYP
Received: by kanga.kvack.org (Postfix)
	id 15E106B063C; Thu, 17 Dec 2026 16:22:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0BA4D6B05E4; Thu, 17 Dec 2026 16:22:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4F976B066B; Thu, 17 Dec 2026 16:22:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AEDC36B0668
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:22:24 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F38BA1A047C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:22:18 +0000 (UTC)
X-FDA: 85554748356.24.CC38690
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 3C9ED14000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:22:17 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MgDE4wYP;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797542537;
	b=DOsgcDz+cc/i4ZtUFhVWZLgQR9DzDz14Tsgav1XQTcppApJCWXCmqXgyg0A7hmVKFUAn0v
	g/f0lzL/7XszNUTf0ngr1foIOjwQJiYLqqAbiQy3ThCPgmA6OZLDghz0iBe3G5tB0B/LAK
	EwzT9cqhzwtiNUpZqEHVR4AvC4iF6Ls=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797542537;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EtKNqRSmDq41vPCPNeNp48GxmS0KT8Nfd/V0hcJ98uU=;
	b=wHAzlMv5eTeQjW2Yrui3ZXjDo3uWx37C76Ru9v2VtCKcE8Vi4w1V8eb+ho78gm0yLKbGI8
	hVPdxF3NTUZkpNvHP/HgwIbbXz1olxbrUb5sd8Cd2xCqCo82MQISym5PeY22GADTlFQSba
	zlek4cd8cFlS21SSKzL/8NS1FDIMR2k=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MgDE4wYP;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8E965410BD;
	Thu, 17 Dec 2026 21:22:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A705A1F000DA;
	Thu, 17 Dec 2026 21:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542536;
	bh=EtKNqRSmDq41vPCPNeNp48GxmS0KT8Nfd/V0hcJ98uU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MgDE4wYP70Sm+rFB3XxB9CDuh1A6wrC8B6If6Wqb5RNU9Oe05yyIoSS842yVA5pEq
	 cTXUoAHRlTs8cxoEe+27QJz6/GPq/5eWwlI8i37k2vMDV1fiudV5c+dXm7yb7Htho8
	 7gvmfGkLu8dlcudXYriuryhH82Hs6Zay1AchDm/48JyAjTEtEcMIKAt8haQDhEA3Ht
	 cfbi6+bxAZmtGxqBoecRuXNjuHt+q5NAsqMItAwc/FwxxNa5Bhu6kh9zFl2k7OfqH3
	 FK0fiKvCT1H+Q0J4Zywo4ZL7nCc8pX9/SoreXbKDr1KhAHbRlZs+KqogcRCmE8xUBT
	 BTq5fYUjPHYEg==
Message-ID: <sashiko-outbox-276235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 5/9] sched: Extend task command name with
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
In-Reply-To: <20261216-tonyk-long_name-v10-5-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
 <20261216-tonyk-long_name-v10-5-84c6c6e7172c@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:22:15 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 3C9ED14000C
X-Rspamd-Server: rspam03
X-Stat-Signature: 8btenptmkdh769f7kwfx3qfgbceh9cmy
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797542537-752941
X-HE-Meta: U2FsdGVkX19ekMCnoe3zPURhfbWmH57sCUDEdZMPfudQJG2N0w7qYsD4SrFiX3MeMKol7Yxp3lCfVHGtsTV3XWj49uzRzDNGXrLGOE8Jab+LruXxTIJA2Ac6eu6x6wu3wloENsYmQSRIU5DSeM8r4bpGEeMlC7hhuFf7LOFdF1jYYgs3FG4r+TpPKcVqIl2zfvTYXrOIzQUGTlmy4mnOVUcsv6wDZIxcrtrC/5tmdRQlrlFZRVR83S7Qo/HDh77TZYuIfeOhZs+owOxdybDVcTJfJAn9lqQdPt+ZHSjkTdnadI2uR+KD4VyOimedD4d6W7ypQQxd1rXqC70SxWWrI8eyfT1xriiuY/n5TXQ7uJC57yxKXFu2lLgV+NINCsQgs9drMOPQzBSB4jghzih1WFpK+d81TVae5rXB5znna0EZpsgzymOFR0E5ZZX6KwSWrdbBBg6/dGl60EIUyDAuP2Tq4tUgFsNsrY2xrodSanAXOZ/CRuNgNBSos1LQxGf3csY49JQYkTANCudJC/OowjWNAEm/XPLadoNymV2tn6f65g1YE4/ODZRn9mkfRNzxb6btns+ruVcm+NC8NWLbtoh/FaadWyY13KyjylUc/nnBvvMkiyznQmG92sWsxbccm02ZPa02fTFhiC1jjMBcR7dGkhG/FgcU/xdXvuaTAH+FZQgAfKNanpUqDOXQA4c6uTEmgvCIYZ3Rk+vCICuOq7U00Uw1IWLNjms2OjWmxoP2lYgV2K7oKVbOOp47zqOwHKkZ7jMYLXfcj2TJRQTdEd/MjRocNcHlGBahJG5SFKaQcDQYISdMoLEr8Y1DMe42PujmtrMoZARrR2VdAcZiFY7iFlwOG3kabrUWqdS/DVU3IOPxkXuqFdCncJGEAZHMaCozMNY3sCpQlTXVZvAO7aVXGwZx+TTI1OrWXCLtVGGUzkWETPlLIO1EG5psD++UZgMwaSvNl7PZ89UdQmH
 8YIXad/3
 FXP/C8YhQh4TtJB52nRTwKVxXdPGmnd55kx2pLg8xXmVO1cZ1ShFOttXYrLaNUMy17g/XK/4XuMeiOkmweysfGlF7GQ5+2t9UUyrm8SMEXBYtoxU8uExJH0qfAR9A6g2o1R6V0Ly0GTkGQW+rAYsvhJJg/ZSI7RAaMCRM/Bp6+/NG1/MMXlX3kC1VcFkATps4Aipk4IDRP8uGfS1eUOqbSLkZimPbYMeNxjhk3ZYBh0o2zkZppIpJOclNnprNLGrFW62Pc6T+7vNg06nlzXuXEwVFxelGq0mWCg1GcSnEyM3//n9elDDwpK5rQSNMK1NQiF4CDAZh5lKeXuxtlgj05UgoCZVWcrekic8DnerrfxNUridLLLtQkiCz31xr3b1xczURKD9NnR8z3TJs00RkzehqsKutE6gXosIPjrS9kXKXmgMthdts32hgZhM04tT54rSk70MvGkVUUh7O9/ZEnCW7x9Qw/OkL2mtdlSW5HOslMDSCPD9bDDCuab7uEovagGGNRi37nnm81o+GDLhqe6bTUTnzKn42x975c7iLhgPwbG7vpkZRw+cc+QiNsGkWFQNr6JBUf2OCzW1VJC6EIiwKjK86fvaurIxx2QUS38tpsv332IhBRokPPJ6dYfflUOdf1BGGyfCQGo4dzhTUcab4G/WjowFM4/9gKyor/RCp/nsQyhuzwNqxCQBCP/E4tNrDyZxFXIu0Z93+eMWELEMWn2RVQBuTFyZv3/sf8Jug8i9ruDGkYBD9Ubgl5cuuThrddHfDde/mwQbWgBlL7QPRDbyyir+h2aISQmioFTeiyi5upYZn0shQ7MRfVdpKUYqHnB8AHtOaAUMGxneFePVelB9wkmr+V+nwjIXwNTXulm9hmBbOE36/CB5RtpUCsUY3A049pAaHl9DFn9Yj9RY6n5NsurVtJ7sIvmOMIlNHIx8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] sched: existing userspace APIs expose uncapped 64-byte
  task->comm
- [Medium] selftests/bpf: kernel_btf_array_out_of_bounds still fails
  after patch 9
- [Medium] sched: snd_task_name() and proc_sched_show_task() expose
  >15-byte comm
- [Low] lib/string_kunit: string_test_copy_task_comm() still uses
  TASK_COMM_LEN
--

commit cae870f30ca43ac45a214121fb0b029264535ba0
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

sched: Extend task command name with TASK_COMM_EXT_LEN

This commit defines TASK_COMM_EXT_LEN (64), expands struct
task_struct::comm and copy_task_comm() to use it, caps proc_task_name()
and prctl PR_SET_NAME/PR_GET_NAME to TASK_COMM_LEN, and updates
TASK_MAX_LEN in string_kunit.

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

[Severity: Medium]
Does expanding task_struct::comm still leave several existing userspace
interfaces uncapped, contrary to the commit message?

Because __set_task_comm() uses sizeof(tsk->comm) - 1, any execve() of a
binary with a 16-character or longer basename now populates up to 63 bytes
into task->comm.  While /proc/PID/{comm,stat,status} and PR_GET_NAME are
capped to TASK_COMM_LEN, several existing interfaces still emit the full
uncapped name:

- /proc/PID/sched in proc_sched_show_task() (%s) and
  /sys/kernel/debug/sched/debug in print_task() (%15s, minimum width only)
- ftrace histogram common_comm in hist_field_comm() / add_to_key(), which
  diverges from filter_pred_comm() and saved_cmdlines
- dynamic-string sched tracepoints in include/trace/events/sched.h
  (sched_migrate_task, sched_process_free, sched_wait_task,
  sched_process_wait, sched_process_fork), which diverge from
  sched_process_exit, sched_switch, and sched_wakeup
- kprobe/uprobe $comm fetch arguments, the cn_print_exe_file() coredump
  fallback, and DRM debugfs (drm_debugfs_proc_info_show())

Should these interfaces also be capped to TASK_COMM_LEN - 1, or should the
commit message note which existing interfaces now emit extended names?

[Severity: Medium]
Does widening comm to 64 bytes break the BPF verifier selftest
kernel_btf_array_out_of_bounds in verifier_btf_array_access.c?

At this commit, the test's r2 &=3D 31 stays within the 64-byte comm array a=
nd
unexpectedly passes verification.  In the later commit "selftests: bpf:
Adapt test for new command name length", changing this to r2 &=3D 63; r2 +=
=3D 64
still fails the test: min_off lands at offsetof(struct task_struct, comm) +
64, which is struct nameidata *nameidata.

In btf_struct_walk(), comm is skipped and the 1-byte load on the pointer
member nameidata is rejected with a pointer-member error before
btf_struct_access() reaches check_variable_offset, so the expected verifier
message never matches.  Using r2 &=3D 127 instead keeps min_off inside comm
while letting max_off exceed the 64-byte array.

[Severity: Medium]
Can snd_task_name() in sound/core/oss/pcm_oss.c now copy 16 characters
instead of 15 and break ALSA OSS per-process setup matching?

sound/core/oss/pcm_oss.c:snd_task_name() {
    ...
	for (idx =3D 0; idx < TASK_COMM_LEN && idx + 1 < size; idx++)
		name[idx] =3D task->comm[idx];
	name[idx] =3D '\0';
    ...
}

Previously task->comm[15] was always NUL, but with a 64-byte comm an
execve() of a 16-character or longer binary leaves task->comm[15] non-NUL.
snd_pcm_oss_open() passes a 32-byte buffer, so snd_task_name() copies 16
characters and strcmp() in snd_pcm_oss_look_for_setup() no longer matches
existing 15-character setup entries.  Bounding the loop to TASK_COMM_LEN - 1
(or using strscpy() with min_t(size_t, size, TASK_COMM_LEN)) would preserve
the 15-character cap.

Separately, proc_sched_show_task() and print_task() in kernel/sched/debug.c
also print p->comm without a maximum precision cap, exposing up to 63 bytes
via /proc/PID/sched and /sys/kernel/debug/sched/debug.

[ ... ]

> diff --git a/lib/tests/string_kunit.c b/lib/tests/string_kunit.c
> index caa407b360736..5aa224a47e4fc 100644
> --- a/lib/tests/string_kunit.c
> +++ b/lib/tests/string_kunit.c
> @@ -883,7 +883,7 @@ static void string_bench_strrchr(struct kunit *test)
> =20
>  #define TASK_NAME "task_name"
>  #define TASK_NAME_LEN 9
> -#define TASK_MAX_LEN TASK_COMM_LEN
> +#define TASK_MAX_LEN TASK_COMM_EXT_LEN
>  #define SMALLER_LEN (TASK_NAME_LEN - 3)
>  #define BIGGER_LEN (TASK_MAX_LEN + 3)

[Severity: Low]
Should string_test_copy_task_comm() also pass sizeof(copy) or TASK_MAX_LEN
instead of TASK_COMM_LEN?

After updating TASK_MAX_LEN to TASK_COMM_EXT_LEN, copy grows to 64 bytes
and is poisoned with 0xFF, but copy_task_comm(copy, tsk, TASK_COMM_LEN)
still caps the copy at 16 bytes.  Bytes 16..63 remain 0xFF and that
sub-test never exercises the extended length.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tonyk-long=
_name-v10-0-84c6c6e7172c@igalia.com?part=3D5

