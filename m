Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 549E4606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 18:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vd3pLIF3
Received: by kanga.kvack.org (Postfix)
	id 6B6366B05C4; Sun,  6 Dec 2026 13:41:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 667786B05C5; Sun,  6 Dec 2026 13:41:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 555276B05C6; Sun,  6 Dec 2026 13:41:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 372426B05C4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 13:41:01 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A071D80768
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:41:00 +0000 (UTC)
X-FDA: 85514425080.18.93E8E32
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 0FBB5C0015
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:40:58 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vd3pLIF3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796582459;
	b=x403cCh+hED0KqeXQc0EVh7HrC3ofbbHLd2ET7qvpgAx12NRrnYYowzFXZVRLhcJ6uFroe
	zWTk3hhjg+MRcYT7KQiw+Obrt6gDWL2HB2U05C/arz6LX1sEOndK/YkXsrStPJXjjuEXzM
	Giwlqmw12TwO71lnI9SIENPHBwwogqY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796582459;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5rkrIB8PqFzPXM1t9jpsJBanpzrQYu3po8RVl6ZmEyI=;
	b=oa4ek1oPpmD9UHWAib84/vPIGV48ou2WGTrI50CT1X3LcqsxGYE1L3PDHW6ewbx6RApqR8
	rn9GJxCFyI7YFBlnEZgzjsaQUNtTan53NKKEA6FfU3wmY73Dp5JwjCEs/RVXoDAqvdcG06
	epaYz7BojUrjZkFWHyTlKeqNVrUAQfQ=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vd3pLIF3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9BF95615E5;
	Sun,  6 Dec 2026 18:40:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 227EB1F0092B;
	Sun,  6 Dec 2026 18:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796582458;
	bh=5rkrIB8PqFzPXM1t9jpsJBanpzrQYu3po8RVl6ZmEyI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vd3pLIF3RorjmkqnA3pnxoHjzoF7QAkHPB8QHu3G2ImDRYNL69Zy+rzzTyFXPNiEd
	 hJU/WAHMIuBjEvjN9V1pnzniL8jd6YXL66qT0p5SF9HN0HrPdpUdyWHFWwEjFr+T5t
	 kCX0kNRspuQLs6AhgZ150Z8aQacim6hYFYc6DjYT4SjZK3hU5TlIYkGrBavmz/UNT8
	 JfxMIYwMSVpluycNdu3OB64VzMsbKLvCagAcri3d8Ba+2GBzG0dYO30ThIArBHsz6w
	 QjkRcyaea5G/dXJRut07Bz10oX8+gIB0Zmlj0/g4XLwKnSEOwsBgLuF20XvGfc0/dQ
	 B/5RzD1cmFM3Q==
From: SJ Park <sj@kernel.org>
To: jm5905938@gmail.com
Cc: SJ Park <sj@kernel.org>,
	lienze@kylinos.cn,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/core: fix pid reference leak in damon_set_target_pid()
Date: Sun,  6 Dec 2026 10:40:50 -0800
Message-ID: <20261206184051.86693-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CANOyQmHmPoNOqavHTMvf9PRYLvs0ByGwuCiyY5he+MmDAZ9xAg@mail.gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: sckh8bkxmyh9hqu6np6jp5icyx5mw5nt
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0FBB5C0015
X-HE-Tag: 1796582458-561716
X-HE-Meta: U2FsdGVkX1/uZtFowWIWMvhDdt77dIDi+qv6kIRRIbiy7iRomqZC5+ACSGwMwxBJELqqZLXQB7Du2H1uZkRxcM/gTi2z3WHC6ZM7DYxqwkPq1S2PUgTP7ZcmNj2dPbMuEIjp+BHlTC7tEJdqnIFWPoCHEUuhNmXZ7XVEDrWDAwXhU9KWGHONkZ1FM3rVHsAqlR/1OLmzuSMieieNcRSRyBt+kR/9GGMvk9g9iYruy5NPCjv4CV0G3dGnS0ih80chYr0CxWC/yHAvqmRXDMEPMV3qb1Gy3exFtLoEjlRL6bytZtqsEvZ/Vh9H/NeyEFJVvs0rikDBJ7/Fqrs9L0Yk8xvHxsC7D/3ZeiNluJaVOx5Az0s9DINUkANGYVsCoaMcU1ug9BQoJgvRAc1zu9XkXasZfDOOu1AqeKR/Fto9ZyaiWUK2IzFIULSkTUp24CQzoJYUVKcf4iL3mlkYUK+Qxch0UIrgzJjUOyT5o0/WTHbYA6jvjq45niexdsYToe3PESSkqs6p0JLxDt4npNpFleSEoD2bLxrApEmatrmzdXf3uiIhb5At7ObNq+vU1JpFUivBovsvyu3h+ogTR4F383iwws+h5KWTBZsFsj5Q2yq6QpZ6bo1Em+uaeN3AAAxgF8WhGTvKnNlH1qTBRpEWcCOIAXK/b+AuqwEdgX9pgj4WnJpttgl/VJtE20VfSt3VXrcHjBKd2xK3yBeKxK9ZA9o4E4JudKmnmLyS+YrJ5Xedi++4gfQFZqBVfu8sBMXLTIBR6Dfz0WLlr8Nb+vGZd9lfT/dKa0L0+O999bWbHSOq6hbnwFRfdEZL5n75AjsAO/HPAeQz6GS5RiCKQzv5W6bVDcqckitTK/Ig4KvfNtNtXi+FqjzR1x3pai8U1gaH1/rRW2nPKY0glHrsyBvaKOs+cIPvXcW8uUYh+d9oMpTbsOC2kDwp8TOrkn0QdIHyKexI+Qy8XXWJx6I3v1g
 /WACcPeO
 eoAvTyawIQfz4eeBRCuRXIkQkZRznzKI5pSzchnzN2sfXHaG530xpUAMs3Xv+M0+MRx+rY0t+ocrsdPtuSq95bMIL2LVQnTW01LwD+S14cBHL+gwOZAwXmEwU91w8gZGFsOEUANUllpbnWtILCyRDj/207pQSHE11C8KuI3uxU0cfSd9H0B1QkPZ0S4QOs4LMuEmOuprgI32bn4RRaO1yscwR0ep2GEQJX/Kl9gKEcGU+dWwvqP17ld9Mv1G/ZtiynT9L0TH2qcC7fZZ8WlK/OF941JBzwnbHILexifN+ssVbjsXpYSgrtqjZ+dQMikfB7djqgZQO8OMBk8sv6JZx+d2cmMf+CxWEMMeEFtJv36D+v5v9ImApV8lMaOv+bnb3b6Df92b+10sDNbFBCfuszrJ+t3XTeIlm6IlvMGlAKLfgFD0/PkLxXW+ceSDb6pm4gV+tEnSbvZMngdRJWDJdEA7pnnBtSUjTSvAQxWDxQ8jii3zN4prl5jABgFO+T15+KEzaiofCf5DxHEDfKI5ClbfbgQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 5 Dec 2026 22:34:13 -0800 jm5905938@gmail.com wrote:

> Hi Enze,
> 
> IMHO, the code itself looks good, but I'm also wondering whether
> this issue is worth fixing. SJ, what do you think?

I don't feel like this change is needed as-is.  I replied [1] more details to
the patch.  Let's keep discussion on the thread.

[1] https://lore.kernel.org/20261206183846.86531-1-sj@kernel.org


Thanks,
SJ

[...]

