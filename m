Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 994D6606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 18:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdyhpEfX
Received: by kanga.kvack.org (Postfix)
	id E79BE6B05C2; Sun,  6 Dec 2026 13:38:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E29E66B05C3; Sun,  6 Dec 2026 13:38:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3FA46B05C4; Sun,  6 Dec 2026 13:38:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A3CDD6B05C2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 13:38:57 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 76532A07B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:38:56 +0000 (UTC)
X-FDA: 85514419872.04.EB96FA8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id CF56940008
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:38:54 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZdyhpEfX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796582335;
	b=cyOLSFFiV7YntY2OKKOcvyiYciz3YQg1Vn+40r4vBYzEP9yJz5HGfLl99bSeKFVGZsXH/z
	bNko6TBkahoD7VzEOMET8HBk9v489NvvlKPvUiys/kxOlb8/CSsMzGI1zBd2+Jf+ZObR1T
	5wvr6TfZH4GJyfp6OjjyGO2rBKKHPQ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796582335;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8hbzG3p8nCjb1KmoR5NOBROPBHqZ+wcm9l+DPy/EBew=;
	b=lwmFSJUupBzB9hRWM9Miu+zRXzwN60aui4PSkFE7UtBe0I40IkhEyC1SAf72q9sausxNjZ
	JccqTTPZ3530KlYVy8WDMoAfo3y7DLu9H5q/znd3HtcJVR/osyUFodqkzWTfTO4g+AcRaL
	uJMqQBgGu6g95o8NdWJcLJF107r897E=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZdyhpEfX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C99FB60D0E;
	Sun,  6 Dec 2026 18:38:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ACB01F0093B;
	Sun,  6 Dec 2026 18:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796582333;
	bh=8hbzG3p8nCjb1KmoR5NOBROPBHqZ+wcm9l+DPy/EBew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZdyhpEfXNEiEUvXvjB9YUCS0CXa0DEqZY91Jjrk2ke1e8XCT8XtBmjMjSyK1GHCpg
	 WbKCd1lzSRWDYVLZimt10jkHh7JjF2NIxCbCPVcDGsFablEYLZ9GjdqwD+OVrCeMJw
	 TCFxSI8a/kDkyT03qy5ZaA0B2vB+QcKeZVYQq3PSW7X4DLsLz1ylNOK44mNko1Ueij
	 6n9luAerANUCq33vX1tisLB56164FkZIskLbWm0rwCJ4srzpirvqVPM8Y/3WBWZLtl
	 vWIM28g6bBPDynPZ2LqiVXalyUKszVbV7nK2Ua+SrAp0SSB6UjQdzq5iCeXusPDBEX
	 eBobaryroC7yA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/core: fix pid reference leak in damon_set_target_pid()
Date: Sun,  6 Dec 2026 10:38:45 -0800
Message-ID: <20261206183846.86531-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206061915.294783-1-lienze@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CF56940008
X-Stat-Signature: m6x5bfzt5c6mukxod3eqwpe8yijem5cc
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796582334-559682
X-HE-Meta: U2FsdGVkX18XIuo0QkLl8Ju/ASgVlRTvgbd/4zfIjLwbQpuG64TtTqaKUVDjeStqDlLIp+jpcUvikuZ32yjJpMyLJ5GR70WQ/c2IPERdDR3tuWBCOKzPqLzYKf4Dks4EDbu6gdPZSfvUnOyaFLx6cMZUTdFzKLGNppO4Rc5ofEaVfkLSpJWfKlRj1nk8QdVcNbOT+lmIVoOb6vzofxEfAa4663gJzXdkH2NxG07D5ThizqMpVDOwWlG52XJAEIT3ukIEVFKX8jidHJizZEcK5WLMJhLGMRoz5QVLN5fNbvRARUrPuOx/4nhsVJRnLuqxBpA/YnhHrQzRfUV13l2DjrNcghJsVVfDO5LbRSOhdzWFxx8AsxjTIc2d0wm4PYCx0G8kn92C1F+BLh7DE+ZyjO+a+a/282arx2hUN3OCymC9PCVnq++zj+ZPf5KkXPxeYen2lSevt+IVCAte4LIYHrxZgnU+t24tvRV9Xr4JAovssO4rdwwp6YHK9RTEtznXgauIwukn/8TaDvriEHb77OzrvPhve50aaNZhhMJCPMm6wWqWFILqq1dwhowwoqzZSqiF6ypCyQBsXWXBmYWjn9qKfGXRZHkt6oJbzwkBBaZDDAztlXDfUdiY2ZXrZdickEiRzHw6pb2i6m5HbgqCIJqrHfARPyRF7VGwLQJxm8rqHPYD9GuOy5cGNHx/Ez+oYNX1dPq7mXorEezNnrjOAAQ/H7Kv2UtmGxXchSg0CpmIl/RONcBfHzPBxuqk5m4qiowutArKVyjfPOD/d8dX1G38YP0IzaaGIqxmgx/ARvNDd6k3075S3L2ueAkr6lUNSNIz9CPJVJ25gdT9RBMwdT8NQjhPvLpCxM/wtPBlhlHBvRuxmhkb2Y84yc8khiKqGNzzT5uLOYTeUbnh6WQjIoZUrU4hdxFmphZblEQCEKpM4WVEdU0AqIplAuyWHivvUoHJfM/9GUKNUuLDCGK
 aBrqBloe
 Jl3zblxkXigulk62y1P4PiWgw0kfHpQ4PsRktSs+WMtjpi8TZNLzfwRj+hvZEfNaKLFZT2ihWg6kt+wzVANuxQ9I1f5CTa8esQiU6xMftlU2CIGuvD8So9bGkM70eDnkibPPime3CnjqAZkvmxqcwjXRyKBHLVwIO0Iyr1luoChfXUGEPNYYfjXFPLvyPMb+dNk5HvejaOWKludxHfm8E2nfifLpDve6HPQvWiU2iTm9Wo8VO0cJWBIu1Z57lO4WFQebkhHQxz0O3k707erXKPMERn2CVjgU/exOTupqXh4vZO+t9YFOra4O21uH1AmM4AQOBxYcRPuDg0EYRcIhr10qCKUIzHBoU/qFg9m/qZpCuI5UcW9W3v34lwmWBCAXj+7jKsDmdZjYlSsNajmZemu1nFfrw0hZphid64cRR+KzPan9fxsR2eW6C9swOl53zDdJ4o6pQwFAqrgBL7qooteNxEQ3mTrdPZC/Q
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Enze,

On Sun,  6 Dec 2026 14:19:15 +0800 Enze Li <lienze@kylinos.cn> wrote:

> damon_set_target_pid() overwrites t->pid with a fresh find_get_pid()
> reference without putting the old one, so calling it twice on the
> same target leaks a struct pid.  On failure it also clears t->pid
> while the old reference leaks.
> 
> No in-tree caller hits this today, since everyone calls it once on a
> freshly created target.  But as a general API it shouldn't rely on
> that.  Fix it by putting the old pid back before installing the new
> one, and leaving t->pid untouched when find_get_pid() fails.

Thank you for this patch.

In my humble opinion, however, asking kernel-space callers to use some
functions with a caution is fine.  I don't feel like the rule is somewhat
really difficult for callers.  I'm rather concerned if having a guard for
unexisting issue makes me confused.  If the rule is unclear, we could improve
the documentations.

So unless I'm missing something, I'd like to keep the code as-is and improve
documentations if needed.


Thanks,
SJ

[...]

