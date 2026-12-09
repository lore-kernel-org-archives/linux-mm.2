Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD238606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/aR5ss0
Received: by kanga.kvack.org (Postfix)
	id 8194A6B05B0; Wed,  9 Dec 2026 10:16:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F0676B05B1; Wed,  9 Dec 2026 10:16:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 72D826B05B7; Wed,  9 Dec 2026 10:16:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4ECB26B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:16:41 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C678AC044B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:16:40 +0000 (UTC)
X-FDA: 85524796560.27.DB919EC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 26AF2140016
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:16:36 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="O/aR5ss0";
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796829397;
	b=Qxc1drIfpZ3+qnx4RTVz9pbWP8Y1q503f28WbPy3JCK1YXMqoPz2p4NlED9x7rcFXnUgbu
	LLlwAs2bnjIfUdF52vlRa0LFP0+anlm/pTdnJ2ckKgLIv5zu5kTVqa+kObhNMZzFTKhvQU
	KFVo/gUWEGxAML9SDsb5ocNtbGVmxQg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796829397;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dqFvsVtSXpkIaArkTkdnZvVSsozb1njjIIBpng7iavg=;
	b=MLKACTKnxTL+UGvMuV+xfOvmCT10C8TzKZSnzoCZQzJ/m4gyDx/lIKbPbfhRKpZfBONwS5
	n+es0INqyt6Rm7pq6vDZU/VYEFdg/sVGf841F3pGYkk38ZX+Shx6CujIvSM2IizaqSpcuP
	bTH8ozitg+Sa+twmi7qseMKUewlrAk8=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="O/aR5ss0";
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 541F541247;
	Wed,  9 Dec 2026 15:16:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC7A21F0092B;
	Wed,  9 Dec 2026 15:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829396;
	bh=dqFvsVtSXpkIaArkTkdnZvVSsozb1njjIIBpng7iavg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O/aR5ss09rGVuZ8DFUslHByQtdh1dPLrc6dWZ+xEXJcQv+v6Lhro4lG5AvNwQaZfh
	 TQrjnGDRgEHLQXGThB6hleH5dzst4rRXsjgUiFmRB+kSbnzThrLx7+TuT9mP+vukdk
	 XFCyoXa2aru7z4dzj18ZOorq2Lkbc77MOYGGmOb0Wwc+Fg/iiM6DqTaaqCEEGj8Ies
	 aGvvjjpG0JZStNK8aYf1hONUJUxnvOeH/xdAxSy+S83wSUJNr/hTGOaC5TgEi62ZRJ
	 UTuTfXubJVf366/mcXp04intMjKf5hPCGuVBbhOjiwYb/EczjBK+oQRFkesBZxT/U7
	 Yx3o0UUAV7tfQ==
Message-ID: <sashiko-outbox-259019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 04/26] perf: look up address filter files without
 ctx->mutex held
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-4-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-4-c581732d7247@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 15:16:35 +0000
X-Stat-Signature: d6sjzmsh4hgr5gj9zgphewunp53i41qk
X-Rspam-User:
X-Rspamd-Queue-Id: 26AF2140016
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796829396-693703
X-HE-Meta: U2FsdGVkX1+abQQqp/j3pDsPsJZxTN88MRSa4kr0WNqUylQFjWeMJbAo8mciZsevSaZyZiKVNy+t1WieOKordBZViM4GhHLkRJFAbYLBCbKln4GtDUMn5paK1NYq79lB+roDyVaCXHdyGX8hV4/nugBhS3lkfvjNcUKNe18KED+oGNXKQ/tZ7aqzjPUzXlUtIQJVxDoisZu50Pbs9pKZFvll0NZvuVoBpt5Xfq0rU3DzFFatNLJc2h6dWJGE3Qfh7XkdXdsWRimWbP8LQc3LOMI4Q/ppyKST/iKdA/QofdvWoTZeprJhMapjETJzyNyoQ18hQMHzbzAzt0AMyaSkIodfy+EE39me/iEuXwIu4T3h0p5RZ9yx7jD9AjjCbWjcLEWXiWE/AO5P4o/wWb0gw+pS7QpD5b422ypJfLMJeECfkBiLJVV/PU2aXaIdIbfse1sEQPs+n69+2qqPhG6E0mDLCgz20eBhJSSHhbOzUmtb4rLqyhzoZQtgg3L4EUq1iycGt72g6RpCeQ0VcfTI6DZ3sZcLOJ+ALTPHkVbPda8ik+nIDjmY5NP/SMTV2Izksu4hKKfconHxHRvR7IZ2iYalLbS2fgWJ8rgyQaZufhhaWLUp+VsmFTPI9eNbAae3YH0kir5FawGm85c6Hh9XhIXeGwSvIJ+Y77MZ8rjGuQ1y5QoKQcObZqnMpNm1ctUx7bv6qSQ/xXpZZvnBvBOZMtaBvbWJiazPlbbH5nVOL9YUlgExlZMH1akCX2DMZqm/pUsd06kt3dJ1FP5VBVeaAPdvj5FaIaf3jDnnH0T9sMC26R1fJQYFj2hmnXeX2dLb0+5e9X6TbFskulB/WS/vWxUeK7GQhFzjZpkJBIR1IM5+Z0FM6HknFoJ+R1jpFLoR7JLfgc8hzqbYpGDZFOQ0cyd8MD4QKNjoY299K/yha7L8WbR2RK+4HQb3Lv9DqfLtrNomzE+TCUotpuJGtDT
 DcdJ+na+
 kj6kEftGcx9Kiqk2kkx2tpyhe693dvC4fi4xhXKq2Vht8j04rusZ2iHD+hWJt6SccxSxLE2QaTdcjBwhCKP5d9imGrkfBD+bsRt2zQFm2KzeZwFIJpEVe7d7jthIz+vs54h6hr9bko5Hj38bEfuJO0+x4h4n0D6C540vk5UZ4og1c/ciEoUkKbFn4wmgfSMnulnKJc086LOao1Oeq7fq7CPedyZKHQBdIxqtB/avccR7d2dzSmQtE9m7ZG6b6b/TR0cavPsOtHpasJVJ2ClCbtugMu/BVN6dJZRg6A2bUEYN6h1LP9JPxjkF7OEJDWsezwwMgrCxPfI3geXjHc/mplhThjRnDa8ycpH9malSC17AjLMbEIFGdOkyiPCqg8MOKUIAGjhNCrvdOXlQgWDLtfr3Zup5kMxPbf0vAkUH1oPaI6Zms0eKzxV0bNDauj594ThBwg1x+EkPpxCRYH8eerER4GGf4QJWfuZw6GxdAjNqvunofG+00q00gWfzQX7L2T8Vko16SW+ZJYjra/jBmpIroGcBLOBcReMqLMKSumX5VTnfuibUP3wTVOYI61UD0gjHYyFhL4ZVhy4q3rcEQTUQW3DMxb88dhg9lRo/BnwxcfvbZ5iqe/dEPmf8R/wJPiuexXPAlSHaAHcHqfgx2hcsO6phkZSNGZcU/y6qRZegk8qtljmUfu7ZOjH3IPzm00MhgxN6wkPK7XmSgrRRxTdkx7Rvuo0IGr7HPqVBTbeWEUdrBzoI9UMj7ytNX/oWibcsPSpocRM68yLXEhZw+Grskahmv4Xe1ST18Q4e00ETN63QmoR+rq1MpYNcei+WzFL0HQRBJzCv6Hy0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf: perf_ioctl() skips revoked check before
  PERF_EVENT_IOC_SET_FILTER
- [Low] perf: unlocked event->pmu reads in perf_event_is_tracing() race
  with detach
- [Low] perf: unpaired READ_ONCE() on cpu and attach_state in
  perf_ioctl()
--

commit 1ff799d82a57861d235d7704ff1f4d4e9faaecc2
Author: Peter Zijlstra <peterz@infradead.org>

perf: look up address filter files without ctx->mutex held

This commit moves PERF_EVENT_IOC_SET_FILTER string copying, tracepoint
filter setup, and address filter parsing into perf_ioctl() before
acquiring ctx->mutex, avoiding lock inversion between ctx->mutex and
exec_update_lock during kern_path().

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 45b160eef6f62..319bd0aed7d6f 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c

[ ... ]

> @@ -6773,10 +6794,45 @@ static long perf_ioctl(struct file *file, unsigne=
d int cmd, unsigned long arg)
>  	if (ret)
>  		return ret;
> =20
> +	if (cmd =3D=3D PERF_EVENT_IOC_SET_FILTER) {
> +		int cpu =3D READ_ONCE(event->cpu);
> +		int node =3D cpu =3D=3D -1 ? NUMA_NO_NODE : cpu_to_node(cpu);
> +		bool task =3D READ_ONCE(event->attach_state) & PERF_ATTACH_TASK;

[Severity: Low]
Can these READ_ONCE() calls trigger KCSAN data races with unmarked
writers under ctx->mutex?

event->attach_state is updated with plain read-modify-writes in
list_del_event(), and event->cpu is written with a plain store in
__perf_pmu_install_event() during perf_pmu_migrate_context().

Pairing those stores with WRITE_ONCE() (or checking event->hw.target
for the per-task test) avoids KCSAN warnings.

> +		char *filter_str __free(kfree) =3D
> +			strndup_user((void __user *)arg, PAGE_SIZE);
> +
> +		if (IS_ERR(filter_str))
> +			return PTR_ERR(filter_str);
> +
> +#ifdef CONFIG_EVENT_TRACING
> +		if (perf_event_is_tracing(event)) {
> +			ret =3D perf_allow_kernel();
> +			if (ret)
> +				return ret;
> +
> +			return ftrace_profile_set_filter(event, event->attr.config,
> +							filter_str);
> +		}
> +#endif

[Severity: Low]
Does calling perf_event_is_tracing() before perf_event_ctx_lock()
introduce a data race on event->pmu?

CPU0                              CPU1
perf_ioctl()                      perf_pmu_unregister()
  perf_event_is_tracing(event)      pmu_detach_event()
    event->pmu =3D=3D &perf_tracepoint    __pmu_detach_event()
                                        event->pmu =3D NULL;  <-- data race

perf_event_is_tracing() performs up to three plain reads of event->pmu
while __pmu_detach_event() clears it with a plain store under
ctx->mutex.  This triggers KCSAN data-race warnings on removable PMUs;
using READ_ONCE() and WRITE_ONCE() on event->pmu avoids the race.

> +		/*
> +		 * The ranges are allocated when the pmu has address filters
> +		 * and stay until the event is freed.
> +		 */
> +		if (!event->addr_filter_ranges)
> +			return -EINVAL;
> +
> +		ret =3D perf_event_parse_addr_filter(node, task, filter_str,
> +						   &ic.filters);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Does skipping the PERF_EVENT_STATE_REVOKED check here regress the error
behavior for revoked events?

Previously _perf_ioctl() returned -ENODEV before copying or parsing the
filter string.  Now a revoked event without address filters returns
-EINVAL at !event->addr_filter_ranges instead of -ENODEV.

A revoked address-filter event (such as coresight-etm-perf after
perf_pmu_unregister(), where addr_filter_ranges stays allocated until
free_event_rcu()) still runs strndup_user() and kern_path(), returning
parse or lookup errors instead of -ENODEV.

Checking READ_ONCE(event->state) <=3D PERF_EVENT_STATE_REVOKED before
strndup_user() preserves the -ENODEV behavior for already-revoked
events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-exec-=
update_lock-v3-0-c581732d7247@kernel.org?part=3D4

