Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44F1F606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 14:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZAt5bUF
Received: by kanga.kvack.org (Postfix)
	id 46C286B05B2; Wed, 16 Dec 2026 09:13:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 41D696B05B3; Wed, 16 Dec 2026 09:13:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 333776B05B4; Wed, 16 Dec 2026 09:13:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1329A6B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:13:22 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9955080A09
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:13:21 +0000 (UTC)
X-FDA: 85550038602.01.E35FE8C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 019F5160016
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:13:19 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VZAt5bUF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797430400;
	b=2o94yyeR0GVakMYEnG98847axxsyERECK3chVJqe6b9568fVyfuQN/j9DU0Cq5jhocJpK1
	YyxoqNA+9twdCJpS95UVj9YstRyGliWIRpSWh4CV79S5hF4EK1K2yITABeORbAEDze3Ksy
	dzjYlMSUzVvk8zxXeeigmenmX8/jPew=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797430400;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rbkshWWiyyMDitfCeVeeeNmzph7KS+VHCqkTGRiJfDk=;
	b=ZZHMNuTg5xuhqMVUY35Mhd0qHDTYnyjxxvCM/7Ks7xQ3JGTM8sQRUIywJNRODMwBZc3YGy
	Kh+yPAKZlRKGbcOsM2iQDOE71SLg/ADKQZwHzzh6M7Bb1UIy13NJR7Ax4WjVrYGecTQFNn
	w6gvy19wc/5iDM/s0iCCb0HfOG+Ruik=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VZAt5bUF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D48A060E3E;
	Wed, 16 Dec 2026 14:13:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 339CF1F00936;
	Wed, 16 Dec 2026 14:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430398;
	bh=rbkshWWiyyMDitfCeVeeeNmzph7KS+VHCqkTGRiJfDk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VZAt5bUFHpkMCeVAZarMYbjAvc88wsa0ZK68C1CtwOmkffWWX+GcEmPW76pj5pe4h
	 l/5fk7ErW1s+qHQM0aVKtNMWGj5UNEywwMXj96+wIJNJQG6T+VVLP+PUoU6rfreRwK
	 Ussdl8c0r7k0MXkIqsXTFJFLnJh7wvANZ0BKDJ7TQXDnyDed4E0DXwZtxqPP3kT7RF
	 VjCU5MKISHqzYZYkbum1CMapSbz5u/YNS/Uq6wSxeKruQiNaz9bNRM8axdVqDpc0q0
	 PtkSQzmOQS0lKua3SPc+li7pAv4jPoSCgySx+L31fmnj8GqqHjhwUgl6+jzMYWpXSi
	 x9ug7RfMNUZWw==
Message-ID: <sashiko-outbox-273181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] writeback: yield wb_switch_rwsem in
 process_inode_switch_wbs()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Zhu" <zhujia.zj@bytedance.com>, "Christian Brauner" <brauner@kernel.org>, "Jan
 Kara" <jack@suse.cz>, "Tejun Heo" <tj@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: linux-mm@kvack.org, hannes@cmpxchg.org, mkoutny@suse.com
In-Reply-To: <20261215141252.22749-1-zhujia.zj@bytedance.com>
References: <20261214124906.60735-1-zhujia.zj@bytedance.com>
 <20261215141252.22749-1-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:13:17 +0000
X-Stat-Signature: n951n4yzmdafj8fe9btahtq9rn3nacbq
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 019F5160016
X-HE-Tag: 1797430399-537402
X-HE-Meta: U2FsdGVkX1/XKkSyOFiPGiTwepLmrcLy07alYEHWyRZ5GVMUqaF5SL+7bFnlv2Vid7zJzB4QTFMBYXfFb2EX9DV2Qdvmrq6lwPuRqoQ8sWApDlqJ4AAop+dvUiCgKK1LYuLjzZuHqDUFuNBS7VtnDkNzH8cIlbZ08CWUwYCkzOGpY6lxwgKE/3jnRJ7aBzui1N+yQySPuYikDD3C0ko4klUTrKOiEmWSLXbH/kSxUXYFKuJSbBqBpj0QHJrVlJX3Fe+1iVBU0/9XamNOPQs1lRG3m6RrEuaEYeWhjL4f8vi+V1yRK6174J3FXoFsoM+49+D2rRackiqMVw0nnM4Wwq77i8X+S09QoZZu5jJq8g5wIMRQNwy8+AN1mcZ3Cdqb///pIEwpcqS8BUNpRZ7TQh14OEjAiGL9KJtyZNnK1QSUKtsySIn/tXlg7+4KsCyUEmPwDu3kPryGfsLDbOFYRqR8a8g9wafPOoaLkT3j/cib/CzrNjY5fwPobAegYBEAOJhMIsHwssIdHtT0yaP1sxwaPuUL3MaZmXhdT89SypDAi1r+WhCcjm3abJrE0knidQKU1Pab9TpPKgSeEBw9OA2Z82i9MP7mpCn2Eg7u5yRWrJh/ir0vkEHsqNBvAoKv6G5fsdFYOT382DrYP0bKkit2fNzBxIQPuqIL3bEr+EkNu+NpW6h9vTMaFxbqXuDE1am0a5xkDaAIVrgf4gqCu5OuA3+5Xf8lbxkl+RCZXuaGVzJoTUqDxKV/MrCmSpihdzSptwxZae70yKOBUwsupFrk9151lP2Cf3O08SZXNSUDvl7snjtYQTjIOWPGUZ4imMXyd4I1vEU8KaykxLy5sud8dZztL1h2JyDkQ3ugMV+9H7XawH/JLitt+rinPYZ4dkhMG4TnKM8fkgr2YGD7mrMLNTZ+nY/5hrlMqeNpbS0B58BLsbe3/OZK35tCw4GEHsDMIfwSFTR1Ozz2Fna
 VEph5glV
 dn7qdbbWVVh7/DYZWNdwB8UuYNFy0U/aS/J7pzxbHizAGnd0TipQnzua+S5Pxih009NquWWDXrX/WL2lV87+tNT55x1DeOHhk0KE+Ckgrhl7LE2ZneA/ID76192OidLEgOxsJD1361HoeHqTDt91yO5ZbZrTSQGAGcOaWaSd+n979UH+zXNzHKs4FDIW1TIqMI89lhpXG/8Qwls9mbcaOhsc3UeIO4hg4NrWGv47MKgDeSHvPU1rS6GCiMz3KZNMBJDpdWwdspalgB6TBu50qhhvQ3utIkPQYvWXNc7bnUNbygGIwSSKHolQSJBthmfiCtplpJr9anNZGrCufjsmeKUE4S34p+4PlBt/Pv89iPh9qk6EgV4zyaC5SLboq20HlUtlwV/GbTu7sflJMTAAJWaxfqrfjfKZYFFFW/T3jV6CC5GCSBzpYU1PRIsQFzOTHHDSam3F+37293inZLB2T93ZIJLGOi1GcnE0PDFbmfrdDE6B8U9vbq6qjewIDFreqbOlgTaOmoJ66n3pS/WZrb+9BCapQTOIeossUGL+M1IoZx7HxUE6Cb2FKTvSvgU0KGt8dPTb9IdmH/ijQRcnyiRYvE2fkh/MTPcOIwaHIranbblsz2ZU7autDu03vHyyciBjV3ThjwQ2eoepnF4ieNH3DJU1dp+Ed21bK9OtH9XaKVtYIykIHo67SSV58y/gk0cG2+uNHcW6VEyErEzPZUctdhKbgHA3Wp2K8wLzAELKw2AJq6XHUOtsJBsSQuWhHuQ2AVHAS9/JWGNlTVKndWQUpdwXb7db6mE73DAZ4YlvUvYnqyy4P2+9RPnJMgC2PEsey
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] writeback: missing Fixes trailer for commit 66c14dccd810
--

commit 3fe575f7a006a8fbdceedecd2f987a10946fae6a
Author: Jia Zhu <zhujia.zj@bytedance.com>

> writeback: yield wb_switch_rwsem in process_inode_switch_wbs()
>
> process_inode_switch_wbs() holds bdi->wb_switch_rwsem for read across an
> entire isw batch, keeping it held across mid-loop cond_resched() and any
> preemption between unlocking the wb list_locks and up_read().
>
> On busy storage/container colocation and short-lived container hosts, a
> batch of up to 126 inodes with many dirty folios can be rescheduled or
> preempted repeatedly while scanning i_pages. The accumulated runqueue
> delays keep wb_switch_rwsem held for seconds, or even trigger hung-task
> warnings under heavy CPU contention, stalling sync_inodes_sb() writers,
> subsequent switch workers, and cgroup_writeback_umount().
>
> When need_resched() is set with inodes remaining, break out of the loop,
> drop both list_locks and wb_switch_rwsem under preempt_disable(), and
> cond_resched() before reacquiring the locks for the remaining inodes.
>
> 4-vCPU KVM (PREEMPT_LAZY, 8 ms dm-delay, 8 CPU hogs, 10 ms syncfs):
>
>                                         Before           After
>   sched_switch holding read lock            51               0
>   wb_switch_rwsem hold p99/max   4.7 / 11.4 ms    0.5 / 0.8 ms
>   sync_inodes_sb() wait p99/max   3.5 / 8.7 ms     11 / 181 us
>
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>

[Severity: Low]
This fixes holding bdi->wb_switch_rwsem across the mid-loop cond_resched()
in process_inode_switch_wbs().  Should this include:

  Fixes: 66c14dccd810 ("writeback: Avoid softlockup when switching many ino=
des")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141252.2274=
9-1-zhujia.zj@bytedance.com?part=3D1

