Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B067F606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qwbs4IMH
Received: by kanga.kvack.org (Postfix)
	id CF4396B05B0; Wed,  9 Dec 2026 10:30:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCC296B05B1; Wed,  9 Dec 2026 10:30:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C09336B05B2; Wed,  9 Dec 2026 10:30:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A1B0A6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:30:33 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2AE5412040C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:30:33 +0000 (UTC)
X-FDA: 85524831546.20.186AF8F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 6FBD0180015
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:30:31 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qwbs4IMH;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796830231;
	b=0cms16Rw7sT+dRCv9YTm2siU0bK0qpJaDtelOjsaooJjt5gFy6GqYCHm9Q35q6V+wJ58Kv
	0A51p9pS/r3Ul4ThVSXBltLRHbAEg315mbMwtl32u+HZeo/X5mBKnI2SAJTo226qpiepFE
	TZ2cRuHIRal6VbB1dTQf7CLMbcPNbqc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796830231;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cyG+YsovXAtx2jYaZDJQ4BFMTqoqFujWI6x6nh0Ryik=;
	b=th4vcSMTD67qjopdFjnl5N12PiCTpO2IWIleNTWAMVtXSFiXkYv2yB1NHWZEE3zLMZHSYl
	FlOvOMVTyiWl02Qdd1TjTZunXSADY3Dus3j8+Gq2Dixi0bNphayDpSffRNG2PJ24cvLdjG
	5O6ScLc6oRndb6ItEXeMp7GdKOu/bA0=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qwbs4IMH;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0747C6256A;
	Wed,  9 Dec 2026 15:30:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35DD71F0092B;
	Wed,  9 Dec 2026 15:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830230;
	bh=cyG+YsovXAtx2jYaZDJQ4BFMTqoqFujWI6x6nh0Ryik=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qwbs4IMHJlw4yinO0OEIgqnctdkiR0h8mX6mZcV3Rn6wS5nomKhB6aX+Sxlos9kdC
	 IZLan3AuyJTj2fk/Ft8jEmSgTbzecf/UfQb5lYdp1kN/z/S0KJ+2MZwLCLro1PRC+t
	 cEM2MTiIy4y2B34k3RaVMSjyhWiuitTMuRz4FYRh800yDoU5/bYQtUGwXHPnt4/kjr
	 S7N9uqvdvxK6qJwWm5ouoIJSW/M1JC8pawtJ9K3h3mBXaIFsOsC7A6QalTyTlrWXmb
	 fgE4Lwj46eAaJP8MGdg07DmKC9MqXVPgNXxK0oRo03ziRGtfdauQr268nC2JQonFba
	 sNx1ESdIZhnzQ==
Message-ID: <sashiko-outbox-259049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 14/26] exec: drop exec_update_lock after the
 credentials are committed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-14-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-14-c581732d7247@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 15:30:29 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6FBD0180015
X-Rspam-User:
X-Stat-Signature: i65twhkh7c99yfso87a6zokutpndkxgs
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796830231-893559
X-HE-Meta: U2FsdGVkX19QMdWFOjyNJ8/IWMoXUf7ci/V/hP/qYg9JHt/LZ+o6Xj/JY0OZtbkebRlkYvK6hPPOV+Zf9PSMVirairSsaGl5pGa1w9/2Mk6MvGxq9rymp/0ktyipFA1/TtA/yy1vRTtl6xdqrsy9dV9BX9arFHB8N+MvYe0qr71jleh0NmlX+NDiZgtuMdk+TKWRd3jgUqDTOROMXIEDHQn8HRTRUD0sp3YYWRY11QD9+Adz/i0pue7ZY4W1zddhpC5+uxbEz3nLM1qPfkJlr/dtxunjGKvFl3+J2Rn6tmRDdYnK+1XBaW74uG37tt0YOH+0hw30U97pGy0PnQk9oNkN0hJ2o33m43/WM4OHN/bW2aOu7dkFu5OUTgx4yB5/mCf1WwqSnOda7Lr4gPZ9UZ3pax+JuIDGdwTV/zxJlEgzz6ooJRWcs+sr90hub9McvKVtzLim5abPtofknsLp4XmQXSGCSRUW9pa+SNubT489x3tOqDq8UC84Qscwd9Dh3tUCBvQYsx1Yo0Fgj40KnWPiEjJf/FVau1Ro37b2lnpyfPrOgT1dTKHxGxmwZ+ifeM5GdWne787REbysaZQ+Y0TwvHo5u90bfAZzomP5rY4QeY4b5isWLkTQiid32mV4wYF2YUOFpWw11iP8JIYDjQ7Nlmz1eNPpI14kuIiZGZoZ26xV7HW1AUfRjbxcAn4XEj5gXixhvcPEaHtM/4tIRCbz44b2Cgt7oqZYV0DQwIPda/Oh6CLhl/nzd76feBheUSDWcQD42tR/4UsxIMlnWHZ4rvSWFBIbAHrZCCj5Td/qelWkpyKXyP67Hq+JU2JxSPmh+nqHrZbxJZRK5qsFCB4TvMSCagehKQ5PHXYWqbNswzlIlCQ1qN5zq9dGyeiAMc3DPeaC+e0HLJ4OCr5mr84Vg50PvIhJRIbfkTdOMH/gT2hVJwj1lrupeFxx6rpuIAaPMtGJ7YvHacftTpo
 P9XFBAMb
 aFcndIwi+9dW/IgfQn2avt29iEqiDqGNBibV3wAKEzsw5/35xKTglzrFzyDWx32EXOFRXcTFGCVCjFvAwRsditJSxXc6n+KJ/FQRHT9yNKuDz3zofvXupTcCPo82SYYY+/sIEoLnGy0Ng6lV0VA5h0MvLj6MZt0c4d2YiHjSUeG6xx4EnSc7FeXKR589XL8qpcl6Qg5aqbtQydT+pvqnSZlsDsmxQmATtLZRGW/l4Foz8hIF6E8wk0lh5h/svWEgWaga82axbr2Oi9jmHBQFoOPqR48OCoYGiYEEd1df2fe22/I7kA5uFB1UpPyeBBbHIkBb+rnHn8UzYY0BbA0njaRqE2eSMT9qDfWENt1LnP+9I0M0kGgZgtTiskEVAs/mqNMdXvDSNvtA7jn5FQEJdE9zcjney7L9/Jya6vQiDTG1a3IGD8yz/AWW5GLes/7Eb/zaz1Tl0YLFt/s5EGqy0RuA1pnxKvzOoBelrIIRivm6yKC99DyOjoIiHvie8TipHkWUsT7zqLtRJKXpfSKhlGSbop7JjVL9bISAE9SHs14QeTO0zBfF9UFqGrFoSLH/G0Tg09SunY20oLZQI0zGWqsRk1Ugmj3YcfYPDAZDT6bV61U/XzLF4HVo6vTVepxPdgXvdV+zNXo4MFYxDFdNaZlxzfyrQ3dSuAB8DX1jBuC6Svk1h+Led/pvTJLfOFkj3njDZhu7ejSqDsTtt3flvobR/KmeexKvAgu2rKTCIFKUnn+SIEWfKxPiNXBrJl5qH/oWIpfOhwaJkXlTrIl32tYv5CJrdb8nlnsGsjkkXRBj2haEFG2RTW5iTCLAce53TRxpcujsIszKhgQEj/2jSpPbv0Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] exec: unmarked data race on mm->task_size with pagemap_read()
- [Low] exec: unmarked x86 mm->context.flags write races with
  get_gate_vma()
--

commit e200d4bfc9db35c029c87343011321bf85f34e13
Author: Christian Brauner <brauner@kernel.org>

exec: drop exec_update_lock after the credentials are committed

This commit moves the up_write() of exec_update_lock from setup_new_exec()
to begin_new_exec(), right after perf_event_exit_task() runs and the new
credentials are committed.  It also updates the error-path unlocking and
related comments.

> diff --git a/fs/exec.c b/fs/exec.c
> index 767ba093f6493..4c8cc99f90970 100644
> --- a/fs/exec.c
> +++ b/fs/exec.c

[ ... ]

> @@ -1340,6 +1342,10 @@ int begin_new_exec(struct linux_binprm * bprm)
>  	 */
>  	if (task_exec_state_get_dumpable(me) !=3D TASK_DUMPABLE_OWNER)
>  		perf_event_exit_task(me);
> +
> +	/* The mm, exec state and creds are switched. Let readers back in. */
> +	up_write(&me->signal->exec_update_lock);

[Severity: Low]
Can dropping exec_update_lock before SET_PERSONALITY2() introduce an
unmarked data race on x86-64 mm->context.flags?

Once exec_update_lock is released, a remote procfs reader can acquire
the new mm via mm_access() and call get_gate_vma() before
load_elf_binary() sets the personality:

CPU0                              CPU1
begin_new_exec()
  up_write(&exec_update_lock)
                                  proc_maps_open() -> mm_access()
load_elf_binary()
  SET_PERSONALITY2()
    set_personality_64bit()
      __set_bit(..., &mm->context.flags)
                                  ... -> get_gate_vma(mm)
                                    test_bit(..., &mm->context.flags)
                                      <-- data race

set_personality_64bit() and __set_personality_ia32() modify
mm->context.flags with non-atomic __set_bit(), and
__set_personality_x32() writes mm->context.flags =3D 0 directly, while
get_gate_vma() reads it with test_bit().  Under CONFIG_KCSAN_STRICT=3Dy
this produces a KCSAN data-race report.

Switching those writes to set_bit() and WRITE_ONCE() (or dropping the
redundant zero assignment in __set_personality_x32()) would avoid the
race.

[ ... ]

> @@ -1410,7 +1419,6 @@ void setup_new_exec(struct linux_binprm * bprm)
>  	 * some architectures like powerpc
>  	 */
>  	me->mm->task_size =3D TASK_SIZE;
> -	up_write(&me->signal->exec_update_lock);
>  	mutex_unlock(&me->signal->cred_guard_mutex);

[Severity: Low]
Does leaving me->mm->task_size =3D TASK_SIZE outside exec_update_lock
introduce an unmarked data race with pagemap_read()?

mm_alloc() zero-initializes mm->task_size, so after begin_new_exec()
drops exec_update_lock a concurrent /proc/<pid>/pagemap reader can enter
pagemap_read() while setup_new_exec() updates mm->task_size from 0 to
TASK_SIZE:

CPU0                              CPU1
begin_new_exec()
  up_write(&exec_update_lock)
                                  pagemap_open() -> mm_access()
                                  pagemap_read()
                                    end_vaddr =3D mm->task_size;
setup_new_exec()
  me->mm->task_size =3D TASK_SIZE;
                                    if (end < mm->task_size)
                                      <-- data race

pagemap_read() performs three separate unlocked plain loads of
mm->task_size without READ_ONCE(), so it can observe mixed values across
loads and trigger a KCSAN data-race report under default CONFIG_KCSAN=3Dy.

Using WRITE_ONCE(me->mm->task_size, TASK_SIZE) here and reading
mm->task_size once with READ_ONCE() into a local variable in
pagemap_read() would prevent the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-exec-=
update_lock-v3-0-c581732d7247@kernel.org?part=3D14

