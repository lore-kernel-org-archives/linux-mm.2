Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8DA58606A681
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRf93obh
Received: by kanga.kvack.org (Postfix)
	id 838136B05BA; Wed,  2 Dec 2026 20:16:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 80FEA6B05BB; Wed,  2 Dec 2026 20:16:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6FF736B05BC; Wed,  2 Dec 2026 20:16:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 42AAB6B05BA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:16:55 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AEBC7C058D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:16:54 +0000 (UTC)
X-FDA: 85500907548.25.E385F1D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 16BCCA0012
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:16:52 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FRf93obh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796260613;
	b=G4uq7bd21nclALbzvcekhopaQjXLIyqUFKJDiFOqyiMYVWHn3RrrE1URK3OEeRs83fSOQe
	wwBI4Skiua3sQBoLtpKtV4JQhMZgVxSo4u1zhbFOzSc2DJlKGXmVZgFZXhEYmgMMkAKmf9
	k5W4ukMO2ntuRxZsTSsFsln8vRIp91E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260613;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EjfAGn9vpk52JIaXvrOcOG4z1svPNUcQoOir3Tlg724=;
	b=MavjCwaUimrHWs+/XdInUpn+SnxNqxAqYf+140gYnDgsMWypFCJ1+cTOHnWhcmpjRZU9PR
	BD+FHvPerL7rHXoYb56JKaYtzolVuADBXj58uV48TjT657v9k3Qc33vzl/JWUb0s4olN8z
	rr1aUMbTipCwpfTX7UgX8kS+bJmA79o=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FRf93obh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 49FBD4191E;
	Thu,  3 Dec 2026 01:16:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B9DE1F00893;
	Thu,  3 Dec 2026 01:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796260612;
	bh=EjfAGn9vpk52JIaXvrOcOG4z1svPNUcQoOir3Tlg724=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FRf93obhB2tLuxu0uRieIGIWXogiavzAuMcVuebsOsIVYqWUKjw4dj8Yk6/k24cZl
	 QgTxkxxwGIyQ/CNVEvh8ybgDq0I3tef1MxUxryuViL1K0CI2S1+fybA3mrUAqQGm2o
	 55eLpOYTPY9aTnOFekjd/N9N24lyZrN9eG4ewuGUga8Vzm0Hrx4Ij1O6vdKsZfMLr/
	 TxSdx55igKldGGMhp4RR+3E/MmUDb080hoAM1Hxke44/WgctmQ3+UOOUR21H+L2DOL
	 E5m566UhAAJ+w3zRJNg9tcz9RxNTzEO+YshRw+8JrLYYb2p0ynWJvUKh+MFJSvB36r
	 wLF//31YCliWA==
From: SJ Park <sj@kernel.org>
To: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	linux-mm@kvack.org,
	Johannes Weiner <hannes@cmpxchg.org>,
	Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Chris Li <chrisl@kernel.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Nico Pache <nico.pache@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	Zi Yan <ziy@nvidia.com>,
	Gregory Price <gourry@gourry.net>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Hugh Dickins <hughd@google.com>,
	David Rientjes <rientjes@google.com>,
	Yu Zhao <yuzhao@google.com>,
	Vernon Yang <vernon2gm@gmail.com>,
	Zicheng Wang <wangzicheng@honor.com>,
	Tal Zussman <tz2294@columbia.edu>,
	Kairui Song <ryncsn@gmail.com>,
	Xiang Liu <liuxiang.277@bytedance.com>,
	Ehab Ababneh <ehab.ababneh@intel.com>,
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>,
	Lian Wang <lianux.mm@gmail.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Hui Zhu <hui.zhu@linux.dev>,
	Maxim Muzafarov <maxmuzaf@gmail.com>,
	Tianyi Chen <hi@tychen.cc>,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org,
	Kairui Song <kasong@tencent.com>,
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v7 12/19] mm/damon: convert to LRU refs based operations for MGLRU
Date: Wed,  2 Dec 2026 17:16:37 -0800
Message-ID: <20261203011638.1143557-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: f1im35tt6x8myt4d9y47g36f5ps4pah6
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 16BCCA0012
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796260612-654346
X-HE-Meta: U2FsdGVkX1/5Qp4NJQx2D53eLpfMugZzYdSMdacnJ0kZRe9tMNpumb/YdBeGIHPj8UECd6jfI2nBr18hzFvP97kWHrORSG8J4o2wDFSSc2GGayRqAWiFrLoo3C3uMS28UHaiPfPwJ6my45RlG6ocgbFBWG/Gzj0mLEMEfJYer7t7rx6pgusl54xd3XCRUccEi5XcICwpTi0PKd0d9wf/xLRsEje2hc85Ynt+uagzRwBNA3yPULq3B+PEVfp/LiknrAVdDmc/ujUtavzYSvvXcQFfXIn9M46o8AUnHEuB2021APdDwzXGQ7rw4x7DcMD5c3Kgvi0JONworViVBKpeX/3+r47WUdTgY7+Pa4mDoAHNPqXg2o1diYdKN38qsbccWi4Ui/CJAFNolgIrriWMJa3XkQdj7DiibAG/0VNXXjljr+Y3asO0SRH0OI/UCWwLjLqHxOT9WK+26gcRFGQQMkPrjIkFH2KfMHhdyLJnriRHgo+jJmc4+n1kPZSU3AArG+/sz/O2tVr3GUA+2YiyDWPI9v7KXS2boyDRrY5VztFSeHxGUuWOMkmzBTRFKe/4iWduS3zs/9MAp189aF0XZyosMr6kJj6MonJkJPyhhQeCQBdqLOSSGK3lhGbofvuyBgsGwG/Ln6Vc9fuVaKEVIF5Ddc5CCSMUrBbSuA67gY16be7xuDKCdkkfawI8EKKzIueS6Bfnp0x17+42rMy+8fZaHKBa97XHviCbUd7OzCFlVslfxLkG+QT5P50V9QX0TkuRBv8MQZtfx+75mHhV9/BbgszqajFi/S0/N91CCbJ6JTsqDlvRGWkEcJiKAqwhsiM6n90OG9x2iO7dF/ORey7NUb+TnunaEH9QqglLsqkpuhYC0FMun9wi9MIVvIYvLpS5IAOB4Hcl+6j38ZQrlm6W0NyRfqI5QyFGS+uSe6A/+RmZGnspGiuouxAOYcevuK9RMMpXtet+V4rBnbF
 RVIGR89F
 h2BbKaCtA34TS+gNHDUHGtjeSvBb+B+VvB+G4/OYIiAu0slMkHmuzFS66CjsS9hsSu01wmqXm/MZ61cgnvh2PRia7vkPFdSRzdUSAS4PYN6HDV/Pwad/vg3XJG/dxPTlw6K98Rh0q6PNUQ/IBk4UmnRkkBaSu7Rh0c2XCiykA9f5fwtkwc5QLm2S+Y64x88zCKT+ixCw6wlT73WK1DbzTXyWMTHJHWbECG2Wb36ZVZ+KtQuuRxqW2L5o9wKXIbYAuwvIhdTCVdK+R/nmUG+8aD2bstjwDKa/WO/VGpHwVu8LGU6R8fDXrg3MVAqSDAuaIC5Wd0+Cj/WxtzjzDvebFuUoKFW8S578SztMRQWbVplF4pIld/urNkHhNykkDGpqxgZsLTc5RBnSejtk1diii91LHwGeJESP1Hy3goniqaNZNoWI195Y0ul9BhGSaXeiGA3P1yEwt39sQZrm5otBuHra7e2xd2aneXaMDZuWAa/LAoZll77tFb4Ng2a9D/hxRkiHHSwZbn6TvnTYLjWBKvPBZhEGeu82AL91J1y2C9RI9xThimrfJMh2z58q4lANgv3VR94CUU6jANCcQ4ovd48V3kQ9bjjhNlXOqF9xTssKxmaZZHxuSAukS01DTkHCqNjUm6PYtx+TaBdDL7sLcnk5jjVghL8mN7sS+0eqdgtUo3IG4I6+rgxKLo2IAzqRX62FkJ9lbLt9gGr63Dc8QHl6T8bbsHmgxvi2vaZEGKhLr5D+Iue3d95RGKA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 04:18:52 +0800 Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org> wrote:

> From: Kairui Song <kasong@tencent.com>
> 
> damon_pa_pageout() cleared PG_referenced directly, which under MGLRU
> corrupts the folio's refs count. That flag is now
> bit 0 of the count (LRU_REFS_FLAGS).
> 
> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.

Looks good to me, thank you!

> 
> Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Kairui Song <kasong@tencent.com>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

