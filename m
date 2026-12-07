Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55C82606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SDZxIoqT
Received: by kanga.kvack.org (Postfix)
	id 676846B05B1; Mon,  7 Dec 2026 14:53:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 64D836B05B4; Mon,  7 Dec 2026 14:53:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58A906B05B5; Mon,  7 Dec 2026 14:53:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 35B026B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:53:21 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E345FA8476
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:53:19 +0000 (UTC)
X-FDA: 85518236118.23.0B3A7AE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 443BDC0005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:53:18 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SDZxIoqT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796673198;
	b=u+OCpeeNy++65F9vpSJD6AABT0HZZp8gzDPNFkdtw7suWSAPV2SB++aYpd4QfACUr69RK/
	i7KtNRmvLIPnRafrKmqpx3E1SwS1cp1XnHP3/hra0tzNUopdSbAMmm6pWGfLdOijaG/tZ0
	Kx9muNx5/lPFbLp9h9E4JN1J8RcPPUU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796673198;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uDHITpsqbYV/mCtzEA4STvRI1vMcc/s8me9WRme8OFc=;
	b=zS1SZ8T3dnsvhDTMee+2q/ZdvWh9u62PwzAiUoks/tYO7aBSMhTLxH+q4Y8pNU1BcyTPhx
	/Kr6DYpveKB/b93alvVd8ab2TkUOJhkuNgteCKHBXASrY/+mUlpyTN7TVr55EKBbIqVAry
	cylyRdjHG7y/bHzGELn8vDibmG+Fp1c=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SDZxIoqT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 623FB433FB;
	Mon,  7 Dec 2026 19:53:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C9781F00A17;
	Mon,  7 Dec 2026 19:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673197;
	bh=uDHITpsqbYV/mCtzEA4STvRI1vMcc/s8me9WRme8OFc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SDZxIoqTj45YINVW0arTRgISk/gxJm8aOF5FhIzCHRA8g8js6CMhLPPrXARR0VJ5F
	 CxtBYSG/x46XpVjYjLdLOvvko/OnnYbT0e2qsqfELoVQ6OXUBRsT06bKl4GcR7346H
	 SrI+3/ZYGBRheUJ+jzAr77deAYo0c9AyVh+se8JwUhVhgGKe+j22MUifX9SWsJvP84
	 RNEQ9QPys4infGj34DlxjGDTJMAgmsJRz41uOedugq0OXrqngJRHgcAiS9DPiHfXUp
	 z+J0QCm97hpL6QIEkB47YDXZS6DCldnzZd5qdDuOHCkrtvIFLdkCSvcqwpXSN9fVhb
	 cO7oN05pa01vA==
Date: Mon, 7 Dec 2026 19:53:05 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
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
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Message-ID: <axcDUOjhaLGK3-0c@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axHNXbFRzigP0e5I@linux.dev>
X-Stat-Signature: oznr5yiuybu6rdngz6tx4qbktr3nmqk5
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 443BDC0005
X-HE-Tag: 1796673198-477940
X-HE-Meta: U2FsdGVkX1+nKfXbU9098N8Yk6HaqVEvsQR3VMn8mtIFq6oUG4c4elw2nc1ODTooK2RqZUas2R44WGm8552OXEwN0lrnHcI7L9pmmYPP9VvufZZojU+oD13WMkBM810Zsprzz7uEDeXzokSVi+7Ogl6WzhNVW/q+nywW2LYWCMIi/oUX4jkmsHBGbADH8bfYvBokMaOWaclrRYYZsKhgJmvfas282Ar8E6HxCM9AaweUK+U+1fzClnqw3Bej8kIeCJhgjg1vKMvmpk76cRrM4zvaSJSFv2tLqM9IxuY0z0fbv071ZxGhQw+k6VIyX8fl3KFwvpIJ/RuZ78PyOzu0DNOL6oc88qqH3yGpTjT6YJVzh50uAda99K2NGeqGHpY+JYaX71rVxqsnKzIErgftDQSk/1gjabLFQqFdGMTlWMwOJwiZB4JOCm2eG/QLtrv9VFBsyrQ4wiIAhM0VVMiiVMMV71gCCOVTwHywj5TR/Ql1OZE9VsqBJtFcrtW0NezD39L4QWNEIJqfzysJw565Rk+QtqWe5icQD7dACMyvxrUwsBt+4Yg/ho0IMwyoRgIo//67uxRIaACKNZpw0l8oRGdSpJAbmW7VaWTrb2h/JP3+59oXrJD1ehItiS6xn/8hyRwRBdsbGVZGfCCOPsQVcSoATgHSyAksEjoalTxCAjhtuZalKC162UgF4U2GqFXiHwqKOvAE80tUrZueOYAJB2Cf4IHK7d+3U2sqJA7TNGBd/5e4fT2V/uMPqUtQudX9hs4MBsBaOSvMLg2j67NbGOk6fsgGjuG7lBktwy2UpePf01rfnrwXWrJ+mD250QBWnuuR/kkdMxbWnXKn+0lLPBD4mcjthIWYNdRGstCz5w9KEN2p9pEj3JKgEo+PQnOZrWmq3vsHTGIjGTSR1klUHpg6QCQtI7a4+umnUEZSjZmMKMSmomeHQkT58V/zK1b7GGjcTNZQWndkPOl7o1p
 5KJBbM6x
 xfEKmUKKybF0CnZmz/sG+Eg5sgoVqBhAiYIpNa/DIGbWv/LjRPvxUiOxesIy7w3ZiwmgADsqEPO/WJsmqdopUATKQ2/z5psVQZiCjz+YAW1s7L+Zb9UUf271qd3OkynaDYYv1g1n+KqEEsYEKxqoxQ5fEsmFQVX3X4TvugMF2TSuzs2q4hpcTZCE0RSLPyNNWLLpuZgINoNOo9xcktUmiezR92WndspO6FUonhyOEBDODeOr5MqtZtHTEH0ejRAI9pyAIufR13gFZAwTToYCE6VtllQAAKQLylm7mGssUx5pECC1SipGxL6ED8E40iGsFJbQUHyglu0K29+rFhvEIVgZpH9IXlsUPii8HIwUFo/57AtWmfnRhBCfmx/IGxxMB9s7GPku27I4r2Bgt2dZWCvIAoigDw18uX31DPbm4+7Vt+tWJBIkEIjdaSiWFlLX9EUDQe7ECv5zoq9qE9D7FJFKEc/ZIhExy8YjA7SAQGVorczPRd4QAka+qaiozowk09SUlR8EtYVTUscb3aernxWai+gkFh0Ua+RinMSfdRZ5bR+XOcy5gdDA2c+tc9Snduvb6qtbtIhhbsAE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 12:14:12PM -0800, Shakeel Butt wrote:
> Please drop this patch as Roman will continue to help in maintaining memcg.

Hi Shakeel, sorry for taking so long to get back to you on this.

As per other responses, this is really only about bandwidth.

16 responses over the year and 4 over the past 6 months, for a component
this busy, suggests the bandwidth isn't there at the moment.

As David said ([0]) there's no shame whatsoever in this, we're just trying
to ensure MAINTAINERS reflects those with the time available to do the
work:

	"A maintainer that is unable to keep up with the responsibilities, for whatever
	reason, is in fact no longer maintaining that code.

	...

	It happens to the best of us and there is nothing shameful about that.

	But that person will be listed in the file and contributors will have the
	expectation that people listed as M will actually take ownership of their entry
	for code submissions, reported fixes, high level guidance, conflict resolution,
	community work ...

	This gets even more important as we delegate more responsibility to MM component
	maintainers."

So I think it's a question of whether this is likely to change - Roman, do
you expect to have more bandwidth for memcg maintainership moving forwards?
If not, would an R: entry be a better reflection of things?

Thanks, Lorenzo

[0]: https://lore.kernel.org/all/2c8b1e97-8b22-458a-a84b-2e7e012bac03@kernel.org/

