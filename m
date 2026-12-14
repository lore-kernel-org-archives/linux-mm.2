Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5AC5B606A682
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 17:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oJSYaxXS
Received: by kanga.kvack.org (Postfix)
	id 80F7D6B05B7; Mon, 14 Dec 2026 12:02:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C0526B05B8; Mon, 14 Dec 2026 12:02:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AEE56B05B9; Mon, 14 Dec 2026 12:02:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 459456B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:02:01 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C80171A0355
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:02:00 +0000 (UTC)
X-FDA: 85543206000.13.AC7C463
Received: from mta0.migadu.com (out-226.mta0.migadu.com [91.218.175.226])
	by imf24.hostedemail.com (Postfix) with ESMTP id 7F661180027
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:01:58 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=oJSYaxXS;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.226 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797267719;
	b=8jFy10qJKb2fFDYtChWxs+IWOeVAlu6Ss6pnbLhJxzgfMYx0r9AesTY9fHRS4PGeAHW5lH
	Fwxr4KeAWmrpHYJ5mXVKFIqV/LrjrCAk7qFbib321vil1FCuPeITa3nELINox3ycLaom8Z
	7Tp405PLlmUyJTnFdRHXMiN8hcAqQV8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797267719;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DqrYWDzs0vO7CvTnLWnGBSA8jZnMYNtytZASKBv/Cj0=;
	b=EN1lIUjTBnF49KZ2nJo6yagnpEtj5DPI1QVcCLQbipQgjfgT+yVicvc8yeVo2AkGINqfaM
	KnQrADnvXbIkgpaf6EftY/gUBcQFfwpokAd8OPe/rpOhVIRijXfMGS3VycQsb6hR1jfB+4
	ofEC48rH8H3dm+w7LDmZKmDieJp4IqE=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=oJSYaxXS;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.226 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=KwwkSDzj7FZOA8IGWebk63tVKAWquIkH0Q8OCn+e7no=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267716; v=1; x=1797872516;
 b=oJSYaxXSOYBozA8EnA2qC3ElBlBYL+uhiUaey9vSPLf10pkTU5WSjnXWXhOcoPQ+yJcfLKSw
 NCILHNrgl09sK262qRrSamBdRXxdUnH76Y7kAZmM5Qo8m6tTyrbhr8douUuWl3Zf0NnACikoYHZ
 wR/JSgwojPnUyHoNW2ECfZqg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id c785cf925e10256c;
	Mon, 14 Dec 2026 17:01:56 +0000
X-Mizu-Trace-ID: c785cf925e10256c
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 09:01:54 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 12/13] MAINTAINERS: remove inactive VMA reviewers
Message-ID: <ayAg7Fmd5xKCnD6_@linux.dev>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-12-01225afefe67@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-12-01225afefe67@kernel.org>
X-Stat-Signature: 1qqt5jtsuupyfqztzakmeo9ha5u19zrp
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7F661180027
X-Rspamd-Server: rspam07
X-HE-Tag: 1797267718-876061
X-HE-Meta: U2FsdGVkX1+VyDOeliknjskm2rcG/vHUU130O8Ao0cxLIpRwzHMDEKf8T+X4kp96pnNsXOuvjKhq90Ynrw/k0Z1qYyXe0OwRq6/mksM22tm1zOQTBExZ2bVCqdCMXsbjnoOsjeba3ZLLWFhGQaVOzpjzqbkw9A83rGrHAC8BUIVjJFfrc2BM58699dq7nh0+BY/z+r6nMyDOVoa+HWIEdtii/xy3dMp1iF6EecVtAcPM6D8ofWSJuB58O89LZ1DnPQLN4h3qmuPbYr7A4O2+C/BfNAh/LY19bOvrnWK+GHFNwBF/ONRX7n+iSNz2AktBjpEsWHxkp7tkUnPaNw1DLXIhvOYDquWJZO5eUV1jHu9EYzGJnlj18SWalQpptyHfS0BDgoqSKnea/1ZPDNRoItXeKZIhIP6DABruKJML+StfdIuyXbKMidtwgI+iDrVHp2n2nBtkEYfd/bbo2rkiDK1X97K0isN460EA4IVA1Zbob7eeNVkQG2s7zBvIfF9b8UCyAmLQ9OHt0DFvmUKcXEQAf1oRxlBQXymSuTEd1BnCpbTvI9JJaN5E/FXM+A4cgHe8xdAcR7uBBSnQeXODp/VGPHu4MgoEAN+D8WDruP0JZudE4ZYNbRXV4PiXnBwksk4ttLV00OyEzmSrKq4l57ktsbmnLBm2sDSVD2yfvXG/cVDIKjXliSLIK40SK1lBWpCsUcyllff3TGS7ylEcz+HePBhkmeDEUxFwgn5a+zNAb40PWHzdMRYd5ZowYK/QetyP4bTTvrBGgCFls9gVnAyrFaO5U1dLdwmDZCISM0JV8BELtS4bqtR1ztAh50dcMcaFCoaR20tUTIQcAsNofFU/hVivxChYd3EyBR+qI3ATMujGEWhWMBg5QbRMrOqY8gzWouhxHNMUXnLvVcB0XyRrq0t8MdFmFfZSi7v1sGAsDsUWY4Rzck1cAtO+yfauhKFsm4SYAp4tiucmVEV
 AQnAxXgT
 wz4s6Ep4QHkKk5HQpa3QmH3mA5pxQmyewIKZSV696N8az4dgJq+8KNQfTZFtnaY3APoTIzgyUFA5cMtolsbpx+q/TbyCEZXrcC7r4fGAO9hYMzkmBRpO9nhkBbqzQba/yVjqLCRxwfLPfmAei5xa0N7lhFtol5kXaGONgUNqq5PNQK5mVwpbzrhhp62sE3rIkXUyPMiSMnEaXT3cyMHXTWaGM0nyYEP8qXazeiXPS5k1poLbFS4AkCBVaZKEz1VQO5UM43zAgHqXVXVTropdTi9HONF3JHZQaHGX0R4HD18Y4z8rWRnMmQ5dn0+0ERJd0WaROaz9KhGNikR+Ch+k3cwsAfwymN8X3pEkGeBI/Elx6/2vbsWpBDxRXcH3eN1ucZsp5dAqcBYuCqCgQ3QXMZRN3/MxMIgrnZ+8o5d6kJBkpj8krTBB+217p6b68Eb5MFwxvqFIk4HIHJmgO+cz5AaTI1obHI92hYibj857yb9Tri4wDnB5jBm4LP/Bj+cBakE6plywE4o37RKDtuXa38+/iYmsseGvLz6tvuAtOXohfVc7zRnbKW0D+v5HU8CPG8Kku3zVFL0+gBSE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:13:20AM +0000, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 526 series touched the VMA entry, drawing 2,558
> replies.
> 
> Shakeel Butt - 12 replies.
> Jann Horn - 10 replies.
> 
> Remove both as reviewers.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>

