Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 244AD606A32E
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GALbAnh0
Received: by kanga.kvack.org (Postfix)
	id 3FA866B05B9; Mon, 14 Dec 2026 10:56:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3AB866B05BA; Mon, 14 Dec 2026 10:56:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C23C6B05BB; Mon, 14 Dec 2026 10:56:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0B9B06B05B9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:56:46 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 876151602D2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:56:45 +0000 (UTC)
X-FDA: 85543041570.02.5C3108E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id DDD161C001A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:56:43 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GALbAnh0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797263804;
	b=GXgHOGsT4u15rmBaz04+sjPQJKSYaU/ZSSxGd0rYS49klWz0YkBQW7HhDhlCWs0qFC/0FZ
	yfxIE/rckuJVrqgu8FePvH9Cca/t1U+HITVRsKJW2Nd0EP+v00CXbVkduSwL9vIFSEuclx
	5LGiTvQpsxCQCmiKOf+w3njwB+ta4Ks=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797263804;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jvH8plqYzr8vBG0x3pYBwd7uShkAwqHeWWfvCaA6q5g=;
	b=dq45sxQ5P09LRQY0lJNHFgvcDbAiC6Tw+4ibFLaGivhbSoOSEAlDYXYcwvPXrbAlc6AmH+
	FEwLfAlLszbH4qYk5pOD9hGE2/JSrWzy1OQx4EC1jP4lmWn/3rgE2tiMMgoqCF5sDTGc00
	GeGFzeuwTDqhgPa5cQbINgl8tnAqvzc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GALbAnh0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5601560054;
	Mon, 14 Dec 2026 15:56:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEAC41F01564;
	Mon, 14 Dec 2026 15:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263803;
	bh=jvH8plqYzr8vBG0x3pYBwd7uShkAwqHeWWfvCaA6q5g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GALbAnh0R+nrI1HZ5F7r8ZrBcIrdzuZpEHxziujI5+4FGNNWsrhWUoW6DiMdBwTlk
	 2oQCcqM/OHGeg9C1g5sVPCxfyTWvNLKGdLmzw+Y9acByQovZRXX8KNmE6ANR26GcKq
	 4GoKHBnHIfmvHWS5DvENV78F2NqTUbsEr+g/PSMeGDznQrwKDiNtUQZ5DNDH43tV1L
	 VvKKyIpZOzXqow48PlpTl4vaoZOhw7/Qhte8w7cuXw5uPBHHpbiivBXOkSeMsqWNrm
	 /dTSR80A0Va1Uhe78yKmfaD2Vrlnh5nwb36i1hd2o+9DDsufVdzfr3j+q5E8WkBXNc
	 fbA5Zw7vGxQtQ==
Date: Mon, 14 Dec 2026 15:56:29 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Liam R. Howlett" <liam@infradead.org>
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
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 11/13] MAINTAINERS: remove inactive THP reviewers
Message-ID: <ayAQwiCzMafd7TLO@gremlin>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-11-01225afefe67@kernel.org>
 <af5uyxglt6ls3fmo5avl3apnlvjujkv3bto552x774euy27bv3@sfftc7bhglsb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <af5uyxglt6ls3fmo5avl3apnlvjujkv3bto552x774euy27bv3@sfftc7bhglsb>
X-Rspamd-Queue-Id: DDD161C001A
X-Stat-Signature: 9zwqf3r7fpj9yg8jpnwnpekyehj1foh9
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797263803-910574
X-HE-Meta: U2FsdGVkX19fPdklj+tpFplXwcpsW3pGwWlgJC2ASGgTLVAjszUtgyb47LbjPTMkpSr/raybx09lPe4jcaFX5/8QMxP5QcVal6nWdEL/+RTAMs6BCUXUTlT/eE3cl86Ku4fyO8R2EASwynEVRd2Kv0lDX1TPm0hIOJuawgFTax8hS77BB3L+k47xf8bnQNg5v9cw4acj75+YYuY1JH5SW7fFnZDLBjzSnRwf8lK03M+SJd/+H8T7+H+eBGlABiOuVCTbcVkZKCHRAMYtr3kV6/fWPDNeeLA29ElmrBOCrcORbupYvAThOWFTY87xN2xhV+5oED6FOOr2UoQqexhrjyIsqU2gGUeJIXVlzdyDHm442zephFho/nsEAOFWJbLZzNrql+cNEzPCjloIABoziGiqt22Eu43xMzPHnWRhwWKE1Z/BBpprfKsaupoGGKsRy8rYnjoo6obe7W9QBl8Y5fqpPWBwqb+egWT0YsSNad/xd4LhAEnJLigJYqwcoQULbzQ+x9TCfx/TzpYJ6315RuLiB83BKOnm0p16lFhFdQp8ApIUcVZ7bqZMO/sNscVzoX5sH7WcuNoHqQ+zXr99Ty+5H4ChIsR+SEX7sCyCwOBuphi+awAtzHXam/nJV76X7Jv2MOnpo6oEZkKamSnwyRYS6tRSd70V/uIsgBF2f/tIZLq/P8jJhc7xSFOZlzv2mJjPKWszafw9bg1DinSb/gZvwc+tAQVNxk0Aa8p+oI3J5kkjSJFW/jmrpCR045qOiSPPetpfYxUfAWc4CGXt1NWw+L3rw6bq1MuYsBeWxX4Qc/SeJGvffJlz0JNUlUn6rqekBZBPuwS6P1G+bYh7JCR7/RCcWRCeJHcCWGk+av1MfJ4si3z+kKuE4iTEQlvu/JT3k6d/D1Lp6QoHbcgY/p+auYMQ+3dIJLE31DV1CvbT7YB1xmguZv33rCdSU2i0X+FVWVWAq4p1zNyFKUi
 fFFc8pHu
 PEvJF7NzZ1jO9wpL/u2QoDTza8RM2R7xmDoF3IEpNPT1VHfgL2l9Iv3Y+ayJ4/g38v/tBQSwzpJ+SuuMWveS+DyFeBxGcFpQsCSQEgfHOrlWIgL+nOSuIHnNqTF0Ko0YMwHn24xUUTuXy+c0FNQyAAbLFQSRf4hCupELnP6sueQs3Kj0FeTuq8PSnoHMSEFNN9O4Vizsl8tsHrodOQnFFL8amrzUREYmOt43n0f9o10Ivn4IntUB7GSAEoQhm+gbaDYTVN2KMZY4Az3LK9MzdsxIkzAGjEUCsQxvMAGknEiLGGWoC/JwLP06S5Qnsk2z1gsNmqvFHOXCBxcHjR6xkYH5oLz8utOJRTNdAxKjrXXNn4v8CWIMer5CeJ82IYPzFz7nuai3loeAt+A+g6vv5oNXo07SHmJqBYOakIf1l4cGQLeLwKGAJhvWeFw2alGtUUGNOD7rEtU3Hj73F/cGbEyo/IqXtnkvecaQjbnFNcAfvY3Q9YRYIXwUpWV9ksVPJeJhjHVAMd26pxYpap+TPO59g7VqgWmbSmy4iXVVDZtL6C14oEhJCXchaQtCs5wfFbYR38uuRnCrHJbWz9s+uH/0EfxPVxsvudsB+hk5E6uG7NhQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:32:18AM -0500, Liam R. Howlett wrote:
> On 26/12/14 10:13AM, Lorenzo Stoakes (ARM) wrote:
> > Over the past 12 months 624 series touched the THP entry, drawing 3,696
> > replies.
> >
> > Ryan Roberts - 7 replies.
> > Liam R. Howlett - 10 replies.
> >
> > Remove both as reviewers.
> >
>
> THP has a lot going on.  I'm still following along and periodically
> attending the meetings on the (many) plans, but there are plenty of
> reviewers listed and actively working on parts of this that can provide
> insight.

Ack, absolutely. You don't have to tell me how overwhelming THP can be ;)

>
> For my entry:
> Acked-by: Liam R. Howlett (Google) <liam@infradead.org>

Thanks!

--
Cheers, Lorenzo

