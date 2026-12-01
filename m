Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C38A2606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EztUZ/7F
Received: by kanga.kvack.org (Postfix)
	id D05356B060E; Tue,  1 Dec 2026 11:04:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CDDB96B060F; Tue,  1 Dec 2026 11:04:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF2D26B0610; Tue,  1 Dec 2026 11:04:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 491D06B060E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:04:33 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B9CCF160EFA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:04:32 +0000 (UTC)
X-FDA: 85495886784.30.DAE9D39
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 0C12810001A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:04:30 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="EztUZ/7F";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796141071;
	b=yvdmME1PZQj6DXk9lynp67gDyiuRRflCwToKC6Fyad5LStjvE51QWqJ7CSLz2vIjlWwC+Q
	9JLcPG2xNF9bg1gycTCGiDnqde1Bb2fPUOCzNE14ozwsMJzLkAoi9TY537BjVeGsIK8NQ6
	SkDjNKeyBUnq7YUv9q1CR8Iah7dMB9c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796141071;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=HZw2Wd8JllBzCASnidjw+5DPscujHT9SzLcFW80l7Bw=;
	b=5hRPadA157EWDdaH62A0NB2xshRxoZsJB2K3aTsdPTFM/FUmUESDsLmd5KZOY35QTxW4MG
	7xTDxID0rHaAHW/xMQVMuZ4aGOaLuZ1y7UWaqMuxwx6v4TEo9/9XgtxYA16/jBv7u+5Ai6
	4NHVc5tkKbNqpo1iTWTemDzfW2/uJ2U=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="EztUZ/7F";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 80EB960AA6;
	Tue,  1 Dec 2026 16:04:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AAE91F00893;
	Tue,  1 Dec 2026 16:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796141070;
	bh=HZw2Wd8JllBzCASnidjw+5DPscujHT9SzLcFW80l7Bw=;
	h=From:Subject:Date:To:Cc;
	b=EztUZ/7F+G8UdWdBw9/5vF3wfnKVF0gHNxshwmoor+XDd7HM6F5gnMl3SieUWsKfv
	 jIX+RuyF7kpVuCtD2TMyB+jHPZ1rNtdMAgpq52c41SFrM+gZPiHWNUZ5MHQwOHhDo+
	 bxshxcQwBxtvojHeOtlcJYA5hd4FgiFuJP0+FgcqkxTmRgPvKuZeC/+9iDHcFH0Jq5
	 jwBsebTZx1l0JlCOL/TaXTKmI0nekxXIkn59tEEXjpKOxRWrVIIHLhh4zYPmqKm/n4
	 AZcWYkkJJ0arm905p0DkjEe40CHJEbgF9RSFVS++EV8z8uI0ZUiYkMOpPYa87iOAjw
	 R/q/RnXAkyNFw==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Subject: [PATCH 0/2] page_alloc,memcg: add myself as reviewer
Date: Tue, 01 Dec 2026 16:04:17 +0000
Message-Id: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAHwDmsC/yWN2wrDIBBEfyXscxdUJIX+SunDqmtiMRrU3gj59
 5r28QxzZjaoXAJXuAwbFH6GGnLqIE8D2JnSxBhcZ1BCjVIJieQcLp/K0SNVJDwkfnFBnwu2mXG
 lLlGM2VLrEaXe58VOaI3Whmk8Oy2g76+FfXj/vq+3P9eHubNtxyHs+xccV8q0nQAAAA==
X-Change-ID: 20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-cb44bea67d40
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
X-Stat-Signature: 9jtk8d1q8xyu4yhs7ejs9ucdusdac59g
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 0C12810001A
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796141070-122855
X-HE-Meta: U2FsdGVkX1/2jHo8w7+9e3hGvbEUaaTG12qbv8XUctmYM97Ses1CHLk5jXgNFs2LeuLhxw9Gy073C9Q+ltYYzKtJp1O82BhvElUpyCe3mDz/oyAQaLmumjSZ6ev7J/RNwOSyRoahXQwbloav+aYOm76dSfhtmKKcyWUEUZgW1vwDKaflyJX2fsyRRaZu5xj+Bf4j6LlhpiXxqE+6lLbuRbdbUZecv0kDDRAuXaDzm1N21HOIilqMXbpMiuj63pGKb/bjjXzlHZdBXOeA0aK4wQ8c6ko5BKT6+SzYkBQjDRT2V/CiatiKv6PonJI/KS97pm85CefYZVvTc7g9OMIJshhjoQzNHl0OGO2UhTFRJVHfTtXF+ov43PqUyCAgc2XsxsFJHPIT8bBcbg4639lWMV0nFs8mBEUjFssqrSyiyvqV0AXPKmBNNv3Cj6V07yGJThTH4opqxc2CO3UOxjZ/LimP8rh0TdEOX8xlX6YRxHAUQHX9BLwUAY3EPcoIpN3yhGm1lp+YotLjqKMJ+UOrAp3IvqFwsI7m3s1DzfiWS2tyS6gsXv5qAwXTgFPmHt219kXq8hGABmaSEg92w88BTb0EmFzxd60CslxaNJaUehwLBjuqP4BLs9zs9ZnBhE62Iuzifp+cki78nzOC6UarAgm4gCOcksOSw87Rp3wsthUGM+Hts7M4qDDqHpCFGn7LauVfMhdF9DDkcwti/17o+/Bp3OkKqCp869bEYSEy/IdVCSurO0le/j5iBq6FBwhXYIY2f9v8U3++UffRnqQN3jqA21S9YaozKa0IBW24fDwe73zyJiYYJi3sk6BPtCB4tujYwih9fRRi15bW549/5tXyc5wjRSrzdqBvDfpCjuHlSJhctpA/87AugWLssHvLSQMCVnSXzd2qPQMzGV+mtA8DpeGr/HNZWiAG6JbhXfjYZA+W6gvbN6XATVEqaXAmPQg+qAFHxtA2BINduvy
 qEYQ7Ds5
 ysz8JznBCZJhFQld/KpxHNOxn6rB+dnyAsmS3E5fLuqYc7ebZ6s/0ZhihDFrxVKnJR8akX/oJDln5PkkwUI3HpDg0c0CyssWY+aoNvF7bhH/Bxie0UpUShmZsmPuExapEef57eDgd0KZcsHZh2bATBvVp7xsCiWmsDNFgPFv7EaLiTqn4rCtFVxgw1xQK8lUBzZRZGCiSdEpjPNd8pvfsz1vkxiYd4U7RBJNuZ84JmHaEsfEr0u6gcYhHJFIxMcvzqWd8NFLcarl5VT/xXaOqulv19ICXy7C5JO8fnZ7hqsMcj/v/Z928b3mF2uSy+SJ3IG835bctiX2fvYMNrLCp5swcpnbUUB52G1uNA2C7Fekcf/HG4FHSuEUmgu4FD0ZQ1hRB9fT0Z73NOKZEOh+5s1PV9PcNA6UFoIXbeQ2/YbIekUqVjP3+L0MpVVZxj4uA6Y9MPZndInm3NgQmS6he7MQDIFN7gwxN7VdM1w2bKgThQ8yR3IJYDkYanw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks like I have decent amount of interest (both personally, and at
work) and some grasp of the page allocator and the cgroup memory
controller.

Let me add myself as a reviewer to help reduce the burden of reviewing
them. I'm pretty sure I can't review everything as my capacity could
easily be saturated but guess I should to keep trying ;-)

b4 prep --check complains that I didn't write proper commit descriptions
but frankly I don't have much to add in the changelog, sorry about that.

Thanks!

---
Harry Yoo (Meta) (2):
      MAINTAINERS: add myself as reviewer for the page allocator
      MAINTAINERS: add myself as reviewer for memcg

 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)
---
base-commit: d2e5fd43304200927d92c50ffa8bbe8420753f88
change-id: 20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-cb44bea67d40

Best regards,
--  
Cheers,
Harry / Hyeonggon


