Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC194606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=av44znRT
Received: by kanga.kvack.org (Postfix)
	id 0ECF16B05B8; Tue, 15 Dec 2026 06:08:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0500F6B05B9; Tue, 15 Dec 2026 06:08:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DBC8F6B05BA; Tue, 15 Dec 2026 06:08:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B442A6B05B8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:08:14 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1E2D6140EDD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:08:14 +0000 (UTC)
X-FDA: 85545943308.21.4CF7299
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 74A58160009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:08:12 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=av44znRT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797332892;
	b=eB7IAFv2H1exPqDphYKtuA/SXn0ZkPMUdO3v2utCNjlkXwtMgzCaY7pPNScgNqa7jUKZZl
	U9hmDE9WeoBIpTS9DmaGHFOKkcrclSOuyi2IH4Z1dSa7O14xKK1ernHPaCF++JlUBP3kGJ
	vQz8XkROzhSAM9EQYxTPEgHNDep1RBI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797332892;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uOM2IJyIh85oqK/Ha43CriBkrcr5HqByjjnX1lfOUGA=;
	b=M/BTSbrtXzHUh6ge4p0aZgDdUOmEfuZNYIDW7pc5Jldn7uzsCgX2pYuD8gwiUZhq6U4H2u
	5rhvqAjPKKuR32ghvvZxzxTdf/vbrd8N/jFwMYrCBwlFwTWcRzEFq1zocapyr8zJ1f/t7b
	kqaY9Zr9aouSKV6EBYObOqowzIzbcFw=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=av44znRT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 827136147A;
	Tue, 15 Dec 2026 11:08:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30A581F00936;
	Tue, 15 Dec 2026 11:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332891;
	bh=uOM2IJyIh85oqK/Ha43CriBkrcr5HqByjjnX1lfOUGA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=av44znRTXQykJ7f9LB8BW4aZexWUcRSFj4i+Nnq+9Rznvc1DoYvc6AEkXe5OBRS1F
	 gKZ9zYeCq7Me0RxruR7yKhkPZv6GTQGuyMBdrOwO8aZ1aWE64sjqBaxk/Na+elGsVi
	 31r9AH8tH4LAVeJuTIU1B4DsVa87OpR5QAseTWCUNF5azww6AgowbDlpIOAA78gZh8
	 CfZKHf1bVmQK6UpOxj5oeo9xloP9zfgUrvL71ELChcAP/bXm/1k7z6Dw5+1Q0P/huU
	 h1DB95reZdEO7vbSQ5Ms6wsHPMzohSzhlyMP9uuUCRp180bwGGMsUXX6p+cqrgv+FM
	 4kkaJqtELTMAA==
Date: Tue, 15 Dec 2026 11:07:59 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin <linmiaohe@huawei.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, David Hildenbrand <david@kernel.org>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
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
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 09/13] MAINTAINERS: remove inactive zswap reviewer
Message-ID: <ayEdluY-Hbh3zUbd@gremlin>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
 <ayAC7-5MFPK4wEyk@cmpxchg.org>
 <ayAS-KtHz67wcL-3@gremlin>
 <7C282A0F-7BD3-48E8-B166-8554BFAE7FC7@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7C282A0F-7BD3-48E8-B166-8554BFAE7FC7@linux.dev>
X-Stat-Signature: uxjx9onkn7ayfg4r3td4dkfar64ngxq9
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 74A58160009
X-Rspamd-Server: rspam07
X-HE-Tag: 1797332892-850655
X-HE-Meta: U2FsdGVkX1/mUrc8HM2oOgbGvdHaaXWdPmhInIsupA8QmQh+/OJFc0tRDUjSJs5P2Jt7yYgyjf7P+rYciAlT/A9uiPXOVuUPbQyOH03ApGYTKjXBeYxKJTplwsptsoAkh3MgM2G2NDvLGKCb8U25VXM0L0vzp2xo1p/arAZfeh2Tl0b4FjfKssLagKP2Km6/Se+tVG0ntIWBs6JRlYYwAcsWrY2P71eHUKsvxSsaD7V72FCimK229lb0XoxeA1A8EievTff/js7Qv5tR7HPE7sr5OMdfdgxBStD6utzEsIabgdXHUuaRbZquIVkYOAC6gdxFvN7sJ3eUfxZNXD9bvbiHo6FNal2wo72y5ohBuOxkHPHijg39XRuQqIqHxMycvA3ucbIPHixsjBcVCpYk6Fm9mLn2OiUThhVwvoHnlUbw32KLMFC8eNeYTpL0qdKhIdffTIrki6VedluangMSoOeIu3HsV2b0Np2sYxx5QFkqjUWLUd6SPkyeFwhoFFb2t5ggxf4tWTQy8R0aInrncd6EScijxuv0at8y24UTHS53SVygHvmdx8V2DPZGGWIw+yEhM7/IN79t7IXYTj/YDXwN00kZtjWP6y6PWkaiHMJtt77KD5f3NvpYthZXxVkXiTu5vm4xbqh33TtYPj7Cwa/T3tha/TAf/DEQU5KhYcC0179sKZllAADdVnJh5E4C4k2oo73NJDNFRFBugSWcjTQ5WLmJDJL/YcKZP2s7aidWnsYHK5wFkZ8VRYgln0NolW+/XL3TH4K42eZmjUPpAvMpSa0bS0BJShFnMTvOe4oNAlBDz6NGhm6aDHWir0vaRuMHBp6j4eY31knZ8uE3fcSN0xAgRDiL9niSJqvRKVRgr8YrOFLLfZNOEme66LcYSQRHJZvlwIlxDDP3jrYgGvkXEwdWxTt4xmhtdX+RCsThAttGDzKmmDB68j0WqxGyAdrpV5Ux/N3ZRxttcmd
 4m7km3KB
 HbLEukBDsj282YzAA0DVwwioAe+CrmuGAqQfyHaWPccfHBjjdpnbYrrs6xCt3r9R/uYa4p6toFS1ZBndOIC5hXJ5gGoBtxa0zSK1cnilUR1Ev8MPiWqz7gUVNb+hd7E8EnU3jzh34RrCswd1s6Vsg1LKzSuAFDvf0lVqihJIXsmJl5cyYI6H+0vB1qGTQu5MYih/f64W5lkRkMdv1Kwax98Z+ecX7WVRI3QR1GYTdsyjAQlnm+IrSPdQpfqlW4IEV7fB+zavtRT0jmKfKOzOuVOrAXTUVoTp4SDfbbabtYC2TQetetvfrapVSIJdKlpXOkSDrXa3KYN7WwewgYMXUgyHC5c0Dnahq5avC3KsgvugJxLLH0YISB7DdkCdmsQQ1cce6IcIL67GSUEF10Ds+ONAkDkRBA7r/koh2UdvpGoMx5OLH8yANh39ddKfbFBdUYmYUeF0J/RoiOFp32Nl9WUcxRQ1qjk1mwDxZQdC8zDDf5LH51Pj063QA7DaJoMpv45mdcd2HP+kUqp/lSJ+CE6WxW5KaK1qUbvDkkSvCFWUA88gsOVABsuxuLsmERo6jtfkd+6jO70NQDrXz7ZolK6/6fMS5tpHpr3si
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 03:36:37PM +0800, Chengming Zhou wrote:
> > On Dec 15, 2026, at 00:07, Lorenzo Stoakes (ARM) <ljs@kernel.org> wrote:
> > Chengming - do you feel you're likely to have more bandwidth for zswap moving
> > forwards? Do you feel this patch makes sense?
>
> Hi all,
>
> Thanks for the cleanup. I agree with removing my zswap reviewer entry from MAINTAINERS.
>
> My work has shifted to other priorities, and I no longer have the time to review zswap patches.
> I’m so sorry I haven’t kept up with the mailing list for so long and didn’t let you know sooner.
>
> Thanks to everyone in the zswap community for your support. I’ve really enjoyed working with you.
>

Thanks Chengming for your gracious response, and thank you for all your work on
zswap - it's much appreciated!

Priorities naturally shift, so absolutely no need to be sorry! I have had to
remove myself from multiple entries as a result of exactly the same thing.

--
Cheers, Lorenzo

