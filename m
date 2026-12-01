Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47FDB606A334
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 07:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=WU404/7y
Received: by kanga.kvack.org (Postfix)
	id 54D646B05B7; Tue,  1 Dec 2026 02:14:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4FF026B05B8; Tue,  1 Dec 2026 02:14:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3CBE16B05B9; Tue,  1 Dec 2026 02:14:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 180A96B05B7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:14:09 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 06DBC1C4610
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:14:08 +0000 (UTC)
X-FDA: 85494550176.10.2FF9F4C
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	by imf15.hostedemail.com (Postfix) with ESMTP id 72D4FA0005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:14:04 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b="WU404/7y";
	spf=pass (imf15.hostedemail.com: domain of linmiaohe@huawei.com designates 113.46.200.217 as permitted sender) smtp.mailfrom=linmiaohe@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796109246;
	b=Hg7dOewQCVJDrAL/hZjcgEUzmR6RWgXj7XNrhNxu9PJAIfs9i8WccnW92uJ6sBkMn12seK
	EJHu7L7XCliTsxmQsCXdqvsGXy9vA24+srWWqHFqOSRSBvOtTf+gkBNasxszJ1/3bJ8ebt
	PoB8q7paC17vB7p9tttxv+WWdDcxcm8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796109246;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gJX8SBifUS8+FCjBzORiQsrS0DU/bEuloXYn8fkfMNg=;
	b=HjJ1qRf6RQFldH4I+gNDTiGkPi6E50lSjKn/ZmOpYJiu/t0/+hao1zcc6yC7SY4EEF1RNd
	5BvHh5F0YOnrKFv8xbyqTsGqIWAkCLAQtOBl+lYDwa+k4z8bLyyOMEpvrdcgX0HgRnil0C
	mFYk0IpUACTIDSfPjWUhHMLvdrp44wo=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b="WU404/7y";
	spf=pass (imf15.hostedemail.com: domain of linmiaohe@huawei.com designates 113.46.200.217 as permitted sender) smtp.mailfrom=linmiaohe@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=gJX8SBifUS8+FCjBzORiQsrS0DU/bEuloXYn8fkfMNg=;
	b=WU404/7yajPmnWiflFmIWuksTnODt4gCRaickXqCqttbp5P7qWt6SWHvzZc/d8iBJXxXXWTkG
	gtcF50IJzqFkbvE6BQl5hPcACzdFk/MIp5qS9bq4y76H9WSSJomwIZ+46h2jBWTGZsM9xmniAZK
	IDCeAljPcNStIiueVDg6shc=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jdsXk05Gtzcb03;
	Tue,  1 Dec 2026 15:12:38 +0800 (CST)
Received: from whupemk100004.china.huawei.com (unknown [7.152.185.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 566EA202E6;
	Tue,  1 Dec 2026 15:13:54 +0800 (CST)
Received: from [10.173.98.163] (10.173.98.163) by
 whupemk100004.china.huawei.com (7.152.185.74) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 15:13:52 +0800
Subject: Re: [PATCH 1/9] selftests/mm/memory-failure: check that fsync()
 reports hard-poisoned dirty page-cache
To: Kurt Lin <lylin1023@gmail.com>, Andrew Morton <akpm@linux-foundation.org>
CC: Naoya Horiguchi <nao.horiguchi@gmail.com>, David Hildenbrand
	<david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka
	<vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
	<mhocko@suse.com>, Shuah Khan <shuah@kernel.org>, Muhammad Usama Anjum
	<usama.anjum@arm.com>, Amir Goldstein <amir73il@gmail.com>,
	=?UTF-8?Q?Eugenio_P=c3=a9rez?= <eperezma@redhat.com>, German Maglione
	<gmaglione@redhat.com>, Miklos Szeredi <miklos@szeredi.hu>, Ryusuke Konishi
	<konishi.ryusuke@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>, Vivek
 Goyal <vgoyal@redhat.com>, <linux-mm@kvack.org>
References: <1c93b263b19d4465899bb81efd62bcb3.1@linux-foundation.org>
 <20261128183611.2993152-1-lylin1023@gmail.com>
From: Miaohe Lin <linmiaohe@huawei.com>
Message-ID: <947da726-5d54-4515-b894-f2d8feeef1a8@huawei.com>
Date: Tue, 1 Dec 2026 15:13:51 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.6.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261128183611.2993152-1-lylin1023@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk100004.china.huawei.com (7.152.185.74)
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 72D4FA0005
X-Stat-Signature: 14zrt67tkr15fypgumjez68o4qidz8ne
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796109244-408235
X-HE-Meta: U2FsdGVkX19V1m0ykCEspO92r4Emm+iTETpoEyHvMKQtjZs3R6ms9T2Yq7lye1+IYxZMSUOlb53tSwVs7E6cmyYl+wRrJp+dQLOq8EG4ZcaQi8O51P3HP/XBnCJXOde2nwCr53pXy7XfKv/qWVPpFTeh2EfDq02ag5f9xDFxtitbCizDutGM0hNawUmM/TzR78sZEk+eyH6HyaZNX7Z+0dGkClJSU3SdRv5skjYb2BZTFuYzy5qbpRQS+V6OqwPZVZxcYUEQpOvvVvYtS6pCgE4J/LtcdkArZIx9iC7NiwUnNQnRlk/ei0XkOHg0ZiI4BJN5wHVdCvOoD9RhJhvepdAJqufp/apYqJrO3Jgy5QrVWtl3gzEoeTiOBCKL32lsS8x2HoXf9sEWKrojZJfUKqIiT2Koz8/l7K0MqizMzuVkbKcPnlTrXLE2m9DTaEac4m1sbQspvQeytv+v72ejB6leXNuf2qrPPRkOKgjvGVvK662M3LO92zcZarFMDCA98XCbSvsYLOvc2lx0E3ld97esxbaMqCBK8RJo4R4KE0r+Mjt/kwNEsjD7iTc4qNVsyR2sQ1oPc3vrOhvkELdAZveMpqsbLrFkfNCMm8omdwbg2Npe0ZGesdlKlOa4E0KhuNaufiA3UzrzkSeRm+9qF0yp2DDKJHZRZ89pupjgYaj9JJHne9B24WD1bsitqXZUxpRLvBvSc9AhAjiL0VNwgEzSHSN6mw+NgTxWHJXskl5RNE4eovvsoAvBJb9Bf/zlHKq+M6ygmJnJJcr5kRiFpk77SUm9pI8wr6qPMzFtN594GSaFhn9e2Bsfjz+rgKgcPiy706Oq7oJE2TabG09cPbn7olyFSDyumWY4rW0yn7fq7ixIMv/xr+Z48i1Jqc9WA7tjKML1awpOXGXdCUYGwsMZFpzxui4hAj3eJOStGA1LPcjei/j/+MxGFfWuTZpdtT8Iq4xlI+m1M0vCR9U
 mLrlLSvM
 XcuJb7G36+EXg3pq8yTR98alPf61olCcGZEJ64JO3syahp8SvoWO7iz6zguhaRs6f/TIYk73xvw9+qG0DpG/cvptpNCERRHGFmZ0iKx1F2pW/tI+QB2W400R9NuaJ/bSSExCvQJ4vVTNSOVTNfJ+m1OEOAjNwgGH5/D4qzLxrhjxsoUmoEsjj/dzyLL7ouuYG8KtyciPgL4sYGJGNZOUiFx6OaLh3pVMXmZLgsUP1xUbezihkaGAuhbexkboFDQbjlejfnNu3rSzhjgLaPfYgAXWleYXUBqW0lpBF8cHbub7WmzbZUERZGuaBM7WS2cY7Y1PTe9wemClw2HdCjS4R6iFIXstIRQzp1XA3/jIsJ4uVOUII6b3TNimtPk3lgqfOiAnXjdYMZ5O5dKOjZTtptzgY2uTmwQ9478im8Z3Pd5gFoEi8lZBAHlOT+K1OSVmiujDD6aEnzcCnjR4ammZKdDQ0UphxLP03/16eWoOjHu6Icvuw7efjbO3Y6eDhb2EPBnvx/UE1frWxbop2P0P5dEA6jAzFj1axWsGDYP/ByE9gmcs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/29 2:36, Kurt Lin wrote:
> Sorry for the rathole, and thanks for following it all the way down.
> 
> On Fri, 27 Nov 2026 22:51:56 -0800, Andrew Morton wrote:
>> The FUSE server used for this test was a minimal server, not virtiofs.
> 
> I ran the whole series, as in mm-unstable c5941b1abeff, in a virtme-ng
> guest on an mm-new 87cdbd9bd631 kernel with hwpoison_inject loaded.
> memory-failure now passes 10 of 10 from virtiofs, where the hard
> dirty_pagecache case failed before, and still passes on ext4 (loop).
> 50 runs in a row on each were clean, and run_vmtests.sh -t
> memory-failure passes from the virtiofs directory.
> 
> Tested with the help of an AI coding assistant.
> 
> For the whole series:
> 
> Tested-by: Kurt Lin <lylin1023@gmail.com>
> .

Thanks both! The whole series looks good to me.

Acked-by: Miaohe Lin <linmiaohe@huawei.com>

Thanks.
.



