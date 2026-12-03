Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA524606A691
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=QgZv77Pl
Received: by kanga.kvack.org (Postfix)
	id CF34B6B05B9; Wed,  2 Dec 2026 20:16:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA2CA6B05BA; Wed,  2 Dec 2026 20:16:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE04E6B05BB; Wed,  2 Dec 2026 20:16:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9AF0A6B05B9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:16:36 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8FFBAA7FE5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:16:34 +0000 (UTC)
X-FDA: 85500906708.08.DED4128
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	by imf01.hostedemail.com (Postfix) with ESMTP id E31FA4000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:16:31 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=QgZv77Pl;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf01.hostedemail.com: domain of tujinjiang@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=tujinjiang@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796260592;
	b=aBmSbsjueL8OCgKnpcJTwqxIPliGawQyk9rXaashv67rUimOH/sZQAtFX/HDjplBVgeiVm
	q4QM3IQVNg7INY+OWwKOhsT/6ofq218+9BSQvyy+GXE2uygy8tQgWWIWw1idunCGBtv7fL
	UNHuK6Y2D5qRwV5nEoNCjZF9iR3KFYc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260592;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BHx+F2WZ2EKlza8A9HPuoZ7GzFV/mH9vH5Eh3CL3aD4=;
	b=08wawvmgAc+ZnZAOKNjoApXQt717+Lxu/oue3rF1MszuNefU630rnD1wya03gUYLCV8Bvm
	rSkfE+QVRsY5dQ5Wb1Ju7CtwMTMM49FkvPjEiBXl6yfQY/25Bsf7uEwrnsJRZ4HefgUv70
	TpXdxgCNtTJEq8vGAWYN+WHj4GBInCs=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=QgZv77Pl;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf01.hostedemail.com: domain of tujinjiang@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=tujinjiang@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=BHx+F2WZ2EKlza8A9HPuoZ7GzFV/mH9vH5Eh3CL3aD4=;
	b=QgZv77Plkvnk2K3TH2buzUTOdHn+43uD+Wzk10cWtFgEza59BGaXXu4fOSLSCFm4lOQlF+MuE
	pRTY5d6dOi24iKH+86RmeI5ikGxfFmS3YzcZWWAUyychq9L6fkmk4TpuuMDvZq+MSiCegO0HvJ6
	nYxzZVtTFyfXcYqjpt58FIM=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jfxWW5yCpz1T4my;
	Thu,  3 Dec 2026 09:15:19 +0800 (CST)
Received: from kwepemr500001.china.huawei.com (unknown [7.202.194.229])
	by mail.maildlp.com (Postfix) with ESMTPS id 8288440561;
	Thu,  3 Dec 2026 09:16:20 +0800 (CST)
Received: from [10.174.177.174] (10.174.177.174) by
 kwepemr500001.china.huawei.com (7.202.194.229) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Thu, 3 Dec 2026 09:16:19 +0800
Message-ID: <98a3a40f-6ba1-4990-8695-63440f8ac8d3@huawei.com>
Date: Thu, 3 Dec 2026 09:16:18 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] arm64: Add PUD THP support for DAX and pfnmap
To: Abhishek Shinde <abhshinde@nvidia.com>
CC: <akpm@linux-foundation.org>, <catalin.marinas@arm.com>,
	<dave.jiang@intel.com>, <david@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mm@kvack.org>,
	<ljs@kernel.org>, <mark.rutland@arm.com>, <peterx@redhat.com>,
	<ryan.roberts@arm.com>, <sunnanyong@huawei.com>,
	<wangkefeng.wang@huawei.com>, <will@kernel.org>
References: <20261117020237.4037980-1-tujinjiang@huawei.com>
 <20261202122347.1402285-1-abhshinde@nvidia.com>
From: Jinjiang Tu <tujinjiang@huawei.com>
In-Reply-To: <20261202122347.1402285-1-abhshinde@nvidia.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemr500001.china.huawei.com (7.202.194.229)
X-Stat-Signature: abhr364uw6mirya7k5rc8act6foqi71i
X-Rspamd-Queue-Id: E31FA4000E
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796260591-411048
X-HE-Meta: U2FsdGVkX19QNVJ0nFy4gDCWma39c0At1ejMXaJw9sbfha4u5d/SCzF5++MoEP56RQGSDQS1hqxAVIuwwxHi2WAQPJkqSLQ75aVtOmALrc3cGbv638/E2/iCXDdgkRtX4PtHtbkKZKOXNAV6mAdzRDfzzo9P4jQWVHjm/vU4D1JF80ivvq9aDvXBhGZnVOFLQj1bAZCeVkwadw2EYtgZarQWl3BIcBW5xf6JEQ7tHwbdBso47846DjX2qhWfyD8Z3+6fT1WZhRCps5CGAr2zIJ7S2ntM7luS4BuRaMYF/66ZlP/A1fU9+VStrD50Vf7v/8uu4grkh/F45pYKqGHfxVzKUWjuxEPzcP9iMYoXnf8YjTTeCo6lBjmpIDs5yKpLGdHEe9mLoTODFCVxUl4R3gWc0Cx0GHb/IfwN1qtFscSH1Svv1CB0KE6e1TLVPcjjFKtZ3WZzIEGXKLQyATsSzXhuzhJpn6b8zzdy/fyQJuchIrYo+IZ5L0dQz6S5qHFGbLRNem7sBTemtRfwHmyx37504iAfGG5eWDK5BEjNecaRyevOEi8BWSrzWlxqHdhSOTw2StNA8FqdxQDbkvq9khkJIK0Ki+25dJ5Kh3jNqLO6XRyOXiDmAbq0hMKLkBVB1uSZSLhZj4teSONujIj9TK+87IUhxq3lmk/yIWuEYY4xNWC/tenBEjIhIp0EoNyh64ixm7TTREn7hWevKqnHjrKXH8ejXGfhgaHDiFhufMJ2lTOc45kjIFeJ9RLh/5jDNQFQahd5NRAKgYXooZwNzNTN785URQqL924My+4eWik2jS1zG27HIAF13AM2XbgJEBx8PcFN9gULn0GecnAXPxpXZG9HIfGGhvUn4VwL8IM7jVBzTMtYBrhPwPIxAAN9EdUJV623PWNEnEm4iSZOLvsAmNQR2MRTLI4mQhjwIUPZrPVVaTvMGLUe5/LuJwBeNHKj+ltus0gq7GYhqc+
 HI31jpUm
 8xjImvOzDgX+BEbyLNERjPicdEuYYYtRmaA0m+OLk7sho8/upM3bx6tEPOSqEnvIRxN10y4sqaWQWO8JI7BXD+5vMAO2Za6LIekYemx1vz+48Unw+0lUdzeB4PYs3Fr4F17JAKcPdjpjMYZZTrmiWno3xkg6buohS0k5gkstIGioTteNWg2cZNIrBBSIVv74zvuMHtZ4acz3HzFQIX/753awCSd1/mqRI8RwBYjhDm9WzwPilF97uoKiG4zxbxDczrVi9/lngmiHONqbsYN4S1sSEY/b5LJ9OQF5MbxmURHme9gwQ534DEcMzGcJ5sj/gZbPUg3XRDVWK/AnHi7NEa42O+n1cHlD/r3UMLHipPJAWgVe6FOqwr/j4/xl9hpoiSthTn6M/r8JZ21/EjV2ZgQdHJYfm9OZ9YupNfo8kIL99+lxw9EUTfMT+jcJ5pdqMgG0QM0u40sMD83opO9MXxziMklA+Efs0l0XnFAFlc1+nkslsG0ZDfrgYUe2FENBszrdYFWaz5w2EbuZji5eIh1QM0jfCSQaA2ilp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 2026/12/2 20:23, Abhishek Shinde 写道:
> Tested by applying the series on v7.4-rc2 with 4K pages, doing VFIO
> passthrough of NVIDIA GPUs with nvgrace-gpu-vfio-pci on GB200.
>
> Tested-by: Abhishek Shinde <abhshinde@nvidia.com>

Thanks for your test.


