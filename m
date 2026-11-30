Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A329C606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYTb2xms
Received: by kanga.kvack.org (Postfix)
	id BCFB56B05B0; Mon, 30 Nov 2026 11:42:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA7356B05B1; Mon, 30 Nov 2026 11:42:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABCFB6B05B3; Mon, 30 Nov 2026 11:42:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 85A626B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:42:28 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 22BB640AD3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:42:28 +0000 (UTC)
X-FDA: 85492353576.09.6134A2D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 78C31A0016
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:42:26 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FYTb2xms;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796056946;
	b=f/kEqAoQ5j78cZ36gj4A6OEqlkGywUQwmTZiB/BDVCut7eSWgVPZj5yzLw8igX8TjfvoiV
	BFx7LzlZRxp70dsBksKyV5Zfzx2dVDDEjMoZcbMTmZJZyMpQ6flGpKRmecwGZ8g2VBEp3G
	yh7yjkkrfsMaXY6F7QYsln9yw1pCJKc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796056946;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FFFwk5Q6QbvG2GMdSy6yl4FCy+3JeAsUmUmWtlSS6ik=;
	b=i03l92zFcbZHkvMyPucZoErG3qQTdhdRI9cbffn6GdudpqxuUkkuqG9tRA8IvNUpK5INfj
	tltjxpXnufM/+8/RUWT9BNmIUpODMZQ1P8fXjEAZ6tEb5bZ2GhJlrpccBMXSV5+VUZBLmb
	A365av8fW1GDYFcMhFE8aGMWySP940o=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FYTb2xms;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C89842DD4;
	Mon, 30 Nov 2026 16:42:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDA231F00897;
	Mon, 30 Nov 2026 16:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796056944;
	bh=FFFwk5Q6QbvG2GMdSy6yl4FCy+3JeAsUmUmWtlSS6ik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FYTb2xmsc5W75u2dZw1K04aoFE5YeK6+RXc6wudgQq7+RMnropbPi3BUhLgjt4HUQ
	 LL/tggEMY3HJnbH89o4be47VLFy1Ri6ymugHUloOuYaaJDYIQNZy5yeH+fz9I/W2d9
	 CmK10Pt2/M9aIhf2VbymNQA/9dH31Moi8gO/LTbEObqNy7WCqqcXF9HLcOj74AtVBs
	 Pg4qWw3yL2SEtdSWmW9zPdztnGnAwn5mtzIpqG/qdWbaCXxvIrOsq4VHRIEueg0AKv
	 o4c3zP1viEWtPA2x2fW+aFm1M9puaYqhdLoy5Ea3AeWBk/9ALSPUvMmxol+YsIWDMA
	 FPszSc0/WfKGQ==
Date: Mon, 30 Nov 2026 16:42:12 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Yury Norov <ynorov@nvidia.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
	Kairui Song <kasong@tencent.com>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Linus Torvalds <torvalds@linux-foundation.org>, 
	Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <aw2moc5e0bz91uHE@gremlin>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <aw1i4o4RrVpUg3L4@gremlin>
 <8e3cd089-308d-426b-a40b-6f5ec545ec7a@kernel.org>
 <aw2lMLz-q4M9kMKU@yury>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw2lMLz-q4M9kMKU@yury>
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 78C31A0016
X-Stat-Signature: paisdamq3m1rgy337s7js3599cp766jb
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796056946-961100
X-HE-Meta: U2FsdGVkX19TXefSk5oC3qBMVZeNg5Qb7QI+dteZxni6SlVg38ZPTb2Lis6H4rLyaoL1+DOP7JFlly8UeDw2U1VGhNGvzdPr7ruLIcOosfy/OlNk/mGxB3t/QdEmceRpJsvDCJnuFn+m+aJ1lTZwZ4vJyhthHqWqKPeCXhrWIcriAPQmfdjgK2ptCfue6Yx8Bnkg7jSkGGEvDDw7TcNbMa8/uXrCrgdVJscKRArCRhEBkx+uNoFpVgfFw+aBUviikVVbO8426IdWXC8SFrPBwQ1tvcikp4GrMq+6CibODdT4jWWcweZnrW0vAJDCN2QtCD2/MLp2UXNkP+uiCgs9IGEI2R5MRUqIiW2a6jAnf8sTpeGOT+1KVpvrDmHIHifgCVA3oq4VNcwmc7Y08Bw6pbnuudguv8u4w3NboEERdVJmCOt2ipaffUD3MIIsfXhpun/exuUQJf/Aq9xGgMjcSjQve4GCRh6HwRyswuhohZx+nucz+STDF5JwhSmM/ExFesieDNgkXnef5El1PENVfCv8WVUEr4RZALhYpo9bra1j4qe+H3wqeW2j4kb4CIR2VhwtFyHEHj68pqj5yuAE3uqlENYfILokOJ//dyB2FqomUhlRYDxsU0JTzmz1dWBMyLhBwRPn28pSJ8BktGNriUagL0fcw25A8u7baWZ1PL+xYzodizvSmz3/hr6BOmsN11lY1xNHDCkEjCL0AkFGU+s6R1eHO+OTSHCWKlvtR+wKn/diKZKuWsEdb1tWCxwcoyGRwB0XUl5sr8hHvL0iVidgml7Pr0lh5Q3KZJC96ww2UB19y9vKNfA3IDnfuxpDqozOw1mxNSt9kquaC7PA4o194VnEky4HQhIPIMJkv/8HSOCY1H1c+o4iP4IXHj0IRAkeZ1wti7AxtUyyI48YQ9QpQGbAiF/Z7oWPOlWVo8y5RQRycqR87ywz5G8KBH3YeQmNPIziZhhH8reOPva
 MceHqTr2
 GpRSNPhXElionMgbRpmK0EU95CafGMkv4zFJ8S39y73QdR2dbgNQI+4kcwzXa++Pm0BJWgjq6cSqLopAdtMgvFgjeK0B9L9kHl+IxijU0czhLghhxkCVNDmLgjw4/dMeXK66MP6N33g5szD9TtlDhjbKfgQqB7myOQTdYX9KKKEpWlnCue3DaqoFePB3bNpzjr8gA3pSTxBYLFmqgMfV617kqdqRmATAcnsyM6UUyAuv+SRHxf6O/Z2rNjLqHy95jJce/HBzKYhOCTpm/iRbeYlcd4goX6Obls64DU2GHpzBBcTv8fjQ1NE+Y/YdYdNR0U/tJmVLtaTzWrtQ3E28u/7Ipg1TWCRS4yk4p67QYlYvy3D2SSDZcNXnhGJOsEcSdkyooaDmls9C1omqtk5WXPAA40IKuuhQ/NWt/a1qGYr4qrEZOu4FC/2anuL2KEVJW7deYUkkLQZaRMtf2DBuVPpznOLK/SizjIPzr/BHn9OCt7efAETLIwq1xrWY2wPUklNDI1Zta8pKRlC/dhheQkDJBNhBGZHJj/koYF7jd8sYBsp40YC/qU1osAJtb2tL2NjHar0GZtfqXe5GYK/Y0xtKuXpsxTL2bB5Vx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:32:48AM -0500, Yury Norov wrote:
> > > Thanks, given the current AI-generated fix onslaught I'm not quite sure if we're
> > > looking to take anything non-fixy further this cycle ([0]).
> > >
> > > David, what do you reckon?
> >
> > It's not a lot of churn, so we might just be able to squeeze it in. No guarantees :)
>
> It's not a fix, no need to squeeze it in late RCs. I plan to move it
> myself, and submit PR when the merge window opens.

Err, that was about review resource, not who merges what and where.

Don't merge anything that changes mm code without mm signoff, please.

--
Cheers, Lorenzo

