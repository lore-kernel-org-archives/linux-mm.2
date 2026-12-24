Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C7B5606A33C
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 03:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+VIjJQo
Received: by kanga.kvack.org (Postfix)
	id 92DCB6B00EF; Wed, 23 Dec 2026 22:41:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B61A6B05B0; Wed, 23 Dec 2026 22:41:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 781506B05B2; Wed, 23 Dec 2026 22:41:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F23D56B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:41:34 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 65E6C140A84
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:41:34 +0000 (UTC)
X-FDA: 85577476908.16.D91DA35
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id C8AF940007
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:41:32 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G+VIjJQo;
	spf=pass (imf07.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798083692;
	b=wU8hh19dvj2KYolihAhbsuwXp7j7kxHVD4U2aTLOcUa39NF7+7YDYjhdnxA1jTU6ZzgyNl
	FxUndP+8zBgQ3uYzgOk6CpA/moyyY9NHgnqzrA8OhBDQbAda0DomTYrwWh3BVvcccA9iUD
	t3xrvoSn3VWhlqDHeSzRI+KqwBRmzXE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798083692;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0ij7RT19HomxKfjovvu1y8xiYyNJoCYFNDiB05lQdfM=;
	b=t7j1XFmvHQCmGhbHqa59eFjMSoApVkVMxvK3NuPoDFhaYGr59uNVXn/jACik0EPoWDTSjP
	YGU3nlMDkNd1qTfrirHuClCtSDj0E437BMJ+Mt1vIjOXBJFJjKOcuWIY0duFEA5R7Qy6Ah
	S8yPqm6X5cF2SBwLxKmQlJ56TvNi938=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G+VIjJQo;
	spf=pass (imf07.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0CBD9600E7;
	Thu, 24 Dec 2026 03:41:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DD7D1F000DB;
	Thu, 24 Dec 2026 03:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083691;
	bh=0ij7RT19HomxKfjovvu1y8xiYyNJoCYFNDiB05lQdfM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G+VIjJQodagVoZVber12CHR7SBbyNveNr6mOk3Vlg4OWxQa9h/0i66L+4obRiPP57
	 nn9pCVL3222uPSyFjwcuffzcPiuZp557zjjPAJUnYth3KIuK1p7POE5ayvwG3PX9++
	 x81Z41nTytAd6+o0OZpsdYFGA9DlLFAKnWjzxWfiS/vm+w446hckEH7SUiWldEAcI7
	 uCAI+xLE44BnrED86uHALPgZdZRrZvwti4ELN1NlDjyVbFUDAdbCO7g4gjqtjOB0Yy
	 w9Hr92b3JU0Kh2b/EhsssJ+bgNPC5bFWWCLdfZmpFUYL7MfY+GKs+Jvs6gMW9idOnE
	 3A/WxRsrpll1A==
From: Sasha Levin <sashal@kernel.org>
To: Bjoern Doebel <doebel@amazon.de>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Chris Mason <mason@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christoph Hellwig <hch@lst.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-mm@kvack.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.1.y 0/7] Backport of the pagecache folio refcount limit series to 6.1.y
Date: Wed, 23 Dec 2026 22:41:21 -0500
Message-ID: <2026-12-23-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222132225.1175764-1-doebel@amazon.de>
References: <20261222132225.1175764-1-doebel@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 6e45r6emzpcxhdqo7sh63cmekzqnw4z5
X-Rspam-User:
X-Rspamd-Queue-Id: C8AF940007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798083692-82930
X-HE-Meta: U2FsdGVkX1+3AzAA6jvXF7s4R5ovK8Nm6WcllmbF3wyCpDiH9FckTn2xmozmBrpWUK5aa+zQtU69khW89lsyACEQX2DHZsYDpLaK2zP0VfNCJi1OpxilrGZ/xc64a1Fx+Bv8iqaOghZnLmhNSry2NmJ59YW9RUxR3tCuM7fWbyIMXVnRXQTmUEL5ZMH++eFVXhhm75WiBEIBapQnudFU5gWb2NFj4Bla8Jn4GNxUi4OjNss6dTzQaJDCINL/nikLaYPPa9M3ABSQ8ItynXvhnrNVh+ouf2XKLRUl9cwDmjjYb9Gt32PsJm7FTcabT9BbJSKL+2g0qNPHOPfhvFe0ZB//V2qiEpeGC27c8uCKkSYdLpiWkGM9dDsffZ/6THgPklAU1uhGWgtrTiAaxCvvpXhBC/VV7N/cbUyzmv6RLVZtrdA+E/AbKzJiWs86cwefgN3WcLW0u2XP2Ul7jatdNJ+/z0NY8LASR4011syV5iyLgnLVRtTY51L2w0Ce+btTFYh/7hfHZ/zQElGtWd7Q/P+MsnkLACHTJ1AF36yH7pZ7b/jCDmmk1OMehbeB61GD8W8nfoUBiuCseVwJB8SsLv5A1WP/fKnNjLEKJGjNR26og8dMhMUGXSTIDnkXFf/pu9ItPJVNVLSQYDp+UIz4Zg7+uveMeU68RXDh0nql/bfqiNpYQP4tduiYcmsA6B/IfBpH8i/6kvyGo/muNxliADqTLklKC4g+C/Adtl7BKLaejQhj4REEqxZ3MR4EyzUA+h3C0LT+T14N1dOgh9AySSOpgkLhzQhDeTFPY6HP9j1mbl5SBxPMBuMoYc/1PMnFzAAVO1bPBA1GveGLe/NFZlC0EwbZG37/UIFBX+Fluq1grpF1bMztPffAZrW/ZxjlipG7rPhgqMMc8RvInXg+juPSxzU4QZK4JhtO+DKaNylYcXJVLV4UT9JgzfyToas3Atqv6UujFkPXmgjAuRp
 qcV7yFr9
 8Nrwg/JB/nLxEq00Fick0r5b6hY72ncbxeOtR+DZG2AsvRbqPvUlxE63+Szla18qpOtnv/1Ps97bFcLT/Iw0wCFlLP8q+5AK5KW0uNtpacfrVPPzd+My48Ll/MpaJz9A/o9Fyo2maBD9bd4G53sofu+BZcFaD86VCQ3/antdjDwL6uVlfzs++JlqaZ7ljOi/TyE7f2tEiLCjf5WyHkWUOM9MV3v2KUUy343qs/jvd8ZOUWcAmsbBwBlN5XsOoij93H/UKRJW4/4N/cTewXx3HzMUxqXUb+JEfNiysMlGYk5QCP949CdjwV3x5nUYJ64v/EdOeJ3HpfxI5Tz0QX8aNBFUZH/ecWoAL3w/noZoLjrdDnWys5/JXU87HeN+M4eKpaox20uFCDSagLZcYZrKKjrt+w3oRHBCbA7tORZrCnPr7tur9hXWMxNcaZA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 01:22:18PM +0000, Bjoern Doebel wrote:
> this backports the remaining pieces of the pagecache folio/page refcount
> limit series (David Hildenbrand) to linux-6.1.y, completing the series
> for this tree.

Queued the series for 6.1, thanks.

-- 
Thanks,
Sasha

