Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F85E606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eNVx5kqc
Received: by kanga.kvack.org (Postfix)
	id 739F76B05CE; Thu, 17 Dec 2026 02:55:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 711976B05D0; Thu, 17 Dec 2026 02:55:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 64E1D6B05D1; Thu, 17 Dec 2026 02:55:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 47AFC6B05CE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:55:15 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 36FA1A021C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:55:14 +0000 (UTC)
X-FDA: 85552714548.10.8783307
Received: from mta1.migadu.com (out-212.mta1.migadu.com [95.215.58.212])
	by imf08.hostedemail.com (Postfix) with ESMTP id CC48B16000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:55:08 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=eNVx5kqc;
	spf=pass (imf08.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.212 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797494112;
	b=d7TPj74FGywoNukdfmuRTdj6NmIt+AxFZKHeXx1sMoR6MNi+aX7mqSWIDI5WcIugDk8r8l
	onZ4pbtKPLmLAlUNwoIhjkeGF844rEPMQS4rea83yxN/u5MOWxT+nB7GDw8zWDoArugJHj
	PbfPq5zLg199AEWK99sZvV3B4Bys4Fg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797494112;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OGsCFc1fhdd6r3JK/MrnH6eaORoD5GKfDA4lCMcqdvo=;
	b=YjIF+QaaZ/1ahFLxtsvOzkk/82q5NvbtEb9XkIgSwgibjX6EkX6UGRI8HJb9fywM0jpxFr
	/tNMfQkUyS6EDK8z/Pp5oLZ6c9hncvaEUuTcxyD23i1UKyp83mDuwqXVJh9ANCNZ0v4sgu
	tpC8coAGG75UPZvelY5FlwY+F9R0dPo=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=eNVx5kqc;
	spf=pass (imf08.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.212 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=1FZpfHJHWiTcesoeVxYpAUiZ0XrOS+pZkoGzM1vvTUk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797494102; v=1; x=1798098902;
 b=eNVx5kqcMnArw4GAVfKXubwa58Rl0zxiqwtHNf37YS247+Vy084yqYa4cP5jJDSdXc8l5r6s
 0Lbaqg4Zx0+kTHB8o3U7qPNgjrIC1PTqqmAEy23lA3smhoCw0nx15J08Krd20wtNQFxgPoT/xsQ
 tlAD9CWbp2+795rsQEd/gt9I=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 6cc042eebc2951ba;
	Thu, 17 Dec 2026 07:55:02 +0000
X-Mizu-Trace-ID: 6cc042eebc2951ba
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] mm: memcg: remove the redundant rcu_locked flag
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261217071515.382495-1-hui.zhu@linux.dev>
Date: Thu, 17 Dec 2026 15:54:45 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 Hui Zhu <zhuhui@kylinos.cn>,
 Yosry Ahmed <yosry@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <E7615F7D-7C93-4E50-9F1A-3E07901499A8@linux.dev>
References: <20261217071515.382495-1-hui.zhu@linux.dev>
To: Hui Zhu <hui.zhu@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: rq5mw555z3dmo1pz9kkudjrshpf9uewx
X-Rspam-User:
X-Rspamd-Queue-Id: CC48B16000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797494108-626637
X-HE-Meta: U2FsdGVkX184fQu80s8M9pkNFLAlGi/s85kjEyP3qCzd6O63EFUKfmMJCpxYsVnDE1O3wHCkqo3/hh1TVcJ8A8Ehqk4ZxT5CMcVXgcGHu9j+4MldEi1HK9P6zjgWdyaYXX7Vv5hRFhVa4NKEXUK5HKRdm7fen6iEbwfdtzfNit3/Pg9lFUG8RxQr4O4tDsN7E9d0MVTysylNdyRlib7go25URLXL1zF1sZ2axXhRoe8+pwZ37BVtCF0SKyPKiXjYPJ+kL7tD4ibdDc88hyFSFmNALYkGXjlTqQZmzBooWUD+I2hmGsoaqI3bZIvVJmN0q+1L/JiJT1t2YUYWyVJUtSh1iazmrgBIGmG2PUnCh6BIADRloJ10cuerPxTWWL76s/T1/xgKsDR2d8GQ9ef9/daEVbbA/D38uueC80rbghJx+Xt2eJZ+t9TdHYkzURzhgaCXyEEva5DZXzVeKoG+UmqMzRMCmm90NUMRYCk2kLjpjCuPSgmwW1KXWDidaTMXbj5bm9QrEqASMa6bug7wr4ztSXKpSj3Lty8bcrHceQGth9Xqyk4T6jf+KrGT3PthHVVgqot6SFGRKhdXX4sB701Q5eCwUli1wU1HyylNpfbxKvliOtmm0eFSt4MnFeJvrno8+bGjVmHQydlhLxHicrlhmGU54bpnc7+5hQd6nw2MrjQqPv+qnq8aCPR0RlHtUw6eziiaRqQmV/uxy5gQd+azti78L3DS8u2+NLsN7xVgQc0JhrBr8QNYaw7QmYGAbZtSjkSQRwKJlG9GNMLqT0JLXllw4bw9OLf6gMvSD4pmh3YTEYVbjpZIvsuf0RN5hviiRXC/hlRdemCHiQg7dn5pPsr6MdqpvKGYhBmM2EQFci5e1WzvaLje7nu3OLMp1l3QzGLJGTvbFdjgtH+LmiCyWjqVFyn1DVx/djPXBy6qrFbEz+i0x2eWPSPi8fbEihF5XJoy+lpd2WRbot2
 67wolxvt
 L+DiRyQdVtBHUghyhe3LJtgIWwPsrtZj70gI684E7DbF/9WAHkY5j6zSAmgVFeUJRlXDKabgCIgKaLOvEoljSCsP2w4v9DK/C3jMwHplXgfDeb66jZkljVB7VMDfMScVFmgde5mY0gITUQ3umgPLlLEdIefYkXvFHfrLN694YkN80uBuv8Oc7Hb+4dKs4Y2UuD4XeISd1Z/lkLHoH2Re1wa9OefWCGZoEGvbjoi5cE+vT+KLrzS877gOHIkI5G9l/CW97+zxqxj/M4qvGkx600Sa9+wC8jOgDojOIdWk+5bngt04iCRvH15v2gYvlV5cbjLJdSUsH395ueAjNjzaA+slL36/K+l68RJzzuhNzP2JqwGqpJ2mzNts8AY9Rvj69PWjnMCqAodzI2yi5u+BT9KzVQxD3EyeBwk7imLTmFRF7rKFn0vWvgznYq8UQ+stDmr7fFWUXGQiKp/qFpB35VyfjV8FZw/8vw5e8ZGl+zF1DJtlVrPoN/tQkWqabkaE2oxPsexSldLoSUlrcNuTj+qhITiWr4Y00Utw3w81lPtHnoyFc4PiRzXG2LVNjcFRC1dkj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 17, 2026, at 15:15, Hui Zhu <hui.zhu@linux.dev> wrote:
>=20
> From: Hui Zhu <zhuhui@kylinos.cn>
>=20
> get_non_dying_memcg_start() now takes rcu_read_lock() unconditionally, =
so
> rcu_locked is always true and get_non_dying_memcg_end() ignores it.  =
Drop
> the flag from both helpers and their callers.
>=20
> No functional change.
>=20
> Reported-by: Yosry Ahmed <yosry@kernel.org>
> Link: =
https://lore.kernel.org/all/CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=3Daef=
O9_sLqA@mail.gmail.com/
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>



