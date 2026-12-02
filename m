Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87047606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZkiaZ/9m
Received: by kanga.kvack.org (Postfix)
	id 9C7F36B05B1; Wed,  2 Dec 2026 16:49:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9782B6B05B2; Wed,  2 Dec 2026 16:49:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B5816B05B7; Wed,  2 Dec 2026 16:49:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6E18F6B05B1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:49:40 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 01342A0519
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:49:39 +0000 (UTC)
X-FDA: 85500385320.05.F5B547E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 280C014000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:49:37 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b="ZkiaZ/9m";
	dmarc=none;
	spf=pass (imf23.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796248178;
	b=sl+wRsafkoXzSM60h4hqAfSOVRulFbe6k6w6hS8USPpCeww4xrVv2R0oi0PoLMSqGACLDd
	7yFfRYc9JSFqhwA/ZqcDJLy17oXEzISjH+6zHXMpfRzlarnrxTS1r7WLM4TfINx//6chfl
	LZzoma/cJQbNDbjDrB9UnXFBluMv7qA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796248178;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Uhr21pTrMrtcOfKTSwnfEUyaTu7wnhVB5CBNJfkLfSo=;
	b=3jxK41Uwe7b5vuPphLAsGczhmBHrZOqzKQVudblDThg1w+EPe42MlLqtvOgbfVF6xCo2vu
	krx3l+9/kK8fpTym4Sq6DSD0AWm6aRwwxj24OYbQS+Utc9LPRjbmH0CY8lDSWXNk2hFdPs
	w9lkC/B1foc3XHDd2jp5p+fUssFOqhQ=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b="ZkiaZ/9m";
	dmarc=none;
	spf=pass (imf23.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F0FCB408F5;
	Wed,  2 Dec 2026 21:49:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82B591F00893;
	Wed,  2 Dec 2026 21:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796248176;
	bh=Uhr21pTrMrtcOfKTSwnfEUyaTu7wnhVB5CBNJfkLfSo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZkiaZ/9mT9Y7kfc5SWjCZikQkl/p+7ONrWCpF4Wu3wBlrsE+9TKUFJOx980GIucIu
	 qAyC+gBK0itr4YKO7lNMxMFiF6ukF1GaGNhusS4EkBuImHp6lHa/Ma6vIZKjW4wTyv
	 a53ilsDx+w4+FUulGeLBqBVbFWUKZFMqrA04UFJY=
Date: Wed, 2 Dec 2026 13:49:36 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Barry Song <baohua@kernel.org>, linux-mm@kvack.org, kasong@tencent.com,
 qi.zheng@linux.dev, shakeel.butt@linux.dev, baolin.wang@linux.alibaba.com,
 hannes@cmpxchg.org, mhocko@kernel.org, Baoquan He <hebaoquan@kylinos.cn>
Subject: Re: [PATCH 1/4] mm/mglru: use a common helper to check evictable
 type
Message-Id: <20261202134936.066527d5f530eb43f91fdeb1@linux-foundation.org>
In-Reply-To: <aw_aJ9wp4Nri-lzl@fedora>
References: <20261202061720.284064-1-baoquan.he@linux.dev>
	<20261202061720.284064-2-baoquan.he@linux.dev>
	<CAGsJ_4wSsE0iEJOA5sN_K2F18cGDA4yKZwhYzm0dy4ae3j28qw@mail.gmail.com>
	<aw_aJ9wp4Nri-lzl@fedora>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 280C014000B
X-Rspamd-Server: rspam12
X-Stat-Signature: aes68w6masf4eix4pmy8pgwzdy88n3sg
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796248177-265276
X-HE-Meta: U2FsdGVkX1/u6esVsVhmt0pl97PA1zTQShMYTD9ljOXGLiMXuMmDEiTuy4s+3Le5pES73TEb354bsnOuLEs/rTDLlPoi/DqA5Io8krMdlYK8LFLUJHhvqVDOBkoaNi6vsR/IGz+0MTPYGcEz7WM29gQXzMpHSI2850hYr3a23QvjzY+J7wHrlPeejZjoo7sNvjsaDis+iA1gMLMuFe84xIAdutELpwXviSvTmtFdJCQWUfU612l0YDbuaI7Wz6eKMqHQ0Mc9PinM9fLZGnbWxBnO8Gv3NVRjQVoTFPXmTWCkpIKp7nWMXp5rvzaRwlWeSgt6PUOfyvlEMAy2d+V9YgzMliSuWhnvye+7xwH+cQlXfh1/Poj66jD600MaUpcUvCmmKAgtgzYx96r2uKT2sYN6bN1gYRanPAJYi28YjGcdazxnVACn8mbXq9sEvWbrmQkA4wL9s6Qh0HmUtxK6BANYtOBQjbA7Ry2yLKPwBxebUhRNghzhCKQNy/AjKT0OUweUR5oBEuTqKq/ZcF7DnElqwYSQ2UNjgALLKFYKPFkqiWG6603PoH1vqvCp2oCHvjTworzbi6qx4zjnf5fvghFyxDmqATkXQNGc4Jxy13NPDkw/U7QPGS1QgSwcGRl6gBiv7H1rgCol+jyghLPRRdJ8Jk1vpstbolfUIib7Ep1/LUodTeOQwMgN4B4hA4D6IDcuTsdGHMnL0U+jUvcxhJnFonsLmgS7RnGPBb4kBKRPClmebQCocW/1FTZTwX4Mf6KsslDE7xhYpZFvDXF6f5UdJh/ZXFzQGH1xstCMXt0XwsQ1kDmruEerdMTwpxMyaQrKQGd6f95zz5pO/QJeeJvayp6VJbqYB4A64jO+s+LEHFXIhN6sWM7MsfgPITcYTGexLkUvhZzDMcE1956NdsQAp1T/Q7yrL3FiWwQTV1+1AWsRSdtdh6gRmQT6r/3lwQvafZ4POLa6mvLaJKw
 BO1KExNq
 OfrYqr6G/1cnOte1xYptWvMtP7sA6IJIbhMQWzDeHMEeRQcnYracDvOIrSQn/cJvwjW71rwPWFnA3LTmnyLlbR3/K1nlWBFAAzZ87uppWc0fwLqxBkCtuIBX0mLK3c/qFimR8amuntRdwC6NT9wNbZqxuz40CXsVVLzi0xSYL9+97Gtua1ii3ylVIDKd6b+kdE0SNkfUq7pMIhnZG/tzS3jiOE1OO9VQdD6q2p5gd3bQ+Kj5W9NhbWp6xMPDVWUh397s03twrG9Wh1DzWYVyVCDMCmDvun483wVzMCaeM01+/4nb/0S+gTkBqDRUtOGg8H5hN1ZEoxHJSAjF+yOKpUjAMZfr60BfpfAl3rckoETVpXq6r6tvelm6ntOKj85cIkAw79voEcYSl7zkqnjzg915v2OEioRRsEBrukmUTPmLkXZt0pYcwDJ+ZeBlelrrQN/BfULtT9a6RybQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 16:43:19 +0800 Baoquan He <baoquan.he@linux.dev> wrote:

> I will update it as you suggested. 

Whimper.  mm.git presently has 56 patches which mention mglru in their
changelogs.  Can I ask that we defer new changes and focus on what we
have now?


