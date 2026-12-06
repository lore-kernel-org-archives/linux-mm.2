Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E23B606A32F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 22:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZZC/hOeC
Received: by kanga.kvack.org (Postfix)
	id A27BB6B00EF; Sun,  6 Dec 2026 17:17:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D77E6B05B1; Sun,  6 Dec 2026 17:17:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 913606B05B2; Sun,  6 Dec 2026 17:17:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 239606B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 17:17:44 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9E4CF1A0672
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:17:43 +0000 (UTC)
X-FDA: 85514971206.17.76FEE1F
Received: from mta1.migadu.com (out-245.mta1.migadu.com [95.215.58.245])
	by imf05.hostedemail.com (Postfix) with ESMTP id 6FD96100008
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:17:41 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="ZZC/hOeC";
	spf=pass (imf05.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.245 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796595462;
	b=pKPgfxIDqMwvlUIAtDhsZ87z+59IN/8g697sKeNA5Ik88wqYhpRqsr1dXBfXid3ngosL7j
	VrjDjFkv/a5+DFqkXrExJyVvYCGV9pH4WYU4UbsLh1q3cyYa7wOEpvbt/eZJDdWCjMIoYH
	/5lMhml40jKfCrY8r4wjjrcBsZDu/yM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796595462;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=swt+SMUJ64ZteaTf8MBtWuKVTmXCzuu0j0zjvyyrIdU=;
	b=XvEumNR2j7KEPjX/N5YXg/MIOqmC3bYpAWqCAsk96+1ktFtY9sRvihA9UZ+NG1E3WLg4b6
	5fVI62dTXPxLVJMa9aRzkbJei6cfHuQM3cNaZlbsC8A7MUL5y0RVE/IB10g7rRIe1eCpYe
	YoY+/Hr8p65Ec6wBQW/EoVBV9cUE/U0=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="ZZC/hOeC";
	spf=pass (imf05.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.245 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=hWbLpbwnTc4rprXsdMjGFQPr5ZILqFHqsD9BL3InGxY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796595459; v=1; x=1797200259;
 b=ZZC/hOeCk12+q8OYYPKdUMdMkV9B0BPWgPZ6HIuFarHE8DyvWBep3QLBoAiXuaSMUtHn9UQE
 wV4MHat9Sv4pdteC7NRCq3OQ3jzfbjmw5Yo1iNNMUf0xTJq2hTD/yL+vTzYmjfp4Qs0AzBNl6Vj
 gNuvyBpwNTA/25oWWP/QV7nI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id c57561a2ce3a3303;
	Sun, 06 Dec 2026 22:17:39 +0000
X-Mizu-Trace-ID: c57561a2ce3a3303
X-Migadu-Flow: FLOW_OUT
Date: Sun, 6 Dec 2026 14:17:38 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Zi Yan <ziy@nvidia.com>, Muchun Song <muchun.song@linux.dev>, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 0/2] page_alloc,memcg: add myself as reviewer
Message-ID: <axXe61wkAAIS2SB8@linux.dev>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 6FD96100008
X-Rspamd-Server: rspam03
X-Stat-Signature: u5dysyj6us468abrhmge8oq71pbu8krx
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796595461-298079
X-HE-Meta: U2FsdGVkX1+z2Av2rZLMN3coPUwzPxXc6rbaPIUZUbsseF00MIcqxTAZ8OkO7boHKjqwd4j0Yq0Ygr+zED5NEW+fJkh5mmon9S5KaFsrr3ni7o8eEZqebP31qNMHi/ZoqcJr4AJVasxSC/fRJIaRD7r2Kp8TwxQmOc7miJ8s4nODOHMLg3Qkbihma7rpka0jxiL1LxfIbljrBGX4SY8jnb5g4JTe8XVNSvPWFDlvpXTymDRi12EDyf7rVmUVAv0vk3fWm/ma7L/CARixySF9P9ifjccnl6O7QMNa4xqqKdWtJule3KtIRAS3YtLl2fuzQ7adCyxWtU29/sAnQ5zjum6CMb7zCSNwW4tadHo2yLhL/PvrFHHIqmc6T20cW4YFXxDXKmWZVzsJTA6+MZj5/hmKjWbzRu7aUx07zyNHf+SAvD6UQrqYnEIIXp5+pQn97IFW2vjRKYWbfJqGHRxwQgXFhv3Qp5qy8uWOs9jXCs0FiznSgkCTmZ//aMwuFmo125KiFGJ0fGMKOhbRqnzsPokLJ13l3E3Ynk3zsfq0oooQUX9xpzTK3pKyycDqrWQO1fTKZ4XSLVAdnQTlcOlXe+sO2V5jQUODWFM9cBrXD5K/i9Llp+P3BTup5ndSNvJZMTq9S6Wx+PD0cR7uJNbC/26K7BT0OQpucO39j4S8bZygI5XRo/X9OkYFt4/pJl0fR5rAS91j3iCZaQCj30o/FEnGp6PaOPmCuIMDq4NRa4Bu1pfB5G7352jZ9SLRbCWPjAnmlKU0C3yC44E9zqhQ3cdQ49q3A1j3DFxOalv35s4qiizVsinqyYV+XPK2F1FpTjlGz3ITwglkYop1ZwGac5m+ShtCBFIQYz6bNL/MRXFh1Bu06Z8rUHwHJyuG6ZvpksJJVAfc/8IQesBHhb49VvE5D1KJ+wgeXrw6xr01KVJlaDKTK0pUjlNvbas+zWiWAgm4Zsdfs6Xsmlb3LPi
 qIc9h6h8
 urduzlrJ+4xvpa5QDJS31AhuxLFW6vCrIYXl4fP6Fp9yKbqeD4Ifn2B72fjbS9cAPy0DXNjn8XjNuJvo8k8G7QxbbzrtLAXugQm/AaplQiwzPk8ZGfPpESbf+NymqtYQ4fWvWd2TJwOe09t+8YI3yCHcEgzdv2GUKg1clAto00B9jLO8ES3nWKT5p0MEaPj+AxFd1X5s6H/BooXXuSMrG1DcFNdIfS1pkhKcIV/6P08T3lb/GG7GOZQkgFv/ZUy14Ptf6Q6bjnfgcfGnEM9tNFp9GKdlCPfGU54BkJgSoRk+KqxQAiW5hf1Wc9MDG8JjLta7odHLv/dqwPr97iAbg6VIO0SnS6bZ984izmT66cScHBM+ocN1c3cLmZsBkK3oqu+jo4DI4qOBBSU6wqNCkFlD3C7O9BFX5ycXpjMINn7Wz8YJ0uzGBuN+ErKFCswCfYhVpfyXv842KiuO29EnMVAPeUdnKbxJtyJvYt5knZwIoUUJZC4yYHcggcjSfTkD7EriTV0wxacj/4MvxmIzdM8kbbw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 04:04:17PM +0000, Harry Yoo (Meta) wrote:
> Looks like I have decent amount of interest (both personally, and at
> work) and some grasp of the page allocator and the cgroup memory
> controller.
> 
> Let me add myself as a reviewer to help reduce the burden of reviewing
> them. I'm pretty sure I can't review everything as my capacity could
> easily be saturated but guess I should to keep trying ;-)
> 
> b4 prep --check complains that I didn't write proper commit descriptions
> but frankly I don't have much to add in the changelog, sorry about that.
> 
> Thanks!
> 

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>


