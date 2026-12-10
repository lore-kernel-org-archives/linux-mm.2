Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01B50606A335
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 20:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=ZAXFxD59
Received: by kanga.kvack.org (Postfix)
	id C6C3C6B07F8; Thu, 10 Dec 2026 15:18:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C1D186B0813; Thu, 10 Dec 2026 15:18:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B34126B0839; Thu, 10 Dec 2026 15:18:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7F3236B07F8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:18:31 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BE51D1407FD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:18:30 +0000 (UTC)
X-FDA: 85529185980.06.5C810A3
Received: from mail-200165.simplelogin.co (mail-200165.simplelogin.co [176.119.200.165])
	by imf18.hostedemail.com (Postfix) with ESMTP id C73BA1C000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:18:28 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=8alias.com header.s=dkim header.b=ZAXFxD59;
	arc=pass ("simplelogin.co:s=arc-20230626:i=1");
	dmarc=pass (policy=quarantine) header.from=8alias.com;
	spf=pass (imf18.hostedemail.com: domain of sl.lmysyibrha2taobtheytambmeazdkojyhe3tqxi.rocsytn26z7ro@8alias.com designates 176.119.200.165 as permitted sender) smtp.mailfrom=sl.lmysyibrha2taobtheytambmeazdkojyhe3tqxi.rocsytn26z7ro@8alias.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796933909;
	b=4Rn/+iMJHz2SR5ccDoRhWmExzgxyiyLbvjrVMnBzVmjLNwNqfz2z2HSACkcEOP9/7R1PXm
	5oEsZOXhjHDhuca6v7uFFQcfz9MYveXVlahOlnEULY8CQTv6uRuAUl6fXc7d+xU40FauAo
	uzRvilL40SYzI/+xpC12uRn9Q/OGGOo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796933909;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IUiT7OfVzWUhrz6/aUM3BDHwnxXhobh0JNTCvI5lFKw=;
	b=xAif68OaPoNhm6/cqY/UCoHXA+msycuWnnLLDDZ1cqfXIby75rQ4s83BWmYU/FAJjI4nyF
	ipDBAlCIH7LpdDDatSgGQAg5EsHITO2JvBRhw1iGoyqQp8zRHPoF5Kre+yLzF614INVH81
	a/pI/Q6TFty4w1lk714uaIo6DXKwuUQ=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=8alias.com header.s=dkim header.b=ZAXFxD59;
	arc=pass ("simplelogin.co:s=arc-20230626:i=1");
	dmarc=pass (policy=quarantine) header.from=8alias.com;
	spf=pass (imf18.hostedemail.com: domain of sl.lmysyibrha2taobtheytambmeazdkojyhe3tqxi.rocsytn26z7ro@8alias.com designates 176.119.200.165 as permitted sender) smtp.mailfrom=sl.lmysyibrha2taobtheytambmeazdkojyhe3tqxi.rocsytn26z7ro@8alias.com
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796933905;
	cv=none; b=awc/tzWUS3huU1gXf0wiWuTmelrppErDk+Q7knIVvB0lEQ9MwseMnq334IzzSBfG3vc9puBfwuPO2mlAW20IltkeQljThOTGaizMGFc+/09pLlve0id38KcoV+rjysI7HQxr3u3XVt6bCiyDyfnoSy9eYpCiQwSKoG6uedYcEhpTvbEmq/VrrdTd9UGTCF1m62D6b311yKCjgfy9CuaCbBkUymv2QeaM7vXEcU1BkxJj1NCaAqYjA8lUyGKHj/xeA94eWN3EOJMBGcuKnFknve0sxx/1Nl26Of2DoxtBFCsyRmrTXQQblIbuZNjlcs0VlCk5mRCKyyyR8AbMquWFNg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796933905; c=relaxed/simple;
	bh=IUiT7OfVzWUhrz6/aUM3BDHwnxXhobh0JNTCvI5lFKw=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=Dhim/Q1afj9X3DSSeJHA7kWeXsF08EvKj3x0sDVN/m6rgyyVvICyi6YngxPq/dTJ3RkauvaDvLEI+ZR/9UjRLOYHZD79fSSWFxO68Vc7f80pMeh+Hp4sltT7ZnxpNO5jZkPT8KEZWcbfzQ9omYiTUkZfw5Nb5wp0KPCDOvHaWFzUCzWGXkjwBa0paJ+ySjDQcYKbhem/WSxbG5pP5WRlMxhopGWStRY/LPoKixMMODPmAQbD1oNAXK32kKVKwrUGPKWs7PxZTE/yFXPzaY7vW73xdNl7tAbWxMzRFv5nOg5sblbOWMXBqTC87bX1XwCrcJy6A74inIFJVY7QhcPNjw==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1796933905;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IUiT7OfVzWUhrz6/aUM3BDHwnxXhobh0JNTCvI5lFKw=;
	b=ZAXFxD59IJtMAYZYDhSEUJxFgeBR3MVMbP2zui8Jvhb0iwRxZd/4YRDEgpyhKhG5HL6B16
	kHE8ogXvGzZjrezWq3DAgnEZPiSWWHXFNgcuqAFX7mWJtNi7pybElbpHHfsz/tRoBR8ZJL
	0Rs9AGJ26YErfUzTaZHfUOF8jycY3To=
Date: Thu, 10 Dec 2026 20:18:18 +0000
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
In-Reply-To: <2026-12-10-1-daily-reply-0010@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: =?utf-8?q?Radek_Marci=C5=88a?= <github.unusual340@8alias.com>
To: Sasha Levin <sashal@kernel.org>,stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,Ingo Molnar <mingo@redhat.com>,Borislav
 Petkov <bp@alien8.de>,Dave Hansen
 <dave.hansen@linux.intel.com>,x86@kernel.org,Andrew Morton
 <akpm@linux-foundation.org>,David Hildenbrand
 <david@kernel.org>,linux-mm@kvack.org,Arnd Bergmann <arnd@arndb.de>,Michael
 Kelley <mhkelley58@gmail.com>,linux-kernel@vger.kernel.org
Message-ID: <179693390501.7.3488757405834672446.1850839084@8alias.com>
References: <179685226611.7.829265824136840032.1847888462@8alias.com>
 <2026-12-10-1-daily-reply-0010@kernel.org>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1850839100
X-SimpleLogin-Want-Signing: yes
X-Rspamd-Queue-Id: C73BA1C000F
X-Stat-Signature: 69kgtrhd5h74qnwaeh1a4dmhc9sknogk
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796933908-984673
X-HE-Meta: U2FsdGVkX19Uyzg4nqPvpLVUlyjXt8UEEFTXPwCPRATCpg2np1jOdQOWE8BsKQJ140pblEwBzNK8yJ75AcGVSvTYVmrs3BTph5HcRoJiHMvPaeqzdIJ7JJkdt/wXcOhD5Nu3V3Za/4WngkbvkSP001C50fH4j4I5ndEpIzFeHZ2nDWWNH57LwbKdYBCr24RYl3BGrRNTJLKRVmbuOMELqtJcBKWjdLB2ZRQUxmdPPLbLwd0PSehLahdzIAUCx2oGkllG6sjmV6zGp/hkR08zQoymIyQYVay3bTNXtqYL5FHeKq5oeLQfytnrRZioAVNO0b6/7XvXyJofhVBIJq7S+RlvtLZSPjhV5+aLOHuJQKHGSbuSjQ93HRt4SK1bDXKXrAhjZZBe2OshRyg63efhkA6FDHQW6fPj+fzhWpMJtx1UX2KCVTzSqMpy90XvyV17yke0/kqfSgR9N7qrhRvoKGazuUeLm4vy9pgNxNlVLyaFZyogrIQ8v/anN3/XKaH9/3URGwTas3T2W4YC+QOJm6g8MW0y722hrnxCahlXhmxmFyu6HbM4lMazXkTKw/MFtjMZ49Jvu3vVJCxOTpMZa10PhrrTgHcHZue7trdmTPcaTuZpwUYvWMdcGri8RNRgs/ipNyCqFwq53Bnl6pevaJoYKwk5L1Ys0HtA2GdIiMxT0NLPoRwMGO27VNEPNoPIkJVQ9cKQFd0vx7qk4d0W49g/7JPC+4asPjCIt3E9Mg6h6SQlCBPXas4qzHLxLOEbBdPQmiA4+nXYtOy43WFDMU7xp+56lq+kzp3FaSC9U3Dtz2qmD70CNLp0cUt5TCQNsH983UepUB8Pxm0gIWTWKNm4uIoVxiMr7Mx643zgjmJwFE1VLEhH2W7s3Y0FqzEQUlVdnelNmegcT2+AX7XA45R469kHHC5zvLCiZHYpOOnmWJyfMQc0/sEB7tS3ke9fYUvl77omzAeRHVElgoc
 XxsU7S9i
 SXrPia/9wd5U5zVnqPLQS+7ZSft+L6Bkf2net7biZ0yh2Wcdo7guD0tFy8bDNBVfOE/M48muAZstaPEYy/5xW1UpQHVYX6gJ+vAuHFf9KzQ7+vAqILZtuMgDtSuJ/ibprCE2P5vrCqneSpQo1jtO8NduubMNHB781OA/HnFPzPvOcQqzoDKX+fbcDylEYbKP9NvQCVF/8GktMzyDurUZVmU8piwRWohWRDAv0wtKGMlPqn0A/zmT4PnwvYXrIuF5ZiY12astMoDkWBk70j/7rGAjVb611XPVXtl24Y+VylyD9JJzFbuSsHb5pAfOR0hbv9oOozngXGWIEm36QTdEo3a9lNWVW4ed6gp7ZGCKu7g0XJ7NVo3mVOyebLW5G9G1auc+fr/Jsek/cLFkTFAtAdp/NwfSYwafOTfx/aEED/0NyEmREy4GLZNecpheQ8WyPQu7aG1wQ8xNC+ZPhKMpAAO6H0N5xhertNXW59n/UcqSe+/ZoHcpZIMQwMt039EQraTwlwW+f6GQzPBrQLKNoF0eUl34L8PYbPgivSBkYAgNtggIDt/qoPZntXvJSXsgm8d/eN4XqCF8tc0SAB2Cd6Cj0ku0mrqFNPcmzWs0Y8Ih5RYPc6yKawzQYBlp1YhrssxyQKJblFxQQjF4lB5z2d0GPWiFeIVF2O0SG9mZjIlO/aIusX4LxligmBda+lZzHg0vkgj19Cu28IGnm7CAg4yb8zy2hYawSlHV8sSBPMVPfQU4oJz2bAOCWcacG8bYPDQkyb5ZdNB7RTYb8w+aj213poq7hxxr6R5AR1uLDOOC5SRGkUiY++2+/M2x+4UqbYl12
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Greg declined v1 over the @8alias.com sign-off, and this resend
> carries the same one.

I thought the problem was potential impersonation, that's why I
provided proof of my GitHub account which has a 7 year history. But if
the problem is the alias itself, I could send a v2 with the only change
being the email address.

But my email is private and you won't find it anywhere, so I'm not sure
what difference would that make. Plus I already use this alias for my
GitHub commits, so it's already out there.

Greg didn't reply to my question in the old thread, but he probably has
a lot of things to deal with, so I understand.

Also, this is my first time contributing, so I apologize for any
procedural mistakes!

Thanks,
Radek



