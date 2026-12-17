Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6575C606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlzIiMN+
Received: by kanga.kvack.org (Postfix)
	id 4349A6B05C8; Thu, 17 Dec 2026 09:17:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4050F6B05C9; Thu, 17 Dec 2026 09:17:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 342CF6B05CA; Thu, 17 Dec 2026 09:17:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1281E6B05C8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:17:31 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9E1DCC02D1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:17:30 +0000 (UTC)
X-FDA: 85553677860.28.3221AF0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 030EA40019
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:17:28 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jlzIiMN+;
	spf=pass (imf17.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797517049;
	b=gEYSgyWao66oC+PeugwRQEko3aO9X8TM1r8nShgkI0dsZrJwTcL6LXoY12a7nXvcqMCVnN
	bwuv17nVcUvZVRwDxu0tcrflh1Vzs7UMna1jhriU4VxMCeUa9ktGsPZp28u61Zq4G8Ldtj
	gluiCThFEiz2b+h0xR7kj20ttAc9ZJE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797517049;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f90T8L5Y7pBAzrbLe3zCcE2EP8WTzvxoGRCAJ0T4rR0=;
	b=Ez8b8jteA740v2pbPIXvXkjEzKLvH6tAVWJZ5JqpIOAAmd206/i97OJNMX5OABZmRlwG3q
	RIBLmanAnxdgu6XDGk8vP/rvApLJqtcUTbOkz3RNwlzM486xfCoePuK0c8D9Xky05nfffr
	XQcSUfFrNNvAjRyaKUANlMB6fmpi/wA=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jlzIiMN+;
	spf=pass (imf17.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 72DCB61201;
	Thu, 17 Dec 2026 14:17:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E12631F00936;
	Thu, 17 Dec 2026 14:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517048;
	bh=f90T8L5Y7pBAzrbLe3zCcE2EP8WTzvxoGRCAJ0T4rR0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jlzIiMN+XKzbMMj40WHYvlTd1P2FVOih+FGmJMmj+DViay7AtwOAn7yuZPI/b8XAx
	 sp0p3WXlMMgkbR04wq9zYm8jAWnszOQcajBowZZbx/PJybrhsiIKMSfia018ZyEkBI
	 wpfEfcDI95arTpteKtSoc2gu027J+OKiexL/ORuzoqwI4ZQQLUuDFdrCZYwyQ4104q
	 IhEoEuoNH4Mesw7cUC5GK59fnAbitMjAinu1clZR9HRyLNnfHgQMoDGjgFlORlO+pl
	 WsvbrotI1is5w/qcPgDHg4PJUAjqkS5EI+u8qMtBq6OR0C0qcMyKMOhC4K0AFryYAy
	 Gi7KBPuoYi5nw==
From: SJ Park <sj@kernel.org>
To: cecwxf@gmail.com
Cc: SJ Park <sj@kernel.org>,
	jm5905938@gmail.com,
	shuah@kernel.org,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2] selftests/damon/damos_quota_goal: warn about untested scores
Date: Thu, 17 Dec 2026 06:17:20 -0800
Message-ID: <20261217141720.163815-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CALp19veX7GG0mgHnGQfK6La32zxf9qQo_JwL2xkoN6h3a-a-Cw@mail.gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 030EA40019
X-Rspam-User:
X-Stat-Signature: 9y9mnjj5arj98ixicobnc4wfj5eiu66r
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797517048-703222
X-HE-Meta: U2FsdGVkX19W5LhM3yOWMSw6fd03moCHhDYRdj8xP20Lh8AvsM+WZUbtEWZ+I3doiZ2nQWEAgqzkoaO+IMxAC8Hlj+o0ObDneyAo5ZHafX0PELqnkihvu3X2Gjrg+GPxJZPiyvLyUdELHU5PVhxMhwjC70B9K3AO1wzTUD428j8/tkF2tu1w8LQZoh4f+ydU9CVlj/1aAK6Jj31y3BYvBUfXwIjn14Vdk5Z7AbzPgorQ7I+E9jnPH+aVFobWDJnanAcBB2LSLLH4f0Um9nz8VxMDHL7P3Djm/S7ZvT2ovOIiYv57OzWtF9QbnPnp0fme/Ux5g5TqmHtsY+ixhpm1fc2svx4ZEqh3skpGEMVO+Gopt6en8zD1xYj6nLpfpvI/4Rgvm/TKOA49wk2WMlDNwjr6O9u4JOaUFCdsweSsUOQYeKqR7YHEtTYraeI0jtj1xNMzZMUs6Vx5C70+5iZP7OSX6WBnyyrPhLoe82yy6TyUf5SkyJgRK9yp/R/k1TeVZlmisFjF7gLVHNdry9R0bC/zu7KPm34UDL/Nz2SnEdlHx7bWCx/qZQ1ZvdJxf6i+aEzbsXoC9ppEVP5sJ0L1+MKKNB9JvPaDZrXeRLvH3HcthnvuGkYspxRHEWk+aIcIMBmKdw10D5Hpej+nEWm5b3zVDaQvKptO5lXaw6cTa18QBTEJiN3dSlqVSSGPTuwFBcjKuGinVr2ZdVq3mY7MeFeCbUic9jrhcLJctAVoEluHTXe4KIel7OTyHWsQAIIKRVUrmrP8IOYQxZh4x9ImEKsDurS9XRNeJAtuQSbOFMVXmW6dxctbsNsdkzTG8ypk14ElUaItOwDxkfUSe8vJj4g4hQQT1ztofSs/SZFdjLuQtFNUbZMAstsqW9skXNbvLN5P4ehCDjihODAJZsTqwkv591X5kj5UxoWcObR+HXSE0yhzsAUwf0TXpFQGzQqWm7G82QQrmxDfIk9yBJT
 t4zXfhvB
 eXCp2e7HMals0l65AfhuPVYhZ0WALw/Dsk9jS80toQZnejleTnilB3YPHBlIM2B5xoOzhJei7lxT4sYG8JYZH+FTXE0Y8mrDoynU84ps/yXJBaRGkc2NkCntDZ9uNlaUsHLJba/GlESMnD2uqpS4mLfQ11ml3FyRF2pkJRJ/kdb/91zcqINNy329BSMxWiIIBqBqa+1UjLd1y25LfM6szbf9XLA3Mi6xPb+xCu0O2k+yA9diBM1f4FUy30RwkOJEUHEibA3uJlrCtO5IqH20hYrSskduk8VhsnDeJ0EDfTNLcKYz8NdgBVqIECZ50W+Xl7ULBnT2Oozjx3Ddjtku3j8VYLz7hmnYTc6nZW+ZSMtnjDOC09vn2fSQbxWsgvJsOX6zYNdkFcx2Lbdv9gBKAHqzAls6uihNdJwjjlfRmhWntQSX2mUDQF1NmwYEM5HkMxLn3Jzc8hmh3maspfrC7McWMF+Y8R0ou7gUaPfcUAvCyVOIDS5y/dI8QqlihgffB4AieN2f2q0jo5UoPKpLjNOwyK7yidi4Ag5XPNfizDeFvVUA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi saiph.wang,

On Thu, 17 Dec 2026 01:39:50 -0800 cecwxf@gmail.com wrote:

> Hi Aveline,
> 
> Thanks for the reminder. I'll make sure to leave more time
> for review before posting future revisions.

Also, don't forget to address comments first, give the time for more comments,
and finally post a new revision.

Also, please don't top-post [1].

[1] https://subspace.kernel.org/etiquette.html#do-not-top-post-when-replying


Thanks,
SJ

[...]

