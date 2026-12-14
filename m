Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60636606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+sjbAKp
Received: by kanga.kvack.org (Postfix)
	id 48AD56B05B1; Mon, 14 Dec 2026 10:18:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43C136B05B2; Mon, 14 Dec 2026 10:18:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 351086B05B4; Mon, 14 Dec 2026 10:18:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B88966B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:18:29 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 495301A041B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:18:29 +0000 (UTC)
X-FDA: 85542945138.03.0C34170
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id AAFE514000A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:18:27 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J+sjbAKp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797261507;
	b=6CPpPHTyxG2nqjazR6wasYpqoVhhz+6mnc1+WNSJUNJu4oS1xdj5ekpCfVTyVQDtLCK4/a
	G+lcTlxmQQvz+XaTHu5ApUWP4VqSqMid51VWXq8JNIoHAY3WfiYrQOVt1nAHaPjB859rU9
	3sS9frULgsHXsWbX1UflfsZeXbJwjHc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797261507;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W7MdLVDmeeixi9KH9h8LrpgsRbhGm4sFh+oEKseq2CY=;
	b=HwLy5BAOUW8ajybfTvMqWOBqJIo6qbq2JwU1d277Y5l87JDqZLVxs4X8eF0+AM03la1EzH
	+1mWd/tml9OXsqhaQoMOqzCMqGx4LGXVkwdcjJc84qga2Gule4NQKGQBM2vL8X025KFB4P
	8y57bReVqeYR0o0QNdgRhzntlBvKoRs=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J+sjbAKp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E3A5443FAE;
	Mon, 14 Dec 2026 15:18:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976EF1F01566;
	Mon, 14 Dec 2026 15:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261506;
	bh=W7MdLVDmeeixi9KH9h8LrpgsRbhGm4sFh+oEKseq2CY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J+sjbAKpGB4XU5xkENmr7U7fdFFL2wvrJaL3WUA19tr8If51aYHYeeqcTbZc1Qo8S
	 BjiCxEiT6SLw+uOHGzRBq0cNE0U0iqlB4Ehe7w1ZBsn09S1A8KDjLuhw/duciUrBa/
	 ysHchTxQm3o6Td07oLZwaPZBdDO5Is9VzBRBC2XI/Jcvt1+2jGRbOReHnVDx1APd4L
	 a8gZ8L8FOmmQNbagcXvi4ikbb6ZmhYfHz7nh1+ggi/0taAC5dqqG+3mApRoiVSEIKY
	 NEDppxzvRObOFxyQ8ZeeAX9TA0JGlA17xnZ2ocaW6OaB3bRvYjNOfcXtaIf3OZ1r5E
	 snFxmAVdLCGiA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/2] selftests/damon: add support for 32-bit systems
Date: Mon, 14 Dec 2026 07:18:18 -0800
Message-ID: <20261214151819.95903-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <4cf65a09-5e3b-4082-89e4-06549436ac27@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: qtpf8fkzzttchs7e6cxr1a5i8jmtq8hf
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: AAFE514000A
X-HE-Tag: 1797261507-539441
X-HE-Meta: U2FsdGVkX1/GxgR0DtTUsh0pzBe6+Yg4u7QAEpmccV9dxrjy1FcFzdaU8YqkqK5q8PwGHjC1yt6BBevy7X7OYGuQwUGDthXGZtNs+zdORZZTvQES+E3sEtjqK79ckTfRqpZq8VwcsaclovCgRHv59UBfVBd3LF9UX1sXknhTVxyfdHBdmGStyhntkJmf4RuoZVJEV76Zdsqfh5pSwiYrr+lJexKcaCs1QduPC7Q/XkNwa8gFabIlLsRPSgRrjGrqktHJ3c8EELVfBTfPLyPETFPmUjYrXmqZXs6+BvWRU91SVYGNoaIgcNv9uae2nhB4ExyLEDZ6LbC1nkqpdeOE6GEN4+LEPiWbaKCV1oyVgW5+KINOUpZHNDcViQR7u5m5NqrdO2Rj3610lBUZgxH8bBWO/ZaxVcb3biDg1hri5OenfCC1JRHedFJ3N+Ud7AsnpkI2XJR1jmVbplUEM1R8rP4cxhuRmn2Twe7DjrqxlydiFCzk6nQTX9BGZHYsv0LJKEZeTGYho1Q0MWs+Y+zBFRF+QhLuZoIlNVOaQAB6wWptlTUiJglFY7YiJiWRrm4B1PLcQYrUuGlN7KwzkiBuwUFtUpIh+pGh8sC+++B1OK9ZD6DLn9/l8oSqoE1wEkJOz1v9buVsC0Z/qih9tF1Xm1A/XyY2lHe36hPxmVO02059mqpBLKJJ7lCAfSpvgDT1N40Yv2xJATHbqB3c041ea4tGuUaQLThxUeMDQf4/fpWbDu0T15iliOB428lO5KRRAlBj/CBK8xxgEuy6kSz+vJutMnLgiFK0HcHtuEWtVlrkG3wNWlAJ4UGksbxPAEb0bsp60bnIo9Oph2ommosfqD0a+rmwT0xtsCJuBwCuPypMkndbVSBBOwks15dF/7bd+4FVXq8quWKYmTNKlD8lqSphfrWmYBh7YQVxy9qME/ITi4GzC5EgOv9/3YryUIplDCbAJLqxC/M0JDyKAnD
 WyA6BBPj
 26wumokbv9E/GE8KT70DO5tkakE54y/onY7L2ughwZ/jjRVHUZurg2aQr6bqKVCj0bH6W3qI/3gTAlfA4ScrHgYhbpK4qrDZmAa6UdjDy/EP1BGx/nQSYggr2ZAsYImZMOKWsVAjzPTuhE4088ILosd5XEB9DbXjsUgaYykoHXlP752OMXH5ga+cMSP4VsVYgy/7WoVjbQj6Aj/YgdTWq3MOcNt6ACTyqCaeKddNOd9q9Ov0wPiFnCNDy/+ovX6sA0v9fH6bUwb4FUYFfkXcxzlUMSk+wSf4cCV7G5h5GrD0uz+THWB5CdiYF0XSiM1Xzi1MeBCKKgSGBsZYT4lrWPwpAWaYS462GUmZ1j0QTGMD0uQ9BG+udjggxdXHm3BW9VZf5MivnmV4maLyOxC5irBnpVTg1AtaAP1h9VPpfAsEQtEOMojlfQfGeeA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 16:21:52 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Hi SJ,
> 
> On Sat, Dec 12 2026 at 9:06:20 AM -0800, SJ Park wrote:
> > Hello Enze,
> > 
> > On Sat, 12 Dec 2026 16:31:24 +0800 Enze Li <lienze@kylinos.cn> wrote:
> [...]
> > 
> > Looks good overall but I left a few comments for minor things.  Please address
> > those.
> > 
> [...]
> 
> Thank you for the review.  All comments are addressed in v2 [1],
> including the ulong_max conversion and the Fixes tags.

Thank you Enze.  Nevertheless, from the next time, please reply to comments and
share your revision plan before posting the new version.  And wait more time
before posting the new version, so that others can comment if they have any
opinion.


Thanks,
SJ

[...]

