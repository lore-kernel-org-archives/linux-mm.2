Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F03C9606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6ZVIFGu
Received: by kanga.kvack.org (Postfix)
	id E9AFD6B05C7; Mon,  7 Dec 2026 16:48:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E72866B05C9; Mon,  7 Dec 2026 16:48:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DAF646B05CA; Mon,  7 Dec 2026 16:48:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B9B116B05C7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:48:33 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2C2C3120B04
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:48:33 +0000 (UTC)
X-FDA: 85518526506.02.07362E7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 850854000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:48:31 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z6ZVIFGu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796680111;
	b=QFhL+zNz+EISHsVwucyZmnDma+LW8e0FVILS1RgOiY3MMrvFevZAMIPfABENpWkoEcVRFw
	nn7KWk0HscvCt19nR3Br3heSQm38AOwzb0OVEI6pA9IV4ME3TYyTCjAfCov2MSAv6sijex
	JeXtERZXiG8upyTBCFWnnsUiMvycjcE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796680111;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TzAx0TsOdgvqOZMWlRnMqc3U+VF5qFVR/nUUz7W6FXc=;
	b=7ueO8xZokp1RIYM1BRAv/1VW61NIojYHezI8oSyTgJIDQI0XIVUQvLQ0HIROeN7y2DUd16
	Fc/Y6wqy5IYj13BjgrpxDTa3e8E0sx/ri8CKa1qJP4vEOa0wEf39mT90pKYDWhc9daqOug
	7CJ0j6As6tXpMGtat1cLKrKkp/jsmp4=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z6ZVIFGu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B1AAC41228;
	Mon,  7 Dec 2026 21:48:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A90B1F00A04;
	Mon,  7 Dec 2026 21:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680110;
	bh=TzAx0TsOdgvqOZMWlRnMqc3U+VF5qFVR/nUUz7W6FXc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z6ZVIFGu+cD8oR9YDV/hJd68rG4rVFp8+DK7seinii1uhbtQuoyyVEsUg4eVLXijX
	 cAfQE7y5av/wi4DKUNCFDP9EGDLiKsINLRZZXOaKnBjkFldW+SNn8rI2y5i1/psb17
	 HKwfyLuDLAsFI0DUZOLo2XDCxUk7JCDG8rFW0PpyfsYM4amgBVqmTpMAzhv4Poqb9m
	 WehI4FJOx/zNDB6sRnnE87QBO+INtUG2+LiV0Z6XIuG7hbtMrt376t5LezQDzMFovk
	 skOLCihFVZ6b/CXT0T3Y4lF3+H6BPVw53jVQ5FTsw8JOGtYOnJwx18QRaOg84VLxK3
	 VCJMvdv1C2Kbg==
Message-ID: <sashiko-outbox-255204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 04/21] perf: look up address filter files without
 ctx->mutex held
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-4-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-4-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:48:29 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: jn3cehggusgnq1gimwh7djjtctop7nrf
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 850854000F
X-HE-Tag: 1796680111-110686
X-HE-Meta: U2FsdGVkX19lgf4wQoVcUuGJlCmu9D6w1CRulzyahafl3WEBLYm5ZnioiRTxo/Y5j/Yu5v/nBmDEJMB+IZH8CvdVHigDuUyjx1Yzhlq4dgt0hd5Qd8Db2gnywOR/TkCBsQ+aFfopEPay2h4r1AKH0pUok09FR2KRm2dzdfk2W1Dt92wvMQ7BkHKSWT6VTMzKtKYAMh6qX/OndFLH7lkrFtoK7+v1cc8xZUAh7brM01yU44NXttRonBK+A4NVC1pkVENFsKwQSN9AqQZ+E6skQbJoPecxxGKrmysft6KEUlNJ2rMkbD9/DOPBJTPe4VapLOD+o7JXAl37oAYYdqAHE2ip4qQEEyt/WcMPPlzq6oWU22FQYO1nzCVA6bKvA9SnNgPAuN4j56HLSMUTFbgdsPzWoIG9EMLpNvwRR04wpbvFtBipdKimFWHyjd0y/6oiu9RudxiBpxrQPol/J+p3YeXwhL3JJaiyKCSv2bkuxHHhUHM5Y+f8jsPCJ8v0l8DxdF/v3kS2pM6xxe2YFzyh1AUf4Gqrz7DPceu9nWy4zTBCbK5rQxIk0Vy+LaRQGpHiEw7nDQ0Q1rp3LMhHSQ0ij1ZFThlyCj1NZb1huKtzHX0vtNwF5/Iw06MmMyVNj7gp4ELgadyG5EyJzINWtEbML5mX4eSlmgkdRVxoVtyD7PaSaX9NjRA2+DU0GCbzfYjTh1LJUvyLcnf0/wOTeflWH52Z2FOf/yYQjLEHlBfJR8LdZDa7dvrMLGh5vPKhez40IC+Gakydox+RSHyYB7hPKlvVwSAwKu8rTzo+ENKmHoPfsv/vIjGaXvx66INLlo89eoMcQ4bQycGEYKdTn6lfcWFBYPe6HOwLjvzME3MMNiC7ON5JrnftD0+EN0BckFxkYXpc/hvKecQRzODrdmYXICIoL0zlBkmCpOriq6C9LjSlj2VgmWnt9XycFtv7ibRIoTonYERL/+kOdRv45OF
 RRCH7Dja
 6Q9uI99Ugv7oOTbPADRtll8kGyy4nqX9n5R2zu4bK6PtkDXO7A2p+4wPSu5STFLYCfES/qHUNKrXtr6KzPmVb1sfjIc/hj4oOi24kgkaI/rr5a+2B/mOWX4zF3AuJQjYBwMdWmTKPRddbAb/tVCatPORxjJmGoG7EvqB1ZjmOvJdYSlsYerSvDnbNGG14001sU5TyAr5umrn3RONy/PPMQBc0+cIXfybNDG2yioIkRTtBN5nqGhM26iE0aWJ796aGYR6UKmoZnH9BLPzgRQBuaspWrEcehVahgoVIT91RWOGgKJeBqePBChtzfI8QhLaNQmmDiHF7hG7dpjlgYv1rjV2gnUknTw8q0tt3uOBSlqgI1HfMNnAu+NwwHDVyEDV792xU2eE0zu6ZYYjW9Ebh9M7FH3Htig2A6q92bfgGs0/VXIAD4Xl5zyYK2w5oVceLhzoSpZMYGmXOdsdNEKiBzX4t+4KIdIWs+KP52Uxao+2r+SOHadGoki8UxmcfAOs73CY1efa/mN8zHZTsDt7/kGn/xugVNcQcZYb394IN6VhDSQm0EmdZq41RYNrl+xZK+yYTHZENXQrII8O/vLn5MCk3G4fZJPr+mDE9v6gfu+UxRXTlEh+GuXgZtAsy87yB0WrgY4O3aYJjUXJAEHgdSVL8bfQoG0aCNEgAnG0wHVHQ81ZMs2/jPzDQx6cdwvQAZLDXVF/4QPkG7Znx+jC41Mzplm/hUd1jIju/U5GfM1xJz3TtMhAiIv9jdovF4cFZyZ05PX9HlmSVKLcjA4tcpohUjyEHpIG37VUPsG0R34Lzw6JqZ2nrd/L1SR5bJLz7vyX0FYaU2EKBTbEVNXzg0WJKSNl4v63vws6talH9rcMp/wYvP/d6gJj7Ww==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf: perf_ioctl() parses addr filters before checking
  support or revocation
- [Low] perf: unlocked event->pmu reads in perf_event_is_tracing() race
  with detach
- [Low] perf: unpaired READ_ONCE() on attach_state and cpu in
  perf_ioctl()
--

commit 6a9074ee608c159fe628bf466e6edaf093dbb1f8
Author: Peter Zijlstra <peterz@infradead.org>

perf: look up address filter files without ctx->mutex held

This commit moves address filter parsing and tracepoint filter setup out
from under ctx->mutex into perf_ioctl() so kern_path() lookups no longer
invert lock ordering with exec_update_lock.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 45b160eef6f62..68574a7ac68f4 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c

[ ... ]

> @@ -6773,10 +6794,38 @@ static long perf_ioctl(struct file *file, unsigne=
d int cmd, unsigned long arg)
>  	if (ret)
>  		return ret;
> =20
> +	if (cmd =3D=3D PERF_EVENT_IOC_SET_FILTER) {
> +		int cpu =3D READ_ONCE(event->cpu);
> +		int node =3D cpu =3D=3D -1 ? NUMA_NO_NODE : cpu_to_node(cpu);
> +		bool task =3D READ_ONCE(event->attach_state) & PERF_ATTACH_TASK;

[Severity: Low]
Can these unlocked READ_ONCE() reads of event->cpu and event->attach_state
trigger KCSAN data-race warnings against concurrent plain writes?

Under ctx->mutex, __perf_pmu_install_event() still updates event->cpu
with a plain store during perf_pmu_migrate_context(), and
list_del_event() and other lifecycle helpers modify event->attach_state
with plain read-modify-write operations.

Using WRITE_ONCE() in __perf_pmu_install_event() and checking
event->hw.target !=3D NULL (or marking the attach_state writers with
WRITE_ONCE()) would avoid both KCSAN data races.

> +		char *filter_str __free(kfree) =3D
> +			strndup_user((void __user *)arg, PAGE_SIZE);
> +
> +		if (IS_ERR(filter_str))
> +			return PTR_ERR(filter_str);
> +
> +#ifdef CONFIG_EVENT_TRACING
> +		if (perf_event_is_tracing(event)) {

[Severity: Low]
Does calling perf_event_is_tracing() without ctx->mutex introduce a data
race on event->pmu?

perf_event_is_tracing() reads event->pmu up to three times without
READ_ONCE(), while perf_pmu_unregister() -> __pmu_detach_event()
concurrently writes event->pmu =3D NULL with a plain store under
ctx->mutex.

Reading event->pmu once with READ_ONCE() in perf_event_is_tracing() and
using WRITE_ONCE() in __pmu_detach_event() would avoid KCSAN warnings.

> +			ret =3D perf_allow_kernel();
> +			if (ret)
> +				return ret;
> +
> +			return ftrace_profile_set_filter(event, event->attr.config,
> +							filter_str);
> +		}
> +#endif
> +		ret =3D perf_event_parse_addr_filter(node, task, filter_str,
> +						   &ic.filters);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Should perf_ioctl() check for revocation and address-filter support before
calling perf_event_parse_addr_filter()?

Previously, _perf_ioctl() rejected revoked events and
perf_event_set_filter() checked has_addr_filter() before parsing.  Now,
PERF_EVENT_IOC_SET_FILTER on an unsupported event (such as
PERF_TYPE_SOFTWARE) or a revoked event runs kern_path() before failing.

This is also a UAPI regression: unsupported events can now return parser
or VFS errors (such as -ENOENT or -EOPNOTSUPP) instead of -EINVAL, and
revoked events can return -EFAULT or parser errors instead of -ENODEV.

Since perf_event_alloc() sets event->addr_filter_ranges only when
has_addr_filter(event) is true and keeps it until free_event_rcu(),
perf_ioctl() could check READ_ONCE(event->state) <=3D PERF_EVENT_STATE_REVO=
KED
and !event->addr_filter_ranges before parsing without ctx->mutex.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D4

