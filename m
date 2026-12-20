Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79B2B606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 22:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmQsZZuh
Received: by kanga.kvack.org (Postfix)
	id 6E3E56B05B2; Sun, 20 Dec 2026 17:54:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66D316B05B3; Sun, 20 Dec 2026 17:54:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 535106B05B4; Sun, 20 Dec 2026 17:54:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 247936B05B2
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:54:58 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8AE82C1329
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:54:57 +0000 (UTC)
X-FDA: 85565868234.22.B86F752
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id D9B64140006
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:54:55 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FmQsZZuh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797807296;
	b=14guR5wgrO2Y7hfNSsZQNO3Bpf96TSYb9Ou7j56BFwf9VMvIjfSik1aFCYk2VccAS+N1Ls
	YxZ62MJgCtH3d7ckspBvJr3q2Sc7veaXZb1R5SLr2GWhb+xp1yRNtxo4jhMrVhLPVYgCo5
	4APH4Q7mTAzXHo7zNA9DAuy37oS2A/A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797807296;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yoOv+DVLGJuDG82s1oss2AysDZX9FW1VOwxwZ1fCUpY=;
	b=MLJxeNHNFX/aWzTXb6dSALs/N7b9/7gQk4dVu6nhrx7bw6EGvh2+eddC1x1ZSYfm1bieEm
	vgRKsBfdgbztP6a2NmPmptKrEbQvy+bxguHzPFkIBqbzm2un4OJOQLQ5ykHD4Xtlau4zeu
	2AQ90TzYm8Z7YgydKlGQNa1ARzaIJ58=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FmQsZZuh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D03D843DE8;
	Sun, 20 Dec 2026 22:54:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6371F000D9;
	Sun, 20 Dec 2026 22:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797807294;
	bh=yoOv+DVLGJuDG82s1oss2AysDZX9FW1VOwxwZ1fCUpY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FmQsZZuhueLK+Z9tbOsmstoZcDQZN67uEl2EzJjKZq+1oHVAuANFMuD40T/7Ioc/R
	 K3N5jDYhPEuTndoy81SQtllQCjkgjqtjUO7KxKszCOgSUwdJ3VoghZIKLRb8h2HNQ9
	 X7jRbKfl44/j5RuNd9JOFnh2c/Hf/fhDezDJi5m15nB45m/XHSLYFDjnUmBrbNxr4H
	 Q+1tjgkvMwm4mtAJQVwI3OysvMsGhYZgNXUPaXLjdjMGGOAjQr4bwHOKCQnaPgusp4
	 i3N4002VP4upc9CIYQKiveN7w+nRPqsNKjHMZk7IH0fLK6YTjMoirXYurmjufnhiBo
	 gjhjprSj6/kXg==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	dave@stgolabs.net,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org
Subject: Re: [RFC PATCH v6 0/9] mm/damon: PMU-agnostic hardware-sampled producer
Date: Sun, 20 Dec 2026 14:54:46 -0800
Message-ID: <20261220225447.112200-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220193733.65292-1-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4kraq1qe6w8ryaswddqzuca5s4e5e33e
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D9B64140006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797807295-649019
X-HE-Meta: U2FsdGVkX18d6hhk5hq4fld9aJPDFR80kePcR4GVgu98oUyKqs3WQYnzHn8I/VQ9DlU4yZhpqBM5Y9Pp2CeYU0H2RNV47sTe2Amfc2V0JPPMfw5HSJLXbb/v9mKfF0m8Fx31TX2W6fjcw5JiAPA5JN/15QMCbxIa6wHxTdFYdFR1aHrCGcontvj/f3wybJI1WT1TDXlgtoh5qDCe1Z2NSkbaRcwBWGOyc2639sal0a1L1iMaoCs28WZAVopnQYHdhYNzsggCS6mkP1RkmN0+VHItkQkim9r7wYH61hfk3Ut2qQnVRNJ8ekPIvZFBA99sPqtaUwak/LEb8M06qj5c2sCx+DXMadpVb7ltyLzmcH+vW0AcI1KfpXCGByFIZyBTK2uLnHlaAD9bp+V6tseHCOEISvqvUY+3Xok0T2XGzEY3OmsUtI+uLMXrZKr/2gLV9utlcuJUWNwEc8tc2RZS+N6F+jRbgLwImG+Y+jMzEQ2JWX6yo+syUmo/X+D5F4K0Ao44gNNX5Yl92XFsnNULP0ogE+onFKLRFIzdJhkjVhDuBuXaM2PpHUHAMwJR27yxnY5x6pnxY/4NZKrLkgN0RU2UDnkKO00BCBYOZccWogRadHvseumx0aYxjVmBSSrgX91OfednXX2Ka6D8YCaxkmouJ6dokyWAEXmHVwhwYe+goKd8o6ODxHU4WnQeewARcDbgzesvriWE25n1vSmGpYPgEiMLqVLs0sd2QwCgWqGVo5RGes419ysoCtDZm+dSchJ1nGgV6GmhDUWwICVoRS9KLVUCM6r0hnFXq83mqufYRFzfQciT4E/4gShfAtFGSv0ex2/1TAc9X+Wp0qPaqq7X3IJuOiVxAARbONC5zeUv6ouznTyB92dp96wRuogF7f8heheBBNI5eNBP9Y/uCCQ5cf0uQDwO6NEMIgr3KXwAi7rqNzkWZ/XupT2+yTfaum2CskDdsspZEtAEv3c
 uRkM7b+6
 4XQ2pWatcjn6SrOOY8VZYfxvuy9Qn9dqPhztBj8oYtKd3PYJNa0RYC+3loIO0j/z/S9UGGbtP17S18MPOvuS6u3F2u2pjdCeYZzA44j23YV1/gZ0kOr8tHgU9Jq5Ip4yBEIlhcFFGeLPBwtjSV6YOBe80IpriwoA0U7Vbnwosh2t+9Q3iTlu8rjAk8LwJr0aNpjPXi06pSlh3lnyd4JKu+msuOQuYKPRXS5zUJeSfC6ibekbhKvRc0DMnIZDD4ASJccFHZrfftmjxCaIY7ZNppBdKt4XAi1HwcPlY3foyE4GKN3ydrGeLjZMY9wn6ww3CB8iaUeRoXZNaeMslVHOLwdb25eHTMBZjV9o0N9lhJstpLoxGpQsfNb2wyya/ikhwpNbWaIxKP/Likzp8npbX2tIlYRWBbMvWVBdCi0JPwnuYoXpY8FVZ1vAMrltZ/Ft6btfWSDPsw/iwXjd5qyzz3olMf/k9r6DR8QgGKrB5hJXljb7Heox9GoAttc2z9OXjNnsunF/UuLeWtC1MNZ6RcO3rWoRahl/2OmL5xdOex3AFQADt1HTJsETWcw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 11:37:24 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> This RFC lets DAMON consume hardware-sampled physical memory
> accesses. Samples enter DAMON's report queue. Physical-address
> probes and DAMOS schemes can then use them.
> 
> This remains a prototype until the ABIs are explicitly
> indicated as frozen.
> 
> Questions for review:
> - Does reports/producers/<P>/ align with milestone 2 for
>   hardware perf samplers, overflow PMUs now and Perf-AUX
>   later?
> - Should reports carry cpu/write fields for probe filtering?
>   The earlier design example [1] had per-CPU write-only
>   monitoring. producer_id gives coarse source separation, but
>   not arbitrary CPU-group or write-only queries. cpu/write
>   filtering can return as milestone 2 evolves.
> - How much naming should the kernel do for perf events?
>   Named values are limited to the hardware, software and
>   raw event types, and the software page-fault events
>   (page-faults, minor-faults and major-faults).
>   This keeps DAMON from becoming another perf event-name
>   parser or duplicating aliases already provided by PMU
>   sysfs and perf tool. Everything else is numeric. That
>   includes hw_cache, the cache-event type, and its cache,
>   operation and result selectors, even though those are
>   generic perf concepts. It also includes raw and
>   extended/device PMU config values, whose encodings are
>   device-specific.
>   Is this partial kernel mapping the right direction, or
>   should damo maintain the name-to-encoding mapping in
>   userspace and write numeric values to the kernel?

Unfortuantely I don't have a very clear answers because everything is subject
to be changed at this stage.  Hopefully the milestone 2 completion will make
things clearer and stabilizied.

> 
> Changes from v5 [3]:
> - Add usage.rst documentation. Use human-readable type/config
>   values for the supported generic names, rename
>   sample_period to sample_period_events, and drop
>   sample_phys_addr.
> - Drop write-only report size/cpu/tid/is_write fields.
>   Matching uses range, type, producer and time.
> - Fix recursive cpus_read_lock nesting, hybrid/subset PMU
>   arming, extended-type PMU filter bypass and software-event
>   forwarding. Retain the report slot publication fix from
>   v5 patch 1/6 as patch 1/9 of this RFC, and add safe queue
>   initialization publication and zero-size handling.
> - Use one value per stats file and correct locking claims to
>   match the code.

From the next time, please do following though.

- Post a new version as a new thread, instead of a reply to the previous
  version thread.
- Take time (~1 day) before posting a new version after the last message on the
  previous version thread.
- Add full changelog for whole versions.

> 
> Companion patches, posted separately:
> - node eligibility core filters v2
>   https://lore.kernel.org/damon/20261220193706.65209-1-ravis.opensrc@gmail.com/
> - damos_quota_goal tracepoint v3
>   https://lore.kernel.org/damon/20261220193709.65224-1-ravis.opensrc@gmail.com/
> - report queue helpers/tests v3
>   https://lore.kernel.org/damon/20261220193713.65239-1-ravis.opensrc@gmail.com/

This is unnecessary information.  I'd suggest to drop.

I think we already aligned on the high level direction.  And apparently this
RFC is not changing the fact.  So I will skip reviewing details of this RFC.


Thanks,
SJ

[...]

