Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3DFA606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 08:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YJw/7X1U
Received: by kanga.kvack.org (Postfix)
	id B9E266B073A; Thu, 10 Dec 2026 03:21:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B4FEE6B073B; Thu, 10 Dec 2026 03:21:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A3DF46B073C; Thu, 10 Dec 2026 03:21:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3B8726B073A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:21:48 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C1A411C3F92
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:21:47 +0000 (UTC)
X-FDA: 85527379854.02.E61C203
Received: from mta1.migadu.com (out-87.mta1.migadu.com [95.215.58.87])
	by imf13.hostedemail.com (Postfix) with ESMTP id 8CEBD20011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:21:45 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="YJw/7X1U";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.87 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796890906;
	b=t23oDTnXt/uEAF05KzYpf9Pt1HNmAC5YtUo+9z0p7MVC20JBYFbEfjqP1PiYjYsKsqluEF
	+rXEyvAx6vbN5Zyt/D5/Ch83MORfXjIDriZxBZ+8BJPLbB4E4kqXRgEteQVhioUUZNQ/fl
	ieB6zuStVXtCzOZPkwDm4L+XRFvlj/s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796890906;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ip4GfMjYAxpa9LwHkInIfA6Ypn4cwQz0V89mn4lfuJ4=;
	b=31vGEPsuzbSxjTBrrcF3OxeREj4+4dU5jHhmCFH2BS1rL6EUOQnwaNcvqCmwbPeWkdeHAN
	jAcbF0e4MkvxUBJ1qg45KXVXEGA9wGc8lbm7LKuA7DujkB9uvSHHQb8IUH6x92gdMDiELU
	pKs9s2AyvyumVgeJ3FCzbANNroy/13Q=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="YJw/7X1U";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.87 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Ip4GfMjYAxpa9LwHkInIfA6Ypn4cwQz0V89mn4lfuJ4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796890904; v=1; x=1797495704;
 b=YJw/7X1Uyk4lp/b+h2z59/Sp2VcUk1QxjsEqlcDZYfVY4vPiPEVEUh+2jkgZSGOT5x4N6RZ5
 BiOjwT3iDIimSqMcq+ITR9eqCxKpuy9Zg9ZrMZEHCj4tJZcx3zdo9JOK9ygdQeyQoQRlZjyPEdd
 2hmQdU8j2kGJTJBp3WVhRBFc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4d3e744c71200261;
	Thu, 10 Dec 2026 08:21:43 +0000
X-Mizu-Trace-ID: 4d3e744c71200261
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: rppt@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	osalvador@suse.de,
	muchun.song@linux.dev,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 7/7] MAINTAINERS: add vmemmap optimization reviewers
Date: Thu, 10 Dec 2026 16:21:38 +0800
Message-ID: <20261210082138.90149-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261209113010.86993-8-songmuchun@bytedance.com>
References: <20261209113010.86993-8-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8CEBD20011
X-Stat-Signature: u7y8rnz4hm87otia1xodck4fptqktgc6
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796890905-295386
X-HE-Meta: U2FsdGVkX1+OVzelqG5W4jm6yb6KKDAUSkOJgRLY/zyPSKsDXdKe+FopqcAJUEENFdVequUpl6nwcOxe24x0Dwna93YDHAyZUDUjcaRVDRSPJUCOF5tPvulHjHBQGGKVjgMlJ7IsnrGGNYggW4n9UwJMp4aygiPj0YUthpmOlmfv4uEP0lLA4T8gVgwWkH54o4+K7kkRKasgffQoiJ/T3ZQcP7CZmANrSDc0Igd3ctpXyG81Tu8c9+myqmleMPrT8Zy9cGEj84xmcN1ATZbo9ytJ9tunYSplOj47fO0731xwNd3lPxxdG6m88IHcBWt8y5bW9SeENHtnL65/40BOH3GCxO8/npTn0rIcyrEhAhjroktX7BIg52Ka1qH8WY6Ce3uJ0Hj+MwjsmdYvyOogLKB6uCDUqpKEp3vf0v6EdPf5UhRkrnqSD2VU5OmW1SecBVEpmSptZ6geZgT+EiA+jIJP9GjG1s5JMpbL2vSqIMmpbWNNja0h+JqwZPc5GQM9tAcJi1ppGXOvGntCqy+/dE+VXVczheCzMCTDN01ojnvyAe3M8p81JGEBx8dplMiMwhb639D085X2MOjd6V5CMCaJ4IOtbOv1Tr7pu3Vqbxa+WIMZRUViIVmiQouoJ5DKsp19itZ3sytz0tCHGCq9qBwyeMRxHcuuBbLkhlJePLFGM/FEQKq4AIqCQSmXEWa6RLq7ql9hmqYHRCrkP4EYjCEoQywq2CuFDu65QYlS51tUKubKgD3Ztaigh5shSRPis5ZUql8wqHOy/lxVxJyK8w0KZNtJxfcIIteCtP14AdOr9J9+dUb5m/K9SGvC9bPzMY41RCntslTpZ0hdJGfeyIlPOUh4TUN3w0P+nZJIppT0NhxJoJcRJILVSNStYwzstoZqJIvX1zGI3xJzZ/MxdFABVQvlJHZ3oavfFFi05xDXdOKGYSpHrtMjYFFD0XWwQspCQOctKD20cOY1NSj
 ig8U9Utm
 B3Nm0ABdzujNBhA1DXulfHcOY/qu7cdgbzjJq4ntolCl1fstaHhrskCO6RGF8duVg7ADyB3AFqh0YpI7E/eNsbtH9NP33kETwOBcXY08qOoqFk5ZQxhPi0Pe4Ha89XnUThdPOXb9kTMv5F0WvkI52Tx6/u5+0oTQ/JIUUnIXiLXq9+1sC29eHxiDQFumZMBMsmjYiVXFcaSUNJBVlKJ1BEPGklXAu/XfmxEb0T+qTXI29DnezsA48K1N3Judknk0Adgw3qxulQI6C3XK/EFxbatEM4CBd+cPDGdp3FQEzxNAIT8qawGd45JBS4JVk+9Cvu/6stAxsYSETDMrCJI1wPfGgCCLePDLWGSfH0qYsBLv+PxQNrpBUd7bTixWV1rWu8h7CF63f4ScifgMlLu8oqMlJ5yzVbDR+vzWk7XI523Mq4U9EXqtrHRLBVXxJTkZ3d0xvdyVs340nvjWP/QR/cklfig==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 09, 2026 at 07:30:09PM +0800, Muchun Song wrote:
>Lance Yang and Qi Zheng have consistently and actively reviewed a
>substantial portion of the vmemmap optimization work and have agreed to
>help review future changes.
>
>Add them as reviewers to MEMORY MANAGEMENT - MEMORY MAP, and annotate
>their entries to make the intended vmemmap optimization scope explicit.

Thanks Muchun! Happy to be on the list :D

>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---

Acked-by: Lance Yang <lance.yang@linux.dev>

