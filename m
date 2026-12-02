Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38624606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 06:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6mIfoHF
Received: by kanga.kvack.org (Postfix)
	id C32EE6B05B7; Wed,  2 Dec 2026 01:28:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BBBE76B061D; Wed,  2 Dec 2026 01:28:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD1C36B061E; Wed,  2 Dec 2026 01:28:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4629E6B05B7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:28:13 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A59AB1A01DF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:28:11 +0000 (UTC)
X-FDA: 85498063182.24.D1E6A54
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 0FF8016000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:28:09 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X6mIfoHF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796192890;
	b=wza+Qkat4eiumhIudlkzlbYdL+Ce/zCwrrvmqkrLVd/Sp8zPKC0hN78np+tFLKEG7gB/Xq
	nYn3KEd97MGH7tFTOvm30lLo27A7278FrAGt8ZShhtOKzTgcUGr+3E+QT8V2yCo3eZA9mQ
	4PTSzSRgo8UVq9OKzlcfAyhE/rucn3A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796192890;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UN4WVTbFp7ayvF0PIkoUfN1a72Wi3394bf/HCQJXLWU=;
	b=KPt0Z9d8pdErqN6aVhzLiNDNvJIdEB1dUnOLvxiKeeylDxsZvGsVXI11itAzNV1kx2TWkw
	8FnAMRnYzer1r0dBnnBm7SNbIA6gnnDbwu/3ZRDLWgRwI5yfTKMcw+s+I/NI5XHZacSSIc
	rHypDhymb42sK3IVUL0zYxqlvIAM8NA=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X6mIfoHF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 628014417C;
	Wed,  2 Dec 2026 06:28:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AB401F00931;
	Wed,  2 Dec 2026 06:28:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796192889;
	bh=UN4WVTbFp7ayvF0PIkoUfN1a72Wi3394bf/HCQJXLWU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X6mIfoHF6URG1ABdD9Pa30jZJWlxo0cI0Z6mBzti6A0Raeosq32FcC5scQLdE5xLK
	 ch2Oog0e2rT/+AsUI/lHJp5JHb5QSKnA2/HfJeASZpMFsFHGQWEzkI2RzpS8EOIhQf
	 golN2GPoa+20xn8fKaypqo+QFY9b45qmrEX+We1uQSo46GrK6JtBWXifBVcHOWcgjF
	 JfNKKtUwEZlFwrOIDZmJC2BkBvTeOVGw386nJPWJkTiTbj2j2QkIjXPhCh43tY1bLQ
	 fA1JYcOkYZFKSFRwRM+ZMWqzAFRklblO0CmwQ9g4iH9g6eJhP4GyUeAZzGHkYS5Aff
	 lxiiv+Lu3mdEQ==
Message-ID: <sashiko-outbox-244972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 6/6] locking/rwsem: Add KUnit tests for scheduler
 priority boost
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Huang" <penghuang@google.com>, "Peter Zijlstra" <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Will Deacon" <will@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>
Cc: "Waiman Long" <longman@redhat.com>, "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Ben Segall" <bsegall@google.com>, "Mel
 Gorman" <mgorman@suse.de>, "Valentin Schneider" <vschneid@redhat.com>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "John Stultz" <jstultz@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, linux-mm@kvack.org, "Andrew Morton" <akpm@linux-foundation.org>
In-Reply-To: <20261201062738.1047159-7-penghuang@google.com>
References: <20261201062738.1047159-1-penghuang@google.com>
 <20261201062738.1047159-7-penghuang@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 06:28:08 +0000
X-Stat-Signature: pw33ow574zzonabt4t8e4jrock93uir1
X-Rspamd-Queue-Id: 0FF8016000F
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796192889-810745
X-HE-Meta: U2FsdGVkX18D46m4GP64X80uL9lRSspPnRGfmmy+5vs9VtUtbpd7bvddl/nJUWhOqS+LDxLiEp0yTt3KnGGYaISG9fshL6bMzCOD4DJ4W5/Dp6ySGazS+SV0U3I8OHm2FlS+lvmp0YRO9l/QY0bKb2K7Zr+4nGEnIr0ckQnlcWRczwPVAM2mBeWdcIP+ScEKFnrnpDfQhydJOg2mnyX5b1Nm5z0YtJ65aKhfgg77YTycG4/fUOrRk1qefQV00n6EqHoHtc9jGgsM9Z+r/s/WzNZ4ByDJ7SWElV/3YjKFYtAb6twUr6544Bi5srrr0SKAEj+ZNA5pRSOcvTCMvUSunNzSRQ/eWaHDqIxeH8Sv/9/MUm5kER7A9eGB5v06a91ZPQGLHr6gBYzJDtoB4+TEsQGCUcRokT8vd1AyPY1s8nT3S6Kt0PZzSU93E611nwpMDY74/k7OeQbWClevQOnkzQ5XoAN8bIPvoTC48QzfaKBLlTgU8psuojKOSb/hyDae4MRcud9MnDf2VZFyLwcauq9XY4xipDl1tWSt5jCAgZjqRKEzAdoxsNmXJZSzPme/GX4CklXTo0OyisPzVXyh5hi6dJR1uoVE+KFBFZlcPkdmcXRaN2FWZWH0++xtE9YdBcScFvacfjLhjdit49e+B7p3YyzW01EBypWna5vLlB0l0UHUpMX2j0DwwFEToGxOcOgfyO/lUS9yqRPEwzirjCyzXQFPKGF79I7i53KkTn+TmXToKy1wyBuJek5iaMcpwCVhqGU+8P3YpqzeIsPWmFLSGpsUU4Pz6jqrKs+33ODcu+uQ0dlafhKOL6urILIXQFt//BLHQDmpaaSi48e2KVk60CbYz3+WCPn7G+epOAMMdtjdDD+NRug6bQ2E5gak0qJ+SALIhxBAoKkn95aBjFEt5mcZu+2tc7GLz+Sv+AlQotfO6F4FyoDBDjFZeHsjPPbDOFUhflrjss/Wbhe
 hdbrNoVR
 SE03V33PxvKNL9eFMA0S22JGS8/Lm/qYZ3I2Z5JdOuY918Tt7cQ2Z1yPpdO4ZPW0R5T4hsvwcugHigxc7I1jEi7SiyFNxNLln8eOCPrOZ2o6yJZKTgbH3yyl2mXq0cDj88PEiv+r5hSZLC4bMjgTKz3v2OizH5MKT7sORCTlANNVK+AonhBUw3guZPp8zbUiXSVf3FuCX3ddS1y88b5196AyPvnjGU4eZJS7/hEJlBG/DPLDG5kohp8wHTqIWUWd+OyXecaCHMSkszQEbyOn0Ij6i5xqGS4BGIzn3ghyp09waK289+kG4T7zvP/lDsZtx304jlAorwVijZ21MHAFleUO7Dd3tQF2Kz8IKF9lIrXrZyeLJa5ciWSMHoP+kBmvr6AUFl2slywgF+0fgEctQHTtfml2jN4AtGFj8m/rlj1Avj++DtEI/tyd+EgzIcZmp8ZxlwxHS0GhZxiCEbv6YssEVjMy3JRce91xRBJDJGhhSt3wblpisyWIxkUYLPq4NhcQ9hDSpJxZ/cjANvpAE2kcsYaxfd8c8tVIozRVNhyqy5YHiBw6YvB66eypmadnYRxoE4cIsP9dkEa1sl90hcXsPrX8UfEzOFwoBomya9C0pOzWETa6n8eGI4YqVRRsFptUlyJy3NtM5NZiFUKe+tuyfmYAfTOs/+xYxLDBay0HXQQZr+687crbm2P5pYCor6U8JutfAgu11MnWiD+Pb22yS+HiV758p5KUGngFyRwnhsV9YyoXIQfNDo9FNB+/klBd8zURBc1iH6fw2ljB3elH1D1Wvk1Jp8AhQ8ScrZnznQkXT6+8QYyk98dt8xhgGMwqZ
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
- [Low] locking/rwsem: undocumented rwsem_sched_boost_test.benchmark
  boot parameter
--

commit 2eafe5069456fc0b8496ba17ad66f52680a45431
Author: Peng Huang <penghuang@google.com>

locking/rwsem: Add KUnit tests for scheduler priority boost

This commit adds a KUnit test suite for rw_semaphore per-task hold
tracking and scheduler priority boosting, along with an opt-in fastpath
benchmark.

> diff --git a/kernel/locking/rwsem_sched_boost_test.c b/kernel/locking/rws=
em_sched_boost_test.c
> new file mode 100644
> index 0000000000000..e91e8504c5d93
> --- /dev/null
> +++ b/kernel/locking/rwsem_sched_boost_test.c

[ ... ]

> +/* Opt-in benchmark: boot with rwsem_sched_boost_test.benchmark=3D1. */
> +static bool benchmark;
> +module_param(benchmark, bool, 0444);
> +MODULE_PARM_DESC(benchmark, "Run the uncontended fastpath benchmark");

[Severity: Low]
Should rwsem_sched_boost_test.benchmark be documented in
Documentation/admin-guide/kernel-parameters.txt?

CONFIG_RWSEM_SCHED_BOOST_KUNIT_TEST is a bool Kconfig symbol, so this
code is always built in and the parameter is parsed from the kernel
command line at boot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201062738.1047=
159-1-penghuang@google.com?part=3D6

