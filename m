Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DCF3606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ctl0PhKb
Received: by kanga.kvack.org (Postfix)
	id 5889B6B05DE; Thu, 10 Dec 2026 08:02:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 55FD36B07A6; Thu, 10 Dec 2026 08:02:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44DA56B07A8; Thu, 10 Dec 2026 08:02:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1E3806B05DE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:02:38 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A19431406BB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:02:37 +0000 (UTC)
X-FDA: 85528087554.27.CFA1349
Received: from mta0.migadu.com (out-138.mta0.migadu.com [91.218.175.138])
	by imf31.hostedemail.com (Postfix) with ESMTP id 8EE9C2000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:02:35 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Ctl0PhKb;
	spf=pass (imf31.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.138 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796907755;
	b=lugAw3+t0kfURODfayO6Sr6NjK3H4JfF4a2y8kaqWz0ItMB8jsVcrnVk0Y5vTu4bPb8PZu
	GkJOWGKnPbnbZGBtPftckI7eTpjArRCKB63mqrIyuMFlrmJVQoMS0vaFT6lOLBVOUqnNhC
	C/IHL5EutFOIIl8OoygqLvbsFe0h5dw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796907755;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6sEY7U1H9xK4wJmFSS2pdyQ3Ple3W5rZ0KYDmS8KO10=;
	b=G0d4+eT+geqf6AEKWS/aS+k8rtqBNST+fHwM6dbxh1wpU/or3aX7bsli0n6uhEWu25KmFN
	sEZjBA9gqf1Y3P4IVhsnrf00I12p80cmVf6rvDVmIIOMyv/etF8Td05HgEIGj1zMeISXO+
	7RYDdo+qa3ymwH03k4HqlJLAp3OZXd4=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Ctl0PhKb;
	spf=pass (imf31.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.138 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=XviYsbFF3P094mvH1AiRXSxJo69Ydzqld5f2oGS6uXk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796907754; v=1; x=1797512554;
 b=Ctl0PhKbB/hgqm/hrBtmJJ2pEOQsOjcDjAmqwJMXoEbHe6rvtcSq/dd1dR6bVz1kJGXjlpoN
 H9zcoJ5Rap0ponEkml/WtfjSxoSoeVzAasZIEVCATaArjCC0dsZ61RPfylUHmvwQU87wpsR1vWE
 IOOqtjJdE8p6xaamjz5Q94Vs=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 82ca62ba23ac5091;
	Thu, 10 Dec 2026 13:02:34 +0000
X-Mizu-Trace-ID: 82ca62ba23ac5091
X-Migadu-Flow: FLOW_OUT
Message-ID: <06f2a050-799d-4807-8eb0-4e414c4de154@linux.dev>
Date: Thu, 10 Dec 2026 21:02:30 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/7] mm/hugetlb_vmemmap: rename vmemmap page list helpers
To: Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>, Lance Yang <lance.yang@linux.dev>,
 linux-mm@kvack.org
References: <20261209113010.86993-1-songmuchun@bytedance.com>
 <20261209113010.86993-3-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261209113010.86993-3-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8EE9C2000D
X-Rspam-User:
X-Stat-Signature: ed43bqqwnudxackgskn9uakgpqy5pju1
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796907755-466577
X-HE-Meta: U2FsdGVkX1+e3NmDlKNVnJDZ7hNtF3K3i4Y97nfybxXrrfTuHo/GGOEAAOgFn4SGXMXWl7RJfychFPRnDcx4irrP/Lxep2erDt5aPX6bcFps1fc6chaAi5J+/Nz+N3WD/Bge0S8aiZKCCQLoR1urIwGD8gv79cuayX0jpsfIsi3GoByv37aP6LRJNp2TgDF4hcIpe2Osms4wooAludANCz8pTpyV8AmL+DmClA+UVKeWHhiT7W7Ak0FPI/Pl792ItRM6AQ9hRMzuIS0Isfo+7zdtG9FYDOdRwiN4soJPzOAR82/lVUlIpjn8nlvCdVq6Z53ryuW7A8D7K8sHVZFbhPl3PUGzr16ASBSRWvBN3kNRh/3jGkUFcXCIa9Ggq4P48qc+wLuPfvS0FjTU4qAPwp1CWzyCJVNuiY7CkLhXzIn7bLddHBUbHHgfS1gM5OtmHtzmz36xB6wiqRaeIw59hwic8BtHKSM3jrwBNv+RbsOve3h4pSsrjzTv5VYLedgA3zeA/nGILuikhGYQA+tsONwFCTulLjr5lfbpzYuFNTjs0wYNrWwVJ62rETR40YCKIPVQ7oQ2binDHOSZhcTVWc/Qyfe0aNSVL+v+snO82eFQeygL2TKoufSdQaP7QxIf4Vu2BugZXPtyrlkagfxABe5ZmOTiUsni3HQGoKH0dcw0vkxv+dls9cYoMo9XOj/2yUjW62bICf5MMI5jKOGZhW73SD5igjKwLvdOnXxJQK4tVR44OLAGzvUV2mLX9y3Yq0n8hu57yNmE0y8lG384DmgJlRJCffw/lLA9wyZTomBsSG/6LO0od/AYI88ckdTkNnNwjzKleurg3c/PqEDIVOauwn6HgJISXe4Za8KunMZZZ8tKlIGSKC6k0hx79CpHKa2roFtnY8RUApVzH4hyWm2ABnbKkGv7DRLff2cLQ9IAihoO6E2HTmHLm0/2hwklF9r3nrqnG/jM/PZkohk
 MIDGolo7
 cwucFhpOHhwKWGY83iYfaQoc4I5J5M9yR7ISAvjsZHdD4PeIjc5k6DOZ4ZkJTn0ZQ7/Dd3UIwjw6XOxNA/cJPX+cN4pswZlGqqqo2yi9KH1dTe3xN/Yk4zqVIumiNwZjEbW6Dobag3IZOko1jpjGrs5mNySfVAKaTN5Pj/gDoPRwnzRrnQcJy3zuHM1x0fMoEFgaHhv6x4fp/gS+tyfW8gDR5EQuUfS0X+x+t4u9Uoa6nIzIzxO7pj76i8SdGm4sbOVc/06bVyN2ayzSCAr2OgLi5Fpz9sLDEed93cVsBujgdJQobnayoWPwXKJQWdnDAjZhEGvJStG6KjW4nlcfEX+2ZdsLxscYNgeFAwGviG08/l0zCMqZXdN2lDHHRl7V2n4igVgNRcaMZfR9vLwgilfDfF5zyoX1QnVyXWnGvn43CFtLfvBzKI0lGX3ID/pJoCZvmJdY/DgnzpUwiIPPHxmEQlahbiJ1+mTrsiHz/tk0pt/5EKmuzKmUhpF2sy2cgHHr1QF3Fu7ZtBX7dvNSIYqcdBQSsj/ZNTK+7+ZVhaAydM6Yl22zOAtP2qg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 7:30 PM, Muchun Song wrote:
> Most helpers in hugetlb_vmemmap.c use the vmemmap_*() prefix, but
> the page-list helpers still use alloc_vmemmap_page_list() and
> free_vmemmap_page_list(). Rename them to vmemmap_alloc_page_list() and
> vmemmap_free_page_list() to align them with the existing helper naming
> style.
> 
> No functional change.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
>   mm/hugetlb_vmemmap.c | 14 +++++++-------
>   1 file changed, 7 insertions(+), 7 deletions(-)
> 

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


