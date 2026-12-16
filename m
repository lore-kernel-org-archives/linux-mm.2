Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CFB1606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 09:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=pW/ln0jV
Received: by kanga.kvack.org (Postfix)
	id 24FFB6B05B2; Wed, 16 Dec 2026 04:38:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 227186B05B3; Wed, 16 Dec 2026 04:38:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 164886B05B4; Wed, 16 Dec 2026 04:38:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EB0BE6B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:37:59 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C9BDF140971
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:37:58 +0000 (UTC)
X-FDA: 85549344636.18.BC39B98
Received: from va-2-111.ptr.blmpb.com (va-2-111.ptr.blmpb.com [209.127.231.111])
	by imf15.hostedemail.com (Postfix) with ESMTP id EF6F9A0012
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:37:55 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b="pW/ln0jV";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf15.hostedemail.com: domain of lizhe.67@bytedance.com designates 209.127.231.111 as permitted sender) smtp.mailfrom=lizhe.67@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797413876;
	b=5NRqVPC/GaSH8PjUg0+uc06lHQGEaio0B8sl/vVQIM7s9s/zNf25i/g/N/eL93Twh1T2f1
	teAWpChaKfMPTWiEp7Itts903tErU6QdFe5xxlXJGZM9JaOdq2Wg9MpNOyTI9spzYUfOOu
	HKhvdNnPCySJa7ow8IjkBMILR6SaaMQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797413876;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rL9/UiRKlOvIbGClexvaLKVFHyi2ItyfwiJ+QI1Ggkc=;
	b=jGDqkXiPKLFNN3A6jrkoDYoIF2sKYokMDk9tiltZzvSCXfKCDiVEwy23/DL2Gt4WWMnJzG
	GTwmC1lMmS65WgLUnIZu5FFgUiP3WLwHfKxAqYrcwuQ5tbQp8CgpA1dWuAX9IcMzJj5NXz
	+j5UEoubVNZ6M3Ec51xJajcZdWXaa+8=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b="pW/ln0jV";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf15.hostedemail.com: domain of lizhe.67@bytedance.com designates 209.127.231.111 as permitted sender) smtp.mailfrom=lizhe.67@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797413870; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=rL9/UiRKlOvIbGClexvaLKVFHyi2ItyfwiJ+QI1Ggkc=;
 b=pW/ln0jVAsAZo1/G+yaaorYmBitVJUJStrymsoODD3boKCQnsKuxFOUrRnUMIO3Sw6IaDB
 Ke3OyYm/+GC1ZwGEbbA7vcc8h7cxlHAXB1RoSiazbDU18h1N+yENwQ2/C7iTX33O+k7St+
 pMLMpohyjIRxqoAGs37nYr1M2EhAUXxbv6FnsvDLX8PMIXP7mln+6f1g9sHPY8d3KnwuSN
 OwHk3H9FeSXpLO4ZFIaI3E5Ds7BdSEfrWSUu2Z/2glagVf0e5HooqMdaDoHbDzP+JBIkT1
 P9kI4GLhNpU1TQGg+ibSiAtd28bkE9R7eJKeRY505U0RhckvAap22dHKVCjVbg==
Date: Wed, 16 Dec 2026 17:37:29 +0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
To: <bharata@amd.com>
Cc: <dave@stgolabs.net>, <gourry@gourry.net>, <jic23@kernel.org>, 
	<joshua.hahnjy@gmail.com>, <kinseyho@google.com>, 
	<linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>, 
	<linyongting@bytedance.com>, <rientjes@google.com>, <weixugc@google.com>, 
	<yiannis@zptcorp.com>, <ying.huang@linux.alibaba.com>, 
	<yuanchu@google.com>
Subject: Re: [RFC PATCH v0 0/4] pghot: Async batched hot page promotion
X-Original-From: Li Zhe <lizhe.67@bytedance.com>
X-Mailer: git-send-email 2.45.2
From: "Li Zhe" <lizhe.67@bytedance.com>
Message-Id: <20261216093729.36087-1-lizhe.67@bytedance.com>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b225bec+ec1e6f+kvack.org+lizhe.67@bytedance.com>
References: <c288f28c-bc54-47d7-8e60-5bcccf331b15@amd.com>
In-Reply-To: <c288f28c-bc54-47d7-8e60-5bcccf331b15@amd.com>
X-Stat-Signature: apfsizpeo8bjosoitnrgtdawp5ryt3jr
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EF6F9A0012
X-Rspamd-Server: rspam07
X-HE-Tag: 1797413875-37649
X-HE-Meta: U2FsdGVkX190U0TgHesMkpPdilhjIILpe/hdi6HG+jHKmytrY0svtxbspbPZG0zmXzUwFheLv4z/N+J9FhwkfUsBxRYf0qPzPkG7VXk92f2p/9/94S6TB/QSkIJRfDqFPayPdN0BVNewu/DqwX+0U4lRyvh/5QERjR7g0HKjyWDwcPbxGCxNWDuDGdBHhKZZUDhUExu0RzISKh63uo8AFFiapkpvDBFLZCnn1ugwsyUWZL9cZhNElVbKSIgrdvgYBkLWvXjiXt/rgynpLguufnneLmc/fYhbp7X0CHnDk2n6yw29yks3vsBOqGcZ1zPoBhuv7NPVGvrzdOw3qoMV0dCnv0PTeRgOeJZVNA+wHvADFdCoQnvFv17VFnmx5i6l5l2qKcuxvVJL7newGp8lP2cSH1x8GjfYHMXvUj00rgxVVF2cB8TZ05pb7MNu6t4kwJ71faIICjCQ51W4P5wwhzjosQtLso3vKJlylkaYMpBv37gBwOeh3HyWma8isYu1wpMr92fLDJSPy8rlOwfhdege7ADxQfneYv8o8ugC3nrBnAhexfcxlj2osXnYoIDUtDBurfdnYAA0kTWGJE2SC1WEWPbvuaevpRgWr4h9kA7TkQ12dadImzfYRk8qW0cUS15jT3v+KuKilU4qeSH8EYzbnNMiiRVXS5q9tQ+CgZTqk/FrzQB6kcweqIXUDvUP+nzxu+0ZecEwJcHYFBiOzrpK8ng95G7nDLpE6W+tawYWWAIM+utqRD4zNmz5CmGLqdDVbLFkJv+HQiZHwD0qAlj7Lh5StUPzXycwJ2ZXq1dqOEsUKQNTQBU/8Wxy7bubyCyfzbT/XJSoRkJaC2GBCyAAoL3iVV0bZinch8GabhhkU/gsbB15ulZ+T9gs+BDKccApQQPExXZpiFSVXJvt3Xvk/oNt893RHTFnEuHzGKLkPBzfEasTRsxbrhSZFv1CQuIlfMO6qXHlSBeC3ja
 8GfCR/l/
 MbbXFVMEwlozY3sOBFfloAvSpKkQQW3lfL2+x9B39y2p6SlI6VbNJR0pfe3VLp0cHyHmnRPPgAQqUmltSEQAEAO8xvyvxM90orsvnSIA6DSvNosZNnoevvHcjhdm0Pq5Bp34EitKVwzgA9eAcJdvQ91LcdTKuvJoL7+apx7kDizvOpQfWrn/7KbTEkvzV5uZ/vcLapjeiEV6ZTmIrToJyD/orjxjmS6Iw9Jys8yZCYx0SHZzdv4BCUEpdd+lNiFzavUdIs9xMz4oOzNusznNfA9G6E5O1QIGqS4N02UPYZqT3PgrjokyQ70anMUCG0yz2H2IGmjdA0RrP8gIgPoZYYys7g9DVxMMM1jyV6vuo+x0K0Gl0qOm3g82EuK+RlVPLByuTi7fk8kF6/DcaiAKgFysxU6Z2hfPLXsISY3zYQjsu5RtQBarFJzcY/Km7/oxpRrH4Qn81KGvigVcJlst2sFdQbdHimxc4BGRf0Kt8tVaLtjZ5GSFQXEgHZTFo5oQO1LKxPPjNanJJmQbtlXoR+xQWiQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 11:18:21 +0530, bharata@amd.com wrote:
> Load: memtier_benchmark 2.5.1 on node 1, GET only, uniform random keys
> over the whole dataset, 8 connections x 12,500 req/s = 100K GET/s
> fixed, pipeline 1, 900 s. Redis is ~35% busy at this rate, so the
> server is not saturated.

With the client rate limit removed, do you have any data comparing
Redis GET throughput with and without this patchset before the
workload reaches its post-promotion steady state?

I'd be interested to see whether the patchset improves throughput as
well as tail latency.

Thanks,
Zhe

