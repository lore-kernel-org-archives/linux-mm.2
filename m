Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E0F8606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=XpBetu40
Received: by kanga.kvack.org (Postfix)
	id 780566B05B3; Sun,  6 Dec 2026 21:47:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7311A6B05B4; Sun,  6 Dec 2026 21:47:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 646DF6B05C7; Sun,  6 Dec 2026 21:47:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 371476B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:47:57 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9D7F116089F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:47:56 +0000 (UTC)
X-FDA: 85515652152.08.8065715
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	by imf27.hostedemail.com (Postfix) with ESMTP id 60C3940009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:47:54 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=XpBetu40;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf27.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.113 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796611675;
	b=kiEfwtjSaOB6xtJXbZl9cV3E52qrAWjLEMVngPGdmGDJTSJrLssSS81T30Kvwzp2oJqYBX
	PR3x5D4UB4i4f3Cqm+LXH3pgqWItMvgBKx00LJvcu0r1h4osW0HCljIril9BlZK6DliIus
	3Lq2PVu00B6MquHskLpVxVGqax6kIIY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796611675;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IwLUElOT7FURUZVVCmcJYAFNTUZonHHybAmfh0AZXR4=;
	b=fG+4k3BggN52XRCDVBLJWg8V3LigJGb1sc1F3LHbqUF1md2h5hbKChEMGJPKtpACamQNfS
	5oTgX8xAlojnK7Uhn1N9uYdqe4Bvv2TAm43S+5FK9iNrKYPWufPO2dDlyzHlu1oPSo9gFm
	ZEKaN5XIYWCmht2lXBTOo3lBBKv5y4k=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=XpBetu40;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf27.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.113 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796611668; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=IwLUElOT7FURUZVVCmcJYAFNTUZonHHybAmfh0AZXR4=;
 b=XpBetu40ee1rxijqiMSWzXmJ88kT2aFQaSs7ehoUO+AZ5EfmirMAizAdQRZ9/i0bOpdEwZ
 QbPn11H/S/i5NL1Cz/g8so00jZ36ktqt/KInLsUr1zS9jGTsgcIyV6ciKAe2VhrnUBBRuU
 BItjn1UQ2Bk868OuAs4AKkaYkKL5rG8oXylDBHrwMx/NKm/Nbl1b76RyRVlYilcGFJtRZv
 DIfSx98R9fNUFmZkDGTslkc/F+PWReMAuaJO5KjB9vyCQtX5Yafk2/n9jYMKB41i/+ZsNo
 tlPC8KJZ4zgvwSBiIdrV3dC5HaXPeX2mhtKVrUH/JnmfTRDhZhRoETMTbVd4Hw==
Date: Mon,  7 Dec 2026 10:47:32 +0800
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Content-Transfer-Encoding: 7bit
References: <20261114200803.23129-1-baohua@kernel.org> <20261114200803.23129-13-baohua@kernel.org> <20261203160122.1562883-1-liuxiang.277@bytedance.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
In-Reply-To: <20261203160122.1562883-1-liuxiang.277@bytedance.com>
X-Mailer: git-send-email 2.20.1
To: "Barry Song" <baohua@kernel.org>, "Bo Zhang" <zhangbo56@xiaomi.com>
Subject: Re: [PATCH v9 12/16] mm/mglru: restrict eviction accounting to eligible zones
Message-Id: <20261207024732.2874288-1-liuxiang.277@bytedance.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Yuanchu Xie" <yuanchu@google.com>, 
	"Wei Xu" <weixugc@google.com>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, <linux-mm@kvack.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b161e52+32a29a+kvack.org+liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
X-Rspamd-Queue-Id: 60C3940009
X-Stat-Signature: hotbhjodmwrdrgji9mpzhxdbr4doy33h
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796611674-109262
X-HE-Meta: U2FsdGVkX1/urZhuhc6x3quB8sntJ3S+A3w3MZsyejL1IhVKU1FEe7KsBD6AWpcbtamBcKZfJZmjYWqXgukHdYdpJ5j0k5UP6W4xoTgAtI5sN2steZN5h7PrlR2ISVbd7nTv09jyrMNYZS+pPdL1t9avVTi+pe2c9j3wdx8MwTmnmn8xy+kL8qiS7WL+raBy/ZCxKLJgN3vn0k0asKAv9lNbAaUIC5181ICQg/DCyz1he6IsuS96lOaQz/O9TB1ncOkwXeEfFFiJwbtqSBLnt0ZEc4lx9IItoj0tVmqXj2B+rLNZETfEZUzE3xjDI4wwysjwNW3871h34KReqq54zPPXSBut2e4lJmREk395vBO1bxNiB4/W1etUw0XPMl1tfP/o9yhasOOLoGXmy7g/zzUCXWhUOaAZSyVYtOif+vNiajFlRAKfHTc9t29DWgLakBYWzrOyYJljVoEOpHBujblox+ERF6eIXgdLmCM0OkywRQ9FNQZCZCdDYvxVju8+0+tsz5d8X7cTCJsdiC+k3wWd25NJAvV3WErA71woWB87MhMo/+nTkruQaTNDzBxcQOWvK+A7FBNegxJ3kmBWbstTQNKXEk6LCUOYwOpH3ETfq1fIIgOIvH7cU49rlddRtI9ZR0GMkewef60UYLktrmQ+Y6DV4V+u3hQUMp0bnuzOFvHRtld1Dstb3KgVAM4iqe0Lq/aosHhNzHv3Dmrr4mA1y9OkM1rDVJy8M5Bxe4wYMuhAtdEAB5T3XF/lZYNmSm07o3z2tALR2Kxv375bjw3SjfZ4qr9Q71WI/rbYFrbmh/Zq0h8yLNH86UK5cg9MiMPvc4aa9zMjzgwvu6XVJ62Q3CBIqMUtFvF+jrOlurJrEpeIxuPNLrJwsK+ATR/vZ/OJe84s9g+1k+Wot+tv0hWO37i2p6nnEOPdrKLR+ixe2Oyd10AaQ8rPf9AWDRS7Y0GfrDtGqfyDJeKYv/D
 v/IPbDOR
 GcQ0RjlKWryUgA5J9WxjglZojZEWgwxNvuDC7zfddwNwNTiniJkySBppOsAefJXSz0b5bme6LGywNb3yjJVouExquhu5j0KsVJgcniLQ5SUgNqMRi0eLh8FsN8XCqFZzclGiYgdswa9StilogjZZjZWmtt9UVPKV+cYS2/NDkhZCXtdlPYXvWmaP0heCk0ifoO27F/VTuS8dZQymla2vwwVeXZMSqUFL09shqbL0h2l9DV5+6E4o58Yc6TOFRh+7n8zRN7wMvBffcI5n/ijqjLPTj23R0yaSDkkyIG6Vn6ygF8u0TPtH9FbauXMJlGtWMFUoripnUWTdocxeMvAXNR3ZOOW5hSVjprrKwV2fNpIKAo0X33UH8+0ivGHerDCPkZ7x3gyPGAQZaHXIYdgYUojZXg1Xua8jmrW+6jX5+Pzkf+emWPQl/Txri3A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry, Bo,

Thanks both for the feedback and confirmation -- I'll take it from here.

On Fri, 4 Dec 2026 14:41:36 +0800, Barry Song <baohua@kernel.org> wrote:
> > - Boosted reclaim with !sc->may_writepage (and !sc->may_swap), where
> >   the node is already balanced and lru_gen_shrink_node() bails out
> >   immediately, is not excluded from the min_ttl OOM check either.
>
> I'm not sure how you plan to exclude this case, or whether it
> would already be covered by your other changes.

Switching to MIN_LRU_BATCH alone won't cover boosted reclaim. During
boosted reclaim, the node is already balanced, sc->may_writepage and
sc->may_swap are both cleared (so anon folios are excluded), and
lru_gen_shrink_node() bails out immediately when
!sc->may_writepage || !sc->may_unmap. On an anon-heavy workload with
fewer than MIN_LRU_BATCH evictable file folios, lru_gen_age_node() can
still trigger a false OOM even though no shrinking will happen.

I plan to mirror lru_gen_shrink_node() with an early return in
lru_gen_age_node():

	if (!sc->may_writepage || !sc->may_unmap)
		return;

which avoids both the false OOM and the unnecessary cgroup walk.

> I'd lean towards a simple, priority-independent threshold(option 2):
>
> if (total < MIN_LRU_BATCH)
>         out_of_memory();

Agreed. Bo's lruvec_reclaimable_size() draft closely matches what I had
in mind. Once lru_gen_age_node() stops depending on sc->priority and
lruvec_is_sizable(), we can also clean up the ineffective
set_initial_priority() call in lru_gen_age_node() and the redundant
max_zone parameter in lruvec_is_sizable().

Bo Zhang <zhangbo56@xiaomi.com> wrote:
> The fix needs testing with various cases, e.g. many small memcgs, protected
> memcgs and boosted reclaim. It would be great if you could take it from here,
> and I'm happy to review the patches.

Thanks for offering to review. I'll test those cases -- many small
memcgs, protected memcgs (memory.min), boosted reclaim, as well as
empty/tiny expired memcgs -- and send out the patches once testing is
done.

Thanks,
Xiang

