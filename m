Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 685A1606A33A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 07:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ttz8Hqdp
Received: by kanga.kvack.org (Postfix)
	id 6AE416B00EF; Tue,  1 Dec 2026 02:31:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 65F996B05B1; Tue,  1 Dec 2026 02:31:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 575366B05B2; Tue,  1 Dec 2026 02:31:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 34B966B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:31:52 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B3C93160D1C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:31:51 +0000 (UTC)
X-FDA: 85494594822.22.72D6A8B
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	by imf22.hostedemail.com (Postfix) with ESMTP id 8791DC0008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:31:48 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=ttz8Hqdp;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf22.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796110310;
	b=ooYqcIhZVRRmXC32m+YaLCHQ7MShokH3tH1ovLKO7XNLiwMTnWSDyJC+sIYScG3Rhu5V96
	XfhVjizxsnfzWf0h8cpccgLgMEA/3d/HnX0fa3GP+gwdVUxkuvNdqef8fVPI5dXQv2I3Dn
	wa6fMZgzsE4cwsVf3IwobPGXuVQBS4A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796110310;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ycu0aNX/TRiNgNWpBEMWh1FxhAUM7SO9MfCbfbcGLzk=;
	b=fCDb/9PBkchvj9YwEMw8Pv+b73L2sh60oggtSY8ezyHDdCsCJU1O9YT6e71HDUF2tI0skO
	RCho/hIWZufOiPAeVDzLejkLZ9LNERIMZgBHw3Lb+6c0eFy8rW1mRC4ilwJ0bveknYO5gG
	IYAPMdf59aIZXhzYJsA094PNia1qvD0=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=ttz8Hqdp;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf22.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796110303; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Ycu0aNX/TRiNgNWpBEMWh1FxhAUM7SO9MfCbfbcGLzk=;
	b=ttz8HqdpNaITowYzJAxB7CY0Iq7c04nZruBuee/lJ+lErixCWvDKnagjVbcSE/4snCvGOUcNCywuXT7kUQn1S66UbaZF0o3TuVqkZZagSyEltn/MLvNikLqZxXHjW08fWx/XCMwERqWQKG4JQvjrd78EpnkWcPt69rbrpMZLGxE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XFwRHs3_1796110301;
Received: from 30.74.144.135(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XFwRHs3_1796110301 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 15:31:42 +0800
Message-ID: <908d52b3-07d0-4977-91c3-cf63ec073489@linux.alibaba.com>
Date: Tue, 1 Dec 2026 15:31:40 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: vmscan: fix inverted free page check in
 allow_direct_reclaim()
To: Zelin Deng <zelin.deng@linux.alibaba.com>, linux-mm@kvack.org,
 Andrew Morton <akpm@linux-foundation.org>,
 "hannes@cmpxchg.org >> Johannes Weiner" <hannes@cmpxchg.org>,
 Kairui Song <kasong@tencent.com>
Cc: stable@vger.kernel.org, Qi Zheng <qi.zheng@linux.dev>,
 Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>
References: <20261130064652.184634-1-zelin.deng@linux.alibaba.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261130064652.184634-1-zelin.deng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: inac4h5pj55bxoapwf6oj7mzintnaqa1
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8791DC0008
X-HE-Tag: 1796110308-441284
X-HE-Meta: U2FsdGVkX18CSxy5O140yS+/dSOt68OLtiJ9mb0mMJdkjTH1HUwdMNk1wVfsLJ5ODF5neX5RGqsbROhFbcZi9XbmwFkEeQLRMIOeSn6h+oqANIeldDRxMWLWDbpjuiQ+v5/DRyFk19gM7A/rO3uTDGsF1Ej1KEfwcWw5b1Dw9eSXd7fA4q0dMbrqEyy7hn792B3H1wdHx1cHaR/OQVbsOLD1UrxqaBpA0xAZuZFJiL/k04alVUUO9R4/COOt4CncEv/ApC/W4Npx7PvpjpR2rnSGBpp5JexQO41Jkw5Kx534YZZqtaQJbPAGS+A6kq6//BiQ77aRM9QQg2fbRaREZnsb+7WTZcUpFDi2kvCw+ss1uJqEXwxZ54KLlRQkkNMBXVpEAGrH41+BkToygRSHF1otz12mAXgN3Fu5Pqy+a2y2PiYIIqG+rVP/Kvi0jPHau68SO8Vv5pDA8MacXBRc/xgfk2ykGlTgMqbw6wWNANg7y/wKcf7tRfNiREBzlKUgcaSZjsV1sI+c9+dt3I3wIlibVWZS/6SJyoVzZOFao4ezaF2IQVHHfgvs6NuaExXdxaeUpkhw2ugVv728gEjeCybygy7E0SUR46idv/u0wsnDKpU9HgGuGaCmK8TachVAWasjWzYTNcaIp9BIPFpIhY3pkYZS5NfV3ZDcNqTa7R6a1+6dRn86B75zxNw7ustTNOuv6ptH/L7Dkaqlcbb63xIqLmTXlilxeLyT8ntXfEhzFI7ha8Xqj5+oHZ6J2+eebv+Z7OoEgpxP/rWhC1QHDFIhOhK82OeQFIoRpidoN3HIHlFK5AdK5/ZtVBx3io4W6y2KFdZ/TUi85G34bihZaHiGr6qr7f82lbG9VugjXP0CRj7MQmr1OWgcpAijXIGNQj3344WOZX5fLMobteCJb7cCI2QglVzmmyEBw1nkbwOoT9tu/BrYgyoPk0oUjZhyB+r8rh/4mG7wGdzpttd
 ABadYLP3
 VM2DhK/JG9guMcOsKRwWzOQqLa9Pad7UxR6N7iAgJl9L3G4AV/FowbQcZQJvjJbpeoa0/YX1veq1SMWQbez71VW2nKxOtbYf/+brtMKPGSvHvhTx2DWxApvF02lYWUA81IQv/Y5s7a+WZmTa11F3Es6yZncWp+rO/ANmvWO82rkFh0o6QNzFusblTuhXPDafo+jhya8PaL5l+kqz514B+fvm8Z5LG7KhHHJecBZAVfkcSZxeAx+GrE+15tNoDs064iutGYXHY1UeNgtduISGjD8siZtdDiGbSaxXtIXtHnREgwIuv+YzR9dCaHJN2QzD7+Ky9OXtj+eXCYfsOrK6yP1oKjeBcKIWAtNoWKLeH7+2kjZFjLca2oC6VhwLbtNeXU1JY72A0wtfKR/Bvl7FbFM7qKJHl/vX9c3cfp3p+4IfvsReuOhkRkw0Wzw878nkPIuhjIOdkTQ7FVil8eqcmo6EFLQtpZn2L0Hsrk22PlTJngsStYHIa+5qaiBA/x32ufCkDoLyHvpElBo4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CC more relevant people

On 11/30/26 2:46 PM, Zelin Deng wrote:
> Commit 4bd22a7ae574 ("mm: fix duplicate accounting of free pages in
> should_reclaim_retry()") removed the free-page fallback from
> zone_reclaimable_pages() and added an explicit check in
> allow_direct_reclaim().
> 
> Before that change, allow_direct_reclaim() skipped a zone only when it had
> neither reclaimable nor free pages. The new check was inverted: it skips a
> zone when it has no reclaimable pages but does have free pages. It also
> keeps a zone that has neither, adding its watermark without adding any free
> pages.
> 
> As a result, allow_direct_reclaim() can keep returning false and leave
> direct reclaimers throttled even though free pages are available.
> 
> Negate the free-page test to restore the previous behavior while keeping
> free pages out of zone_reclaimable_pages().
> 
> Fixes: 4bd22a7ae574 ("mm: fix duplicate accounting of free pages in should_reclaim_retry()")
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Zelin Deng <zelin.deng@linux.alibaba.com>
> ---

The fix looks good to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

