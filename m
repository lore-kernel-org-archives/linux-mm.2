Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F208E606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 13:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MV+z9jwU
Received: by kanga.kvack.org (Postfix)
	id 215D96B00EF; Wed, 16 Dec 2026 08:15:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C7186B05B1; Wed, 16 Dec 2026 08:15:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DC966B05B2; Wed, 16 Dec 2026 08:15:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E280B6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:15:55 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 79080C0392
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:15:55 +0000 (UTC)
X-FDA: 85549893870.07.DBD386C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id F2977A001D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:15:53 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MV+z9jwU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797426954;
	b=VAC87Rz0C98gcW804VTLV/ybgbk1a1uuxbr8DvRHe5xAeFjMOM0vo8OqvCB2DarHulxweT
	AVqNzm/ScndPf9Pm7vROf2ohH7ZxhISJ43aZ8fXpu6v47jlkFC3svez4WTSVMq/5Fz2NvZ
	zdwx5Z+xOpNb4EV1ni4Ppoo/YhMeMjg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797426954;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=P17nZSq8CPsTIq/iLj/rgN1v0lSfPE1b5NgUOgSMQjM=;
	b=gd6Zob4BX23zO4ffWdwmIlVSeBrkosk35CrgH3x0bBf2tLKmfiFKPkq7RkgvsEIObFTySh
	F0fVyfZtZMNtcxd1qA3uUyU43KAqSL8LhclyX+mNx7lfud5eIyidyQtRcFUaLnc52D0aNm
	wd0k6YPe7TGixG32wvFFzo7R4hLhh+k=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MV+z9jwU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 39616433F1;
	Wed, 16 Dec 2026 13:15:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A63D1F00936;
	Wed, 16 Dec 2026 13:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426953;
	bh=P17nZSq8CPsTIq/iLj/rgN1v0lSfPE1b5NgUOgSMQjM=;
	h=Date:From:To:Cc:Subject;
	b=MV+z9jwUUWW+nSNL72zVa4jpFFL3kt3cdx8APp37UN1LbqTEjpixpEB2jEao+3KlG
	 MOL/+/pR2aSq8BTcjb5y5XxAQzb9XYIs4gXT3rRzW5UwN4bAX6+8G91HuoGYmwsgZf
	 y1kjCbNzuDHZcg6CM9xkZsXB5DI1k3sKyTyWy7+rGZZXZE3uN6BRIzVQsHdlBy7VnO
	 FaoNttNJRDieNLaRXPCp9SFWbV4eC3t7bxRMS1yzRsmibs+keDjqABfxreHS8SJJFz
	 Xqf+1tNmgC7sQIDMEBiuJD20jEOdOgeCmyiD+ABb43mW33xIgShqGRo02tyfDidlNl
	 1tuuebCpWCh9Q==
Date: Wed, 16 Dec 2026 13:15:46 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: lsf-pc@lists.linux-foundation.org
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, 
	Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Matthew Wilcox <willy@infradead.org>
Subject: [LSF/MM/BPF TOPIC] Scalable CoW (continued)
Message-ID: <ayJiguA8a6jdcai2@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: t6efr96hq8jbaff75p9wuzjzm8omzg5t
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F2977A001D
X-HE-Tag: 1797426953-471276
X-HE-Meta: U2FsdGVkX1+IBOR5WvgHYFlYhf52zIPV/0vBTD3uP/+zY7S5Bl09UFUdl4MV1McDzAgGcThL51kcH+XE+n/z44Z0FjVkoV9KlRHak3Q00KRVuCd/qSkK+aG3+jlB6dcCV4L6vI36vMcIY8XPMfGBJMRH4cptmO33JyIsmlN77nlkYd3yGPgtzHQ8dox4gnZ2EMQojzb1JQVGZB1yAXB0MlgJ3wKfBKTdTdHNdGkB6aYQJ8W3wyBlZMMADfU1VMU0TcJZEFB+Lmqnre0C4NfNrG2CU2q+t42dbKkfunS0zIBB/weMePuwgfWEnCuQcgoBn8pJxzf6BlOLnDguh+LLpTS/z728cwWv9QqrKQPwqVCwKVCp6bDxQlYiJ+cxot8279s+oqRzN9nTj66eKhp24vcyWKvpWRKXT1CDj1gZJvFVrGI1ShoCdGeZHMTfwxbREyBeIgkf0vWyADb6ecdB4hUroYoQVOzcY0I0n7ehsjVF+VplMdtN0ZZY01doRB2BW0lABUttKYNq1dB3mpmbCFAEsFX32ArzStKaJkGhhlEFOQyY+9Ys7V2Fg2aeLyoz5sxiKjLCUiBs7DHzv4dZ8JlaFvwwyIUP4U97u8vRqSQbeMtXvXHahGtOL4L/tBUa3hFDGsZlr3zaQcWdO4OzfRzQWl1oQPmV+yE8is0iHHJ+kGnNYYBCD/XPrhlO6KNgE0Eq3gUcvT3oyxHeRp+sBJLa9E/LhInRMWlEubIfN4O1NpwjInIx28+oLlZ8sQu0v+4fztI3Yxx7bQs+77g4Fpl+eBCzyKTAv9Oxqeuqf79fhcB65ERg4nloZgTA1Yyf/tIBcpuMGA2457X0qOh07YDCB8U9BZO2nBPDFr63r/PzxxybVRB1dSf5HHvrwuyC3ozcv0OcM78wB5AAceZAhbC7I9FusovTJHHoBzpSgrpFXgXXFzub5/ysP5OC9H0M5Dxm954ZW4J3QVPpqZT
 uxionPV4
 1Q/nynbs1w3N5W4k/z3tk5Wg6Iywn9OADqDdsdSHbgpyaexoQcY9I3bl4c/R/jUL9wobyFBHOLTY1pxbEW837dQydFN8Frd/SYJbuNqPAUVrw6ouSv4W3I83UJeN5ccBXCYDFv2mlJF0XI3Epgfpiu4gmNCUqaidFg/Abuz7bHR7ICCZQykpjLUm3WLwFeqyY8oSOvOPicRPEsig6PVa4PKp27VTuX0gc0eXdrW1ZxOxRJ+0vYe/5P/kFVIqB1OS+snMLJvi8jJtNA1aty98LTvBay/Vl5FuQwNlBXXUQK3ZmPoDecW8hszzQXeX+yC3AlG3N9K4cXA/MH43Xqv9D2Zjuxm80o8RHkaXNzXZGp/D4UzXdZTgpBGfhv8B8mcbQvUpyCqk9IW9V67f13AP6cqPCsLow8d9bts8zxIPW3cmECRpJa0QHcXUE2cySbv/JoEVdSDNjMYlTc7pv2MUAF5PrlIx9QkNtYMBq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An update on my efforts to convert the anonymous rmap into something sane.

So far the work has progressed nicely since last LSF:

* Adding anon pgoff - now _all_ anonymous folios are indexed the same way,
  including MAP_PRIVATE-file backed mappings.

* MAP_PRIVATE /dev/zero is now truly anonymous (removing a weird edge case).

* All page tables are now RCU-freed across the board.

* Added vma_has_anon_rmap() to abstract the vma->anon_vma check.

And some work not by me, which nevertheless helps with the effort:

* Dave Hansen (thanks!) - VMA locks are now a universal across arches.

Naturally the AI-geddon has interfered this cycle, but plans for future cycles
are afoot.

Since last time I shared those plans publicly, somebody fed that into an AI and
sent slop based on it to the list, I am less inclined to do that here.

So you will have to wait until LSF for that ;)

And obviously, by then, I may perhaps have sent some more bits and pieces.

--
Cheers, Lorenzo

