Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54485606A339
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WlnOZ8dO
Received: by kanga.kvack.org (Postfix)
	id 751D36B05B0; Mon,  7 Dec 2026 12:31:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7294C6B05B1; Mon,  7 Dec 2026 12:31:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 667C56B05B4; Mon,  7 Dec 2026 12:31:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 42D456B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:31:46 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D4E9540AAD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:31:45 +0000 (UTC)
X-FDA: 85517879370.13.54C8B3E
Received: from mta1.migadu.com (out-213.mta1.migadu.com [95.215.58.213])
	by imf07.hostedemail.com (Postfix) with ESMTP id 83ECD40015
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:31:43 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=WlnOZ8dO;
	spf=pass (imf07.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.213 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796664704;
	b=lIIYleNs5v3BheGNqWt0LIa/V3QCB8yyHQSQsSARild2L3ls1C1pu/nuqX57mVFKQ6iNhN
	yhgWXXmTSKLMMaIBmmLuS7QkiZbeXSYDEvG8c6gps8WOwrVou01cWjquMXJ1gSfMwUn8pV
	dCIfduH0wdjFsKwaoEedx+dLDgGM95A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796664704;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xc8uNkZ5RNpRoxXpZ5VABY8dJYORciu+OdCcT9uSVFU=;
	b=SWkQ8jt8NYSD1u8s5U7Q7u7uHmJUdDnXjyhysf4m9DyMAzd8/NwSReCt1z+vauLvKuYAMb
	iF72lv+qebv/xhUoi3CVATC572zPqkhkDmSioXOUaR1s4kb1aYI8K9+wI325sdOTHS357p
	7IWoBSu5iH3OutE1JIKaUHCTM217GEQ=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=WlnOZ8dO;
	spf=pass (imf07.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.213 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=itWrZq//3ghNHqSQNGg8b2x4fINobdjSNmAwjntSMCg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796664701; v=1; x=1797269501;
 b=WlnOZ8dOr/c5YkCZPjxJc8fRT8qne8w5/jcn7IegApA5Zn2FsEQgg9BlZzvp3q05ZTfqP1N8
 kTQN492jj/Rc/on1obR2Sqksawzj8jbXIe08qqN/T19nBjEP+sLMBhK779sX0HKu2UmWL0Yfvbz
 +5vELWfiCRYZvYkAFejhxGh8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id a32ce74808a30efa;
	Mon, 07 Dec 2026 17:31:41 +0000
X-Mizu-Trace-ID: a32ce74808a30efa
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 09:31:38 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Michal Hocko <mhocko@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Roman Gushchin <guroan@gmail.com>, linux-mm@kvack.org, LKML <linux-kernel@vger.kernel.org>, 
	Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH] mm, memcg: memcg is tracking changes through a
 dedictated git tree
Message-ID: <axbtVBtVsDisxZrh@linux.dev>
References: <axElxOlX-36DW-nn@tiehlicka>
 <20261207140755.25489-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207140755.25489-1-mhocko@kernel.org>
X-Stat-Signature: u369eqyxnfmdgu655bik5qfnfhans3ur
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 83ECD40015
X-Rspamd-Server: rspam01
X-HE-Tag: 1796664703-605497
X-HE-Meta: U2FsdGVkX19pKMatW+r60g85376+f1M2Jct5nxf/llxYPJA9Woc8l5Tvgak6siDKHBCXMxlE2Jq7DsLmJfCW9/NhZm2DVgA1IwPSY7FaeO9ntjxCVS+5iqp5Tyij63whUJ6zBVqIFQBzs5JUbTUKmvDZ9KXjeOeIJa32g08ixFqtWSLff3j3t+2kD80M389T/V2pqIubjo3z9O0EsYHJrLPSdyv9hhK8bdZRmt0YhaIEZGwDNNVR24G2vdJ0J4ZGAC6JHBoWFL/V68LVZ9wDubiFya1DRiKcTFi21/6IRF8SOPPqEE5J1HtDd2YqatOSuz+8EK4oiEE0SoLNBUurSCBkzVGf8WCNWXfLW4lVSQ4fueX2hr/Erq1A2KFM4Eji+TIfseE5dByUCnp8umEwdCBU0asv2gmxKo9d/tEHk9auGgaF6gxPgMhjKGys1qj6T3gsyJQhy3ksmALf3n5lz+Ym1nZnAgecI/zDJ6nPCTzNhNc5iCBcTC0cRdu2pi+49BPxdT8n2c7Bp8DoI6fZsL3EFvttEizFluMRDOejx5fuPw7rUvy4iVFWgwdd0ATH2u5ff2t0tNSecudaiRHZYzn50QU51vfO/EvOrL4CQR5q1DuVL/hpuEl/5V5u9FSsG8X91+M/JyLpUUrIFXNp2WFiQcrckKWRS4sx25VzIb9AhzduOwiJl9gTYvb6WLh/r65IpjXoG4SU83NDVK6gMhqBn2XxO1Yg87Hvl01IG2YkuYJHShpnJz682coFgLjEzY516k4TbZDKynLmB9lPnmf8TggRnqREH+puWvRyGM8hFA7lui8s2zygTkde+4hBu0yrA+qgiowSG+Z4R6KtyM2JJesrU1WvbRrbrbfTlThODDqOMnWrMk7V8fIc7/wQtU2MhBSh/8LC2XMjhGz1BZUF2DHHocAnvBWEijYMp9g9DrqFrlgadSVod5GubP7z/F95dL670kQsHrfJRq4
 jIcRT/wq
 sR9fsaKK2Md+dob42IwLhQXrvW0P4ug9wC9kM2+6plkU/JBPDCSuIvj2tdgYtgEMUI6Gv+JwKvU0pOLCpXtkcA3uhQ7OQwFuRoiI8L89J7kwO4Puxryq92HYoKenBoZXDK+2B4DBufGpZ/cywTtKGJIUJiKTWcQvke40M47/CnHAsL+7eyNf1fOuq9302TdymF4csJFuboPNOohU/8uDRsnIuf72Q3+4BCJJj5izmlZoG7Jo+3iIGcXj8vC9qtcM1EU5bU99efOaIHueARNo99oVfPhSvubaUV0s1oro0Q0gEOTtSPTF2PIz6osCufWcmrSrJXuBNuBcRTGSIHFiwDqKeeFpHMH+hyKTZv283cS9Uq9gWYE+ll0ZPghbAN/i5tSBPy9cK7cAwwiwZ3hoO8swIUCzYaHfZzUN0TnUmyK5LQHpplSumNkFkxMgF4vNi7k/wslv2j5k1rem3U5HITqNcwadF5rQibbJIGARdDyvrq/0wKQMlF+mFQulSvI35FhjEwqsN81eTEQZ3GIqhp/3yxOLDfRhWnwfipcl91fuBjHPGtr+N9zJ5Eg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 03:07:55PM +0100, Michal Hocko wrote:
> From: Michal Hocko <mhocko@suse.com>
> 
> memcg related changes (those that are covered by "CONTROL GROUP - MEMORY
> RESOURCE CONTROLLER (MEMCG)" MAINTAINERS entries) are maintained through
> a dedicated git (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git)
> tree. PRs will then be routed through David's mm tree.
> 
> This is effective since 7.4 release cycle concludes.
> 
> Signed-off-by: Michal Hocko <mhocko@suse.com>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

