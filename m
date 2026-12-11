Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D500B606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 11:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiG1CgiS
Received: by kanga.kvack.org (Postfix)
	id D08116B06D4; Fri, 11 Dec 2026 06:38:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CDFE26B06D5; Fri, 11 Dec 2026 06:38:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C1C0C6B06D6; Fri, 11 Dec 2026 06:38:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A2A806B06D4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:38:07 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3A84E1A0994
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:38:07 +0000 (UTC)
X-FDA: 85531503414.06.DA26C2B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 920A14000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:38:05 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fiG1CgiS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796989085;
	b=f+xUkGG+BovU24H0WMz0KBXdPm0PgQ7E1dJV7HcbzqM/VFPSRHQ/JdEy+gJ6ivOV45g4f9
	lBsZg39Ub+FSV5HGxBCy9Z/fEAG2UEOWtPaSV+QSG3W1qIeZ4gLKKkIMhyXIc1GwxZw8q9
	Ru7UR64qyoskLygklt0CVaMGysYev5M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796989085;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xsr2Y28Q6Dfj5Mz7NOc0DTofbuJdoiaFas9sL/F474s=;
	b=45a+AHCbr5qSJhcvdLTWgyU+2Fj+A9KH4BFbHdTXapmTRlUUc4xvJIVwnwKLEktIHPdvI7
	ISMRJt9Beu2CI3NZHI4nPMI5QmkZMLwGeSZZh2uwe5i+stRT05P1ugGV++Dm5IDg2q2cyx
	fuOQUqMSD0kOFojqwcJ3WYRyzJMA3Ds=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fiG1CgiS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 715DA43869;
	Fri, 11 Dec 2026 11:38:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3F3E1F0093B;
	Fri, 11 Dec 2026 11:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989084;
	bh=xsr2Y28Q6Dfj5Mz7NOc0DTofbuJdoiaFas9sL/F474s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fiG1CgiSAfxPiK4t4gGTA4OL0eNbB8cAG8NJzE3+TuSD2M67gfwN2Yqf3Zvjputa3
	 1IiwiwYpHexWGBSDAz2++n4e8QLRa66Q2WI8v9imwCMsVz5vGfN2EtBG8oe3xo/4rn
	 m0rLuidVDSumCa82kXAZ1ZW2wCXhShwKJ4tbUV3qDsSo0eLAOoofhzZZ9GJvZjq+HI
	 4raL5d/hww8LwdmhWdyg6fFsHTJg3AU7KcPOYAPP9kD/8s/Zan9Zz7WwGzDpDSVzoi
	 sN36ZtQDCBFvOa7qX37tdM57uOrsibsptoPMhB07YqOU4/g/z/PmzWUBQY1OsnC/DO
	 3xuNNb9t09Lrg==
Date: Fri, 11 Dec 2026 11:38:02 +0000
From: Harry Yoo <harry@kernel.org>
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, Chris Down <chris@chrisdown.name>, stable@vger.kernel.org
Subject: Re: [PATCH mm-hotfixes v3] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axvdj66BllYDr3B7@minisforum>
References: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
 <CAGsJ_4wnz7fMM7if-5LZzT6gaYV2P3Uq-Mghjqs+x8gpS4_DCA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGsJ_4wnz7fMM7if-5LZzT6gaYV2P3Uq-Mghjqs+x8gpS4_DCA@mail.gmail.com>
X-Rspamd-Queue-Id: 920A14000A
X-Stat-Signature: 6c7g83jifjnpamobn6pdz8cpqa3w3fhj
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796989085-190831
X-HE-Meta: U2FsdGVkX18T66wOduS9Es5ORtvqcGrxRO+L1xO5xBHOki9JNn01Cxnwk33YmRIPkjjRnTmLQ8Y0mZhdXvWlBuRLhalEsJbdhcqsI+pKdPDOCDPuFIJ7xTbFhVvHu6xUsZ2sEGVstVPdCojEuHWxHGY7Htb117Tx4/7HXEKw76mj9OZUfPdAk4mEdeiaLI0wykNy4Y1sroM42NbAgR5mc16xsghVZkxzfHMp9wLwoKWWH2hUuywXjuIe3LjJFZNGTbhAhRwZ8z0GCiu+IwuZtajdeNiQP95Y3QkmPVwKtKAXNdeqNu/4lLNnL4+9TmKs/WQ5g2o2X6JXYrHDcorTmKfooWuGBz5wjXHFcLA35bd6vfs47KENgsWqsHIHjxnC16ekTds5cXMJ6GlGIQqNtOXP+5phxb9r+VHRhtXUUmNieyBYsZoZP30NfIH+vpgcbnBgOyAv8RtoTANARVJ+Gp7by025e1bvAR/zGd0kPL/yo1DBeuYBGoPfENS87rWnStZtheClKywm1C/eI1gcUwaGS9wP2LN3+E12KXdH83evM8snUwn0iivccConMudqIDB8HVSxx+CHUxGzcqI4XC4bPhYrSe2bQ30JqSuzJXMcdsNkr1uA9fyicyQa9g1LkKpyhbLW4xmpU+4BFfrqRKzCmbkNT/gPoL8AZdB7Cv/zHjsC4KEdSIRXr673dqmt50u8vSbLU1uKmzXHXwtQ899I/BkDJ6BlirHSZUPPh39j5HFRWv09RjVXUon+a+07lolHzyvS0rUZ6cK0GZTRKTlOsgqpkxSVHu1dl1g0s90Yby4A2zUgPqy/NjRyctxwHwnXpjAaIJhwQq+H7JctXVWf5xGpNgfgAzV8JnzT7FaoT97vktZXB2KCwvuB5SLUx8GAWBONyCBwiBn1mKsU+NXsTQ+HhYrUQ4LzgziRTVtKzOeMFH3GzL3okpTB54Qgwv413KiJqZFTzS2pcLJ
 dOqcATGF
 4RdnEb96FNHJo8KwlhxJ2rImKB/rmcVUwZiIZLiLaTXKvyM0+aq3ugeKOnkT2wbHLAoVlDhQ9hyImBNQuYb8Hcyy5v6yeP/ei7epG7A8rSKJwQWKrGTnkzVcFo8w/iTdTenFkM9LKCmBW0U+q9tTfRlkUJqCsPxt2pLjqID9HXf55k29zjBGoOaZ5zpBpN4XFZbnYOMk6Bbchj+79KZUtqILAaWf1Ea3zkdYl47PmSrxP+xJhssLuNEN0ERxYQc32CXTtSBhjF58r5aJmPuayjFGxXTLpc9fyYThFIdxjdCjrxukiOj+VbnN+FnXJQY/ZMeSEuGky9udfwpZUQFkTDEM16pE1tcd6uwsYcfKWVNuYc8UoUj+1wavg05L+/TSNXozVACuO9YfIYFWM8z1drGnLkDta+6yqozXYLK2+0T+CSWR15+cAaRm+A4Iwmtnz6eVxO2txkWnE0y9SW7pTLZNfBHs+GrWeguHHa6UuGh09AZFjKEl7XU/5jHd1kYDxrZFq4f5QNVzk+7O9ox0Qe1KL7SKVVIpScrbCnNtcDetUTas=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for all the reviews Qi, Barry, Baolin, Baoquan, Chris, Kairui.
Really appreciated. You are amazing.

On Wed, Dec 09, 2026 at 05:59:32AM +0800, Barry Song wrote:
> It seems to me that this patch addresses two distinct issues.

Haha, yeah. I only noticed one of them initially and then sashiko
pointed out the other one :)

> Calling lru_gen_reparent_memcg() in memcontrol.c addresses yet
> another issue with the monster that is MGLRU runtime switching,

Indeed MGLRU runtime switching is a rough edge and has caused a couple
of problems :'( ideally we should really drop it or at least change it
to boot-time knob.

> Ideally, these could be split into two separate patches, though
> I don't feel strongly about it since both fixes address similar
> accounting issues.

They are two different issues but as both of them are caused by the same
commit fixing them in one patch made some sense to me :)

> Also, reading through this code has completely drained me.
> These corner cases are real brain-burners.
> There goes my energy budget for the day. :-)

Hope you have some good rest and recover energy!

> Reviewed-by: Barry Song <baohua@kernel.org>

Thank you all again, have a nice day! :-)

-- 
Cheers,
Harry / Hyeonggon

