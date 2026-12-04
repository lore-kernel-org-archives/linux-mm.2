Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C18B8606A339
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 16:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C+qZFAfJ
Received: by kanga.kvack.org (Postfix)
	id 8ED696B05B4; Fri,  4 Dec 2026 11:30:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C4DE6B05B5; Fri,  4 Dec 2026 11:30:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 801406B05B6; Fri,  4 Dec 2026 11:30:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5D0276B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:30:27 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EB559A7FEC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:30:26 +0000 (UTC)
X-FDA: 85506838452.21.223AD00
Received: from mta1.migadu.com (out-16.mta1.migadu.com [95.215.58.16])
	by imf08.hostedemail.com (Postfix) with ESMTP id D449D160018
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:30:21 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=C+qZFAfJ;
	spf=pass (imf08.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.16 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796401825;
	b=DiDbj+7IzoPlntYeMagxt5YXWcIRnhl86eDaQhcF3zNvdiNISe4Q+E6hxVKfXBG5G776Nj
	huD3VfGqyekph7G1472Y5/pwbcXaaKB9dyOWVjzUOw52O2i4L25UH2n2RXMdnUs1qb0Dyd
	Ft8QYdSK01G1WPuRcSBvIfW75MCYw+Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796401825;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zhf6IJ8YvwA5Lmt8n0+gyKOBYgGKVSNYAOEVBDy6Two=;
	b=KQphVQCUK6aXy/6+gROXc/37s5YmlwykLQeywzzCjPmzISvPQG0Fwy7FgsGJQvE2LUK7zG
	8rR+kx7NUe/jcT9IgiN0NeowYwbK/FGuFl5+6SPl0bgDfG0vv+EeuFwM9g7ahjP3fO5cBE
	sfVEeuePDCnFv5+0p10E6iMkiwpiwFA=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=C+qZFAfJ;
	spf=pass (imf08.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.16 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=pRvSABgn8oLlnVDYGiN73koRS9SqQHTUl0LxR34RYy4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796401819; v=1; x=1797006619;
 b=C+qZFAfJBftYR/x20aDfMdUAc9J/MFGxoM6+thnAfe53uJA8EsYLisxKFmKsSHBKP4ACgTIM
 82QkDXtjDj/Q5W1NBe+23o3ybhNQ2ViJVofqK9PQhcQ1zlxpxAfo5jIs9JMb2U/pg4ehWXKaZCW
 P/rJsTi//FCwuQuur9I1gD+E=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f35559fefecd7369;
	Fri, 04 Dec 2026 16:30:17 +0000
X-Mizu-Trace-ID: f35559fefecd7369
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 08:30:15 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Down <chris@chrisdown.name>, 
	zhangjiao2@cmss.chinamobile.com, Alireza Asgari <alireza@asgari.net>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, Hui Zhu <zhuhui@kylinos.cn>, 
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mm: memcg: fix zero throttle delay on 32-bit
 kernels
Message-ID: <axLqgRGhO3IbwJRA@linux.dev>
References: <cover.1796367145.git.zhuhui@kylinos.cn>
 <1ef1fa130f9bd4a94bf92335486729f05034c30d.1796367145.git.zhuhui@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1ef1fa130f9bd4a94bf92335486729f05034c30d.1796367145.git.zhuhui@kylinos.cn>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D449D160018
X-Stat-Signature: uyynwt7p55zifog1yp4c48dkgd7npx3h
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796401821-646278
X-HE-Meta: U2FsdGVkX1/QfcabzTZPT+hj24Uqc2BakvXtruH5/HNy/OehXvtP35fxrZN9P0BlU8BzyIG7JMNs0VSatG9OaQHVc/ZIm3ToVJvEyXZEwZ5M7Q9xIrm8B7Cu+EScq3mlM1YJBzWBNv+an6M5aUevcs4iWPYkVnSpYcHwDPAqyhpSnI3lt/WhjhIUJmQzaoiFJJndzOcT5AV+X4H06ydwWREW/MeDKhUz7mLyB5GGJ+92O5HaesABdqxcNirhaPBjU5R67Rg2p+yuj1L/f3imAAJxIx8qET2jaxXXP3GuTGhzWvGvhpGGK2RXmM8lBKbhqm6uHK4LP0FoEbEtESAkChI99Uy4BsSMXaL9h/Erw5yYqWBb3JvHg6fJgVHLQAsfs+RQrdpTeZQXzvChae5OFjFk1R2lFXCri7VKdjicZgjRgMk2twQxGQMYSwx0nD5iqwbrT1lRbR2qsqiK3wvToJ+1ddk7+WRH3E9/LbTj3aih90mwAv5Go6XgMri3vSYgPj1cGoR0fWAYfle1eS7duOWRCle2g4+BJPmq9lqchmwWkNUepNOXFEMLAmfDO3M/rw1clcYMarysEmxRZlE0jRiuykHnVgh/1yOQCeKMw8GYO+1/BOjqp5O8+8TgILTnHdR+YDbPkGRXDqCLNaY4xU7n4svQpTs2fkGmJSQQ5EJL0J5VxpZQ57zc06us3rCHtBir/T6nLVaQiXCkWPs2O2e6E/DMM13zJ3VaBeYPMu8uYwE7CTt8olkIKj+pAVvEK1YgNqArtz5yKdwqu3BW2Gy2uMdSbaUFI11KhuCa3+wuzrmp0ymKSnHZ/FobdorVSPWokmmyDsv/gMmIX2BBA2wJ7qaVWs2YhJnneNkz+YowFsue9si4+zpfLMZpEaiL+bIJdNFfyYoselmZXv2b4qEWZlh0/9dusrxBSrMPOc8V9sB0WM9dlhwpq4tVgrysXBHRjt9AiYHASeCgWO7
 OHnrXbix
 QUIDkHD9gjYI20E5Ryve0+uIhfZt06bSPsMynW22D+iWv1DnccK33QExfyAQBWayRzLWG/17bF57Qqm/M3YGYJ0dPXsnXXRL2ozwhHn1Afkny/3LLs6HYtBpopo/Trk4qt73oVYO7eKj9SBYKdby5oBGyC/TcgjjivagEsgKc+sOhiBVfvrUB2Hcwin9cg783+7T/lQEKflVsvBp0a3Wu0QbkU13eCsuNnuqEyj+XRBgisgyIPe8jcpacihs8WQoPduJiMbjk9cmldTaERZTd+FpDxTurhGdZ3RAFtBWoZ8Mx/M3wQl83BYAZvHYOHRANXMY7Q6Zom2Kse1+TMRJW5GL/61rgGn/6jkgk6J7MBlybglP2bxeuOkFctn1Ws1Fk2FEwnTi93fTABZc7GASX6SwhmYsl5oSZZowrPKvuRWbQYIsdjdzE9gcnvlfmgGQIjNYTO98StnemRwfNQUSkUMZLDoqCkqOVBHihrX7kYgtbGCKGQQFtetOg16JpLqf/vyBH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 03:18:19PM +0800, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> calculate_high_delay() stores max_overage * max_overage * HZ, computed as
> u64, into an unsigned long before shifting it right by 34 bits in total.
> On 32-bit kernels the store truncates the value to its low 32 bits, so the
> shift always yields zero: memory.high and memory.swap.high throttling is
> completely inert there. And since the caller reads "penalty_jiffies <=
> HZ / 100" as "nothing to do", the MAX_RECLAIM_RETRIES reclaim loop is
> skipped as well.
> 
> Keep the intermediate in u64 so the shifts see the full width. Also make
> the function return u64, and the caller's penalty_jiffies u64, so the
> value is narrowed only after the caller has clamped it to
> MEMCG_MAX_HIGH_DELAY_JIFFIES. Nothing changes on 64-bit kernels, where
> unsigned long is already 64 bits wide.
> 
> Fixes: e26733e0d0ec ("mm, memcg: throttle allocators based on ancestral memory.high")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

