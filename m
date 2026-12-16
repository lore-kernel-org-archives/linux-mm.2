Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A2AC606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxoVGjxP
Received: by kanga.kvack.org (Postfix)
	id 2F1826B00EF; Wed, 16 Dec 2026 00:03:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A2F36B05B1; Wed, 16 Dec 2026 00:03:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 191456B05B2; Wed, 16 Dec 2026 00:03:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EDB4E6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:03:30 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 59B52140876
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:03:30 +0000 (UTC)
X-FDA: 85548652980.07.C8409B5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id BACD220019
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:03:28 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CxoVGjxP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797397408;
	b=oq1HiEkAWQy4fgzZC2gApnwZaq0+vW/VPRUVzQPPCBjnYdHZvwj936JYHAChpde76FPn7Q
	Jd1TLVJjD7hPTSIc4eCepxL3qt1SxMo5aSQg4ev/OqtmYLacUSM5/LS2wf5F6Rba5QBJjB
	3hAB/3JkZj2T5cIZfHPUF0mSTPK5Pxg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797397408;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qeG8PmiSlKjL6M0EG7g9BSRTfqQnKlW/iKr5qJaEXEU=;
	b=T819Z//Yu5jvYdJgL2qqDOx7v7ymWJmuDZ/2LCWp7rW7+MTHOwqHlsn4VUmG6b+csz/0k3
	A2s/cp6d/XXIHFpXqmg+gwt9uPlUi4kDmxsonbmYtcrpvGSuxbxr/pIQ7tTZvqkiM8tVWX
	/SQL931teCX578nzTVPELeJ84tHtfsY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CxoVGjxP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C3BD3413BB;
	Wed, 16 Dec 2026 05:03:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1DA1F00936;
	Wed, 16 Dec 2026 05:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397407;
	bh=qeG8PmiSlKjL6M0EG7g9BSRTfqQnKlW/iKr5qJaEXEU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CxoVGjxPBXJPbU1PIa87p7p8kH6s6yDqS1kR2dNzEdXj+ZKO//IOMtbnMk0FLNBHS
	 1Y97Q4vOSK/wcGXdHygT4ctCO0wytfVcKEKuKSHAb5QcPcn6FW90pftC9uxr/JFsQn
	 gG86IZWYyImynpWJIpFPq4WWC6szjdiGNefiIyWw5RyWZ6wglhKj3z5WbUhZXB1By0
	 MRILYTQTW0Sur61K6unFSHXIoCAk7NEaCtLWpz4mGsZjiwzJH2waBMayLJoeaKzyoP
	 a4o+rdh76Lg4Sy3n/r0CuOWaVu0y+bkNCR7Gg3tGhv186F6BYB3CnMbjbiPY2Ouw7G
	 Gb2vaS07QMG4Q==
Date: Tue, 15 Dec 2026 19:03:26 -1000
Message-ID: <f5d178cd601bcb1bc1de4ec735a2c67a@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>
Subject: Re: [PATCHSET v2 cgroup/for-7.5] cgroup: Give processes their own cgroup membership
In-Reply-To: <20261216-gewollt-dividende-hergab-6e16e2019632@brauner>
References: <20261215205342.1042564-1-tj@kernel.org> <20261216-jungunternehmen-begeben-rupfen-5c7263dfe959@brauner> <20261216-gewollt-dividende-hergab-6e16e2019632@brauner>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: z7db3ab5isn47qzx73p1wuh3fkaceuaq
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BACD220019
X-HE-Tag: 1797397408-435145
X-HE-Meta: U2FsdGVkX18qa7NZpWa4NRG29h3sC7hCkFg8Wm/KTq0bcW7ypieTpqyj/fkgqkorUw5VMAgapSm8DJEzogI6EULINX/hskXefIQhtBBvIuU6nGTEnHiWsqMYVicD8Ev27WRWfYLRmH6jK/p69UJFgteU+ni+b8jjvsvxA5Kl6onSnDoPz0o/yHj+fpQ2PMsdVluJP1TnRHwbRJNB8wx3N2CLCmZ3LYNOEBcjptI1SwYAtQNP1JSe+JBdx1FwTD/7f3zmvp1YuMsIwzjspMBdeAQxY6Il3x1MXSO2lxwUaJb+Qxy9eVxBeNAaVw+qs1a0I1bbI6DCGk1Oex9NFGlhaZhdfrVQ+TaM+wJPzFrtbpYVj67aU0jPgCOL8lptBnRYIslEUO34D6I7FlfG6ItR4PHNoDCK0srvul4w2z0Zol1GAZ8gijXvqYce6eieqaUJxKx/ggD7nAiK6KAGi4lpyjsT5me4mwW5AL1hDfvr6JV9jV3rCG6Z1o3H83kZ2Z2QmMVRlmIrwX7mg6dCDL+tBbcv9amvdS6/48+PjIz+yHipFJtaNu2dOi9Va9FkCFsxbWlzyppVWVG+9l5u98sPxdPyBZwm9vY0aQdDGeZfW8d+0rTS5dRVKPxmVOQMAbqkx9vq9XluVeqmywC2fM5uY+3x0i8HEc57ovcaIYo5m5uWkhCWTN6EwuwhVYz+fAd9k/kuOzE4C/uFpF0olFRgR3BpJIPXDkYTSbuC0G5ReGyqJlFpLPecAVCrqzgYAsRrHZ4vwYP5FW2aG4V4NVxB4mOZH3YTQEdWGWZ611y5DZ0Es1E4GHQ1oVOnlGkbd7/ghSN3cjeLXGs+B8PP9DUKQ7Ff4hzB/kRZlaNzcAZ8833YU76O8a1ud3lG9K9v7OFYFbxQdO67TjAqDFjYiLN+V5RDenwp9EoQNHzilROx5teUSGvLpOgZKZUvFSFLsdQ+lLCUKidrNDlphSU2/Dh
 NmYbK10W
 GhzlvKjZlSn/FySrXRfuuiKz6ss7QTfmmzPNBvg+OJ0S6EfWWzildmFR+QM5Q9EKeMqR37u/3Ery+1JJ0mb7lXgATWvpyWPNLvjtbbORsvqqXxn8HqxdhSYruKmv34Xmx+a/SYyWgBFwzZhlSXORhDwt7DMBoQszXEmoVrPAoenAfMIg51hRxYgkqCpe6FZn1J2qp0MVezvD46MocDGWA2vozI8spjaBMp5/6fKufZ0aCp6JzmxrrMrpgJCDVbjqeMgj73VaArHWHBE9+cDs9oc9pB/blu3cPTWa6gshxyn55bfo7MZYgJumMJaEkuOneH+vY+tKFDQZTvr1lckpq0L5Sym8ktyHzMO40WSfB2y6IddZIVs8hkzmAtUXLYnjp5p3nX4wYOA9XtCyjDwAAJHqGugsbwjMsULcvhplNpIbt4cve/Ti+lTd6TxNiORtM0CPzp6DpahZe3b3d1AcjrJWaiYAVCmfwoA8rc7vj3JQkNFw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Christian.

On Wed, Dec 16, 2026 at 12:35:04AM +0100, Christian Brauner wrote:
> In general it would be nice to see perf numbers with this type of
> change. I suspect it's fine but it would've been more reassuring. :)

Fork and exit are the only hot paths that the patchset adds work to, so I
measured those. The test is N processes each looping over fork(), _exit()
in the child and waitpid(), in a cgroup with cpu, memory and pids enabled.
It was run on cgroup/for-7.5 with and without the patchset on a 24 CPU and
a 192 CPU machine, with each kernel booted twice and five 10 second runs
per boot. Forks per second, median:

  24 CPUs
     N      base   patched
     1     10104     10140   +0.4%
     6     47307     47228   -0.2%
    12     78110     77486   -0.8%
    24    103842    103122   -0.7%
    48    105477    104782   -0.7%

  192 CPUs
     N      base   patched
     1      3145      3184   +1.3%
    48     55858     55625   -0.4%
    96     44898     44396   -1.1%
   192     38828     38660   -0.4%
   384     34642     35324   +2.0%

Other than the last row, where the patched kernel was a bit faster on both
boots for a reason I didn't look into, the differences are about what two
boots of the same kernel show. The same loop with pthread_create() and
pthread_join() isn't slower with the patchset either.

Thanks.

--
tejun

