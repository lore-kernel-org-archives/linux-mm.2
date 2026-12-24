Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9816606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 03:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=gCLY2BZO
Received: by kanga.kvack.org (Postfix)
	id 95E856B00EF; Wed, 23 Dec 2026 22:11:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E81A6B05B0; Wed, 23 Dec 2026 22:11:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B2926B05B2; Wed, 23 Dec 2026 22:11:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 545ED6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:11:58 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BBD8EA06F8
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:11:56 +0000 (UTC)
X-FDA: 85577402232.30.0362364
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	by imf05.hostedemail.com (Postfix) with ESMTP id BFFA3100009
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:11:53 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=gCLY2BZO;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf05.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.115 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798081914;
	b=Py5E+2Z0Ra/CK0iDVpms5x2+bX2tg7GDymwtC1ei/RIEChbQOrJrEaDoaaZQg0oSau4AQ+
	0j8Drla7PWpfaj6juVk7ghpXV1MfgqYxLowq0jjONVHCLXgZeR4U9z/3yN181wgFgeeLxU
	B8BFUKsBPbEUK3IwgOcAxI4H7cxrK0I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798081914;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f8555Ldy/F4ZSX4D+BdKAcdP8+BGOR+4+L5aPgPJiO0=;
	b=Bv+JTAa+i/DjMdgm69Iub3yOFIJzsSYQ7+PouDzZBm6bSahtm4tqzgcbWkSAwaMGe6waQx
	1XPTfyUooTmC90o2nXEV8cJJlK6BfrW5z9YtWldDpyXeINQhZsiHFSChjc3zKq77AFLbLE
	lTVNbYf3iivzkuRCctzvADC1O2NIfBY=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=gCLY2BZO;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf05.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.115 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798081908; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=f8555Ldy/F4ZSX4D+BdKAcdP8+BGOR+4+L5aPgPJiO0=;
 b=gCLY2BZOgV0BxJBynv6dS2222AUSBQsfjXDEQRBaOgC+bdCtL+yCafK2KdsFGlpcrwlQ+W
 BSupUprvUiEWgGNDEJ6w7F+7Hm5knjRomxQ16ylJT31v/NhPa7af5WfsyPDI9s9P4R6Tb5
 IG12Z0eRW2Od6Zj+XS+nmAeZZJkycqHSuKV+tEZqVEStQ8X1JIky7ekdYSQgDxYv1CfmQ8
 EcnfPQCKFMyXU+YzrKSdAKt9LtlVN0nJ/9HS+cP2JOJdlYc0+X3PMMOA3pH7Q0M5Ugwol/
 0oHVJ/anWdncCI0rk52nbS025H3PtsL8sbAyiEPp6Blk0w7dIpeSP64zZM5iFw==
To: "Ridong Chen" <ridong.chen@linux.dev>
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com> <632a7a60-930c-44e3-8571-67c0092d3eeb@linux.dev>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: Re: [PATCH v3 0/2] mm/mglru: fix premature OOM under min_ttl_ms
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
In-Reply-To: <632a7a60-930c-44e3-8571-67c0092d3eeb@linux.dev>
X-Lms-Return-Path: <lba+26b2c8d72+b4b15b+kvack.org+liuxiang.277@bytedance.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Barry Song" <baohua@kernel.org>, "Kairui Song" <kasong@tencent.com>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, "wang lian" <lianux.mm@gmail.com>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Message-Id: <20261224031109.572022-1-liuxiang.277@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Thu, 24 Dec 2026 11:11:09 +0800
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.20.1
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: BFFA3100009
X-Stat-Signature: nyzchji7oaftfjacuoj4uekn33b1dhuw
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798081913-625301
X-HE-Meta: U2FsdGVkX1+zlYmX5aFJinOqsEU/RubMzObFfwE8uliENbTS0bKRUtUxE0h2PTEJAd/qNjLYYOU1zJX/z+m4rEjBmvq07EO/P9Vla1bH5H3xPoYomzyXcKohFI6Q/nSGUBytRrxE2nXCEVAPLBad8Hpwa8g/cE/I6ancJ/OWIod+DdD2lVO9tz7q5rCUJE+CNL9ypIx/uX7QRffpjdofgIQjjeFm+ACVrx5yQ8xypTHzV0g1bLMAA3PqkZwskJ8YmCoHZYIe8zWyNhEjAjLnCkyVYOwRt4eQMm1I2I75bmZX9hyJ/pZzsK8sgF1tN2D8riXlPaydGU2LCkV4KUrqRpP+KKlHNDIZskjKInV0bMNbmvQyNfXDvioE9b5dM8/hweG7YaXa3BRAfz6tDrfGVUc9S/qRcd8rGQ8JtfIJw8o577zQGL3Gg+EMtnaOBtqpUMX+6ZgqD3OyEzJQPPV4E4USGLaXPnvdMbQq/tLUcCfHOfYykcmnC/LCA/Eys/HlovSj49UKht5aqbdrruwew6KvUco/z1qsyRaf7L4Yc1zMatdDg01i6h8GPt6kPiS3FDCVeGmkVR+V8cwz/lnDGrdwtPxiMCobS/9DcM6F4NJzUI232FTPegzPE0KPuEEavGvOrL9i/0gRXT384M+PEeTtLlMXe5kGtGCdvRERtufwO/va/oGNq2iIY0jLVKI0nGD231jqaohFHuTVnQVWiR1UYwZJYsC1BZ7hn5iCTWyEFoakNpCLzHgJNrS2TZ5o6E6Ha28VTjNV6egulRkWuUas4IfqbPASulilKR6dkxtv7JfzSBZo7x3E28XAsHFShGgb7lzH68v8xTR34Pb8qNX/c8u6+wMlYeoLAVJWj7issELoGqKjpw/AX4tPyT67NA5CG99UrZdCmyuCxkqvLFQiGO10b2pCGyk5ddl/FZwYpnESvR43+mVNWyPL7XeG8Ddx9q3wPzuMh1CKQuW
 UieDCoNj
 +GqddVEZ6xlzTwTpkHEJPPPRueZyDQeKsC7pVJZ3pwU1SaViedJUssIsZjSJ81l5y/2+cBrMy2jwslSS3j7ay9hYJ3dhIU1xnn4SD/LiCK0dQA9MB/Hh0xMASvFwithqjTx/YKpKb2nxb5N3lYqTrreQt0GizACsoIOQIqK673d+oG3cCL0g1dfBkCW8OYets7AlpTMPu7Yms/9WxXsEy8YcEzpWOt6AhJIPmIUjDwVfT8Ezu401mjVdzi5GO6KlhcUkMqGOXSnuYS4vLtaEUWWrQhlnXoozjqvqI/DNvHcfn+j7+CPEC0Wr8aES7it38Z5v0rW5WEOAgX6DHCu3uSc/mmx3ZgZ8wMzOGNT39AeLSFFxrfszbLUv2sSRsfQtP4WOfEIXy1h4J+0STq1GftVtnR6L810PpZ9JN1ixzqGVNOTmdAuCBJ2At3P2munrfbgwaP+W5AHZ1Oth3GUfdAAzrxIY8RgoJr/Xz1zo6PFGCNfWcVpEm0QM0j0iTHx2vv7VAaeDdBvDksOIT+pHy+gH6TDyADax21vq7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ridong,

Thanks for the review and the Reviewed-by!

Agreed -- folding the kswapd protection calculation and min_ttl OOM
check into lru_gen_shrink_node() and removing lru_gen_age_node() makes
a lot of sense as a follow-up cleanup.  Placing it right after the
!sc->may_writepage || !sc->may_unmap check (before blk_start_plug() and
set_initial_priority()) would also avoid calling out_of_memory() under
an active plug, while still covering the mem_cgroup_disabled() path.

I'm happy to send that cleanup patch once this series lands, unless you
already plan to take it.

Thanks,
Xiang

