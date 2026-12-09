Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F19AE606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 22:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=GFXVm6r0
Received: by kanga.kvack.org (Postfix)
	id 1F7FA6B05B4; Wed,  9 Dec 2026 17:46:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A9306B05B5; Wed,  9 Dec 2026 17:46:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 098776B05B6; Wed,  9 Dec 2026 17:46:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DBAE26B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:46:45 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EC576A80E8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:46:44 +0000 (UTC)
X-FDA: 85525930728.29.9641B01
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	by imf24.hostedemail.com (Postfix) with ESMTP id 161A8180008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:46:42 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=GFXVm6r0;
	dmarc=none;
	spf=pass (imf24.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.177 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796856403;
	b=ViM6q7wSZQNFlKB3i9nNTS0xCtmommTD05UClEK+nFt3cpGsIYOl+vVZot/jk7mM86XV1W
	bXfqAXVFdp3KodZLSP3Xb51IAFIH0EDs5JGjs8or+ytCU54pJDs3U69Aryma6T20IETzMT
	Bb6UiV11CuTaHUhxw8n7+f/494fxyH0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796856403;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AVXrm4BYHmPCTtgAc5gH9M8i3tyzjYHXrOXXUlN0rGg=;
	b=mo0AzitJaxfuuAOJ2gLUKQQogQTV6oWtzmM8okujlPQqAazvdvttP/g7dz2Pyf4Uxk9O2n
	ZHGZQyloiQZPaK1HBNCxSwTvUcnSpiqh7oSjC5//QGfudXi57vYBVcPcQ009VgpytuIf7b
	IWHRkHR/aB/3sbUXekXu07MxdC4armM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=GFXVm6r0;
	dmarc=none;
	spf=pass (imf24.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.177 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9495f083657so160376785a.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 14:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796856402; x=1797461202; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AVXrm4BYHmPCTtgAc5gH9M8i3tyzjYHXrOXXUlN0rGg=;
        b=GFXVm6r0ilKXxqvMj/7mhcprn5u9mwwpx827HT9aci9NrxitODujzqubH6sK6dt9Oo
         jmbChQQNlXpD71gAiw6Ce4R6DhKepCI+4LW8WV8rR+KFUB7Fa3RWW3Ph8v8zcQ+01h1U
         YabMNQuNxEq5dKON2yUkXAoLYxe7d/0GvB43dWchS1KoyLVkC5P+5hZO78oD4EC0/WKQ
         7jpPyHFtNlCMHBcfMpiK7uJ9vu8J0qStf80q21Ar5DNh7jCMxlL3aQkCLPCkBrOvL7ao
         /ag3eP/cV+KuDehNJ2eoRGpVaCB4Li7N+tyREtYmJndtkeR7V0zEk22WDWxnzdxtipcM
         fTNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856402; x=1797461202;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AVXrm4BYHmPCTtgAc5gH9M8i3tyzjYHXrOXXUlN0rGg=;
        b=uguyTTzeiNs/wGRsm4pezaOIOIUnRB/jYZQfFJ7Y0v3QIbEKb6Cyvw6YDHHPGwqK7g
         mJErHOQN0pa/x1x4NoExTZ88AFZgYZAHQo1rILDDZVoD1afrd2uD/drJsLk9Z/62PFJB
         9RiGWAJ42SJIz0j5jmYZRZ295urpdM9qFX03W7deKif3uRp2WYJR/TCF0SJ5EV+fJBvd
         5z8Qm6yzaXQYTRX7PiIFlpvGDd80VLF54LdplyuJm+vpCQo/Oafn4tfl8lMhl3q3gZ5C
         f9peUOeE8l+m0UH/r/mLMTIp3zZsWWQa8sas2+32s31Mg0SxTSvwkFF+Ey+Lrvr9pWvp
         tRUA==
X-Forwarded-Encrypted: i=1; AL+hErFLspVbH6FG+B1kgwkKDXhX+dDo4OKwnsN+xm7SFi5PhD8EeH13KTKWqkNoDaNbo6usWiY0JArObg==@kvack.org
X-Gm-Message-State: APuU4Z9onhneulSEFaD9JoaB5pcDAlAAbQC4hz8kjuvmygnQe/7JxIsU
	CQuDYk6+5WefL4H/8aM/WfMFZF7pn3y883LCCVby2ZEnyvgY+q4pRcpL3vYPaBvHGic=
X-Gm-Gg: AZFdTZcBz1jbB1z+zL5zmzTTwyacRxUjpqVeKXBtc4eUf15IriCYmBZRLBiKxKZz03j
	Fjx16gOEQ3WoQGbIUbSpz2z6wsLVVnRxzhVkpVoiRP1UQqppit+ffpt5slx8QCjTCfmAxl06rbv
	MjVlqkRbKadZoVEknl7iiFbvwkbJ665pZrhO8WMV4VmslL+ZaF9jFJqJoRF8zwB2Z9NowPGzz8m
	u4hxN3Rju8USfrSNq6SHsEfet7M0HKXzhEF6CJibBZeLccsBSe9Xuj5w5yd7PxmhHf15EBQoXuG
	8Yy8fwMO09pcehC5mHk3cvVClqPHAI/SM27HcKHNH7UvAfvaVUmSh/EnmSOwldcED5QnKaBmPPQ
	iC5/pyHj4bqFprD1UCY0VEbEcPJBjo6yOymFuHKuMhSKxcfHLLoEJrCxr/Aao9x7UE9duPaBTp6
	uUTb0CFYjFksPgSCo6ooQFre0go3z222gKMNOdjkhqcCjS7c+V9Ox9wSUHzmZgxHExEkE/8stxw
	276+Vqc0XShA4EQmA5anDO06m+1pOnP5Ui4SPUA1KkzLXknloOHkzj/Rk/ZtMFYHjVZBIkvOcty
	zPeNH0Juaj+kj4rH+ZkNsRkdRlx6gUtXJ9YdsxoaPU7Kw5/Py3v4D0GrXnp6KE6aTXN12TkUSCK
	xAWC9VpyoRB3iUL2HbDzxGuzSerNI
X-Received: by 2002:a05:620a:4397:b0:93e:9292:1b96 with SMTP id af79cd13be357-94ac2ca94b6mr808461085a.3.1796856402092;
        Wed, 09 Dec 2026 14:46:42 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac41e0fa5sm291495885a.0.2026.12.09.14.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:46:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/4] mm/page_alloc: call set_page_refcounted() after
 preparing the split pages
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org
In-Reply-To: <20261209-set_page_refcounted-v1-3-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-3-9608eebc4f7d@kernel.org>
Date: Wed, 09 Dec 2026 17:46:41 -0500
Message-Id: <179685640101.3270528.5564176171911291679.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: p5ta6d7kr3xaxxi7f94a96tja9bk1gjy
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 161A8180008
X-HE-Tag: 1796856402-380623
X-HE-Meta: U2FsdGVkX1/65cLqN7A7dOvVBSJ9ez7kj10tZT6np/NGmo0LiQcH7fc9tarx3D7zdci5vxsX4ep5msRb/TrlT8K+msbdppKo36sDkajy5xySTeq1V0wLOl9R/LhYYIebZpxRcAhYu9skbW6Ne0gs8JJu8rXMYYkAB0zCXpSHr2bWwaoUWxJTF6XvHqNN1TflhdIZcQJ4jkaLl/wJcF2uGf0KW1tTHDQdI7s5skOdh54MHUeXomNIHQPhbhODKvlb0nzH3lr/x3hr/+7Z7T3Tcpq39+UMCx2dtMuUFISqKbs3Y/gIcUMA6Jb3MgKdXyLmvjHYAfWmO+lTJqtPVOPYHS2NtBVJOldRN9iNQx6eKWlHvs94jhbU3EqR4dQtnSlWnXjwp2lW1ImUgKFRy76mLxSEHH7Hij/03k3O5S22Vqg5U16BvmL+u3PC41qTQGq8jpqLzcWYs/uZNLfUfvm29WeYbFhmMosYPx9DO3jZG80amJAfUiUKrnvIjEtBXnv2vSXvRRygZiKym4c9HBcaPbUr/YA1kubG/1KzO81gvfzVrNdMaNpsqB9xWgg1NBYHi3WuwX6Nw9qbRvM6IwKHIXbpQ+lWl0q8xWRvSpElgjuT/3xP4GcifXBUsqQiISUsYfmlfRzfr0M/ipZDC2nw0nBCp2M1YPA2DqBdxrOykHnev+yMSWI9Spz70Br1tbfTORrYL466JHzjs3BOsVq0IjsJKXHuHaK1XbAC4wRe3pEAGXW6QDcFWIsMO2IblPICkxxrx30N0bFwoDyVCe450k2obiKkRFopu5cbxXH/1wZGU5o5lF0rjsV393EkFbdkU7RhKRuMNCNXXQah03MpXfo/FcBs+8ijUp3fwrhqmZcTmKiu8NUn3wHacP8n4jOD0hJi3MKsN4fc3Uh6SMa577HFhOq56g49sjdQJXIeJNOgfiO3jC+uUMXku0RUZixXSbpp/iVLxx0j8tTMceW
 MJScfjfl
 wg+ylKoiLwJiaRahzC0NU/H5AGL3KfLSNU4Fi4tcLcZTdWEvd2I/cMmcvbfs7iyiuMtgCqw3OfTlSWQlF5XX6sDgnMwuWQ8WUCl/jeVoqOD0/G0uiZsVPWXXZcNWYhmwnPcGIkUfFrh56BaEhg1FNG7u/xQDASDEVxR9pacQp+9CTWVWRlyN7Q0PiaY4EnwEsFPIWdGXmy/+3eOnxf82HzT+Ii/kmE7YAkhNSpdwZJ4XcNd72gHLnoC451APMxikriekgnPbeeg3D9/SOKNvt0Ez6QhdYyqdKLVSApOGJ45h0XNFLz9a7Q4UBPXi4XfgPynr8MSMzzS8ygZyRMbFPGNt6jNlxbo5iYEflTika3CJlzEPplxGCjKkFnpGzSjECdF+VAkSJQ/T1XuY47kZH86f28WtUePICgDhE8+A3ODZuu4CURLigCJUOZDKa08HGbC4bdpN1NcfxIWq+htzYRh/WcDUdYWHyc9DvMEZHa876Tf9oUqdcol8ECbN0qNR2YlKGD8l6yiUFxZc+jMawMxL8nVAnM56kYzJ1lJ+L802YRku0ziF7KUUJBmrOeyDVoc5/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 21:20 +0100, David Hildenbrand (Arm) wrote:
> Let's just be consistent and prepare the pages before exposing them
> to speculative refcount users like GUP-fast. Nothing should be
> broken right now, so this is not a fix.
> 
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


