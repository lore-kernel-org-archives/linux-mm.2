Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5243C606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 10:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=BAMAT5Gy
Received: by kanga.kvack.org (Postfix)
	id B27DA6B05B4; Fri, 18 Dec 2026 05:08:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFEB56B05B5; Fri, 18 Dec 2026 05:08:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A14516B05B7; Fri, 18 Dec 2026 05:08:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7B0196B05B4
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:08:40 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 41307806C1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:08:39 +0000 (UTC)
X-FDA: 85556679558.09.7BAF370
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	by imf29.hostedemail.com (Postfix) with ESMTP id 7A986120005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:08:36 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=BAMAT5Gy;
	spf=pass (imf29.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.25 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797588517;
	b=eGA1MoV14r4Y8He5/Rv2shyEJiPH166raJzA2kwE87nrR73PpmaT7/gq7z4fx0ZQerYs/A
	1WfDpWwrpXdnlClc9C+nFcv5PV7gbxahVLnpiURol3eh0KPXPm/kD/cFoDJ4qayxAZJdVY
	WOGc23OCqmbkhV8PvMVl4z7LLVfHjKc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797588517;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w74MXsH2cTWfJv7Su2nrVwTeOgyEAMcbXL7ijV832qU=;
	b=7Nj0juP9XZ6T3kUHROWsX571MU4NUWaQrFeApBzfUGokyas93DpmTOtubv4q3MiLqC9Z7X
	ZOrvBWcklLsY4nWUFhCq1oDu28xEzLE/s3bfRAN+Bk9dIMvjZkup4WuCsrVAyZMqZJT2oi
	vy1Hn1wB2JkIGroi8UVv5zqUWBBF+38=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=BAMAT5Gy;
	spf=pass (imf29.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.25 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261218100833epoutp0248a05038c3d9253ec0051bb18c63c4c3~yUTqMhvjq0273102731epoutp025
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:08:33 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261218100833epoutp0248a05038c3d9253ec0051bb18c63c4c3~yUTqMhvjq0273102731epoutp025
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797588513;
	bh=w74MXsH2cTWfJv7Su2nrVwTeOgyEAMcbXL7ijV832qU=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=BAMAT5GyTnzvwdP2CzwlATavbxosSvz1Lr1p2kqyOe/WGW+12DBh7NlUbmxYzXk7e
	 1jCDutDtpEhkEYdE/jnNmL5s8CUHxWVhe5IMeNK9LByFUq5nIdCtN75uunWHAw7dEO
	 bqNiNPmbJ7+Xu6GTDeGf+I9XIVeeXFtxySBFM7AM=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261218100832epcas5p31949491203a64d5fd23ebe2194701e59~yUTpin0PC3162731627epcas5p37;
	Fri, 18 Dec 2026 10:08:32 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.90]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jrNdq3qr4z6B9mF; Fri, 18 Dec
	2026 10:08:31 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261218093249epcas5p48513c663bb94ff368aff866954460e7e~yT0eLocXR2279222792epcas5p4M;
	Fri, 18 Dec 2026 09:32:49 +0000 (GMT)
Received: from [107.122.10.65] (unknown [107.122.10.65]) by
	epsmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261218093248epsmtip21a5f210d7a1c3eaf8c02687f76fb2c2a~yT0cuVjf81895418954epsmtip2C;
	Fri, 18 Dec 2026 09:32:48 +0000 (GMT)
Message-ID: <53a4eea2-4260-4c6b-b43f-a966f531438b@samsung.com>
Date: Fri, 18 Dec 2026 15:02:47 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 00/14] cxl: Add support for credit-controlled CRAM
 (a poison-proof thin-provisioned CXL compressed memory)
To: "David Hildenbrand (Arm)" <david@kernel.org>, linux-cxl@vger.kernel.org,
	linux-mm@kvack.org, gourry@gourry.net, jic23@kernel.org, dave@stgolabs.net,
	ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Vikash Kumar <vikash.k5@samsung.com>
Content-Language: en-US
From: Arun George/Arun George <arun.george@samsung.com>
In-Reply-To: <c105b76f-50f9-4820-a40e-6e868f07c30a@kernel.org>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261218093249epcas5p48513c663bb94ff368aff866954460e7e
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100644epcas5p49f8e333e0c63471c9a221ef170536290
References: <CGME20261217100644epcas5p49f8e333e0c63471c9a221ef170536290@epcas5p4.samsung.com>
	<20261217175353.3734845-1-arun.george@samsung.com>
	<c105b76f-50f9-4820-a40e-6e868f07c30a@kernel.org>
X-Stat-Signature: ipr46ab7p37w7zh37wqgnb1xip7xd6wc
X-Rspam-User:
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7A986120005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797588516-749295
X-HE-Meta: U2FsdGVkX1+Os2cWZt+G9NIIr95ygXE+gEiuEfgzQ4zeGlaHDboEADcmYHuxSBZS7a2bcql95NQkdTOFQjeBnF8d8walwBHA042ohhPGmSm5okTDpg1b5fV/IpYBQ6D6BfWEk/jKuUBixzo94FoMoV1cnh9wpGmBc8duqlUPyeWiSkL4otGmTwH6yGACO9m0GoLCOm9XByz4be3S6AFrVaTReySgSv57NxueN+EoyEBemW8c5g3vZakaCeZn6roNNHipelwEnYaAaVKwvHqKFIbszRQnWICejw6U/TmhlJk2g1TInGu1XSCRWmii4WLbHJ/8N43We+jL8lAU2vdhHk+y1JT2xdEX3QQSxVcX5eNoz5UhsE48ryja7+J7PE5W0Pl9ywwpmgo9252xjmq8LW+QPZZE00E2G/adYVy5lc1NA7c3CIaxX+l+SpEfcm3SnkNHKTZIVFX6L8I1lW9aE/HbAQLYCa+OM3tLDIzd2gRaZc2MIhfQa8nMGK8cGyELRZv+NlkDPMQVTkbcfNZNqyS46Z802xvObSL+6/QRNPymZrtAXPAatM8GIAm2bB7l+vZGUlcMj9IP3K5zunX6+gR0c/8ns/J+NfR8Bp0LNrHDqhx8EYhQLVGiUKKEu57TB7pPQpTAxxHkAu9KGNen7mviPMcMTJ7EHrvs6G0yZIFBz49o1oATnbarYiOBrcezADIyhd1MxHzgkuvSEUPCAY8P6i4EhTpLeFm6nHWkF3LTtpeTcOs+IS2w/qbQ9DukFBLGWgfOcQaG2R8Xx1faxyDOZiuccNpTEdwU7LiG/GLto/fi9ac9We2PIhQ4TzWRkwL5mkiWMKF3eFmKWQWemkKIytc4I5d+Qz6y2eWUc7dkI/qXZuuPkZn8TNg2MRr+8URi81X87ctHcpf3+uvKtcyn5lBbW93qbrY4JsBKGY3SS3OxbSNQ6jw/yYnlQwRQ+M3iXIAFwdhJKWIqjOb
 ZUEwzPL4
 Y26e/u3y8LAJRMzGvmFRBfj73HLDvmxAnS78xmUI+MyI9kMbPZljg7m02GWRWieO6m/1Abth2AcZ6hHu9GumuzQAZxBvS9HhvbtljiTVMjJphZ6GLqe4m/Ob+8CG/bPo8Lm2C86+KGnmt8qWYcXyG9J1Z3qHm01y1zuwXpgl97CaGtgwjhmdTil5peCQR2SMkiWbE6RY3BTfRn/rRX3BRn+8luk4rHO6o06y7Y6UbcAHcHrcsPyCO6O29sY8GdtuGqJtfedWMz2XcNtmwhK0QpmErZ6st52pNNToxQ25j9XyK/QoSjkcuZlHstkcMxLc5flsRcsl5AuEVo9//yLYm3YaH4Z9fZCoUXHQ1LwIqFBLCpV+vGSrNOEw0DHsvXosJ2QnM+SkFq7KWa/mTGa6pSvN9m1eTag94uGML9KgTtzqMm2s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17-12-2026 06:40 pm, David Hildenbrand (Arm) wrote:
> On 12/17/26 18:53, Arun George wrote:
> Hi,
> 
>> This RFC series adds a credit-controlled infrastructure in driver layer
>> for thin-provisioned CXL compressed memory (CRAM) devices. This approach
>> introduces a device credit based write control for thin-provisioned
>> memories. This work complements the 'private node' series [1] by Gregory
>> Price and together they make it possible to access thin-provisioned CXL
>> compressed memory safely.
> 
> Didn't one of Gregory's earlier series include some CXL compressed memory prototype?
> 
> Anyhow, it's not a good use of our time to look at this driver here until the
> private node work is in safe waters.
> 

Okay. I acknowledge that private node work (prerequisite for this) is 
not merged yet.

The intention of this submission is to:
  - argue that there is a safe way to access thin provisioned memories 
without having the race b/w control and data planes (it is the 
difference of this work with the earlier ones).

- argue for certain interfaces (demotion/allocation control etc. as 
shown in the work) from MM to support these kinds of memories as private 
node work gets merged.

Hope it makes sense.

~Arun

