Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8CF7606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 22:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVLrct9f
Received: by kanga.kvack.org (Postfix)
	id B15226B05BF; Mon,  7 Dec 2026 17:05:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC6586B05C0; Mon,  7 Dec 2026 17:05:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A03AC6B05C1; Mon,  7 Dec 2026 17:05:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 794B16B05BF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:05:39 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E764CA0977
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:05:38 +0000 (UTC)
X-FDA: 85518569556.10.BA83ACA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 071661C0014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:05:36 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bVLrct9f;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796681137;
	b=sIuEqzHjFXiNKor6bwL6hF3dv5sc7e4BoilZXgC5ax40NpLGUhrFy/6kaGD70rHeVmVZGC
	/TiYjuyQQXqEuP+79nR1dU0zUc/tT2uY1PavWHoOS3ddMMKFJabMxVwoKr4Iwqv1OUE/c0
	Q9dIyyrFnSl7UT+Vn6I4h4CEdwGHELM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796681137;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VZjJJs060e2xvhn3zsrT5BsBGP2Pb0hjw6P9z32q+xc=;
	b=J/uo/BdqEsED8w0z6BSrklTSCmBP1TMeNbhZzBU3vGzmAMhPBbk5VC/PhFXARmOB/IRG0O
	23kC2E/rSiQwRDZEcI91ShJDXvwZlXFmha8g4gRAQNov5CMoEuFdogWhxdeYF8RRzf8p9m
	ZghBNNigQPK/j8nYaWWBPtZLHfsQoG4=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bVLrct9f;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5702444241;
	Mon,  7 Dec 2026 22:05:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1BA41F00936;
	Mon,  7 Dec 2026 22:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681135;
	bh=VZjJJs060e2xvhn3zsrT5BsBGP2Pb0hjw6P9z32q+xc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bVLrct9fHFiGMxwlfLRo3rUBLSWfonjSUAQ0T0gP9HxpozMkRu8lgB/GUatGc0XYx
	 k2weUdGu813wWegKLxDpjh+4jfyDfqpEssANM9mc/e8oFsEdie7f9DMSTmUmRD3Uo2
	 zklgGxhv8N4idYV4EW3FhfgebPO0Pz1G6pw8dZYqxdDZqMTZS0ME8KJ462d9718uU+
	 JXplSHVknnc5IML7BL4cW0l/CacqkJu/Ysmkfk6KjUf3UZnDlE7sHLWRO5LvcAt/gh
	 FwpxJi3N7klGF5hmLtqPyggspBaDJn0I17FNskMFUHYMuv0B5aIClTDUWZRBp3ujBq
	 oaxvvXectHVug==
Message-ID: <sashiko-outbox-255235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 05/21] perf: copy ioctl arguments without
 ctx->mutex held
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-5-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-5-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:05:34 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 071661C0014
X-Rspamd-Server: rspam03
X-Stat-Signature: zdp6rbzm6en9oje3pap8aoe65aoyu3hb
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796681136-931460
X-HE-Meta: U2FsdGVkX18HwVcRddr9kHWSi9gPFLC8F7k9xEghTbXdcuEDwwGxQ+dTwQO9QiWlnyz2VzO+lEyppobiiP8rVj0RV2pHox+P4GdWRWX8zx2VLk4ZrQS827AGC1IqBhr1dKO9z+u14QVhoMXsuD4Gm+p8syHBDVCnsNM4moJfjRqIcH1FvGR8LGpeiQwDcYG7P8sjmxa5kNvtKJ/yGpeaptKL2jMPbOskv8Hpf+4MeZdCeu7juaPDYtkwxn0pWhn8J5TOqiAOGbp+zowH6PqlHPvsu5jKuqAf6hBH1cc7p3L4hX7aZaqCuUsXCEycA4BvBPFJjyr5X9pZlvYqxX0n4RIIXKnHlTfyqOifzer4g3QsMSe/0qZe7hZS2m9ZEqKTqnbHuM4cmXmqmgsih+0qoib/1xv6/8xZo4AI84sL7x/GWDx0HJLXsm7FjfTkOp1/ylhQFrQtU7Fe6LDVkLHJTB09WvERViRbhlRPDeZRUZLF11ZShDCFjVqEp3Zrnhit7fVxXgYNuyZH8fDMmJEdOnDsSj2VfQca/S7jYDvyBhngPSXFojcISs5ri/RM1If7uXKdn/PrY5Fk94P7Wj/tYBfjxWU6/Fb+IcIkhrFZ4wiCTK+MD4AhMKrJOIdGpsj+jYGyKBnb+0SfKeYWMe64lCSObsSgyggKJmPkFQYVVHplLxscqt0P0f9QuG4pBKBq+evBJWPOEHMiYpTdx/RWP12dRJOAekT0FQQ1BFqlEpiEHg7jLWM8NRV+x+wSf2ccVGdWEBfNzcKDk644M+1LzzpA5Lxq7LrDDtk7IEDXn8gyvY2svieHo7E7uXX9Rnw1AsE6sKVPaaFvl5mOOqivkmUsvb+j1W7WFonGSE/s49zeLd//A2UHzFk8fQ8VoxLm08MEfWccHDAXXhwWGf9B3UU+rwwVhtL/KaRjZ7Kx4ORGpbvIp7z0FDK/dwMQBchIokUgX2W+ASrO9f5iQ0o
 arC7IRkZ
 DsW9im5GijNCnb9xPS4qkxWtqYSxAwO236mneOoM6HKZXZwZWmxSlkSvBoVzxyjJw9EXwjHnWoth6Al3XHaBbLup2rCnrZPv7FHNt/AB7TOgJtpuVJUOAddrX32qN5vdTIYCZXGjxK0kTFFgpkYEbd+YTx0F2nwHuCwVOnivAj1mbj8zXmLGHhfO9KjeNOWkqQlfpIEvIjwhAfV+i/FTBK6TBRU6GM7ko6eClNk4s1JIf3kpXNHDyyzzA01BO/f4Hbbwd24g8YxkpKzzJ5Bn7SZuus2Rguog+9bYmOWYoMQ46/OHX0/o/TQQrS6n93fy9nFjHKLIU/Y+sqNeKfWonnTbxo0W9qommsq6/2cOu+Mcbw66NB15ZRRAUfJWY7D717Mo7dQJvMsuKZEFpXApt8Sbj3C8UUJUs1/NGTFIpJuL4Zd+DOWY4ut53BTtluI3ftv50U8GEIq8i/BX3QneYz+bF2r0IXACI0gutl2xWV5h+8kMI8xG3pEzdKBCBJPfO0paaY6+1JRTXIHxdVhg5k+0JtOQFU9t8YlsDowukpVM62+EWkCOYaaflowFtTVBrr9DqZ0Mur3s5YuW7WDdbdq2Kzv5mtXOLS9Y4riQS31PRv8zX8dau2F+v6y4cOoGhOh3xQU99Jwn7jhVdlRLDnHhyxjB40ikQRKwT1GSviQcCfrb+f2P7MbtvPa4fiJrCeWAviujwlqHAnyHfzgpxFygb7nmU3KivCUZsAR3t7Kn2yDYWmTFvdrTm+Hqfncd9ft/RFQzH5Y3wZiMmqe9yDleulBM7o87QRj29ZewlMtYc4qMckaG1dpDhVHOSDbocH+m6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: unmarked data race on event->pmu in perf_ioctl() vs
  __pmu_detach_event()
--

commit 7373d0c2be0c8843e62940debf5bcf71ad3339f9
Author: Christian Brauner <brauner@kernel.org>

perf: copy ioctl arguments without ctx->mutex held

This commit moves userspace copies for PERF_EVENT_IOC_PERIOD,
PERF_EVENT_IOC_ID, PERF_EVENT_IOC_QUERY_BPF, and
PERF_EVENT_IOC_MODIFY_ATTRIBUTES out from under ctx->mutex in
perf_ioctl().

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 68574a7ac68f4..a44d00aa2b4b8 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c

[ ... ]

> @@ -6820,12 +6805,39 @@ static long perf_ioctl(struct file *file, unsigne=
d int cmd, unsigned long arg)
>  			return ret;
>  	}
> =20
> +	/*
> +	 * A copy from or to userspace can sleep in a page fault. Don't hold
> +	 * ctx->mutex for it.
> +	 */

[Severity: Low]
Does perf_event_is_tracing() race with __pmu_detach_event() on event->pmu?

In the PERF_EVENT_IOC_SET_FILTER branch just above, added in commit
"perf: look up address filter files without ctx->mutex held", perf_ioctl()
calls perf_event_is_tracing(event) before acquiring ctx->mutex.
perf_event_is_tracing() reads event->pmu with plain loads, while
__pmu_detach_event() clears event->pmu =3D NULL under ctx->mutex with a
plain store.

CPU0                              CPU1
perf_ioctl(SET_FILTER)            perf_pmu_unregister()
  perf_event_is_tracing(event)      pmu_detach_event()
                                      perf_event_ctx_lock(event)
                                      __pmu_detach_event()
    event->pmu =3D=3D &perf_tracepoint      event->pmu =3D NULL  <-- data r=
ace

When CONFIG_EVENT_TRACING is enabled and a dynamic PMU unregisters
concurrently with PERF_EVENT_IOC_SET_FILTER on an event for that PMU, this
is an unmarked data race on event->pmu that KCSAN can report.  Using
READ_ONCE()/WRITE_ONCE() on event->pmu in perf_event_is_tracing() and
__pmu_detach_event() would annotate the concurrent access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D5

