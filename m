Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A859606A333
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 14:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wgc5ABFI
Received: by kanga.kvack.org (Postfix)
	id 5AEB26B05B5; Mon, 21 Dec 2026 09:24:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 585D06B05B6; Mon, 21 Dec 2026 09:24:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49BA56B05B7; Mon, 21 Dec 2026 09:24:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 869366B05B5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:24:23 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0EFF61415B5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:24:23 +0000 (UTC)
X-FDA: 85568210406.01.927BE35
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 5E2F2A0017
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:24:21 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wgc5ABFI;
	spf=pass (imf25.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797863061;
	b=QU3b6/gO+jVGfeZ7kYgyMSl5dFSMrJDNT8u4KG8jvkS3TAfUiHpDUUr08lrO8z0orRDOee
	qnNFtRK4nl0E9IkTY6po6Z24/Gw9rNuquhV2gOgzJwrP6UOflqwP/TwNyaEaVFDrkihnTi
	lZc+DJGu338fhY/hJ4pE3ECdbDgdMGE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797863061;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OVeBN55WjtlogyRT1LdnnO5w/k13GTbNqLc+Fsb9f4c=;
	b=MkWlgoLLSmmrjtwInTEkOwXbcEwxDM1aQ04McPDVNIAc9zdvl3F3l4QDeoypSuJ3+oOSQE
	/umIvliJn0lc9b3EqxxXd7fma6pMQRA5tkWF+w+/Py8H6r95c89KdCO/hAGs5fsTiKNvHB
	IPKtr13iazhicQST+R0TYiJzw3JqwRw=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wgc5ABFI;
	spf=pass (imf25.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C2DC361812;
	Mon, 21 Dec 2026 14:24:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A90B1F000DC;
	Mon, 21 Dec 2026 14:24:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797863060;
	bh=OVeBN55WjtlogyRT1LdnnO5w/k13GTbNqLc+Fsb9f4c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wgc5ABFIWC4RUZglthbQO1NHFhalastoeDXZVIAx7kyFUuIY4xDMkvrJn6/+CSbq3
	 d9cDdSos+YQdxs7bPlcBTAKcz5km8RBGkdXyJH1GrO77hWA5tx4Y55DCkIGlUmvust
	 5uXT3CGdFCbeXKLdIb2x5y7bO5UAi68cIO6rCbeSSg22BhrBbU5qidISdyZuEyrdoj
	 zh/2K+Y8Vpwis+iZMNKWvg+aFTeuGLSJxh0bY78PJRt2x6Rb/c/sA7DqnEFn7m0C9v
	 02qYoh/iNrXJtvRQdBtQgimNCq99n9ErIA9CyN4xt6UTynDg/ieO6oYLo5vO2pizoY
	 gbqtIfPuSarmg==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2] selftests/damon: skip drgn-dependent tests when drgn dump fails
Date: Mon, 21 Dec 2026 06:24:07 -0800
Message-ID: <20261221142408.99053-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e4f0099d-24d7-4162-8e1a-20f465d7c301@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5E2F2A0017
X-Rspam-User:
X-Stat-Signature: ne5mgjyh8a5969jhcp6duz7u691ctfgm
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797863061-294744
X-HE-Meta: U2FsdGVkX1+YTBgu82GgYz49lRpF1cspeizOGtg2V5ahjsr+3gE0mUwHxuaW1e8nKhhNfLV739SZ7bYkQ7FlGMYw6Xn3MzKNx5UmPhtmwIYRAXAxD6bEgVhRaJw6RJxK5Js3FyrurJtR3UF02gNKDmPHAfY/MG+55ekemtU+ymXBnmDQKygLc+O551W8sUTtrk3A+6UH+xd/pFG3s7UWT309rV8fS0dIURHc+hIOFmHs7uJkLDG/xrim64mHtkesMbfdiD1QcbHvP+rTX7IxJ8bE86GE5y7/X2MZ4+ExIFcbMeCs0z3Pm+FPQYzXC2arvi2vcjG0YQBbXtAKhAc6o9xfiM8tPKLt+dFDvhS2syEAVVODA2yXWnm8jvzMdDx/KraSmwLBZpOl04J9aVfZ98WLNroTZPynVgthQoBPA8CRlfTxBussCsnd+UYm1wQhot/3nZpCb6ZxCNn4KOCTOPa4CSj8iXtLUPOMlJGoPoNSuT5SyL8DcqQYqIwRXIL8pyx6QVALsBcK60n9YQyxtriJ8/JveFVNOTmuad9PdGO5dbb7jC+5MRXSG5IWcrE/9auJ+uX4Ay8ouzeZbQ/eYLh//+9EvjLKiTbT5vkZO5LHz9H+bYo1XgBbOB0xi7kMV5bjwZi6rqwKIAsS3jvbaSqsW87BCtEnIaQd75TA98L0YOjz2H4Nmf9wTg7Lony+uBNeII6c47LoDVJP2Oa8WsqTYKRLMLpaE08zGcY1qEXOEw+BthiNeSADhrJl7nUC4jOuYixn8tjQhoEnNBZsffin+y5yBWN91Mb1lj6AZi9sQpeYBsR7QCaJm0s9QDP5kbjAyrLThSNkYN3ZlkSGxQdSOhiM/8L53UGTWxa7RucNaJ1lgN7NC6TMNuMZoTrLRlrwU9q7oNvXJtxXATLGqpY5CCVMibAJZQyywxqpvQWzSWxQitI/I0mUYUp7TFxzsXGdm/3JSjhER5wkXOj
 IOWwrmGC
 BCvLd5x/PXXVVqggtxyUT4KMYLEm1H321UOgiICuvKqioJk8L95RJW6c3BPGn4un++vJa3wlbB9dh/vmS/iayVpe7diFLyzNZ7ZxTiskSha36c3PZrU6ivWL6ztBhYtGjGuZenwst9S2Mai0FsBh1tmHe8cSpcGEfPHplWJ+DV/un+u0AYRpYcJcb0hTVwWiN4SXXR2bx4vo2tyLo9pXWkMqXV26JCvNFxyEiUXBFAzlpbnVLlZvPx774h+p+5zDqL9g5nxKTVGecAh5419a/xn+/Vyq8wSep6Vctll6mSpOQ1wF1MfxDtwS1k4+c7uaEH4E8jW6Y/zSUAYoXYS4fRRXQ5ouFZEg00jfxr7NzHlUd7HmiuIyAgWtLZaKZO5Y5zABMJDUQlnU6+UX/ul2sOHnfOiDpajM7ppQ1NnKKC4dYCsycnJwNLWrZd/qtnQaajv2T3YofC8x2pvo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 17:06:57 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Hi sashiko,
> 
> On Mon, Dec 21 2026 at 8:44:45 AM +0000, sashiko-bot@kernel.org wrote:
> [...]
> > [Severity: Low]
> > This fixes a selftest bug where missing drgn caused test failures instead
> > of skips.  Should this include:
> > 
> >   Fixes: 4ece01897627 ("selftests/damon: add python and drgn-based DAMON sysfs test")
> >   Fixes: 10725cd2b09a ("selftests/damon: test no-op commit broke DAMON status")
> 
> Oops... They were left out of v2 by mistake.  I'll add them in v3.

I will add those.  No need to post v3.

> 
> [...]
> > [Severity: Medium]
> > Does unconditionally exiting with _damon_sysfs.ksft_skip mask post-commit
> > regressions and json.load() errors as skips?
> > 
> > In sysfs_no_op_commit_break.py, reaching the after-commit
> > dump_damon_status_dict() call means the first dump succeeded, so drgn is
> > working.  If commit() causes kdamond to exit or corrupts DAMON state,
> > returning ksft_skip hides the regression as a skip.
> > 
> > The same applies in sysfs.py, where main() calls assert_ctxs_committed()
> > multiple times after the first dump succeeds.  In both tests,
> > dump_damon_status_dict() also conflates json.load() failures after drgn
> > exits 0 with drgn unavailability.
> > 
> > Only the initial drgn execution failure should skip; subsequent
> > post-commit dumps and json.load() failures should still exit with 1.
> 
> The unconditional skip is intentional, matching what SJ suggested in v1:
> skip on any drgn execution failure.

Yes, I agree.


Thanks,
SJ

[...]

