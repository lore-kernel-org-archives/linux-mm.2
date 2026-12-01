Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A36C606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 21:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJmu7Bq0
Received: by kanga.kvack.org (Postfix)
	id 7955E6B0672; Tue,  1 Dec 2026 16:23:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 76F246B0677; Tue,  1 Dec 2026 16:23:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6848E6B0678; Tue,  1 Dec 2026 16:23:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 469546B0672
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:23:42 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C42DB120E40
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:23:41 +0000 (UTC)
X-FDA: 85496691042.08.E68A47F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 11CD140012
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:23:39 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KJmu7Bq0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796160220;
	b=0Lv1yvKCjrIbezSISbsVY9f7ltFJE2B6w39Clz9XUN3O8jCyC1Y62o0rJgw6rwMtyrEUVg
	YTy97x21zHTrYz9VlcyQOetOyaIbV4CUN14VbMEC12Jd0ZF3X5ZyA8QPYl3zcG2cjoovUN
	0+FxEM85LFYQsDrihjXbG2qTUDB3RLE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796160220;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=48/VY9L572+DLYlbaKtgm+O7/6KsjUmZEx4Ar6/wKMM=;
	b=2qEvUVqlEcpNL6wVtTiwAassj+AdTzzdi6sYTRLJgJdo6yotE7y/UddZChQ5M5rbdP+ukj
	VGiKex888Pqr0nUMG7NLGs9YGHoBw9o4txI/GSEefgj0eHSKAE6NIGpVQTe5Apl/UiMHLO
	ksI5eGVnt3EJe2BlNnnv9fAgokkiC6A=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KJmu7Bq0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 81D8F61B79;
	Tue,  1 Dec 2026 21:23:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 934AA1F00893;
	Tue,  1 Dec 2026 21:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796160219;
	bh=48/VY9L572+DLYlbaKtgm+O7/6KsjUmZEx4Ar6/wKMM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KJmu7Bq0BVPYoNjwAqv30Caxoj6XOqun98eFgL+oeToxdtpyV9y5VD8SZGorNBhyw
	 ZlqO5Df5GFo7t4k4LSBV5LLIX9z413neGTnLGOra8m5LMlZjRfpd2fjSnejUd/xdro
	 +MB52HozOiVnwLjJIDcc+ebmdU7EWcJwX/rn9NS6I/zUM14pj8wb1ueZlhR5W3Ze/3
	 g5qifAFnlglgLEyeyZAe03E/NDOs+PXRbEfITVQ+DHAtW3pd+sxSJmOp8QhOUw+/pf
	 B1h+cjjxe8RF97bLN96XzThuy12p+a8vHs0/V8/quX5IPzJfL+y11ghxLv7Oothmp8
	 sXM1AZrSTHjjg==
Date: Tue, 1 Dec 2026 21:23:37 +0000
From: Harry Yoo <harry@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
Message-ID: <aw8gcEHjaIDGtV3z@thinkstation>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
X-Stat-Signature: cisssrudh16hdo4i9cuemmc4xmf3o6pf
X-Rspamd-Queue-Id: 11CD140012
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796160219-187815
X-HE-Meta: U2FsdGVkX1/ZSxrguopf5j59G3d4xbjznx3z46kvBz1TYZ33+6mTBw4yqVvBZ92ar/jf2F6thN2n1EfgfyeSjMVj+NhX955sv4svef2o/BQ061ptVaUlbLf4U6lRnuTjlKTlm+kmJu7PhMvaEy5cWM0T45LxNZq/XtFkjSw9reXVzbC4qxjEYysnKS0YqdGGusugp5zWv/sveRl92t18alsL57QcpDY12Y0ikFCkn6rfOg2F31KE2JaWyQ5/goUxEHpY1q2qP1mFVLYtW6jbNhk9WRC9AfV39Ns8AwY4YXnX22zunS4OyfxqlZc6N5tJIVG44RgaVc+666pLQtyt25lzL6eDD+5i2u3qresFp3AoKEmpYY1oNNqkS+ouMbBtxO8aOk25TdZJjTi4zOEtu9VvXQWAFcqCZYAZQ5tvkhaWd5vipYFyi4bkMmuSQl/tCouV1sGS4dNNII5QbrebSY4eiW5DULJxGvoi/Ap2Tf4ftZI3lYcrP4pdPwLtC3dS3JOH+kwCWHwZLlgquOQ9aFDAPY/MYE0D9BMvuHh3CR5syk7s0FoArCbOHO2OSUXAZTPYkD/pfCpjiJ5u6+d4OVlEUTMbWyUZeK95qoVsCVnbM/zIaRCu3C0ar5XsqJ+xJY/i6j7oWcdF7DL+GCBp9CEr/T8lgi/JKGsG+lko8KD8vacif1EwTCTC5MERrgzCHAQ5eYY7b2jYOCGyGw+R504UNk4CC0yZA5y3lQianTRBboJdgKFMKBC4EvHTdhuTZHMUmVbQ8rLhwSrDaIeY8HTGBGDEaw1oMWXzuoQKCdEueeyrWZzmrdMBDgTQT+nWuCUJlLto9BrmbAIAh4ApWn7JKj0QllAyu+OjhHxeuhdTgrkVJCQfQmv7QOV6bRQrPV8Xf1f+DbM19txsOFDtIyeRjMfSg3DJbY0hIbEVlcKrAf2tModZrDhwfks4pucpNXJZQ/tTFoyBdoEOmE1
 rBBMTpiw
 qpRsOlyAUI3tMfhXAgSBroWdxKkgMulPUHv+P6FjRtJ7c4VxatCWCwDanyvs04yHa4JM8sAM/5CGxZkxuoTFw1hz0WIeYlMcTsiVaZt0gzM71eutSFKTsAMuVd4oIS20kb2Fc+Tx4cPyKn6QPE1LvnwG3sq1IrFAOyl3R5B7uXgV9ZY2ktVjbdzU5IYvDE43wTsgWCkkkqMWVYgtIEYdo7GJ60XWlmz+8HhSgU1QnljAcaWtAFCsPnvTBpoEv1HYnjOYYt9wXS1ymCkYZgdQjcQXPoIwmf+ooMpO4OM4/0JMkWL8t331dQTAlLxdOhpl+VEw61MszpwcNK5bOu7brorxlVrrUJV1llTn5hhEd+CmPLpJ+I2p9V3RpIt7SkWOyaJaaWvSbx1thyEVO3NF55GaCbzqeSkS2cyOFB+jGvPkfgnMPPg1TE/zQOOarE1pw5Soi271A3RJNhtDNWzcOJqFPXjTLXFKOgSJFjEMDBeYU+3BVbzWM8Rrie8rnYXvxjRMp9doLV05NRot9Y4J0+r7X3sPHcfWyhS9O0bLiPEj0LB0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

On Tue, Dec 01, 2026 at 06:58:52PM +0000, Lorenzo Stoakes (ARM) wrote:
> mm has moved to a proactive model of maintainership, and as such,
> MAINTAINERS needs to reflect those who are actively engaged in
> maintainership and review upstream.

I can see the motivation of this, some entries don't really make sense.

> Therefore, this series removes maintainers and reviewers from mm entries in
> which they are no longer active, based upon on-list activity over the past
> year.
> 
> Activity is measured as replies on linux-mm to other people's patches which
> touch the files listed in each entry.
> 
> Everybody removed accounted for less than 0.5% of the review in the entry
> over the past 6 months. Only entries which saw at least 100 series over the
> past year were considered.

But I do worry that we would lose critical knowledge and insight by
proactively dropping people who invented or reworked subsystems.

New maintainers often do not know exactly what previous challenges have
been tackled or why/how the subsystem was redesigned. Keeping the
previous or less active maintainers in Cc list for a while has some
value.

or am I worrying too much about it?

> Removals are per-entry, and a number of those removed remain active
> elsewhere in mm.
> 
> This is no comment whatsoever on anybody's past contributions - it is
> simply a bookkeeping exercise so the entries correctly reflect those who
> are actively engaged in the community.

-- 
Cheers,
Harry / Hyeonggon

