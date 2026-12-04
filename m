Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A931606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WVnnmBzL
Received: by kanga.kvack.org (Postfix)
	id 5B5606B05B5; Fri,  4 Dec 2026 03:55:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 58B876B05B6; Fri,  4 Dec 2026 03:55:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 47B2C6B05B8; Fri,  4 Dec 2026 03:55:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 208C46B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:55:34 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A997E802C2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:55:33 +0000 (UTC)
X-FDA: 85505692146.28.97AFD36
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	by imf14.hostedemail.com (Postfix) with ESMTP id C3AFE100010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:55:30 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=WVnnmBzL;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf14.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796374531;
	b=D6E4h34NRfGkBpJZ+nCKc/gEw8Lfi0L3CRKk87F5ddUxpG+PJf4h8RHHog9sHXwzbJssNT
	Ms2dagKClia+snwGZgaJaRAvhSR+COXGJ65AOgz9GedD7XHaqeF2lnm0bY18kBIIOuhLU7
	amHOjLV1Y1ahe5mgbZlnZ/Jb/VE0PQ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796374531;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aY7hBVZbGkWl3Fww0usRl25NtLH8flyLKkfkUnpg0S0=;
	b=P7EPYzVOjd8LP9xweMcflmXg1C+ZCLGdnzUZBKMTC0BjQq9UeZXqoG+MSBQFtqucX7F6Fy
	t8Q5SbHlzAzxorU8HcmC6oHat4IBQVCqiL6rN2F1TcGPGBXzsSe8/TAbz2xOfupVvYU3Aw
	HjkIdHrS5N48fvxndhG9XYGr9Zn3Q1Y=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=WVnnmBzL;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf14.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796374528; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=aY7hBVZbGkWl3Fww0usRl25NtLH8flyLKkfkUnpg0S0=;
	b=WVnnmBzLmDrFMsqnWIJfc3tvRenqzWbsQrlC2g3LylVM91pcf7AB8NcYlH3dA6KdTHpHKOo9KOHaGEbLpSkcrmEssy61rdO+2GEa6PE7UGl+s/6qwHOJvP8OUIOwmCkDmUsfFbEaOXjlQtGlOjkZMnHtMlHKbzkDEdvztyV8A5A=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XGGk4r9_1796374524;
Received: from 30.74.144.139(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGGk4r9_1796374524 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 16:55:25 +0800
Message-ID: <3663acfc-354a-4b45-8b9d-095b0d46e5d7@linux.alibaba.com>
Date: Fri, 4 Dec 2026 16:55:23 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/huge_memory: check VMA end bounds in insert_pmd()
 and insert_pud()
To: Elkin Cruz <elkin@google.com>, David Hildenbrand <david@kernel.org>,
 Zi Yan <ziy@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com
References: <20261202200056.3555477-1-elkin@google.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261202200056.3555477-1-elkin@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: C3AFE100010
X-Stat-Signature: xmnkynoy8bc591uem3c8777skpus4s3f
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796374530-575608
X-HE-Meta: U2FsdGVkX194Utwt16te5bUtBlduxu5MIIm1ztGIcf6wmiVSfo0OtFfB3JrBm0Vc1EokEJsiuULA2YHeCza50ZNeMFJIVb+NPyFLBDuUjljNrNpiK1q24dMUvE4z5YS2sqFaNP2Yr4H2Ied0eCjxcqlqeb6fHiT2lhOLcriMA14w94AXHMeI9R4o5x3h4LV6ikin9eqZ3kNijGlNbTquBFvezGg+9IEpSK6NRSfiKXuvfDykR4jndtEMNIJUPoVRaRUMyvfjMAL44nDxyZSvumkLDLxZShkrLdkPd9l+3j/+PukmMU1UsfT8dcqYSPZZi5AdlUkp+gUfq+673dLDwuffEFZZ/D51+T/y/GWYzeMBP6xs/41fu7riZJSy7YnAj4LTnUTuDsMGUmGHhDN1xxW7lJ9sdh4ur5Y6Ch0+otPgepP0noFkvfsELodFBuLFq3h8QNZYERDvh4TIaWyqFljWFON6SODIl1O9x0J86JRbP2QO4QQk74hr2fIVxCWP0uj4hrn56Ezcn6IbYfQRUS+h+0WQzeQ7pbFGK1nrpSz2d+4D6dg1jXJmOfeWI9ZgMZPt/ERhiQAORnn1kWFMZyhTg/xwzjiaZhz+pOVRCjB/r/GQ/SQG3+fPBmerIH0amcDwkOgqzIjIC0CvtIz9XLrhotmG8oTQFGoWE0j10CtkpUGX7ftH7UIuAOV89KEz/yIWrpaf0PF9/XU8JqHeZB0pRTPmfoF9/dUfbBnkRejqJYwnxmsBgcgf3wYBgSMOMY176Js9BDAxUDIx8Hk4g4ps5Vm+a58bzJYwCzZm26PzfZHvgDO/IRKpeoSxhwOCmhlyWzN+hf4lU5GOT07h8lDylozKlOHjWblhBQKwcfNbhP2RGc3b7dNgI//EYNaNeGJMDuS5VyVUP0Sx0nXpb+WWDtkb9lRr/AAV3V8+NJ4fKQe/BQzrasWoRzr7CvKJ+qW+5P4KL/MPAeXAasC
 zoA/vG4x
 lVfrVj/iBKTLDEOacDLuzSlZYM/ygYSntF7E8PSLkVQKL8seoaMAJU/g9LHj6S6GmyowtsoEkWBxjd4Xle5CZdF1JUDdhqz/fVp5pIBm35rlSRyl9qpDwvZWmrKU5uCwPoQzI0RRSJyCUZjnqlv48KE+45kCgYzoSGoWAfxUbkB2N7piqH3FZWWFsBwiSTsBekv6bqGFP28hUyjtOXHRnvugmYlcaKb8tLsEgQOjDE+mbv5hgyzfJmF77fKBnhqMfU6/Xj1wTDiXCNMquGWE0v0kXZz+CoKQBLtZP6X0R2mg4JCMNQNGdeN2Sp/umf3OjIaKe5pxnQ/cnNzVIy09lUsGxfOsxYi3JMvyQEKZx9jOaoK3S0BGwyfDN83VhJB5fAXTtpyizwdIdVNZn6VccjevZEfDCojs2j9Ul8IJuA1PnAm+JKXLooP8xrMfjUo2uR1KT3l9UIVxAmUS6TEpUV4r8VB0q+0k4EFFhpgVzqVLYQ9DAKu6YcswH1ogjl+76hBmdNkxpsdFGwhI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 4:00 AM, Elkin Cruz wrote:
> insert_pmd() and insert_pud() currently check only that addr lies within
> [vma->vm_start, vma->vm_end), without verifying that the full PMD or PUD
> mapping fits below vma->vm_end.
> 
> All current in-tree callers already validate VMA end alignment/bounds,
> so no existing user triggers this. Harden both helpers defensively by
> requiring addr + HPAGE_PMD_SIZE <= vma->vm_end in insert_pmd() and
> addr + HPAGE_PUD_SIZE <= vma->vm_end in insert_pud().
> 
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

