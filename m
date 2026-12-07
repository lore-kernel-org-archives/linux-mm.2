Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1924606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 01:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkfhjvzX
Received: by kanga.kvack.org (Postfix)
	id BC5E56B00EF; Sun,  6 Dec 2026 20:40:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B765A6B05B0; Sun,  6 Dec 2026 20:40:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB3F76B05B1; Sun,  6 Dec 2026 20:40:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8625A6B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 20:40:31 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 16B671A07DE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:40:31 +0000 (UTC)
X-FDA: 85515482262.16.BC3AB56
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 681441C0008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:40:29 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LkfhjvzX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796607629;
	b=heitG7v4ckwO+nnlBcUjcP+gVVtArSPdFBR8tRZeUwY4/6/WCbP05WRD36v67V2zgZifD9
	Db5+JasBCSTpwnjzOhJC7seNy1r2pexljMPSXbjRwtqTQn/blVd7Za3gmobiP6NTfaefKW
	HMNXJmlLAj415IB4k3lOK8fa3Er9ATE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796607629;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pYxBjvBqcXjC5U1QlokB+p1rcqort77xkE92fXi+CfI=;
	b=xWm8LovoU9fQwA/rSQKlqR7xHG6oOoMCGgkT6X7GMoqK3UZNbbSdmzH0d/XX9Ox9nMMHGP
	uROY+WqYn7nwL4F7jsKF7Kf63PcOZ8ovEL0Hflkeh3B4eu0xloHFer4FhrK4QOs7NdRKBj
	cvPc7TjHpywOnKZJcGbwAM2LcZaxec0=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LkfhjvzX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C517449B1;
	Mon,  7 Dec 2026 01:40:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70D581F0093B;
	Mon,  7 Dec 2026 01:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796607628;
	bh=pYxBjvBqcXjC5U1QlokB+p1rcqort77xkE92fXi+CfI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LkfhjvzXIBOqPGnyz5e3KKVPymmZTWeu0pEOL2yPovCb1U20d4OyfXZI/Xh1lKuja
	 YTLOphA6udLoLjrBnOCN3TRgCPguqTvRn//kyCRaxe+i78Pf1u9mUTI9RNAwCLx6NQ
	 sNA6gYfJMMIcMO0be7gaAcQUrynkOMkkBiuMsk5K6cVstsSbtVP1A2IkmwqxweL1oh
	 l189j0nSx/rzp4eu9CmXDkXHa4ghhsifHLCldGmnSvLqVuUsOV4S5+pxXMQJzqEMo8
	 +qk4cZL62Q6cSTIKAdIx/tv0C5kmOBd+CJZzxU09N3yh9J/mu8GYBEcxHyqf9oamVm
	 6okgFaUpnsk3g==
Message-ID: <sashiko-outbox-253091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/7] treewide: Get rid of get_task_comm()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261205-tonyk-long_name-v9-1-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
 <20261205-tonyk-long_name-v9-1-98244983d8b3@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:40:27 +0000
X-Stat-Signature: 87wecrak37ic4gejhx384mcasa1se86r
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 681441C0008
X-HE-Tag: 1796607629-496407
X-HE-Meta: U2FsdGVkX18MXYOibsJfnJhWBk2x6fY6sqIMD5C2iCqy7EUUWi5Sls3NyQ02WrDD9K50gxmuUB1EFKZtm91peGYcxZy1j8DISIz3bXhQ42zow9KsLY2kmmOYHt2mfnfjKJKtQBpiPMpSGOvTNddYROgxyraZShExuTB1g4h8mjPIhkZpLV3IZIgo+3xT5LdoMKyvNoJhiYSO5+OIZsrlZufCD7qYyH1Vl0776VQ0Ij+fzYB0e/y5kv4bNU8/tLK/Sdbwoocn1Y5QPoNxQDHdvA0xUZAs4yBMHthY4DACKqJldNOcPMYJ1FVdnmDhepLnIcJwc00OdXtAMzxaQRQVFW2hm/YQ7kIG8AOnXGCiaLdMRKQNQHL2EPP5Z6XyvAHgVSMmdmhOALk0Y3mxXGGVyuljtFlLdItOZD7cBNpE2Fy9l8IdKhsTq1a7MB2UxvNNvx2Q4AVZWIDDdIrIDJNG2iQwHFdlxA7Cbju536JROCPoWzVTC1z/XzBX3EMxE+g1mRnmY6Z0cDUfRDAUjMuyuSWuXW8ZHyg0TEFoyXDgL3Y4ebRxzRcv3Iv/QFaNZEfElZ3hwIvdQtCGhnZLBMqsRHUAqkzmhrL1d/PCqaqX2BPQ9db06BUs8HOhTTJA1bRqGEPpK5eiOvfjWgfsMjoq7MOngciyxoZAYsxgp9BZ0quW63AliawQTvPzBnwhoP8Mq1S4lT1x3Xbspzwz0xCTiMiIm/U/bt1ypNB6v8efw/3QoDla/86/1IVpbalVzUXCL0uWNUYulFFLvo+Ej1z8AJst/HTXC7jNbCGXTziIlxY7PqC9lQRKEfeSSfZeM8kTgJmOL42ABKoHiucZ1swdxF1ffvU5OjEtuj3l1yPqzs97IGaanQbXvElRIogFhQH82oAUpiGjmOenu9n7JFRFs+3rA7EvF5Ys17Kn0vSudaTe8IoDvjMpMv+Hu9YKwdLSRvwn77SC//KvJKOJbnO
 X4HF0M70
 TDX7sDMWVWi2Wp0S5djBvtkt+WLRAkailLG0NeDOvu0DMtons4qyA0vGQkslsWTAmhetrQEfF1GSIBLRtqF/htAEeV8/OKbKXEZoWe46id+KM0rJjsWk4VZJjBMyKSp/XiE3/H7Sb3fWSl3jp4Mt2/L1gv+Ao/82ry2O6t4E9zUfAWrXl1Z0D0nxwgCgmONOLNGC5dHALURWjx+cernUo0fFo2aKtjtVVydnyGA1X8+P+GQFkm8xGQ7ojBXitwT7yWkf/nXX2S8eLCPSNWBfUUPQWjbUBvAk+B4+VWaazy1jFqtj7ZVjs9JVpbyHtRodH4KU2QBt29gV0q5L645Xa0tzaEPpu8AelREc2wsjuhnB79M02gQknzxUJMj5+tmNl5qyiNdGCsBQtr9bNxGZ2rAFiMfdzJZGCgcVIj8gZ7FVuZiOpufXQhdHTIqoCGkV3eeeMdjx9hXbAI68WKIjZ7tg3bCzqM8FGf6lL7KLf/FApcz+FdepyUSMf42L/Xn99/JxSuFaixpn7u2JDETWMcTRvhK/t0vGuPu2dmHFh7ZP3vhiwCgu2fNRWgq3WyJf8ZrJNsG3J+gmOyqRl3+oDBP7c4570p8iiIRvN3Vlve16BhS9quAoD4Mcgtva+C5vMgjlG1Db2E76FSsuHX1fhqDX8WjEbAkH+Kj+r4Tawk5YsGUTUWYG3sjHkqnqNlbXbOCagAVR7i/nP9Qpo6Do5Jcw4qKmMH8SZdGfIPNWrNp/gmIp+Xnuwg1Y9EflLFHNM7CNESGbAEvRGAGXGcKJKLf0ogAt4RBVa0syUzlpB+yNhDQhzzOQd/gUQtPRTrpGaiS27O71I2UM5uaqRVdi3ifyqdj0H/c+3+dp8uGs5+19kXtcs1RoZp2yEmKDcjq3xIGW3WnXKUProW28sCbE1pTGmBID4L6I4ZIlaRY1QHdpMEd/19kq25F8uSKo9zMhFAdW7TwcE5z3HwW+YRJLte6sFc2B2
 8334J+K/
 JF1bqUPyQm+CLSUFM3RBLT+++3X69mJ6WsKlC7c+zo4=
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
- [Medium] smack: copy task comm before rc <=3D 0 fast-path exit in
  smk_bu_tsk_to_obj()
--

commit 90c49dc467d9278729c5fc63554bf504bd68042c
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

treewide: Get rid of get_task_comm()

This commit removes the get_task_comm() macro and replaces its callers
across the tree with direct strscpy_pad() calls on task->comm.

Link: https://lore.kernel.org/lkml/CAHk-=3Dwi5c=3D_-FBGo_88CowJd_F-Gi6Ud9d=
=3DTALm65ReN7YjrMw@mail.gmail.com/

[ ... ]

> diff --git a/security/smack/smack_lsm.c b/security/smack/smack_lsm.c
> index 3a4a33568297b..9c6d51318f945 100644
> --- a/security/smack/smack_lsm.c
> +++ b/security/smack/smack_lsm.c
> @@ -138,6 +138,8 @@ smk_bu_tsk_to_obj(struct task_struct *tsk, const stru=
ct task_smack *tsp,
>  	char acc[SMK_NUM_ACCESS_TYPE + 1];
>  	char comm[TASK_COMM_LEN];
> =20
> +	strscpy_pad(comm, tsk->comm);
> +
>  	if (rc <=3D 0)
>  		return rc;
>  	if (rc > SMACK_UNCONFINED_OBJECT)
> @@ -147,7 +149,7 @@ smk_bu_tsk_to_obj(struct task_struct *tsk, const stru=
ct task_smack *tsp,
> =20
>  	pr_info("Smack %s: (%s %s %s) %s %s\n", smk_bu_mess[rc],
>  		smk_of_task(tsp)->smk_known, oskp->smk_known,
> -		acc, get_task_comm(comm, tsk), note);
> +		acc, comm, note);
>  	return 0;
>  #else
>  	return rc;

[Severity: Medium]
Should strscpy_pad(comm, tsk->comm) be moved after the rc <=3D 0 check?

Previously get_task_comm() only ran for pr_info() when rc > 0.  Hoisting
strscpy_pad() above the early return adds an out-of-line sized_strscpy()
call and memset() to every normal check, including the receiver loop
under ipc_lock_object in pipelined_send() -> security_msg_queue_msgrcv().

Moving it alongside smk_bu_mode(mode, acc) keeps the rc <=3D 0 fast path
free of the copy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-tonyk-long=
_name-v9-0-98244983d8b3@igalia.com?part=3D1

