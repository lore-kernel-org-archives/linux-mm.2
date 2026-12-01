Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC318606A684
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwTIL6sC
Received: by kanga.kvack.org (Postfix)
	id EB35B6B060F; Tue,  1 Dec 2026 11:04:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E8A6B6B0610; Tue,  1 Dec 2026 11:04:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC7836B0611; Tue,  1 Dec 2026 11:04:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 65D266B060F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:04:38 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6BA48A8ECD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:04:36 +0000 (UTC)
X-FDA: 85495886952.18.6003922
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id A4BF640016
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:04:34 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LwTIL6sC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796141074;
	b=6UxcF7PC3CLiQDdpbM4wkr2hcuqHai9cuC0FBRZykTqEy4d/05CuO/849rkXnI6C3zVwsw
	01gCzPAI0capldib4qYx3FyqDUKazWJ+irTdh5+58VfQRHPfBaKYEOOqNCHUHU8pojBL+r
	Ypq1PHvQd60ZlM3a5/dGVGJ78Qo5dFs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796141074;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gjjQfBvN84J4crQUBW4lsjpxgyO8CxmZj67N+Qo+0e8=;
	b=d7jsUhEGbR9y86XJUdqG5EKLqA4/l0kknzCBw31BiWicFoEMq2sUKyhCzvOTNyd0AvPa/t
	4R7FxeataODPnGsXNU7mKnNRABwb3xRx4kvEOoFWYqcmbxlWh7olvEHsktN+/LFV32OHhn
	hXjw6mbcmQsjD3E6WS5Vhaz/h90Wvh8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LwTIL6sC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76405440CE;
	Tue,  1 Dec 2026 16:04:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB61C1F00923;
	Tue,  1 Dec 2026 16:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796141073;
	bh=gjjQfBvN84J4crQUBW4lsjpxgyO8CxmZj67N+Qo+0e8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LwTIL6sC2rymDgOhz9eIOCeq6SdT0UvHq667Uvauph3wV/pM7ZAAMOnudflE4v7p9
	 ltvYyMHkk65w917+l5Ngo6CzO10zWp2MKsyQceMKmxlILcaIi5bRgvBY4RAsZI1Txx
	 ADLYDxyriS9dm2y9hPTWrcIhjubht80sxzl9CNcpHSRdUzj6zLRFmnlVlNBw/h4KOG
	 lI0MQavW1ocT+o3WIdN6vEJyLwO6IXiYFeLcE+SmwkTM9Od3za3kLGyrNDYzNvXxkZ
	 dOvIA2fooxup0JwlhMscYu4uyNvGRGhv/H/nTgxqdqr+T0oQqRtRYVneVoWgsVWxI6
	 uDYBPw1gc9pKw==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Date: Tue, 01 Dec 2026 16:04:18 +0000
Subject: [PATCH 1/2] MAINTAINERS: add myself as reviewer for the page
 allocator
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Muchun Song <muchun.song@linux.dev>, linux-mm@kvack.org, 
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
 "Harry Yoo (Meta)" <harry@kernel.org>
X-Mailer: b4 0.16.0
X-Stat-Signature: ckqwhssbe6dynuqkjcu37raq7oo91qgg
X-Rspamd-Queue-Id: A4BF640016
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796141074-842964
X-HE-Meta: U2FsdGVkX1+ccH31J2k+rR8h04yRIJQOwiKPobTOyY8Q+m+Xxb+ec/EDl03oSws94qrDn9ARbO4GrMY/WY9wfxBUmOhkmrIgm1ZxmQmkj3Cnf08mG5gWLz710+AR3r3NHYyTzlCNPgq3S9KVZFizvXZj9Nnz8XUBZUie8Fn3DUj9XLOGD3D0PRpn5Bh/07ahUPpLnD1P0onRXE15CmFpwWTMSQMvS2HMorrEHuwGQmzhOAR6ZZEcreXLrB36ZmqjX/3L+oC4uuBIwrJgSlPTNmASEAevMgD6b/T/e9DEgouOYhsfyaXg/qhYSTutR8lt3Xg9pQUsu4Q3y8cc/hngrRqtKx9EzIVEMESqzULK6R3IAm6+Lbowll/5tVmmxX0ANBVGAv7/xOUmu+3lVxj2ZwdeiU9jn4dLxapZdJQ32UDvbdJypgSnwHyP3I/Zq3TgkRGearnNZR/JXL1i/C+KQ/QEQMchluYD/cqG78QZZphahOOemgGfB7N00351Z9PqvrOmPWbzlNlVv28oem92qxrVwOVbbpxxd5i/MX0Oib0wnKMCA8h9nSIh8pSsPpplW5z20+RRDautjLCV+zAATi7Sqm5/6iRlEQLaUtO7EQazOhgw7CAeCxZQps0htXc2qNCcu9kpqbzXa0OsJp13GFxvAkNnskIwzD3fxZr/f6BbMJ78etWJewo2VbZE9ZZYROVTYTtsytcHvazdS2OX1Ir05J15LzKPWQvaBvULQXUOXRI84rrnaIRFXCeTT9JSuHe1zL1uJYT4ZhYfljOlDruF7loqQaaDmdRWkE+aUtd8oOcSZBLsht4EIe0iWync99796sOSOXhTrJuWPGUFNW23TuJeFPH0JjJIpmKXBYhhyOUqgzUvtY950o2z4Qj7zcykUq9Nl4qb9x4d3Yi5+2Pa1mjyr/NqWhnhT1vf3TmWEuyp7XZwwYeQR9YpQBnSUI7rY/wyGHvYq5uVule
 FlAU0C2Y
 4msbL8RnsigrRIfsAdXm3MKN8Jw/OAgBdll9NjaH4gE9MHqZUKT3rH4jKXWrQ+m5AFK7ZuyOsmcnmTAQO1aXW9y2+/ULxWZ7b9nve1lgy4nOAAqeVaOagEDkXBazKhzhNWHL8FQhhYq+t+a+DIqdJvqUbTLi2WoUOaDDzUnSfvFUIQL9g8fwG22W0sYLpQNUbWe3BBp9ntfAp0eKm29NyDd3ucVRjBqdGBpXRy+aY0yvPFmY5Ul+fgc/G4UTzXhAvd5FmFERbPyonOOsQiPAz5xdbQcyq1h2CYcXWP71pIO8cH5WtKFrrFrexLjzZVrr/nGmbT7CpgRyhyonf5twvvN+ILQQVfgRa2t/ngSn92AfuFRvj1hTgUTRm7UdRz+ZrerSxCDs+9heO/bWfnv8/8Id4MOMGJ+43p1dk+O7H0+eAorqtImjt9rgj8e/PvTwdcn4ktYCeo9tS5jxFxYj0bRiICXH7KDT6a5Lhz4goufYnVbzRAf6GJmEXULq05z7krH78qLuBmNRpgBVaEb2JMVxmdKwL516ecZWHnkeJ9QG7rw6eBrkHhglS5dqaz58o1JPCqNRWs4hLOwnvJonXtShy94brSxbXqKRgt90iqAK7V69mrZ3g0HUzkURKBXRs+MUe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 895c33a99acb..4eb8aebad2ce 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17767,6 +17767,7 @@ R:	Suren Baghdasaryan <surenb@google.com>
 R:	Michal Hocko <mhocko@suse.com>
 R:	Brendan Jackman <brendan.jackman@linux.dev>
 R:	Zi Yan <ziy@nvidia.com>
+R:	Harry Yoo <harry@kernel.org>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/page_alloc.git page_alloc/for-next

-- 
2.54.0


