Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C08E2606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 01:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mf4nvNQx
Received: by kanga.kvack.org (Postfix)
	id CF9FE6B05B2; Sat, 26 Dec 2026 20:40:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CAA716B05B3; Sat, 26 Dec 2026 20:40:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B99DF6B05B4; Sat, 26 Dec 2026 20:40:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4BE236B05B2
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 20:40:54 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9DA33C03DC
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:40:53 +0000 (UTC)
X-FDA: 85588059186.30.0C7B70A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id EFA6320005
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:40:51 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mf4nvNQx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798335652;
	b=EZhZapORd/E0qbQazQ0FR+ymbOPlKAFbEOvtSJX90wpFxBO7gfN2r9u5e5TVbQOsN3rjWT
	QS1jUEBn1rpdg+4Fvkz8CxlFXaHYNWUbEwS9LUWfIe858lLeW0sP3lG4UpmCpoy6X+eqwC
	H+GunnS8o5kB9rzz9uhCd6vk6YC7dkc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798335652;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BWvzst0kTPQNntuwqlGggG2okD7DAStaJDEoWNBl9DE=;
	b=sYLD97LHmsTBIaTXpj0M7fwpyDnYQR9TDn1aQp/8CWI1UDk1Z6RQQPIiaZdgMGbpvCh3jI
	iuz5shRbIeWBQCkiOe6rvVjUGx1INoJl2pg/xzbAN+ATy7yMnh5bIt17O+MoUBC6BMChcx
	rvwj3GuMZ8QE20UpbQ9yoLmhnyPerA8=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mf4nvNQx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 259F8600FC;
	Sun, 27 Dec 2026 01:40:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E9501F000DA;
	Sun, 27 Dec 2026 01:40:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798335650;
	bh=BWvzst0kTPQNntuwqlGggG2okD7DAStaJDEoWNBl9DE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mf4nvNQxciKWK4VGxWGj17Tm7SUeKueQAW4vTWi+UXjY6FwnYwSCBT9fqN38Zgjqj
	 CqeWW91Yqx59tS0pz31l0WWNhWcsQLN3wUZeDd7lC6/F3yYyQVB75TjgzpKp4dnC/m
	 /ngmOXwxlMfWDlQjX5YcodZkMB0paQ8ZJPVYV9c/svezFAKOEjpsrBg4BsjFIbbgu6
	 RFyn9k2fkQpWxDQd8wnfZCYzKIC+mrZKJF+U+gC22M4SV+s25zX7Jp+o3jRmbnLGgV
	 Seoql64v5Fjr5n4LSJOf5mtDENoVoax6R3tjsoUZcRWjGgj6EvFOPJypCPKawQh4zY
	 VG8MKVAu3M8Hg==
Message-ID: <sashiko-outbox-289312@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 -next] mm: zswap: stop shrinking other nodes on
 LRU_STOP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cai Xinchen" <caixinchen1@huawei.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, akpm@linux-foundation.org
Cc: linux-mm@kvack.org, lujialin4@huawei.com
In-Reply-To: <20261226021001.3034727-1-caixinchen1@huawei.com>
References: <20261226021001.3034727-1-caixinchen1@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 01:40:50 +0000
X-Stat-Signature: 15pzn4xrf7ooeqftqscocwrtdwqchdqw
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EFA6320005
X-Rspamd-Server: rspam07
X-HE-Tag: 1798335651-44492
X-HE-Meta: U2FsdGVkX19mdSGdxVOL3jECGNE4qTVTwnEzR8eXZqSm/J6fNLdZRVwYPD3fqlFp0UIWpTPqjp0xXSnfXsiWTAK0fwD1Oj+FZDKGmSwuY/xFT8ogRGRzibg5SmKYmUEEITVvlgz2TAVTNtropryeQ+nLtkvDOj+JvruuI97SxAkqpHSoBmax2cBm4wnI3C36NQBGJqhCjX51pOMlrbFVaKt16AL4MI7ERm3kcVdwznmB+KPhJFGVNH56vsAXi9wvZglBtSgIMyBcoI22BqlmI01IeC9MGcskScdYe85iPiukmbOHzQ5vzhhsVERlYd8EJ0MycGQ2g9K9ZnBN8+s7oqXLGxQH8R+FxWRI7sW0lbvdY+Tk2Wnds6jVpS6trcmalPPnhjQ3h9Kab+22RGI0Jk/UJhpnZR0MW56r2CtTyucpldj6d2r8ph4INNgWFLddxfre9QqCTe/llp+VAB/vzS+82B8Cr6vjGT7FlHXqpuUS9Tfx1bqaMD4O6qyoPUNy2+LdxYDdckNkKC8EnQ+yKOvQL+H3ahPuR7JyR/uYZjSgnmIutemrk0XY1Zy4qGb+E2QlQjeV6bH5KZO7Z0owaUBfHLdL3q0/1JCit4j5Ff+Vw+n2g7MIjTq4E1WsAlM4Ktm4yblKXZfElgaPBXXWh5KVxyziZ5QbCM0xww0sJSvHo5WXWgo0yFEbnadoz0kJzZQbIO0qaeQErVuZlqYGG6vag15JGjmqa0PqP8vKk0dP3spbaVt656pQ+FH3bdKtCHSl3PiDsdvOaefMwLF9ASrrPKZ+BTBB3teIWcMH4VitfD0Me4ONM4ZIon0Dl6vLDEn+iL/AhC2UG23AsS8m+pHuwLICUNBJNlAUSyp+/P+6z8aHHsWmZ2u7h6PTP63H0kpuY23FBcUi087a1NPFj7vkjDmMFJYBZPQ/ar8VEEu34QPzuaM9HY01bmqniXa6NgX27yTYmOkbCN1C9E/
 r0nGb0Bh
 VzCTTfOViKNojIEXdCegVoBpnaWyTCY+JchKw07FaMaGqKbaIhy7cxnZ8qJI/AClCGOZ/i5zasGTbx8oRjgUSdiBp+JS1HLjpAW7KcykF+5Sr3bOJ4ipfTTFUHUt6O/5NkEU+kWsGxmj+Abg27bJU4oY+8aEDeObr64wP01p//KelNk3ylbtIVuZyvFEYK6A8AycQtJHxg13AyTjoXfxBqr2lNcINbG7N5c/PSoyY43uFVz+ZUPoULtxiq2DgAyuV1uhtTVJ6ToaPP1RULdxSh+r5BwPiR6yrLat8KRfd0gkw+VOxIMSuvPCdD7GxzCKBn+sx4v65ROHn1PPVpiBtOb8wXD3AE4yC87nVbQ20btN50Cy145joZ2X4hiDn7mRZ+AXgVZx/7/0xa1M2Bc2UF62ggiordMvZnD2b/SCh4pKnL/p8QajXhUvkjIxuXwrEazxIcEBIVEN4T4x7gKFPsWuYyvKaYpH0nPEEd9uyna834AEaGpity6ZwsQiSFZ0AlC773eXXWGwg+NbNESU2n/RiZ7num+bItkmGgX4P6K4WX9om4PJyfyqO06gFThnWWIc9rLRd7FvxNs6mIkxsFO5F0x85tH1mkoL6obY7U9M4kH6C+4SQW1NYOUAI4PXpZRuYbo6U12+jSA+7pKrtYSubwEr/ZswSUJoRPZkZGcuggFXhmswT4tf7W7zKJYhWzcG/Ydp8kCtVRftpjbK8CvIEMUWBYmfwlQj49bWLbuuSa3R2kCIzXkCA3G/y57mxMunj3lsgnBSgLv4Md5poIgYwIfytiCBOSVXoYsIrlHdLnBMnPhbC3zUFrbMrmEFDlZgI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: missing Fixes trailer for commit 78d2f14c6b12
--

commit 2825eb2286b8217aeac8c6b891fcb2b49eeb05af
Author: Cai Xinchen <caixinchen1@huawei.com>

> mm: zswap: stop shrinking other nodes on LRU_STOP
>
> shrink_memcg() walks every N_NORMAL_MEMORY node with
> list_lru_walk_one().  When zswap_writeback_entry() fails with -ENOMEM,
> for example because the memcg is at its memory.max limit,
> shrink_memcg_cb() returns LRU_STOP, but this only ends the walk of the
> current node.  The outer loop still proceeds to the remaining nodes and
> starts a fresh walk for the same memcg.
>
> Record the stop in zswap_shrink_ctl and break out of the node loop once
> the current walk stops.
>
> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>

[Severity: Low]
This fixes the incomplete stop handling across nodes after
shrink_memcg_cb() started returning LRU_STOP on -ENOMEM.  Should this
include:

  Fixes: 78d2f14c6b12 ("mm: zswap: avoid OOM kills during zswap writeback")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226021001.3034=
727-1-caixinchen1@huawei.com?part=3D1

