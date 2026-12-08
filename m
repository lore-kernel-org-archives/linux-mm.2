Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 855E0606A334
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r4JZQFN2
Received: by kanga.kvack.org (Postfix)
	id 5A6C36B05B0; Tue,  8 Dec 2026 17:45:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 57CDC6B05B2; Tue,  8 Dec 2026 17:45:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4BAAB6B05B3; Tue,  8 Dec 2026 17:45:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E3DD06B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:45:49 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7F0AD14014B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:45:49 +0000 (UTC)
X-FDA: 85522299618.15.F109584
Received: from mta1.migadu.com (out-234.mta1.migadu.com [95.215.58.234])
	by imf29.hostedemail.com (Postfix) with ESMTP id 8922712000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:45:47 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=r4JZQFN2;
	spf=pass (imf29.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.234 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796769947;
	b=TE1u4VlWkj63d0icr66kw3N1FCSuRNXC7ceC/MKhenrizih7G6x/HYPmLYRhmmZFpv3YDU
	iYKB0ZyO77N+skFSWZaIrwLHsLyvd4EIVSB8jtj2dbfqOivR+8uS1mLtHHrHjT28ExwEbP
	5LjgM1TTG94eI4bDexGPha6qz7GOY2I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796769947;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+0YtbVSXpkvJyne5N4Q3rBHyilqHbncdmvlzUunaJps=;
	b=PbVJm7MosKN2jkkrq9im+5xxAkM4etWctwNJm4zV3wQM9Q55eEC9btYojeBCjrqbkAlRzw
	aBuBZbdGw1viaUr9i/V3ksVhqo3l3q8h4vx2nGmgrj70CXl6hmx351BbJ/IoTpm47dqygq
	bqlmgrRSyqDQHhnIhN+7pSlHjfBn2/Y=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=r4JZQFN2;
	spf=pass (imf29.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.234 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=0G07KXf5ceQpkWPXsIQMwiCExgyLkPjSx+oIk769b6g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796769946; v=1; x=1797374746;
 b=r4JZQFN2OPnn7DCLk/oAF7NmsXlGUq3himJnDNbPximRihmf02C4Bn2hYcXC4eKOUHQwM1SJ
 0zDhMjgUAMNyHXbtHva9G7ZACUw8lgRoYT9KjYZNhk8CrLSxEFUpIN7SYUc93GkXAGhr+gJ+oP7
 TwmxgtPNBKhl6Or0wS+UFlYI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 41812a6392434009;
	Tue, 08 Dec 2026 22:45:46 +0000
X-Mizu-Trace-ID: 41812a6392434009
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:45:44 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
Message-ID: <axiIZse_nookcayL@linux.dev>
References: <20261208222554.1468689-1-yosry@kernel.org>
 <20261208222554.1468689-2-yosry@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208222554.1468689-2-yosry@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8922712000C
X-Rspam-User:
X-Stat-Signature: at1om9kqgm5nmd4kchypkhx5qjs94ez8
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796769947-418375
X-HE-Meta: U2FsdGVkX1/MZ9ioZj2BMDtRUglCPW7KnTZYY0f4TCp803nF9NYJk+yqjsGreDBXLQWuCPV2+0Hf4QGDadv+aw0r4UuCIad2PkEsSSn+cQBFZqSCrXLOofT3xvt49ex5yq2es0PMduUTEWcuB6ao0W9kYU1a01/8v/e3NfquxBIk4qimidcF9Md1ARvD7JVTd0vV2GywsypmodYJnOUzheYFJilGzXkDaocfWO1sNme/cEg3ONU4Ua0CA1BjwnCqSZ4iSpcqLgSDGkuLOLUc7S/c6e8P9HiGchk0jP2J0MtWh9AgccKHPfL2FDNdoWJ0viYNRk14w+AUDHNXW8fXSd1f7zWdc7oeYXYEpu57HecAGZbvhFcvnePL1IKFz++bJkwFs6P9vGH8UMcAiyt2HTKDfBEYiG3WBByZsOppk5FCL9+Pi0Lqh7WXSQYPRb5bBTokVKx8yTI/6P892zFMKKSVlypvcqWdYG6BKEnpAilnyjuLFX+E2U9O7GOdPUJEYzN4QAUEYpntH0hBPPtWUBzhrYBBcLxg4pGkLcEAvzDkreGCZkwYNDjWpX7ZLPOeI1IvrA8TU0IOTfhkYsnlT+dqDbkbvo/PFSo8QAJwqly6FJY0cHklGPSYhPiIHBzMXgrLJbWTu2uuiMtERlD6z9T6o3f0ZUwbaQuF6Vw6MT9WdH5vtwJ4USXaYYG1Dlu71+IlxQwWGkkjvAWZkZMnyKmS6Iv1ObGqiS+mpuQnJozum6O5KYo86BlvDm6YI5b0QWbRvoNuFG6PAtQv8K8tDzZta0fQ16krraXmu8QZUoE2lsvQZOzfbPQVXm53P14KHxXpeIE3H266pQjVB8RJD9tQB9TN6RZw5WnQ7D8kfjVs2mb3M7DU9ppmeF9XUoQyy/TKJZBcTLWyw35fCnuH2ghDlZckNEUGNBqR+2nyZtW50IhL/XXwKbg42bE5CXvI51QYeA9mrnEGrYyoEev
 f/53+isn
 DoYMkW8QrxgAoXQQMmRTEo74kBoXHaeoUStYMBmWsH+kpKOKw2M7zLbXOttMoO3IHujSWyrjK3JqVi6Fhsvk89NueiACDRWknLwJyZYyi1+BAeT27VJUoH/LnZlwAbBJEMnslBc8UWbd4dBBEDsbgt+R9t//jGu8z60BFeRi3m8KEuSapIWGKLzxhLU5RU5QrZB/wAuyLYrYAnHyn7pjzBbTqHg6LUB7uX02Slz7dlmR6Y93ApnNUBGFK3iGHGr8mYu6YTvGyRBBoy6A8YsYatZotMSxm46HRuaOEwzxRsKEBnK9jmbknKfz7qdiFoYGJ/fyS0tQzCXekEnB6LtqQAQXld24bBHVx1daM5Y6uJzRsQh6hAPT/ionhbpSH2KsCVGECgsHEpos5Dxuasl61D3bwtfBOjKM+dnzFgbX2e7gku/1BUrGOHeYJYqNM86fmRBhwO/3LTvJEyVAuo7o8SVE5w8RCCT5domTCyLol64hfBn5gr9tGy8qEZ7cuT21EoKebSz5cMmazyjBSJH9ET3/l+RYdhR0glWI7PVH/T1ScvIRBS1BaVuJ0BgHNDsNQRPkV8fw/i/UkXAU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 10:25:54PM +0000, Yosry Ahmed wrote:
> A couple of callers of memcg_zswap_writeback_enabled() hold the RCU read
> lock only across the call just to pass in folio_memcg() safely, which
> leads to annoying to read error paths.
> 
> Add a folio_*() helper that takes in a folio and takes care of holding
> the RCU read lock.
> 
> No functional change intended.
> 
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>


