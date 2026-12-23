Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A020606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoXggGsJ
Received: by kanga.kvack.org (Postfix)
	id C3EB46B05B4; Tue, 22 Dec 2026 22:21:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BEF6C6B05B5; Tue, 22 Dec 2026 22:21:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B04866B05B6; Tue, 22 Dec 2026 22:21:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 86A846B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:21:57 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3347E16045A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:56 +0000 (UTC)
X-FDA: 85573798632.22.3802AE6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 8AFD2100005
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:54 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QoXggGsJ;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996114;
	b=gdtw9+f4mEht3agP+pII4P72I3bJtImgUZrNXXoRa163clCXGCmrB3qRZLDCmBLfDqGmIh
	QGgD4E4Z0W+OZf5Gn3pemQJjxQbMkwMxwsGhjLzpoWUGOzJvjuZCXsYY2lzTY60XHY1Wrw
	jR0r/69WQ45L7TdxN3oeOhGpaavHvXA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996114;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YtNvX+EST1O8yQP9/OCP+Gp9mSKc8O5piZQWrNIf50I=;
	b=JnmUDgzJOCIOAJHENWBbgd3g8MdDnatqYPYF98MXje582h93BKggk06BSfWolGqQxppImI
	HRvk402bXJ/dl9yzLf70r0SQ8ojVZFRgGy01Sb5KGEmJ5bs4hEZez2MC9oXTOb+HygclED
	fGQhV2ZPcN/e0za9v1i5fu1gG1DqzeI=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QoXggGsJ;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2916D60098;
	Wed, 23 Dec 2026 03:21:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45151F000D9;
	Wed, 23 Dec 2026 03:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996113;
	bh=YtNvX+EST1O8yQP9/OCP+Gp9mSKc8O5piZQWrNIf50I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QoXggGsJiF3JCzQYPLpSychwJydDz79112EEOrHObeQCN9hPfmZaSRQJh1pQFbnRQ
	 Q2Bojub0Qcpi0zaFTkl7zUAjG90xR7FJL5ifxelRCAu8xdY8U8H9INhB5hR+k/tWCR
	 460EtP6GPpzE7K3rNgjqeNLfY6f6t4BelTuY+y8UBmaTwWLtzdB1DG1l98jqMTM51l
	 kY3KyhdYlDgm4S+wd/NltgB9OyoVIAij7xw3M2kYVBrAab4UWNO5mtyINBbkq2DqqP
	 gxeN2QLok4EsEvLDgqWhY+sUbJgWbhzCFbzqv1Igaz0UMNlGfUTA25Jeo0/4eYvhQE
	 MojTeY0rTRaVQ==
Message-ID: <sashiko-outbox-285343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/45] tools/testing: Count maple nodes freed by kfree()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
In-Reply-To: <20261222031645.121343-6-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-6-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:21:53 +0000
X-Stat-Signature: zbi7gf61kg88k5isymot4wpxipufhrz7
X-Rspam-User:
X-Rspamd-Queue-Id: 8AFD2100005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797996114-773933
X-HE-Meta: U2FsdGVkX19nSW8hbVW3NojRxAnAWe3tmAvcwPJ/jMc1MABQ7JqcJQM0TZ/BqQ/wf3a6KOxFluzCiyHcqOLISvImvs6ArnVEH5vkkR0CMswlQ2qtoKOiHnkdNJZ/j7zhBTuFp4qfBnTmfcbM/18tEKOT8lgAyxwDS8qiIr6Bpgexb5hlcz6zvWFJivra/HSa3I04eWg7ISGqsrw6j3k2DVrFO9pAqXLdzBzlaI6yHZP/UTQifTQ81OgdtS90acocm6B1dhVahvCfjiPINylUPY5Tz/IimFLmAKPZGceiQJkUWbPXZk2sRjG1/UMiuwCCf8SsPX4ClyKbNvsm+D5e71ZWmroy1CBOGsqYIpvsdud/UHRnku83B2X0Xr3tJwjf/wEXuifZJxqafzkqwNq9KLiu9xuOCJfeLTVG1H7kx69gZ83A6bl1WeSxOSDOOPymaYLqfW3fsxdzOfwWbCXDWxuF7QiL8NHUI/4Bj3vLHASLNLQNm/bsKlgwpKcN3Lh5toja7HZLglfB+5I40tNaEYnpjjJYHz+18chc6VyM9jE/5zmDU2wffQBdNH3/5F7Ld3wWj0PmQZA68P948W52T551OE1/EX4AohAMG0QKh2epW80W4dqRMPNnZ8ZM8D9Vwp/5kS4ktD5qQJUf6GsdiEBvj7Zw37nGdGHLMqgZbmcNE/BRRPdwIL81vGQNochsEU7Bk7USXeNKgshzG2ym4nFtPZjo1IVo623MHnTcb5XcJj82HhTo4XGguzyYnrfnCtbTU2KnSSXis/jp8Q2qDQ7SosCiErVe3+UQgnIZOc1B4O0uCQTr+dQV9Bq64DNy+mNEOFcltYv3tTXj0QXcDLRMImENzBrcMvN9XKSkm79z3XxcdyxUPyF0UTB7sl4edaH5DUrUhsQd9mGnY2wAmHSsAVp04jcohIGpXlqH+WvL70GZ1nb3LQle3E1J5sAKab53Qbi5cwH51Dn9spw
 dPr3j4+E
 lUK3ibGelaScvbbZxZ8nYitUe4OJpgQ/ZWa9ybvEXBLD4qKP/2vNyFkl9/tG+PzAzf93u6oPIWN1uFzzMaXyPXZIldVvOpxLA+W54QtzA5R+9ie6DMF4O+epXMjpsSBd6Jj3CPHW5NY6wMmzqC0L5fHH+EgFfsVtc5RBXkibN3MH6J/Wuajs+nUjNNENQSBa1jRAUSXORnRmYc1qsTimwHO9E4gOdmQTooI34D3MNwHVT/uvEzH9oWjRH9HkzPU/S5qlrlK6ZcYZXJCREZ85W3WKvcqwwiEpKm/qjtRU90RhOQFFWMXPsbgpTw/+tZxYqRGqjWSBd5ZqMgDose50arhXH6XXMt3wuxXyYMbetGrEgulK2sQbvEWJy89UjMOiW+CXw9FmhA1RiPTE2fmBQtb2kAv6F0415ttKhb2gNMGLS7DdmK4Q1kUL4YjxYSmowWenMgj1W/512MW/SySgM84Nw5zZpeasROkqOyAZMIczBZUzuuUIXD8/3LefGT3OGnr//8GzgR7jE5MwIt6l3TGlzLch/15UB77V6JXADmBAj7lPb+XY6rB11oYVjTJvrLf61+EBXvYKWQnQmtnw/F7f1KUBAG1kBMqUngV5FDeF9vEP1YHb3Y9MR9xj9T+SSjKt9C0GQ8xaVrVSMb6gJ4jDr8LmBxFQN78zVOiH65YwOccKLNntlHpijRn4Qp2h85j5L/DzGVM2ewQ2YSX0ICSmLKaWCkxTL7O9mllB5UZ4g74X7o7bb8dCtdqWUx2OWhfQ0Qd13nxW4t0Lon0hEpKFaDLzCiRr2/RzdYHUqnX2fSuDO8UC1DVi8EX9sGrpUS1gsAh7ZTpjZClFCHyq24wmdSA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tools/testing: missing Fixes trailer for maple node kfree()
  accounting bug
--

commit da43693c916eb9c849910f3ee5349c54b8f1eddf
Author: Liam R. Howlett (Google) <liam@infradead.org>

> tools/testing: Count maple nodes freed by kfree()
>
> Since the sheaf conversion lib/maple_tree.c frees some nodes with kfree().
> The harness kfree() is free() plus a kmalloc counter, so the node cache's
> count never comes down for those and a leak check over maple nodes counts
> them forever.  Send them back through kmem_cache_free() around the include
> of maple_tree.c and rebuild when the shim changes.
>
> Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>

[Severity: Low]
This fixes a maple node accounting regression in the userspace test harness
introduced when lib/maple_tree.c switched from mt_free_one() to kfree().
Should this include:

  Fixes: 025f93101bb4 ("maple_tree: Replace mt_free_one() with kfree()")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D5

