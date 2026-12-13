Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9646B606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 17:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnNn1CGl
Received: by kanga.kvack.org (Postfix)
	id 875126B05B4; Sun, 13 Dec 2026 12:26:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 825EB6B05B5; Sun, 13 Dec 2026 12:26:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 764146B05B6; Sun, 13 Dec 2026 12:26:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0FCFA6B05B4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 12:26:26 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 798891C4821
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:26:25 +0000 (UTC)
X-FDA: 85539638730.22.60B89D0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id DFCA416000A
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:26:23 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jnNn1CGl;
	spf=pass (imf08.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797182784;
	b=7Zi/Lo5Sq8xuSJGXYnAjuFiCHdwjPAD433tALMCWFTGqdv4+m2MrXAg3qXEvcCBpzRlk65
	b3NxKtBY88OMahLq/WSPPtj7e0kXTEaPKGcB9E5QbrOzLHZaxk0CUelVkALuX6QxhwDu1/
	62YqOhwbKiTW3y3Sc5Jc9M9hQNlPEBw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797182784;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SP3xzq3tXLNDAlpwZSDTE1Fs2NhjjhLaY9DlJGtlv2A=;
	b=yYyp3o1gfwIX8JvLv6slMRWjnqMwSWn2Xp45+vqcL4L9hbxvyvkJdnToEYIbgUlt2qTEJY
	Gpbgqp35byi7jJCuXSqvj4l2mgrICHaWZSfqFNqS11NVdzMng5N7dhh5LgD4n51x7/ep7Z
	cUdl96i3ehXK8pn/1/KysMwLrVto0HE=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jnNn1CGl;
	spf=pass (imf08.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DA07F44E10;
	Sun, 13 Dec 2026 17:26:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 795471F01562;
	Sun, 13 Dec 2026 17:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182782;
	bh=SP3xzq3tXLNDAlpwZSDTE1Fs2NhjjhLaY9DlJGtlv2A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jnNn1CGlzyogSoioYhndvN/t2FRlW1hGvbB+/sCsTLXAbO9UhokAReeiQ8nTQQWze
	 T+mQvKDRQzmaDzO5AjzPS+KxVVZZ30cjg+2KgyHiBlWhzwxfi4mepyXJxvC5zBtSOw
	 qXWdvtg1UG/YBgEtu6qVfm5p12G/9m6IUVUqiGatC8I+IWBSe7AoDF6Z9yO67PYGn4
	 KIBlCTB1YJQ+rIoI7HQoCg3MT79d751AXs/BguU4XFRIQ+ZXzewJHr4RjUyO4llrEu
	 lzxcBehCNHyZ8c9t5SqSmCAKV/i/gs0lnJL+dYdwpctuccoKWTiJYfqcTRRSRkuvzH
	 EDF613eTd1hQA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-mm@kvack.org,
	Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>,
	Jonathan Bastari Thamrin via B4 Relay <devnull+thamrinjonathan.gmail.com@kernel.org>
Subject: Re: [PATCH 6.12.y] mm/mmap: fix VMA iterator range after a failed retry merge in __mmap_region()
Date: Sun, 13 Dec 2026 12:25:57 -0500
Message-ID: <2026-12-13-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213-m1-mmap-retry-v1-1-9ed164569106@gmail.com>
References: <20261213-m1-mmap-retry-v1-1-9ed164569106@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: DFCA416000A
X-Rspam-User:
X-Stat-Signature: zj7xrfedi5cm6pyok63hiifkzsy4dmmo
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797182783-466692
X-HE-Meta: U2FsdGVkX19yPukXvMUnQ8m5/1DIW8fIbWeD/MomFYsUs+Nhn8IYajqVcfs7B1pye1DglYK5i8gwGVxahZYwEY8WweVlY6J2izxripeLgZZZRY0TNDm+59/XrmCjFfONCmrKcmAGfM78OMWgHjx/Le71WC0is/t9xwswJ9f2QkbO1AG4/ZoP4BnVceMjeqm6wK4Rk1mRRwD09y1DR+SCHyRfZJcvIqRUdWcUyZ//GWGt58RdYzNmgWEwKKlZb7gCy14OSa586T9BUQY8MnStbFY85kjv/wK4wmfXwvzYHnpDHF0631D2Yl3E2rvvc4UXRJSXu2yvF7cR0Io74QPt4hDSwh60ByEMNjq6G1bY8GaZLcTB33lYId7+9fBD41ONamtXCircGuaxOZtYE883KosOpLPJKWfkQ4Ou8M/m4ldbUWW19ZKZxJlgtz0EsfHA4lffaVLE6NlLJWbCzfXU68bauvZ/mG7Yeq6fX/VQ5c94h/Yj+Itn5wIuuJvPpsaxF3U31KP5GhM8NJIzhTSg8S/YHSey9jEQeVlM/6QctCx1YTNuGpWgskLc+5qV9Lc78zyTdHg+e5RktEidnPpYa4f61lw/L8OQbmsKJqqdPBxPwmbFLo8ZjtqtUoCRNKGUDWtr5LPYa7WbA3/C+OEg4TCNoYmi2Q/8NoU24phBBc5zpZa6W0UvM1pRw4XyPTr1UyW2ljGiTAQFdy369RxV0ZOyaMee4lLZFn60wrU02mP37Fr29XIVuie5/gRUxgjX5ci/miRBqfumMKyUfbwFVsqvbF9/4I6UuWGsk3vG6H7Sb3YjlgIsAeYPviIGH6LO6M0WXeJZ1bC8ixa7jk4BTPR6Mxg4I3evBFUwI0UlB22awQE2Ez+Xoxnhrw7/24K2lwS1J28X4Y/3qKcWcHioY0c7LKxRDJsVRtsx5MICL9kYjhB8Xke2fHaJmkMREtWd7Pnj07tPUqaJ/FUZvjt
 a1xefQb/
 S7LSlZIMLnD1AN8rr41PiS/bL1vDlilN/sZsUlZBPGozstwjUVRvT0BUtVrT+BQTXKOmeBSJrW4rkd7MKDcfUnb7F2KocJyrg6mTLiRL3I1VuWmJIWyBtWmIHdOQKZRXdg4Wa/5Q216/PfhgC5yda2QAeA9sREu+NZ4oQxfTF60lx/yAJQ5qzXbusbU4I2sVxYDiwaBq05rilt/WLN6RJ/I8/wE438BodX0HED6YaaWR22S7qn0/IJqNCDiqfJl3cY0FRyvJMkJh1So3/zVAFSTuznVwelesEv92PftQN07sPo8k9C+ectNI1N8cN0fKMOS+MVLwphLu9zhTrX9D8m+WbH0yUhBST+zScADhKuhNQ51TQbpvKANEZg3S9EkhdBPXmXbEZNyVO9eivW7+Khht8+YeT5bc9nK28Aq+rzmgpNTSoRkHXXjmUDX+GvUJDaDxasl5xM+oUqmXDJgAtlO5Z5BoyheV7UpVWohb4PI1ZtYLn24psuxpABWrZ99gC8cu3g1C0jvuuBvyt/1qZ0siMDouxZW0nhF+MEFI9PPE8K/ZFOaM3grmmhO9MDMg+Z144o5wKcWuNSK623qJxA5lAPfhCgRcEpY5L/22BSuxyFko5mICTzzlhnw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> This is a stable-only fix. The retry merge in __mmap_region() was
> reworked upstream after v6.12 and mainline no longer has it there;

Lorenzo, Liam, could one of you take a look at this one? It's a
stable-only change to core mm, so I'd like a review or an ack from one
of you before I queue it for 6.12.

-- 
Thanks,
Sasha

