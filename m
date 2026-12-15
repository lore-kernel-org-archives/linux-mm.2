Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2029606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 23:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRfxoqc8
Received: by kanga.kvack.org (Postfix)
	id 0A3A66B05B2; Tue, 15 Dec 2026 18:33:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0745D6B05B4; Tue, 15 Dec 2026 18:33:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF4426B05B6; Tue, 15 Dec 2026 18:33:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D00DC6B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:33:46 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 71036A84CC
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:33:46 +0000 (UTC)
X-FDA: 85547822052.11.D337EE8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id D61741A001E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:33:44 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PRfxoqc8;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797377624;
	b=JXu5/xArpLGqoX4JNSnMwzmsACaY/um+rG8KwSQ3CPAioAAHY3Nsau7PuVqKtXndYhw1qF
	AmMIDpZyqrU0N+g8v8kOtgTRsUMWZiqwctJzLrIQUWFYN9nNcXmmrat+dSuXV/wT1mnC/Z
	4l/BHUL9uYfe2WizCHjAOu/K+ASntlw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797377624;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Vy1xGW/BEi5orVwB852rJed5aFtufU64i0uiX4Cnu4w=;
	b=PXCAKNqCtilq9+t8OBw1Onb7WmhZIRG65XWy9fntEvbfu7xyeevPxBoUrm47UG0gf09h+1
	5wr7nu6KbZBSRF6EyDZmcQkq37szxGK1NlT1frlXeM4DWJx+cJrDMz/0eY883vLNpemSPP
	J4CzvvsnxtWNfeNowQYlqyARTqfNIf0=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PRfxoqc8;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 552A46122C;
	Tue, 15 Dec 2026 23:33:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 624E61F00936;
	Tue, 15 Dec 2026 23:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377624;
	bh=Vy1xGW/BEi5orVwB852rJed5aFtufU64i0uiX4Cnu4w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PRfxoqc89DZsUzl7oc/FQs32YtyweMc3eg07oc89l7SmCboIYILt6hV+cnQxbuaWz
	 EawK7RjG0e8hs17aShwOxsJgfcnrZp9GVxgYx8MrX4jKtoO8/udxMuj4rISUNbrU+W
	 2FvUPuJmZKLl35Ud0ZW4rEtU+gxMOxGACerV52bSfmi57Kh4c4SZpX5wj+PsMVhcHX
	 cAqq4m6EjdlT3iUHxUk/+CkyXF5aWCLmaX3Exz2NawLCWZqj9xtTxHzXI+XD1/UDkJ
	 Mki8XcX9OHgrtBxi+Tzfzbh+5MjDKYaQ4JkjNdwIKqHIwsNtTbfgzKlfLu15niy15+
	 L487db8Non71w==
Date: Wed, 16 Dec 2026 00:33:39 +0100
From: Christian Brauner <brauner@kernel.org>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>
Subject: Re: [PATCHSET v2 cgroup/for-7.5] cgroup: Give processes their own
 cgroup membership
Message-ID: <20261216-jungunternehmen-begeben-rupfen-5c7263dfe959@brauner>
References: <20261215205342.1042564-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215205342.1042564-1-tj@kernel.org>
X-Stat-Signature: qippqpgdfoxaeejddfexyw89asnei8mn
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D61741A001E
X-Rspamd-Server: rspam01
X-HE-Tag: 1797377624-293648
X-HE-Meta: U2FsdGVkX19Lya1hUrWnhHYjZ9752TXkmSqXhob8qkkl5WCSAmHd0Kh2QJntko2HJ7MqZhlkia0OHQLx3yeRPCrui+AMq4W9927mtIpPbbANRYDlX3n+NcqrG+9CkkrccmfXYOW0zbieEssz8qjXDfpPIS2Jq0/9F7cSjEni3Hk88s7ZsSc5LPHUDVUaaSNLb4sdj329LYrX2t2E2OzdAf7lGfibEvDKLoQMsTXGWVPZc4CDbA8gwGs3ks7CpH/Fkm4Ib2jAMLf3Uebp5xrZqRpL/hI+r24SNA6ac1nXGnpPrN1DC9f9KrDyrtCFcHj8fjW81JkSnIXX3p9xiWsYSNa8s3RN55Eh8d45j7Fc6eO+ArAgKQ+b9JPvMBJ+CBV65I4j/hHXiQsxrvxg1b7gJogcKgH43J4IGDmHH0V8eAarF2MAHPopUR6rmkojA9rBaCJZjaXe1gLL/h24DqexHRyuqhF9TrNA5KiBpSEqnQPeq3WvnU8x/6j6SNNh+AI9+jzi4VGFzODT8iWNbNDN9U/LpQKkROTUu6TJ2D3qZswCEM5MC0P1uFjIUKNiVwxIXRdjCSCsyUeHr+Fe9nBMxWDdJJ0Xmtd3umo7jXBYJ/e5K8gmSlvLK2QMxGa0+AVw85QY7hyR8qbdTyrTKM2GqCJIKKxHu9FufIRDkiz4S3KLwfWVzcBfomE30bmm4uok3njYw+Cm/Zdv70Zh/1A2TbWu6apLqVT6OUfCwdg5Rv0DKPXlwIFp3ybewSksdWpExcIFVzsLF3YAjk+hPph9lER1qHMz3oGJrpto31hISC4izwDORVw4NNM5vOjsQKp0T8P9waax7XSMA1HfcLAwbQFSbYa4F5fW96ANBKefsb6pJHhiY9sUaSrQwyRvwXPFbWnBFCCYLubXsPyb6CU52HbFBIoUz4P7Q8fCR/AnLyJfIHLlxJokjlHvst6DsIj0mxnbL+amaI8c2bU/Fb4
 gJ8qGQTV
 mBhaS9FDpE+Qij7TUhjNITdFuEGDktTbKAW/Pn3DGisLsDIj+GIS+Gmt2Uw9eBk1MdCRp6Bmq4AGhf0889JM/J4zaNY17hRThWpbFEVJ3Gkbs/PYmetT7NOJZkrl+TwHdCoF10ABH8xPbplH6yTtckzGUZzLCfizLs+2t+kQYXMqpqE66UpkJFbcWZo2gRTIdWW7NV9p6AjRqSWUaryNuI2EjB7WTGifdnsUfAWUkSRyoI20cCTRxuuRtPGy+7S4gPGO7J1X6reGEb27axd8S96V0zamFW4fm8dcmq/XhJ1eMfZbwMphsfUCXivEKf7HwKxn7gj3u/SrQF6sJLcJgLa8+m6G8ZMmwjfvhYrW9uj1p+VRGKfJu/cvu7RVxV+oglVxoBUnBgEfOOZRJOyXN0BbL3KWvI1ESgjvF7htrrhUjw9uUu/XlW2BbALBwv8UP2fDH5zUvZjww9pgpEouBsC1lzBHl/NfJrOJypCit4idvJnbTAguzpAydQNOd3ZTaJ7ry5pv3HEpgXSCjWI9s0Nt0l1h04SpMobXNcx8QxEB0PQs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 10:53:29AM -1000, Tejun Heo wrote:
> Hello,
> 
> v2 (review fixes, prerequisite applied):
> - Use get_pid_task() in signal_get_leader() (#1, Oleg).
> - Initialize ->cgroup_threadgroup_rwsem in cgroup_signal_fork() (#2, Oleg).
> - Keep showing the cgroups of the thread in /proc/TID/cgroup of a thread
>   which isn't the leader (#10).
> - Mark the css_task flags precise in the verifier so that state pruning
>   can't skip the check (#12).
> - "cgroup: Don't miss migrated tasks in task walks" and its follow-up
>   patches are applied, so the patchset is based on cgroup/for-7.5 alone.

For the signal, fork, proc bits,

Reviewed-by: Christian Brauner (Amutable) <brauner@kernel.org>

