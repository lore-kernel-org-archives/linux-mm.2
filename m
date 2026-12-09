Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 289FF606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqoFy4Zn
Received: by kanga.kvack.org (Postfix)
	id 3C7756B05B5; Wed,  9 Dec 2026 10:11:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3A04A6B05B6; Wed,  9 Dec 2026 10:11:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B5A56B05B7; Wed,  9 Dec 2026 10:11:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 072896B05B5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:11:46 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9D07FA7F3C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:11:46 +0000 (UTC)
X-FDA: 85524784212.18.3ECF1F5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id BBDBA40007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:11:44 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QqoFy4Zn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796829105;
	b=GARJ2VqNwuW4a0C8MaRD4uCLrGVAb7Vk1Pdjd1VTLQ1fc+gJ7kTHS6GZfGd3CMnN7kM65G
	+xZHidG+4DHtalRrm3wFSTq3okfDo/pDvCx0V77CqC7k86QMasNXBxXgWxWLEluQmKpZH3
	4F99FuMr8L9NH8PIhdHDgWN13CO0e8w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796829105;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fjcYsRRmOD69KBh6DzuT5+AlQpvP+QvFDwCOY62RzX8=;
	b=aB0xsKnfIl9TcUd2THPWFHNV/gFtyaPB0VGwvOXDlSJORBbXWe3pe7tmP0NQ3PhR5j/bnn
	G4FqNVVIsNVKmj0DraXd195qcoFcAQn37kixGxMK+ET5kP8BEOvOmLq2j98lhC+ymO4v6Q
	fniuGrS3m9soaTOFcEV1gXHcyyIpKdU=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QqoFy4Zn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ED5E744A19;
	Wed,  9 Dec 2026 15:11:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CD3C1F00A04;
	Wed,  9 Dec 2026 15:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829103;
	bh=fjcYsRRmOD69KBh6DzuT5+AlQpvP+QvFDwCOY62RzX8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QqoFy4ZnSGsQESM1UOIZHqWyX4ocJDNWe7PeDWCu4ObEalhO4P+7+NmDJbOFx6aJ+
	 9LPJcB6ri9HT8182sDV3SStPgohid6XBmtOtd5OavnHu8eW6ePnEvcR2JAHCmmc9Fn
	 5ifScdgHag4KYAjBiLkFy7YYy2RNBvaBRaxVFOcb7C6abDEzDoaRNpiEwJasvKRjeU
	 RyRtKaog/IMcJ0MePGzD0jETysMYQuuQ4Z+CIVumUy5z3ohKsVLDjq3mj90dnk4RHc
	 ItzAl08tRFg0zTRxhWbgWMF0RXhjuofzYR4Y6kpPQFY1Q2qy3Cktwvq3rURw3M8f+K
	 756WPGBv2nlhQ==
Message-ID: <sashiko-outbox-259004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 05/26] perf: copy ioctl arguments without
 ctx->mutex held
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-5-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-5-c581732d7247@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 15:11:42 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: BBDBA40007
X-Stat-Signature: ndphgm7dchn8i5fqd339qo67yhke8zhw
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796829104-848860
X-HE-Meta: U2FsdGVkX1/uLN2u5s6UB0P6sO3ZzCuucc4sXbpE2O4ACzFKjmuIPmudlfD7rkBv/GlGBvsb7cfBqgZsPYqEAeZ1q7bc8DcvIBAFnOXnwJwiC36FdDuTDqDQrioWKDCUIJEi3c4Q/BFYot1uwYtrTqLXFmlBH1KQXO1jAarGIrlYGcSHSIO2bdQYnqv+wGU+zbw1WK2rYh5AJkqo6cqlj9lGN90Nx1u/+w8Ix8uZw4N6Dj1NzHD9Jfv75eL3xk0tjxQSKduQ7ZrxRZ48uo9whkQcP/6x3NH7NEbX+6pRt5Y/TzT2zbVuLYRhMrMXXBBLqZEztq/qyPV4jm9b/JCsM64do/Db9mLcNh4haxg7ROShQKTivSzN/zI7NFNzARaG9Bpx607nF41Gx8TxzVCtEFFVSK0wV3xj74/iNOfWtdIi1c/tvkSEdgXLYwTidVHV4srKdl77XVbPCjdVlb7930W4g8fk/7UYnQFk89DuUWuhBgH9z3nclI37nHZEm1fm7PXbr2nz9zfVYeGXhmewjk+xfWRl9FLMPJ58y7Xut/iS+ZBl98w0oUPMdlzIHsM6kdwUGy6q4qEryswoqVntcFDST4Fffj4PhogUpalYCcIGth+SK+VK+tawfVmZdSKWg+1qLLGPU8J8ftsuSO6duODg5e2LhR9ZTIdPN4jTer61EF8OGIEZ6GqCuknUP6cTcDI3P4iJvpIgg7oMoOtboFskfjHGhBZOh1FPCFwxBgjTIIOR+zD91DvY1CODKiWKk0hUmKQozCqucQ0SCELGs8f4s9YGoXiKpfo38ckuPHlyTlFGdLsOQmfkh+wiEEQSoePn3/Q5dqh4Eksr02tur0uAMWo2tWW73O3NBXQY4EC8TonADMzbehX2rpyRboqnyr92ZOkxtAXWlSJnK3fYnki+b7SmnZ0hevUFV5ZXe36hxu6Ob2SYhWx9L0DRI6d4Fb8wcq+/kW6mRiQaic/
 PE9hE3ce
 BkFloEKxFFY6isFYWPdrqM+1MZng9zykjc4o+M75OXhobhB4rKlJeRDXgeV2jDn3CnK8t8OylGlMMyNvNnvfqF5Qb4jSbssvEBjUYwN6dEOisjZmjmsIUfGJJbK7lwAs6VHJZ06JdNjhntUMR0I+Ewq+g1z4t1Er68SbKlHYxzXNMyOFMly6Sa1J3RCiVTTKvyM8O0wk8GvS7rA2U/SMPSRqr+FX2MT5RcXFhl2oJ8POQQV/7UjupZyc7fxEcvjJW4qEXJtK1z5l9nyt6kP2YNgFKitBnzAKTttdU6wbOulRbwHO5uzwVNoFAymPuWfyKRuosoArGgcAEOfNx055e3qpUwZI3PdxX8Gj7esH8nwlow1YlPulSv6ocjuVbwu2x4/Lucov1lJQ9NvwIf84O2N/ReN9MhHXsJMY4MA9BrAkMbNRHE0tSTXzVSShN5GivyWaXsepxGjBUZYF4uCX/b6rBY1yWVMPtsciaE5/Qif22YCokN7SR0e/COTRb16VqzAOz2aW+QZE3Alg1okzq1NuhNmfb4vQgRZVoFeNf7Ws3BV57zP9p6zpxel+FJL1eymQBeAB4ZyefBRpZAHoo6rlTvZwVYScbuWDNU+eJV5lQFbUi9ZXxV5oUL8AtAtpQEVdsslQPNMZH2FbFM9NF9M6wpBxmofc6vONxJad5uDTesmI11PE2lhvqXtjRunh/8Bjm0XWIY++qGW7DzDsfzYdTrkhfLC2Nax/un91jBpt6+w7jvh5HysNXWnv02KPSoCgct1TAz+4zX81eHkxuoOubgQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf: redundant stack zeroing and bloat in struct perf_ioctl_ctx
- [Low] perf: unmarked data race on event->pmu in perf_ioctl() vs
  __pmu_detach_event()
--

commit 18e8db4cd6b27960cbde517ba07cf8b8d96faf1d
Author: Christian Brauner <brauner@kernel.org>

perf: copy ioctl arguments without ctx->mutex held

This commit moves userspace copies for PERF_EVENT_IOC_PERIOD,
PERF_EVENT_IOC_ID, PERF_EVENT_IOC_QUERY_BPF, and
PERF_EVENT_IOC_MODIFY_ATTRIBUTES out of _perf_ioctl() so they happen
without ctx->mutex held.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 319bd0aed7d6f..e98c32a96f8d2 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -6650,10 +6650,16 @@ static int __perf_event_set_bpf_prog(struct perf_=
event *event,
>  				     struct bpf_prog *prog,
>  				     u64 bpf_cookie);
> =20
> +/*
> + * What perf_ioctl() gathers before it takes ctx->mutex and what it copi=
es
> + * back once it dropped it.
> + */
>  struct perf_ioctl_ctx {
>  	unsigned int cmd;
>  	unsigned long arg;
>  	struct list_head filters;
> +	u64 value;
> +	struct perf_event_attr attr;
>  };

[Severity: Low]
Does embedding struct perf_event_attr in struct perf_ioctl_ctx add
unnecessary stack usage and zeroing to every perf_ioctl() call?

struct perf_event_attr is 176 bytes, growing struct perf_ioctl_ctx on the
stack from 32 to 216 bytes even though filters, value, and attr are
mutually exclusive.

Because perf_ioctl() uses a partial designated initializer for ic, every
ioctl call zero-fills the omitted 184 bytes (which perf_copy_attr()
already zeroes with memset()), and PERF_EVENT_IOC_SET_FILTER carries the
unused 176 bytes across kern_path().

Putting the command-specific fields in a union (or keeping attr scoped to
PERF_EVENT_IOC_MODIFY_ATTRIBUTES) and initializing ic.cmd, ic.arg, and
ic.filters explicitly would avoid both.

[ ... ]

> @@ -6827,12 +6812,39 @@ static long perf_ioctl(struct file *file, unsigne=
d int cmd, unsigned long arg)
>  			return ret;
>  	}
> =20
> +	/*
> +	 * A copy from or to userspace can sleep in a page fault. Don't hold
> +	 * ctx->mutex for it.
> +	 */

[Severity: Low]
Is there an unmarked data race on event->pmu between perf_ioctl() and
__pmu_detach_event()?

In commit "perf: look up address filter files without ctx->mutex held",
the PERF_EVENT_IOC_SET_FILTER block right above was moved before
perf_event_ctx_lock().

While it reads event->cpu and event->attach_state with READ_ONCE(),
perf_event_is_tracing() reads event->pmu with plain loads, racing with
__pmu_detach_event() clearing event->pmu without WRITE_ONCE():

CPU0                                CPU1
perf_ioctl()                        perf_pmu_unregister()
  perf_event_is_tracing(event)        ...
                                      pmu_detach_event()
                                        mutex_lock(&ctx->mutex)
                                        __pmu_detach_event()
    event->pmu =3D=3D &perf_tracepoint        event->pmu =3D NULL;  <-- dat=
a race

Dynamically unregistered PMUs are distinct from the built-in tracing PMUs,
so the comparisons still evaluate to false, but this triggers a KCSAN data
race warning when PERF_EVENT_IOC_SET_FILTER races with driver unbind or
module unload.

Using READ_ONCE() in perf_event_is_tracing() and WRITE_ONCE() in
__pmu_detach_event() would fix the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-exec-=
update_lock-v3-0-c581732d7247@kernel.org?part=3D5

