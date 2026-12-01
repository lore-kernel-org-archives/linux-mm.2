Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 607BF606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 05:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=SDc0QQ1h
Received: by kanga.kvack.org (Postfix)
	id 415846B05B2; Tue,  1 Dec 2026 00:48:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 39F626B05B5; Tue,  1 Dec 2026 00:48:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 268056B05B9; Tue,  1 Dec 2026 00:48:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B40F66B05B2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:48:32 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 377DDA0D7A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:48:32 +0000 (UTC)
X-FDA: 85494334464.15.AB8028F
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	by imf30.hostedemail.com (Postfix) with ESMTP id 1DD4D8000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:48:27 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=SDc0QQ1h;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf30.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.97 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796104109;
	b=HTqlNcij4AwP/meLYFtrxB9R0baRIdmUja/rUy0DvgsDlO9HEmn1z/ONkRNNpcOSPpOqTG
	fMxRNzrMFlJM7A3YiAklRnKDCGC/tNK0SNmhHxyl9YnPM87Solsmrri2AdiNnChifwjkNP
	C8aWP8GWTPsshZJRgxFjLh2cxPw2PV8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796104109;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9nZSz8RB+mtfdfFICkr5IheLXWFbnd99Z87QLnKVfbs=;
	b=vINCuls1TRFjyRq3eUxd5Pv/gjSaBQ1rhC3JJ5b2EtD2uxo69R8ZdpVZSBlny+aCR18MOV
	fDOFqfOBXdLeCitBJhZaQfbNzMLK269dhg+V7OqrcWrLEFSDEJ4FUewP6l123w1VKzkUJ6
	wBUgMIIemr7wEa9ERXQomdDQrMzelZg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=SDc0QQ1h;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf30.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.97 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796104103; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=9nZSz8RB+mtfdfFICkr5IheLXWFbnd99Z87QLnKVfbs=;
	b=SDc0QQ1haqvHXy/QmlExHFoY4IeUOwyNwb4vZYXH7gvlrmtfeTnl/THP1bln7fRvx/GJa6y2UxY/Xrex+hDLcBwJQWTRaeUGBxt+L8PseE3keZ4INpugrzcr/Eg1AqIVNHBQJmzKqI4BVVZhKMJfZE1X1cwsdyOpjVaOmFfRdiA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XFuEfgw_1796104101;
Received: from 30.74.144.135(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XFuEfgw_1796104101 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 13:48:22 +0800
Message-ID: <1df5e01c-7d43-49ae-920b-b3860007ea58@linux.alibaba.com>
Date: Tue, 1 Dec 2026 13:48:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
 before the huge_zero_folio load
To: Zhenwen Liang <zhenwenliang@google.com>,
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org,
 Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>
References: <20261130125301.211855-1-zhenwenliang@google.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261130125301.211855-1-zhenwenliang@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: phwfffstiydk4usj7fmqqkict9f59i8a
X-Rspam-User:
X-Rspamd-Queue-Id: 1DD4D8000D
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796104107-484918
X-HE-Meta: U2FsdGVkX1+CPEB08txBy5pTyDq2Y8umH1V84H9CQYwXhUh0PHDL6CcH6qsuofqX5bx7cieZ+3qOUTxtNJhHjSKnwKQvfELUsBvgNQzAhpZS5UN17QlzJS6L+15YghWtaEZaeaH6Od+0mgI2EvhojuV6cvSBcNhqVGMKbR0nsADpvjSdmlot3/52CWLDMl8HrQijq0wZoWuzHXPi+lIZmSG/yQlic1nd6iX+WomlQ0djMqWijx9EkOxT5PChOPn8p4ZiUd02M/B/GlyboyaUUIYFpMMCD2kIDl/ZUyxwQC5RMyXLXJGMqbPtfnv6bJFNIykD2onfii//HI3Q/8WcX3+7IxihVkuCpvx6m/c6FHL/t9BDqyYv6Uoj8kjib7DH1CyYWUG0QT9JuVwNfByp330uYswdeAUf7GSpvgT6LwYhrBxykC+TsxpGIDGD7/TcgCTcEmCaQCXRRmBHG3MxrwItwGacaUp3DUq/Fwljct74A09FKK/LjJr6rjTG/FNvZT28IOziTQEPsQMHbrnUXjE/xaQP9bqFZTVlDQSx+zyEd95wgoPEGQZfGpw6yCGXqoIkfNDfz1MMDfKJi7drhqjXlZlxu5oMrpEadWFZA6Mwjr/rDMzOYRXuBxp7dVDN8bzxIKwl9rpnm2SMmj+w+X/Cu/1LS4QlsVHt+7ytWqTuN7z2hIvLafmcT66Bjfttznt5tftm8yvHN70XO61EnBstHnL/x2i0RTYceVTGHRZ55Ded7XTks3rVb0g3TYrpq3pXsXq5Gp53z3O5FoCx7f7Qf8nC0pKmuUoIFaMSN5LV+aOpj1ADnV6IOfiJjlHe4CNkmAfh9ypJkXbnzFhQsxRHn0tuK6sepF9kVDWZy1Hpwby1MLJxFjrtNxFAFy9oafxqmHIo7vhdsqlqNrs2kSn0vnjdimPYdVba+jxcRL/jeYB5OHxgmo7xULvo6od/mKvu6b+KWsGJyxsED/Z
 L6sHV2hL
 b76cCljTpIg1W0VqBC3Z49v9A3DnrU7FCX5g37anDIlB5srOoLnIqt1dUl7iYxxJYR+zs1qtNhHM8+m9Hy04YTDSWP4g/Sef6jLASCCRvmfN2XikU6S6zE1cNer+A3On4LHNDzsWQA/A0bf8Axi3TJwyNf9lwCGTW3N51w3za83dU1STiL2hXYR77iQxf3KJ38cedFTZyHQViT4lO9/16i97NDUjzZkt7brTEwaw7uPZLBZR4/rBMZdSM8+0CkN7ejHhr+Z4R24yPpgkicElDdCFp3H/0eoxO6bAthrVOcUTPTsHY6aeUWs9NyYduqlYeCL2AMAT1YY/mpwmZUXdH0Z5lJ38voQZmmnv6yVpGI0JAGz7Bg3lAyAGOTvXF3u4FELQmRWqfUel4IKoxTIOKguCX8MIgaAag+SKb/OX3C5ru4VzlR/9eSvKRGoTDgnbkC9w0OvbkIaAFcMTWIXsUr6TFOgfNkiUPDjrsQWswRB7JBjFXEYvtG9C6euToFbOsLWsLSjsxCMeUVxsb/+KqM/jXH+9gTF1DDCJ9icMw0WE0NE8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/26 8:53 PM, Zhenwen Liang wrote:
> With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=n, mm_get_huge_zero_folio() tests
> MMF_HUGE_ZERO_FOLIO with a plain test_bit() and then loads
> huge_zero_folio, ordered only by a control dependency. A reader can see
> the flag set by another thread of the same mm and still load NULL; the
> fault then falls back to a normal page. Add mm_flags_test_acquire() and
> use it for this test; it pairs with the full barrier of
> mm_flags_test_and_set().
> 
> Compile-tested only.
> 
> The problem was found, and this patch prepared, with the help of a
> formal analysis tool we are developing that uses AI assistance; I have
> reviewed the analysis and the patch.
> 
> Fixes: 6fcb52a56ff6 ("thp: reduce usage of huge zero page's atomic counter")
> Cc: Lorenzo Stoakes <ljs@kernel.org>
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

