Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29E9D606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 21:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaqRxB6j
Received: by kanga.kvack.org (Postfix)
	id C81E46B00EF; Mon, 28 Dec 2026 16:34:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C309B6B05B0; Mon, 28 Dec 2026 16:34:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B469A6B05B2; Mon, 28 Dec 2026 16:34:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 936DD6B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 16:34:51 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id EDE8AA0718
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 21:34:50 +0000 (UTC)
X-FDA: 85594696740.04.65A7665
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 5015C20010
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 21:34:49 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gaqRxB6j;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798493689;
	b=zo1AjkMhCmxRs/o94p6p4qhOHG9MynxjCQmvctCGgOTPak1tnzf/lOp3xF/GiAoQVJZk2/
	s9WPwEgbgsV+KrLYe7ui2VT65uedho5ImlwIKB768GzTay62+Sgw3uZXsK+NCbSk5RcA9r
	60abpTD5gNV5mABCeajpLu3CljUWwIE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798493689;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=16K2xGU0KV9cuPlmIpvOnkMZXHmjFU+sFYJL2SCj+3Q=;
	b=m/By0q3YQWoOVgdn19yjTwE9uGyPK0vHgLLjY5v7jImAImo4rgjNSbvriZWne8paf8Qr/b
	EAyubP8aJmkEv59tAJJa9V3ML7WD1xwj6NBaNz6w47/MH3sPISiKBWPk3AyK+YlK0cDrm0
	WXhsswKJU9j8nCXGPC8BQMwzY9rOGqM=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gaqRxB6j;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C17FF42DC1;
	Mon, 28 Dec 2026 21:34:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 814301F000D9;
	Mon, 28 Dec 2026 21:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798493687;
	bh=16K2xGU0KV9cuPlmIpvOnkMZXHmjFU+sFYJL2SCj+3Q=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=gaqRxB6jazpBQBQX3ssLl2To/I3/5Yw5S7qQIGuJaowWzQNt88C9fVwwiV9QbO2H7
	 WbaPXI3eIKJq7MsueWOlOkQw9eiho6mKDdjWG4DyFz8sFt2OvwcczabotF6REksyDH
	 6sV4dArni9KtaHQQyGL4B+vcJ0lVCtB7OCZs3iE+d1tHyfjPGSODKUocwbPpGFAqNY
	 3o41xd08iax8eWT8QdER6gkQvn5IFXPGTyttr0jfmmpkly3+qz4CSLFVqOEeCdgSLN
	 0qTSyPmebbvpt1qTvwHLEkM9UybN2tktDYEmPrgcjmZYA3J2V0gYm0wwjQCjG78Io/
	 Wmx44phsH4RAg==
From: Roman Gushchin <roman@kernel.org>
To: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: linux-mm@kvack.org,  cgroups@vger.kernel.org,  Shakeel Butt
 <shakeel.butt@linux.dev>,  Andrew Morton <akpm@linux-foundation.org>,
  Johannes Weiner <hannes@cmpxchg.org>,  Michal Hocko <mhocko@kernel.org>,
  Roman Gushchin <roman.gushchin@linux.dev>,  Muchun Song
 <muchun.song@linux.dev>,  regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on
 64K kernels after f735eebe55f8
In-Reply-To: <20261228175443.1531068-1-rkolchmeyer@google.com> (Robert
	Kolchmeyer's message of "Mon, 28 Dec 2026 09:54:40 -0800")
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Mon, 28 Dec 2026 21:34:47 +0000
Message-ID: <7ia4ecb13x8o.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Queue-Id: 5015C20010
X-Stat-Signature: naerzuyksbap8uog1gt858b8gwm9os63
X-Rspam-User:
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798493689-593970
X-HE-Meta: U2FsdGVkX19m03pAGcLDUgf8Y3G+3Ik2x5+PMeMpBBU5HUdVowC4kSoqa+Vr5E6mHIeDIcj2TKTVB7YTwFjmlzL0EwkjCbZ1KwqsXyMPB2rawaaxiTxss2nc8Go8ztdyZE0d+MKeDubhPlzKDLuMF+IlKs+eHMionxdr1sZo4CGvcEwYCfTGzBTGWn6sV3HXj4niOtErZaaHDQPGakLMcUc3OD5Xhqfs1y8c1ujhsNRyVERPtK8BiTgiBizuZ2ddDJnixxJvseOepwzRy80NriW7cT6pf7XpDYZR8K/LxzwgNVVkR7/4DQ35eThhh6LTUppt77jgdsPcA85nVitnaIj0Rl198GC8nmfyuLLb7OUvh/juIZIVESO4B/6Eyth8OD+kfDQiDh/d39M2YhQpURA0DJzeWcVjpNY/wDVheRzDt+rGqL4qKAqE+7ycmcUU7PXHdEw3+zpuZx/CJTJjFy8ESBrj/XbqlpHCrDBTU6ePYQE7abfg8kJ1k8KyXlwnxBq0moH+lXovsK/wsBnBsOeI3WwWKtc01KkxFAS88/crVQGqR8/1BykBcHcxJbb+ofHSnngYDrqAM6JJ+/7xYtH0/CAWbWzKCFh6HggnJtabedZWPeXpCO63HAXWBkQ9bpWkeMv14mipA4A146EZR7De6GdGAhQDoAsKnmnAcL9XH0qObMn93jmND3644Yf80zPSc4uDyRWpgZchVbiJTgmm4FxM/6YE9qN82oeILzYTQl4vDLmBLz3QPnA0jJjkRwddbIabk0WYMTMj2NbvAu/+mkaPWKMwiuBB270iB9DeMpTWAOwcZaUG9cirVN+8CBwUDzY0FGiHCFNbZgmTr4Q5CbmzIkoI63O9OOGeoPe7VwG2BtyRexm2952YCdAZmsjPuw2jiL7DcAV/UQlMtDoJqzxNt2sYtGBXuivyQsheEzobuWVMYC99BTdE/jFFMZBXWPGlE6AIBF7qzRE
 ozRnQIYh
 lU1rBqlVdAXXrjtJAEhoYxnYQd+4qbFm5Ied6y2i2lo4kb6WcggJFF56QnjxzwLDk0H7aYZIjCsidCZTj4v6sHlPpskpj2oQzuCPBZEdeIl5dxF7IrMx56HGlo8k0Tb3RJBzGSzbEytg3IPEL5qxZQscri0IpkDw9FQUjNq/TbQXbe4EMk2B1FHYx8Mk+ZUGNDw7pxsbHcAbxbkOxp6DQL+iigUXE5DZjmnkRLfjHTmg9AtFmuG4CnIumta86cyxi4W5QsMg7kkK8uU+rQj4ZrwNwKeQTc82NVN2OI79R2fN5ECHK4N0+Ud7Fqcr4pZbDeIk1Vk4KwJAnuTCNIjB6egr/5Q5GDtQ/cVo9QMse+Bkj9U+P6nnY5bLUxaG5/stjFzmAcUSu99MZ6pWQWZa7YZAyKFQ5qZxQpsC78fuu3dHy5VM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Robert Kolchmeyer <rkolchmeyer@google.com> writes:

> Hi all,
>
> We hit a regression after upgrading high-CPU 64K page systems from 6.12 to
> 6.18 (also observed on 7.0), pointing to commit f735eebe55f8 ("memcg:
> multi-memcg percpu charge cache").
>
> Environment & workload
> ----------------------
> - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
> - Standard Kubernetes containers under cgroup v2 with small memory limits
>
> Before / after observations (6.12 vs. 6.18)
> -------------------------------------------
> 1. Higher memory.current without a matching change in memory.stat:
>    On identical hardware and workloads, system containers reported a mean
>    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
>    memory.stat remained unchanged.
>
> 2. OOM kills on small-limit containers:
>    - In production, a container with memory.max=50M was OOM-killed on ~96% of
>      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
>    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, a
>      container with memory.max=50M was OOM-killed while actual memory usage
>      was ~29 MiB.
>
> Reproducer
> ----------
> On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 with
> memory.max=50M using ~25-30 MiB of memory while scheduled across CPUs on a
> lightly loaded system. memory.current climbs to 50 MiB and triggers OOM while
> memory.stat stays near actual usage.
>
> Workaround
> ----------
> Setting NR_MEMCG_STOCK back to 1 on 64K page kernels (restoring pre-6.16
> behavior) eliminated the production OOM kills and brought memory.current
> reporting back in line with 6.12. We're currently carrying this change in our
> kernels to avoid this regression.

Thank you for the report!

It's not completely unexpected, a larger NR_MEMCG_STOCK leads to
a potentially larger charge sitting idle in stocks. And the flushing
mechanism on the oom path is fully async and best effort.

But reverting it back to 1 upstream is not a good option either - it
will regress scenarios with multiple cgroups.

What I'd try instead on ARM64 is to reduce MEMCG_CHARGE_BATCH, which is
64x4k pages on x86-64.

I have some longer-term ideas here, but likely too invasive to backport.

Thanks!

