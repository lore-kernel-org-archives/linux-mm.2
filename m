Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8C5A606A320
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 11:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xxme5YSw
Received: by kanga.kvack.org (Postfix)
	id 42C036B00EF; Sat, 26 Dec 2026 06:01:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 404496B05B0; Sat, 26 Dec 2026 06:01:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31A826B05B2; Sat, 26 Dec 2026 06:01:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 147376B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 06:01:05 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 954D6C0264
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 11:01:04 +0000 (UTC)
X-FDA: 85585842048.12.2266EF1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id F1C0214000C
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 11:01:02 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xxme5YSw;
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798282863;
	b=qWRL00wPNi1FNVVB968PHacqKVDRYPvMiBiJ99MTf48ItFJnW5ON3YHXB/V8Yz2IOAs8VA
	YXNp62PfTMsJEbPIwz+owW+biMXO9KYbCBynuDFrom85qbhjXCF3DW8F1VZIaZEfDQtHZr
	4kJizn/OS9bJP95crRNDmgx6Qt1DZaY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798282863;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QB9olw2G/ASL2iH8zXJXRIbyirKNXKEYETBNL7C3oks=;
	b=7nxbxVUeW4KQdEKj202DJEjpEiOyzYHbmM6MTY0/96tA1FOSYFtkbU3QpNggPhBGOty211
	dnSGlOPeyyjxEbIKHwbNmVQfPwY5FTPHD1+yF9hgXEtWyUJ6FJR302fbtyh86xJhO8+a79
	YDz6L1yNxaa11hXlnEJ6v4/P6yQs01U=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xxme5YSw;
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 776B760122;
	Sat, 26 Dec 2026 11:01:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A4431F000D9;
	Sat, 26 Dec 2026 11:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798282862;
	bh=QB9olw2G/ASL2iH8zXJXRIbyirKNXKEYETBNL7C3oks=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xxme5YSw9P+h1RuSwI6PXgHubSKKTyyy42s0fLF6aqAtazHsubhL0pIeIVdJTeq4C
	 pTt779PSD87AoJO5LjSZzdtyUBrWZZKOGQqLTBO+vJN+AvbiYhFSN8/l7uoItQMow5
	 etAMWFVs7SLVetw3ZVRToLr89gZh35f/ETFGcThNdKsKqqIZA5tlmlfvWlkDOzbnbs
	 1TQ2oeEzX83bivjOlQDn27rxMF8QGw2JRJi/3FBH91FYOgvAxNyKCDI0PJYANEABNS
	 x5uT23QzH9l1BB+2JfRCVo3bjvp+dmgIRQ+sWU9qbTlXTJnvqWw5gUaOo28jb3TCnL
	 67j7h2Drbf7kg==
Date: Sat, 26 Dec 2026 13:00:54 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Omer Oz <farukozderim@gmail.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	OmerOz007 <44067394+OmerOz007@users.noreply.github.com>,
	Jeff Layton <jlayton@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Alejandro Colomar <alx@kernel.org>, linux-mm@kvack.org,
	linux-api@vger.kernel.org, linux-man@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] fs: add RWF_WRITEBACK for early writeback without
 eviction
Message-ID: <ay-eZlNdTFC2csHw@kernel.org>
References: <20261226023008.542985-1-farukozderim@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261226023008.542985-1-farukozderim@gmail.com>
X-Stat-Signature: htrnsc7e9hw8yfx43hznsged5a73wa6r
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F1C0214000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1798282862-126580
X-HE-Meta: U2FsdGVkX18t/2Hq09QICNFpdYDvZL/tM8nw/WHurhaM5HIhHLkjuXQJEDgaxlhR7fzFjX+PX7UFb4OICe40yB1HOwkhEPjcjO6vAj617vBe4PnQ5lauKfW1/P4eYYfKmo9rYDfSfMcHwQ1cnWnPzPsqnDoeCPbnkEUbx90u8cYTn+3IqJeXtUB9tXo1kupk1O8YfBbC6iPXGTWjs7+YRBMAUQ8pv2W4kAo/YiQ86hznF49X8wHUZmWYrsr4yQsO4hnpgF19Hh76XHn7bPbAElEZTAYxLKvtHIN+6vQbgskbHtSMx0JFgouBmeOQUbnuVj0OF88ENW+slcr1oBWK/crGgBM+ummKSwPXZ3ZTvc9tKWF0ytGhdMw8G3c/3zv5lCJ8yZ/2Zbe8ufFX8PHrmFj5fX3MY8BYRbAFnHnjASATSQAGq0m/oRt3EFtnll6QdWaY7KNG10KiNy2ijK7O+Zq7rwVKws6UOIr1u9PSezW8FcSbBpIw0w40ecbXhTKSmzITTRMnu+jPlL3FhL3vnARZgH0ZkZGSt+Q2jBQgyX7OIp908izL8hXkVMeYhp+Z3G7aj02qWxrus8Ky7knqeb7JCgG8p7hpCE5Or4/5YpmE0UJ41n0241lsiO2AnzljtmyzFu6sa9Mdk+mis43KNJityEZ1uzV1j1irA5UuRaUAkcACkLw5i7M0mHMug0YevhFCUnTCKo0F9EChoOJoN9RhwVmqA+qanOpFKp7fk5CVvfqNS075ysLYG/4uosJOOx3FuXv83nw1nQy01hELzuKnMEC81CdkU8Z7aXj7V6lm8+KiMvjfjkaRK5IR5SH7/L/IKHw3TX8gUQ4AHdC1f8SEAYl7IciEGxMzTEw8kZ5EuF6NGNEDKhESoxou+8Bho4/GUkt3Se7HnJEIDroRAsbmxYUknRYgbqM8ia0p5Kb/qqTgHtEvUMArZmSX38Xbesui5jme/861uwyeknb
 RQ6lWQvm
 g5xELYn9VB3VlB1SHcrTmWUqWMaXpQdHcf8LvItS2QKM8OtdY6JbPfJy+7ccZzIu3IXdVCTUhiVO0a6tYzStM7e5//yrxcGQeNFnvtOPcvC2p6SSWQw4rlwoX7woUu3NocELZoRGb6MwHZgWHXBcHFcvrxf9aAbkpCob3C2Rvlp2TuCiXO1SAuyMMw4fEEUwlOvx95SDZufihWCvEyY5jFh81VKb+3NaIYNGXnJGCwtaPTLnQcOXYWszRkO95+lIvA25gm9WTW49xCWV49SzkzCUhSmnVSSKzmYpexyPXs24qapayhwdKEKU1nRd6KvlfM2dNL1/Iyh3QrlafoxfA4Gh+ZmmGChPKicDGHTWNEofKciDq4fgyhzXzd9R03XPtHQspyQpQf5ERNNsUTQrcIZaxadHWhnTXhiGhH9nVW+lG1dUIH/em1zTyeW3S7upVZMeJJd9sbG5hBWY00twhbRl/tifJDOxW/59teISeyJqZgzJ0IF7wQbNL1uX3WuBAOt+5S9Ct+kuh+es59YnqoKuehlzjqQI1W4476IdI8Z57wBfV3X3dx22XBtsanS18xpR66oqI0pY8Tzu1E1HJiSm+qkVms5hcTryEfEyh4UphHaS7MmKGSHsBzUzOodQWLHH+aFKpY6PlSkGC2YnwO1FZG718o/WEmIdE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Omer,

On Fri, Dec 25, 2026 at 06:29:49PM -0800, Omer Oz wrote:
> From: OmerOz007 <44067394+OmerOz007@users.noreply.github.com>

Please read Documentation/process/submitting-patches.rst before sending
anything else.

-- 
Sincerely yours,
Mike.

