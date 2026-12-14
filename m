Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9EE72606A334
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 09:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgDxwMpY
Received: by kanga.kvack.org (Postfix)
	id 81CBE6B05B4; Mon, 14 Dec 2026 04:00:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F53F6B05B5; Mon, 14 Dec 2026 04:00:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 70A556B05B6; Mon, 14 Dec 2026 04:00:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4F56F6B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:00:51 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B87A3A02CA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:00:50 +0000 (UTC)
X-FDA: 85541993460.24.9E2AE16
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 0EF1A180011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:00:48 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QgDxwMpY;
	spf=pass (imf24.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797238849;
	b=mNaPPtEArbGeOSeJCuRgXrURi98QCeglkmDpo3rL5d6UjUq26GzuXBSRi/QVm7fiTiQ/w9
	ZShdbh7xKYhwwM6tDqHLm+B3qRU8gfwLC7J7uvtzaUvf8zfc1yC82QRUC7jdkLyoPQwwur
	eD2mJqwdTmq55Hziz5qLRhDp1rE6Sm0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797238849;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iDSgMjJTXPhM4Zj4JaCveQsVl+2EolSqcl8DBvnRlk0=;
	b=qS6jlm2JImSSnKRsbDPWx9O4qxnUrBhECelGN0D23yj0b4xckm63HfyhVkhE2Rkgs+laeG
	KQ2yHBpG9QOOSJjoaJpaLvtcPpxgf4qmN1q5Au+oQNyfrwmYt0HkDJfrlyOvcKfuJB1ISB
	Raepc/o7qJqznnZgqjb9o9iSsNkQ2+4=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QgDxwMpY;
	spf=pass (imf24.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 93BEC61F23;
	Mon, 14 Dec 2026 09:00:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69B6F1F01564;
	Mon, 14 Dec 2026 09:00:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238848;
	bh=iDSgMjJTXPhM4Zj4JaCveQsVl+2EolSqcl8DBvnRlk0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QgDxwMpYgvq4qGvBwqatF1eelYeluuUmypy6VAmczYBl244aqTVP8O1+Mxk4Xyv7e
	 HfcYqTRtmr6+9ugaf4+S4uqQfamA+TRPqCyNcA0kDbbRd3GN/URg1gjVuHKJQWQXwH
	 +aGZxDROujgTTqfewCPYhnbvLM5MbfE1+VezFHw568q55uB6ezI74XH/Yowk0xd1Tl
	 CvG30IhbPxH4gcqw/UtJAmL+IqRPii4v72BpZB6vziHe7n3bypR+D8SoQNxdHCpbE6
	 9YyiD78RwxNiJ0aj2EravPOA/roLO0JbmFEEtAS0dmmmfs7pFtZd6/0Hb+7yU8Rn4U
	 6VTsLU5zyv4Uw==
From: Christian Brauner <brauner@kernel.org>
To: Xiange Pi <xiange.pi@intel.com>,
	Kees Cook <kees@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] exec: annotate lockless tsk->comm update with data_race()
Date: Mon, 14 Dec 2026 10:00:38 +0100
Message-ID: <20261214-tumult-fehlverhalten-neugliederung-9d900c9e1d11@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261124083848.1430527-1-xiange.pi@intel.com>
References: <20261124083848.1430527-1-xiange.pi@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=457; i=brauner@kernel.org; h=from:subject:message-id; bh=iDSgMjJTXPhM4Zj4JaCveQsVl+2EolSqcl8DBvnRlk0=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrH7A4/0hNKDPDNZzBjpwRm98Bo246HsTn1utf2 A8esTRhIUqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCax+wOAAKCRCOsFbVPuyx LRzeEADCIGmN8oZBdJ2O3+nXb0MLujZBvXF5LtpuA7pHJ1O82eWGg8/Qie/eej+HO5T4cdbFYMf UrGuBVZiUeegusiYcQuzDME1vtmWW0XDZqBBD4c9N0Tn0BvTU9qFyOQXH7XcypONIBV99HhheA6 laGLfoI1nsednwQmPGvwgbe1ky6Pq2KbnJtrjwZ8WM9QYWQWHpYbrZCQXV4xQlbjEIqko2j8Su/ YJl7x+3fmsvrogXDB8flUreRWjLJ7SQ//P6wsWwbAR3BcDRx3LdTc61dEqfgzT873UOeTGgJWDr amJy9s5O0Wx5BWonofAliaMYPelo+6oF9YamYxZU0jUkluXZrh/wuEq4k8eKWP91QmJFnVHSzs+ sOGpZXSxlo06HIHo0j+PSjjXZ5PZlzhIm7ZW5gc7CRyChcFRwQopm2dwkPhDe9vR79FR/AvKFK2 ezXoFw5MJv5NYVlug0PCk/RlV61L6gyuYyavd1V9+M5GFQYaHXyxuJGczXmSvLHamm5nPHYSzSx tkkISLptjzLsZak5XpY+1WSGy4GAQKee/pA88NLMCQPsJranPFm8vb9B5HPQAZY6KkDLyAZx3DQ n/f9p5sGDXmNO5LWFh19NhprIEe09dDVKyadypAiRNJKMEXl6f6HAEWN5tp7fDmyglOq9SqMT4b wgz
 yqCVg2Rj
 sR3Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0EF1A180011
X-Rspam-User:
X-Stat-Signature: cifmwwtb9ks8p5hzrwk9tjt61p84e4wa
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797238848-825147
X-HE-Meta: U2FsdGVkX1/7ozliXnYqIWoJKFKte0WFggz54CeUP/fKHKQPjEtvSeWkaqgS3ylHogsAXCpckWrGYYi5aa4uJ67RWwzgAfZHMD71mtXzC6NzlgZrlhkbH0kzVTE/xft/sP+7vQqkcVaY4NAv0ySErvje4aPBMKBv082DZQkoB07XtHE8Y7nfj85IzQr1sTO/J9YtxcdR/w03vFGY5uSmxnZMpaDKdfhZqAbedGpLnkQl5d0SwIgI62fC1mDfbzqNTqhbKdVfV4m5uZDgWz008nRMx+JpQXtWIw630X4fZ+90tPLSqCLZACGVRoBn8nD3K3i79T0i6Vbr3SiqzYSm5SLIPMxrgU/yzpo9Ycq3nvzhUDgMxNV+6UXDR1WQpBoTOU5RoyrzQ61JHPXzs+kTesIFH+WmNcQEwZCOBDFiSMx20JGcSSealPbVFGEOjVLTIM+1xbmuVSP5KKFjQ5uMybsLDvmquqUbL98lUuo6v/8Y3fSOs5EM5duBa0i2c4uuF2kQcn+MKsIjmvylnqAon4gmKCr0yLlbvWB05Ohf/3He+CrVz8aSkuyPro7DESoXL/adJnHjPmj3L/+fhlbW7Sy2W4ZuwUARfO7A5sIPe0t3YMgEz5kju0nHgITXqGs1zs/WsZ8G1zNiga227QlbVrBMt9jWpwoUso7+Wx9B9V/41KdLHgEPOxXh60Yos93eutsSz/V5ZkNI2JTdCYxVSToirG71SRCD9o1myZry5AyTmi2G1eJ7We5iDVXfhKKjUDLMO2tAPbYOJWSoMYVRY2aj6/QFQZD36R6/kdduhAE2pcaj+BztTWvLyawrG7e2/rriAFOB5ZQpTv7l6xXrx0FjOe2sNbWIRGXuZkbNa35bqYo9cGgK2KhCTBSX0+ZvpcUH03NemBZ1GhMRAn5axqfrpWI3Mnt9/HllRe4ujiJj6ZuDpxkVadji0YI5CDob4lPro5HmqQdZiSBxSYp
 D5lvyVOi
 eLaQoJAyjci16sshST3N85w1rzNss63i0fKAysZWsVSn4hsYEHvU4M9N8XjUB6pCvD33Ddp+Uu05S0YbX7KUYKUNrbczu/fsS6HlJcoT3ubflCra3mld1iE0StJTq9c4xkbnhD9M1mq6XhRFw9iyZsb0Pp/MooMmcp1dwEVByFNracIK1Y9+TWGMLEqXhQTPd3njpnhqLY1OE4kkY0I93FImYDfefT0zcJDmP+Rv9ul6PCFmHcUXyKUTkFcax+w4tB/QpRahPOScXZ4lr4QxDWG4izJ2onHvkrmYekn4W2idcfTqRUTG1vAnP6akLyZuNs+3JVWX+R1f9MFc7v9DDbazUGd1ma15DC7BbfWscv7xxHIpiEQ1n0vt0xNdtMYE+3GzMii2Y9NOGQ5j5EQfTt38tp9rhYwWeYBDBxml3QIc36LkpBykQzc6rApTvD7R7oXoKHiwVtw7Vg5xXszthm/eFuLVbWnoOBzTwfhdE/sCsbA1LdCMQ70RrbtzhDb6PtyREUcQD/OtqFWEgNwyVeGGw0A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 04:38:48PM +0800, Xiange Pi wrote:
> As nearly all updates of comm go through this function, this covers the
> lockless readers without having to annotate each of them.

It doesn't. data_race() only tells KCSAN to ignore the writer. But readers
still set up their watchpoints. So this just turns the report you're seeing
into a different one. If we want KCSAN to be quiet about comm the readers need
to be annotated as well.

