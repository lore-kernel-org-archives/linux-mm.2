Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 963AF606A33D
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 20:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrCNo7sy
Received: by kanga.kvack.org (Postfix)
	id 0ACAA6B00EF; Tue, 22 Dec 2026 15:32:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 05DA46B05B0; Tue, 22 Dec 2026 15:32:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB57C6B05B1; Tue, 22 Dec 2026 15:32:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8D2C96B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:32:04 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EEF7B1A0462
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:32:03 +0000 (UTC)
X-FDA: 85572765726.15.3913672
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 46954C0015
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:32:02 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OrCNo7sy;
	spf=pass (imf22.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797971522;
	b=5/V2hz2e4joRcDmebvcrtEYHNiqhol7HW9CUAebMKvkXR9ycAq+xlm+lDKBXPD70bgDeyL
	FRtCrcSFil0M9iBSjtgy/1I9L3SF5GEBwEJlzOfPdTOfIxthS4uMVsJ4Qa7U8MuNVQCVp6
	J4gmEhRjs/YYl9713+fHLjGo11YtpyU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797971522;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=D/3vh9rNDvfTEqMmxsX9FaIVqORcuFRoNn+nbx1gIf8=;
	b=pjQNP4ERxosPEejLVLmwv38bhiEP1PgOcyZMsD4aC9POTV7iSI0spX/Tj/uqdKFlVTK8cx
	llbjxVhHJmCNK1et6jJN0tTbadm7r3QtyrlCkshgJkY8yVzDQ6QznpoYWal+52PuTFHFwa
	0l4spGpSAJ2Dhs9cKkABdEN/Jy3cSPU=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OrCNo7sy;
	spf=pass (imf22.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D62DE60D72;
	Tue, 22 Dec 2026 20:32:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 608251F000DA;
	Tue, 22 Dec 2026 20:32:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797971520;
	bh=D/3vh9rNDvfTEqMmxsX9FaIVqORcuFRoNn+nbx1gIf8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OrCNo7syOwrU0vdHkvxL+m50HJwpTFniEP14Uf+pp91WFnF/Hyfmq072etAc6AOd9
	 Il49ea/WRW4lFKS73z/K8YctFt/xZoEH+hBqLvT9zTh083zdksN7hszs0ufv+xPYZG
	 09fv/Rufj75BsVoECgqhoLlyyjN31YCeiyHbDIAynysKTHo4VeyRG17Xl5kymn8htX
	 +cRxHRY52bzj1VctxZ9FCPmEmvMv8yaBNDIGDys5iGODOakyPeL4jnL27xfB+18EDG
	 3uoBaUjgMvCDdj7jnQCFEpwwR09dRtSdfKpkSI8t9tGZZ8CY1evP/ZPkcAvseIeyGB
	 l1djnST+9xDIA==
Date: Tue, 22 Dec 2026 10:31:59 -1000
Message-ID: <e151448509b02bacf3661be14d6539cf@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Christian Brauner <brauner@kernel.org>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, Jan Kara <jack@suse.cz>, Matthew Wilcox <willy@infradead.org>, David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Zi Yan <ziy@nvidia.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/7] memcg: effective high limit that avoids isolation issues
In-Reply-To: <20261122024737.2741569-1-shakeel.butt@linux.dev>
References: <20261122024737.2741569-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Stat-Signature: mccwipk7zbr7r91pdce35aem1d93opo5
X-Rspam-User:
X-Rspamd-Queue-Id: 46954C0015
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797971522-853390
X-HE-Meta: U2FsdGVkX1+hwvi2tIvN3QomYKQ8o7AGzgQrkavu1o3hFY8hAADlle1QDNWlJmpssNrA3fvcYlTbJKS8zWUrHvkCtH/5r7A0QAmqjTNcurqURC1l8HPP1ZWSGArMqeHYC1z6fPjQXenWQC3CXUlc708FjyGdvcaYh9BmqFg8bSJRlJQSh3Wxdnkcd5KECQi5eUaT6dIidM8jX1XtIiL0MbCxHIZIJiaX+pvtGMEy+eAh7BdRn0WAN4xeuVZYGtqjW90/6Hh162M9cBU9SNrIPPxpddMePA9B/zXkEMMFG9Mk6bf2+P80uVk/mT3d3UTfc2AWhW5IekPFxvh//D7HLm9H3l/w5MOBffQQuanvlYZ9h126h8KDi0gd9CihUuPqMIW1ICdSqFCqgIAIYOlgYP3LxiRSKzKiswO76/M/dSmhccWo9V8T3hZjPXjngqfS2ud7YTDydZiKXOGK5B4QVFjAmHs3kmwLFQaQg3to3imtb1kdOQBKFu2xPHHWpj40pmP/gfE3rfWuhNLH4rMm57vCMsS9sVE6sy2lkAFlAHUhK219JNj5jnbP8aagy5O+3WXpRtx5Hfx57GHpKb3gNRYRQGau4i2n1bgxZtJnGcJ5RfBTUy/tEuCwVavZ/VNgmAuHZP0Efu4yzD3BXfEYYXLTrCMOjHt4Q6Z/8KaGBpgjgOi5U+6FevcBbP7n8Piz+Dvt3cRJx6rWuVFrY7elRznx/WUcHsldJLMqS0Pt3289whcLYfc28zdCf7bSP/twwKNBNo8wrOrpYqF0CY5DEbXX3pFF9omCG62uhHhcOdhr3ss54CUFQ/kOVVhd9rmNRwGShHXnh8CSUQaJvMwxcmmoizuz9IsA8jshknjaGtd1YfTcP9MZFDnl8UIcuWZsy2XlcatCdI4YqhcF1lgvJZceIenXrcSCTlkXTzPgEe/SziK7fbIr+5EEYZXul5v8T0TV3BwqVEHoW4Cw/MC
 iQ7ZMqVp
 3ImFyPjOS2KRZU6Ajop06Tr1U0o52VyKRB1zEe/a+0O/J1UWGLwW8pOgofq3Ui6fhsAikCvkvkSlgTIyk+/qFxNnn0e+Qa+eU+65GtH0LnU+Hoz+PCdliUMJsh+L0qO2TVb3RKK24hYZ9GGUooZACOqwGFhfN5y7obofnNsT1aY8+R4vVtpX5tdS1v8BK02HJsBDPMcIpDVA66z1NEbqXDYkRdZbA/II8ujO2HbZ+cbS+i+HQyJidWsiOvZjSUkyoMDr4ckGh4Ezcj+XPa0lEV6dLyxH40VTCZwfnOgnIqkz8Y2eDdqVmrmYMfLSmcK/gF/sZgrvrJArjR75yqorsz9BLQHM7XSdIl/AnnLSfkGtXJQrtTHEDzL4tg5CGVz+2UemEUJAewUVC3ri1i8xKLRek5uMXME49to08R4ajtjBO8nRalh62XnQAWHfVW9GtTtR9RTTPsReY6ImRFdmD9Alh/ALYqJEgzvxt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Shakeel.

On Sat, Nov 21, 2026 at 06:47:30PM -0800, Shakeel Butt wrote:
> This series is a first step in rethinking the memcg high limit around
> isolation. It makes memory.high enforcement asynchronous (to
> allocation and charging) again and keeps it effective for large calls.
> The task handles the overage on return to userspace, and also inside
> the operations that can charge a lot in one call, where it holds no
> locks or only the locks of the file it works on:

I generally agree with the design. I'm not too familiar with the mm and fs
code that the hooks go into, so please read this with that in mind. Note
that sashiko found an issue in the filemap_read() hook in 3/7, which looks
valid AFAICS.

Thanks.

--
tejun

