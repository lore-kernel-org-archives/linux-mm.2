Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 974D0606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 03:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSx/Ypl9
Received: by kanga.kvack.org (Postfix)
	id B292A6B05B0; Wed, 23 Dec 2026 22:41:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD9966B05B2; Wed, 23 Dec 2026 22:41:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 952BF6B05B3; Wed, 23 Dec 2026 22:41:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 292B16B05B0
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:41:42 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 176A640A0D
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:41:41 +0000 (UTC)
X-FDA: 85577477202.26.D21D152
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 8187640005
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:41:39 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="dSx/Ypl9";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798083699;
	b=mrP/vDjD+zHyyFg+hklnGZkY1MSBwgbR0llFW4neb2mOZ66cxF+bwj6ecSV+ipHr0xzyyg
	gpo/pnPaG9Vbxslmc95vI8xOkVwkSa8pkqL/RZloEuNAb/EtOeyxzofe1Z52wHG4MMGf8J
	F4f9O8e28pqokHKI5na0UqMe3dg7BHo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798083699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IEXJZJqFQhPSthWgOzLLYYLRptKwnWfaZRWP+qMd58g=;
	b=rwEcp1rt4LB/X7bLMYaJi6KFFCj9RsYRvvNEM4vStVI8/Epx9ComLDAItko8KkMHpZ8TtO
	y8dMuy9JbSv5s6lybPKMesPaqSZCegUbYz0EB2nDfH+l4liwam8cklQKJEMrnv0NANuCH9
	t4YBJDCsQ47hPXfsmBKtnk2KrFZd1eA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="dSx/Ypl9";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1A7D2612C0;
	Thu, 24 Dec 2026 03:41:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742C01F000DB;
	Thu, 24 Dec 2026 03:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083698;
	bh=IEXJZJqFQhPSthWgOzLLYYLRptKwnWfaZRWP+qMd58g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dSx/Ypl9swBR1iwQyKTDEGkGfEyvgl4M2ySc97ciHUEdopB5rxlbvDYV/1PuZyF1y
	 jKwAngN1dxfJa1YE4NwgazWHkqxm/rumVCQQYSWip1uy9NKKSmWAlTFYXdyGnAu60s
	 Fi5WBSOLWWEYWXDjOjdILX582A4sEaZCgZO+VGj2vMS4GBnf6wxVlZiZhNmaiF3CZf
	 mvdeK7w3rCHeP47qYWDXNp/cKpM5JsRFRqdORvZLN5zxvhk0Yy0/seO1p3oQqQmpO6
	 Lk+6oMAMMx5VagJtB0jPI5P3aDSunXq6vYfn6Zzd0TlJolAsoqFyyx+iMGD/A/Alz0
	 DvhqHN9eGtXJA==
From: Sasha Levin <sashal@kernel.org>
To: Bjoern Doebel <doebel@amazon.de>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-mm@kvack.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>
Subject: Re: [PATCH 6.6.y 0/6] Backport of the pagecache folio refcount limit series to 6.6.y
Date: Wed, 23 Dec 2026 22:41:26 -0500
Message-ID: <2026-12-23-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221115544.3245732-1-doebel@amazon.de>
References: <20261221115544.3245732-1-doebel@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 7j974xiyrikrk9qi1bcjip111ypwc18j
X-Rspamd-Queue-Id: 8187640005
X-HE-Tag: 1798083699-516463
X-HE-Meta: U2FsdGVkX1//0fSxsve+ywfa40GhBpy9JFvKHtIwgNPEw/PhPYdnskiM2kgqhnVzeX85vT54V4g1oJHwzkhnjoS93m9ovUczcoraPzt1p4+tQ9eyHCcI3tGPgbxdw3NtroThKMEbU7ZiTxXFrT2FVcPvgJhL7dqYkMnH7MWJtiwpTgnwJMg0uqvxROQx1guRRoW9/2Pjx7qRdbOvxD08cWDO5Ch11Lw9GZttcGg3LIQyTlo8JChGlR4Suw9qHChhgaLPaNnrqo06c3I2F0FizbtfJacWCIKx6+atEI9aGdf+sMIcpoKQ7KfV6fhXYdJaAE9FVWNffj5g9d2Cm/9BvquWdyRsa2jnrBUQHksvz3oTwlFiaW0umHMAG3Bk2NY+j9Ln+mo67WsLK4DhAGbo29fez0EByjkq8T7/3mkFv5kGtOkFU7be1zMOGReqBP+1vIZw9MxV/Rl74D4UE01AiA5sl8vK1xHKOx/+XxZvSFvQZ8MJ8Kqk3XwIfrd2qJKnh1ZAKPjapt555pW44PS388tGY3y6jcUpFbBEbTgTNy6mJTQseiGVesflNnTUPfYZ16oGm4Fv3sIwFgCx3s3mzoEBJhme05n4ybYPL2SJb4OY1/CfBd3YBqM2wro4v5Ijmd4uCM9gMkSCj06eeKEZT/hHndNBu9UhjFNbinm4yAnBi+nOo2ffU82mUpynn8eYEMVN6UnpdtgjYRuAVEHeQRtBEQN7vVVXDniKm7fdhOepE9yan1aCytrXbqrnnEJDhtyi0TL58RfO82VkgcGJDYruuq4vugPC7aHQ1RuqCnuYTnXt4lGdENVR1E1nr2nhkDCxxK4rL9EQpr9pu0NYpv7QPtfUMkjR39+3mn9HBZBzXaf8y3ixtM/LRRQXZV/nnNkOzSR4NNebOC+AOHR1Grdl6RsC6I633FfcaYFAgcAaLuOXoDdIE6+d4+F4N6mB98iZUzW31XlGdRzllB7
 b6Cl2a5S
 D1jHflYg1/z+AE6rhuRo2MpAzvURNYRJ5V29CW4r3YRBGzJKvMt0AT+df/1PGX6T0oZMxaUR215BOeH5MtKm2qBbD4Fi15d5U8HSFf+Twl4AUkTQ6ea7Fiak12XNO60elQCOm2N4D4uLvPXPG3KlHQ9y18HP3F7l6ENh5YHLuF0HGsu1OVlhgSF/rIUtyWOHCh1KHn90++9cKeoHfHebesI3uo3m02klhwM9wEheb0doCtX/UIVkW3FyiqouzeZ7mUeQk7VGHP803LgT6duG+35Rdnf9feNJpj0NQUAnFTs00qGJ4rV3kVag9bZuK6/xXxpbHVpd0ZK69JY4m31bRGtMrksXdLLqkFlurkroQoRj1eht686WiTwTqWMszDTk1C0VZ+9Aabs8crKmZmUS7QDTfd3xs2EukS5d1SaGXqJDH1d4681v95hogmg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 11:55:38AM +0000, Bjoern Doebel wrote:
> this backports the remaining pieces of the pagecache folio/page refcount
> limit series (David Hildenbrand) to linux-6.6.y, completing the series
> for this tree.

Queued all six for 6.6, thanks.

-- 
Thanks,
Sasha

