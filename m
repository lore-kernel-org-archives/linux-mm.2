Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95A82606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iLhGoDo8
Received: by kanga.kvack.org (Postfix)
	id 921E36B05FB; Tue,  1 Dec 2026 21:24:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D2626B05FC; Tue,  1 Dec 2026 21:24:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E8C26B05FD; Tue,  1 Dec 2026 21:24:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 559756B05FB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:24:10 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 417BA160181
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:24:08 +0000 (UTC)
X-FDA: 85497448176.11.CE554F8
Received: from mta1.migadu.com (out-49.mta1.migadu.com [95.215.58.49])
	by imf21.hostedemail.com (Postfix) with ESMTP id F35921C0004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:24:05 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iLhGoDo8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.49 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796178246;
	b=RZIcW2Qy8R8Vno9/kVggq7QocfT4cSox1FVgrxq2kAIjOO0k8FDAu+9H5FZYQFBOr5svWd
	EELmCpGbHP2FjnI3vQAtw8XOPZhksqrQ6hrhpZ6FuaHd7ewF3qac0BVe2s/rbOyYnzeoLG
	4w3ojrNXsRI9AxF39g2Z9Mraq2a3nB4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796178246;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6YYD9QY9WSpzV4ywOp2fLCKuhmE6vNK6OgiUeZWWNpM=;
	b=XQ1vG0og3p1cbWTimfS60lukCWeslzv9TcvE6DtnmJAyph137QD7CtMmxRJSOh5GhYLNor
	xAKTmIPlUr6ejIhy3V3vy3/dw+jTJooRwSajqfVS6vEy62cVq3VTzBk2nI9hl2e+bMgjNr
	FIyyuMCu4MvmPw3IZwuKSbTm5+5rap4=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iLhGoDo8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.49 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=3JBILEYejyLaiKl3hERjCQxO/H9gzFMESjVtv2jnRYs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796178244; v=1; x=1796783044;
 b=iLhGoDo8TOgYI2avhHMHNLbpMSbAoDDhPiYiJZkybMGb77r+L08K6UCuEfwITejU4PSkf0Bj
 H9z6GE7gT7WO+NEiSjrxmVHZxH0p7Zyxm/R7oJYN87Gi/EY6187zetSfBVaXivuf5zt7WgPoft8
 GNV+ucMz4lEqQxBaN1cgYdv0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 940d4aca8ded19f8;
	Wed, 02 Dec 2026 02:24:04 +0000
X-Mizu-Trace-ID: 940d4aca8ded19f8
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 2/2] MAINTAINERS: add myself as reviewer for memcg
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
Date: Wed, 2 Dec 2026 10:23:49 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org,
 cgroups@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 kernel-team@meta.com
Content-Transfer-Encoding: 7bit
Message-Id: <17B6A319-C5EE-4FE0-B332-D9AD4B4EDE00@linux.dev>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
 <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
To: "Harry Yoo (Meta)" <harry@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: ijkzgou1ooxd1inr9yokhyeo9p4jq6ek
X-Rspamd-Queue-Id: F35921C0004
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796178245-517665
X-HE-Meta: U2FsdGVkX18pk3PO5BAHGd+H+SlZSlTwGzP95FCY/IfGBqkBLQvgZRRhy1MIdRmG+57usgIAeVNVekLpueuveiifSkR2gfv4Kl7sN7EMLlZa/GhKPRCsRuQ5vwaStnDFYor0e6RGxJzePz/6sTxBA03awgcQYz9kR++Kv9/dNPM49upALvXWvoumJF/usRF1l8gqbENI2WzZmYgIT2cNF58yguqGDI/zvPYjMYMHbUuaZ6Z/GrFXavt0WWNZcsZEQmqJnHYPk80+xbmAMNtYNZ+2QsKDDoOqFO+adA90nWpJlKn9YhkPOsfloIaMm4azNsi5YFvq+9Wv49m3ppqsoAtcBRw6OJxNWpdTwMZhroN6Jyhq76yyKko3o3/tblYE9lI5BPDJA38EcmcGWKBX2iENFHYdmoqO5o603Xb0pTlr5QNEg3nUIwkusoZVksYyRa2TVjAhqe6AMymeQVLB/5tibDoOe1NBoXc2/bgpd1QMBHO+bH/whOHkOfCKj7KmMXmPWKu4mfYgeKqI31o83+Em5owvXHT/9gK/gwE7Mzf1fykhs59SfcLbVah9TQTp3s0WFJRCiM2JSVF5Wi1y9WQNk4NVJHOIY3xicCSwUTl7nV4QCXJoBUORE6gb86ET4zAu7zmn6yf1ulckkfGShOXSsZ/zoOjk7Ww5tDMuZhIcZThAuUdu/qCUBOmmtAfA52xz1eI4qxV8eIrbFnq+RJR/veDQPFHRWwD0njIPEy6xOG9ow2eCK9nPVdZ8XtVUQEvKlhAkFs5WqsxIi6sWrOvlvD4F6KCG/Go+hc3Fs5QBKCXrtBOc1eAhFRWHNO6MohZ8e360wXkJHCYtbwUAfv0lX4JXisydYem8m2LA8ipM+qs9ORwPiYBMqEKR+0YsYX1RCPqERE/g1McuUqVuj/zC8bBTXnxB1fnAgrPqZbYO/Z4i8XdX6aEzjIqDr8kxsjC6Q2bbOq5hUn4K6B4
 Lc2ucQFE
 gjVjxMxsAv1fPlSlH4Gkw1fG308e8F/V+k3k6/O6TWydd1lcsDLKVsmEftrU340cEXaWfLtkBa40iq+AurqteXUtIeqKAjlRcW/R/7k4WfONhsF51bV3bqEu733DZyS1Iv591VzYldhk2Ah3k7TfoVyPEAYYNrchlVovGExOffpl0uQw7Gg33wI+lFADjwc6yvuYfGi9eODUg9DQlyNezqNvRbI++P0jLYRwx44N8ynuw4JX4bO+xH7Bgu5z7T8ZIFu6lixj9jWxM50KZjJKurfprkCyTgAVzvLEd+yQmHKMYsbs6735Lr4kme28ePvg0QhEaHeOOZAMcPPyN2KtVYchAPnhVzi4ydjF5we38sAKLXJNMO8550WxeSHqdGPicXnNj93eS1HpcyoYgF4uiBSKSFIQDZ+jrunfHZNKK9WP1tLwvmwud2zFXoYOGO89X/5vvX1npjY42FLKry+RMsgiHPM3VeaDEK/M3EQ3O1bqGh3IhcAcT7XLwNzLZcSq39EGRvm+hZV6b3CFos/lF/Mx46g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 2, 2026, at 00:04, Harry Yoo (Meta) <harry@kernel.org> wrote:
> 
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

I've seen Harry put in a tremendous amount of review work over the
past period, so:

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

THanks.


