Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8C2C606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=rOig06eQ
Received: by kanga.kvack.org (Postfix)
	id 09E576B05BB; Mon, 14 Dec 2026 21:06:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 076C36B05BC; Mon, 14 Dec 2026 21:06:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED8B66B05BD; Mon, 14 Dec 2026 21:06:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 900856B05BB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:06:50 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8050440297
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:06:49 +0000 (UTC)
X-FDA: 85544578938.26.C5F26BF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id B1A86C000D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:06:47 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=rOig06eQ;
	dmarc=none;
	spf=pass (imf28.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797300408;
	b=wxR9dQJH/EZ8EA960Tr/fVa2vPxeo28FRQZb20z4cIQAxdHZkDrbTEusa6rVpWVtX2UTvV
	Obj/dpsYsxahr1T+CnaVmFJNI9ZTrLOrZMXxLpj0FOb0gYJ5DXdUIhR4JfWkw3430ePklM
	HBvFsqeTIvoZnM3hJ6rBHh/zXh9jt5Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797300408;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RfrNmtJDxeh4UW5cayVFrR/eITu0q/RfUhdRpAtdnis=;
	b=UCp8o+c1gQg5XkorCh8pzFb80NMRNuzDbt+S0pHvDyT2vps+SYUF+JIJUbIE35SOMDlLhy
	LAvLo9F6cIYWmBOTTEC85RMA43v/q7N93PVADCESDHC+b+na/UMghXVosurPfhjmNie1yB
	A8+264yx5V0mdtxDfNjVaBN412duP0U=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=rOig06eQ;
	dmarc=none;
	spf=pass (imf28.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ED79D432E6;
	Tue, 15 Dec 2026 02:06:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11CBC1F01564;
	Tue, 15 Dec 2026 02:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797300406;
	bh=RfrNmtJDxeh4UW5cayVFrR/eITu0q/RfUhdRpAtdnis=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=rOig06eQ3C/QuI0zQLxXcvvILdQqhu/N8OcZ3g9+cQpXeyPCBIY3gaNnoWRV7Pozj
	 hTDZFqGRz2oKIe6QLgkorSPKZk6yYd1Vu6KFIpRHjGPYsaTq+jZGVT9kagd95pG7kT
	 12AcR3RY1U092bG+NJ32YNLO/ryFupeb7RSqDBjk=
Date: Mon, 14 Dec 2026 18:06:44 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi
 <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, Pasha Tatashin
 <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>,
 Alexander Graf <graf@amazon.com>, David Hildenbrand <david@kernel.org>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, Xu Xin
 <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song
 <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng
 <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu
 <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost
 <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul
 Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li
 <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, Nhat Pham
 <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance
 Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, Kiryl
 Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo
 <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed
 <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan
 <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn
 <jannh@google.com>, Rik van Riel <riel@surriel.com>, Jason Gunthorpe
 <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, Roman
 Gushchin <roman@kernel.org>
Subject: Re: [PATCH v2 00/13] MAINTAINERS: remove inactive mm maintainers
 and reviewers
Message-Id: <20261214180644.183395f2b5f1bcaac5356e83@linux-foundation.org>
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: i816kp3nfbn6d5ar4eoih5sdjy4zcckz
X-Rspamd-Queue-Id: B1A86C000D
X-HE-Tag: 1797300407-424158
X-HE-Meta: U2FsdGVkX1/ENY0G6gS0DvK6QT8999vtrwRNeqXFZjRFbAuWmt4BwQJdCr+C7Fnd10PB1Lj5UBxdanKJF2/xnIVkU1CfiJACQUu329mCs+0T6sdHwYDe9zESD6F1oRrbour0NoMUxlduaSMcZkMnv9jWpDIO1QuE7fvDw1ZxUUrW+VMqd2PoHsh9fWWtLdpdR+9gpsV/5TJo9ou5+LkgGlNualLy8QEjK+kRs8kx7WrCxdSGNGNiMgCF5OnbHu5sxn0nxAYiFjjFO3FLdspuvWMcSi3R6hyMcrsM/f2AQBlVJzvTF+zQmIxOQmjaKhURi2krv7RjIImK7vH5DFl14kXwfDLoVdeSXOdAo3seStAvvRZ4paXTBYC8CvRK5GPLct9tg3lHov+2yE1qvcuqtysH926/Dr+lOP8fum7FhknbzgFh9tic22Up7VTQ0LkmAYhMVER6X+1xwEt8htlRm+58pDhEypZfq4sIZ4Bg8F809d4Zq8kl0vcE1LNkWtv0BN3YzxwotdDoMRrcIgPYVn9+BRYx0YR5Chv23xt9SoDu57H1T5xYphDD0DLk+UsXjnXiUZYVhtPlR4MkzTRuoshldj+VNNLiIKm+VsbTPnykL28VmHr+VNnrBqEkczxf1Hd8pzgQtI4Cq8XNff32/32yV2zDIHjsYwcNpqnbkj6zZb6/o1C6BivtYhQRQLbOktPEqkiv0WUNhnSPBvTtuZw+YPm7tuN+98Nbz2c1kOz0FbcHFn+ugixbNlcCSZjgA3qbHS/xDDDMP2s+aQDTQrvEO8yjbAb9FNER8U+LKugS4VVRoTgOtDAKBYy4BDcQzasbjvBqhG3g0sdVGIEwCUJcWb7Ngcc6yBswoKQri0qMEroAocuXvkzFwQIps6Utecbp9drTgWWv6+cGbuXZPlG3qRV96CVI0AZiOSc+54KS0TeZA2HE9XbHookxJu0RRVkg9XyjKLPp2m19xFr
 fWRG/+In
 vprkgRjm/KyQA8TWCGVPVP2vbrIpukuEQles0XrSep6z4spH+xg3avqif7Hl4XnG99mzCc72TfAd9AF0XDBJ9WaN7QFtZi6s+Hr9ioZgzS53OGK1k2L0EHSFdtb4SNcG+r2kY1f7NdKMgCj/ws3MH6lVtbYfCtuGS4JCJ95ZxdS7Og+/5v4sOly3NPrIA6wUB73jBOlXmoCRZHkK4VNA/Zrja2PdCO+0979SjugjqCCtfdkURYLXlhx3yshGrbyG3pDTyHAy5TcmQ+DiHebsPZr8nmh1MrvdprlGYbRiM4qkniHTT0KsVeJ+Qw0/vxdEDiEGJ1bPIs2VVVtkX9pJwdECof3MZUqWT9MmeequQKz1gXrTOmS9e68IZEMNqK5CCl5cbekFMujp77ri4zZ55UHlQke2fG4SM16R/dLJWwjNvoprLnaukIvxqrkXNZHn7HK6DAV70KnU9KvK6574ohTnb3Ei7+Zr+OGI6VyKbttKovcizMRDtJiv0VTfRDBI48pGAOxapA6RFmY916D/Nac3qMQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 10:13:08 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> mm has moved to a proactive model of maintainership, and as such,
> MAINTAINERS needs to reflect those who are actively engaged in
> maintainership and review upstream.
> 
> This series removes maintainers and reviewers from mm entries in which they
> have not been active over the past year.
> 
> Activity is measured as replies on linux-mm to other people's patches which
> touch the files listed in each entry, excluding replies to one's own work.
> 
> Everybody removed accounted for less than 0.5% of those replies, and only
> entries which saw at least 100 series were considered.
> 
> The misc section was excluded, as this is a catch-all for stuff that
> doesn't fit elsewhere.
> 
> Removals are per-entry, and a number of those removed remain active
> elsewhere in mm.
> 
> This is no comment whatsoever on anybody's past contributions - it is
> simply a bookkeeping exercise so the entries reflect those who are actively
> engaged in the community.

Thanks, I queued this for the upcoming merge window.



