Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA6FA606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=X9dbsVbZ
Received: by kanga.kvack.org (Postfix)
	id B1A826B05B3; Thu,  3 Dec 2026 05:26:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ACC526B05B9; Thu,  3 Dec 2026 05:26:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E19A6B05BD; Thu,  3 Dec 2026 05:26:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 322636B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:26:22 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B6AB8A80DE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:26:21 +0000 (UTC)
X-FDA: 85502292162.27.89CA627
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf06.hostedemail.com (Postfix) with ESMTP id 89D47180003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:26:19 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=X9dbsVbZ;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf06.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796293580;
	b=VsLbMl/wlBm4T/mSSlkiOr7baWA8IqMLSXOjQMQrZKBsR/wC4WmLKDh/rkiwZoeXvES2zz
	S13ltAP22GHMeHtqhXFQxrY52QuCtxcX6rtCHzLiAHMALI9DVADTyJRvTtMx10Yr+gukXQ
	2uzTw040YfDZYJ4gp+pkPm1J4LExSQ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796293580;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3Lqvd8/CQytJKy/pz0nicsCkb7+gph5FDQoQgGNm8Ww=;
	b=t3eCA2Tv+PuZeflXzx3sI9pw6mH6rrJsoKMl4DUDu79m+JomBb1nYABlyBWec6UFEFEcfA
	hZ+pJ6OAjdVB/12XSPvjE9COXFgLZNA3RxFp8Lb1KiXiDfcZOWlAFfjaK1bkEWYW3vTyzj
	uQi/vlELJRD7Yf7ACxnyW3tiu6PZVKk=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=X9dbsVbZ;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf06.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3D5961477;
	Thu,  3 Dec 2026 02:26:15 -0800 (PST)
Received: from [10.164.19.62] (unknown [10.164.19.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4E4FE3F86F;
	Thu,  3 Dec 2026 02:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796293578; bh=8G4cfAvmtJEtbfGHrIExbpY3kvHC8gBh0xs6nSM+U9s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=X9dbsVbZ80k5IQhLKkoxnYGCK42t71OtIRn2Df5BheSJoMHQb7TkTPMhKrcK6kxRo
	 j2EJPL/lHNcuFXtIFNOwwaDzSrO888b2jUpkfO4RQNkUcEW8xQuPhtBAzevkuSIp70
	 PBdEOwIAZwbWLDzpXReJfRrEe5dIkilPRPC5XX4E=
Message-ID: <33de2bce-50bc-4855-83e4-6f3c6704c43f@arm.com>
Date: Thu, 3 Dec 2026 15:56:13 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/vmalloc: skip clearing page array in vfree()
To: hu.shengming@zte.com.cn, akpm@linux-foundation.org, urezki@gmail.com
Cc: linux-mm@kvack.org, baoquan.he@linux.dev, zhang.run@zte.com.cn
References: <20261203165513646NPjqNhu4nc7m3b7zg9wRc@zte.com.cn>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261203165513646NPjqNhu4nc7m3b7zg9wRc@zte.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: rq3meoptbfaqafa6t5kgs78yg319ho7g
X-Rspamd-Queue-Id: 89D47180003
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796293579-995964
X-HE-Meta: U2FsdGVkX18cTurdH9wA8uBJMtGXogz+eHM8tyL8a0XeTWk5ZMZCvY6m7j3Ws3dKUxkEadB6XI61XP+A9U3GfiLc/78JGyAC9El7IMdEMlxojqbVNY9A8/fJouPis6hA1izdJSDfCQPIbkUS6+l2MW/ieezU7k8s+Ymdthai6wLqThbrf91Wy/kg1N5P4U5SHvQ/Do5isbxrmwHfiNQDOXrKLyFQGWZg0JCdsZsSvXKv8wtaWw/MNdezn1tPE+c2zKUouwAMb28vnHwtg0E05ywMGsBKMKOn4LIR3YVCs2z/5G2qkoblqidwcRVXp+3J8ItgCtINmqF1aEuDTWXREVEKgxwg/j74CjDjqt9n2ly9Cr2O8WxY1pskSE/inKKX7JqY+E/kuF4B/nIwb449+bVki9z33OvZhVZ7675jghD8AQ57B4JJG8dXBx6FPzDugklbqiItzxgvIuOt7eRRuRCI1vIFpT6GoQmX7olmkVqSqeqeFaAkZC+Gk2KImSh4nQ9TmFVjHJAD2Q+PxggyhWlRnd0d0f0c5BWgvhBr5BtDfh2g2ekO27f7z9ewL4FpZchG8H/LUKf3jQfgJgJ4Q5WYWNKYETjtk7e/Idzo7ITHsAV4+9omzke6B00Y5BWSH9sFV4hHLxEI37NHcl8cXIb1/I0pTsTYhAr6cSXkvbCkUmSi1bqus+RBVN0e0Whil8taoTT1GDW32l784KV4YFHi5f0Z37vWQ6tf5Gdw7oo4pBjkLMargbAyzWBwSZ9uHljKzKl8qNDFfUDa3X7aUTDsgE5bx2igph5BctRalc1jU5P7E2TBPZplVLK7lyPDZT7UudsjhMAkSCDnKdbSwvDjtPGkH5IUJY2Q+zQCYmFO26T5Q2N6BFMajBLVOfcY98NvpY4WR6WbkqIXk/AEW4dv9uWuQ0WuzDgOa6gylmbJNGwTPIXeAuSjZu/c1KUqODZqeyp5O5yJl1k8Y5D
 CK7dZIVK
 DQpeEWAH8nJxeKqmoBI0oGB7XTzzxwE83zpF3KviLMigITb9iT8hRFlCqd9+7EYsqSYWLzJUmMS9mSLkfur+vprZVcxsU6Nw7zRzwRlAKcyX4V1VVzF+fI025W8QqRFdhYglVrt4b3CrluxWNpwn8+W7pC/nigZIVK82Z8h6J+CL1nl86yX5mMG0EcWwGQv9hdI1WlCCgirTylEh4RLl5NC9jh20+DI+FwJfJkzgR9LxTcqrEVHsdhWL3kkWeXDF+Tc+ip4OPEwfiAu1Lwk42hKGs1KgRpMdHSdx35P3pwfxlkLWi6rNUU3otWIFMlQEGRTmglv0Y53DIPIN5o2psbA8kPY7ZJdXXdV+ev0rbvDRZQUUtAPAb7dVgxE1YqgtpE9kUzw1LgMjDqTwunYoGsoKO2dpNe4MIC9mM25g0cFkedCywN3BRJ/buDM++r3fI/Dd2a+PtIlAmiLa9oA1Y70kuuML0TlvrYg3aYx9rDXSJNYbRrRnmDwSKn3QBRV2oohrtH50XNMw9wZw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 03/12/26 2:25 pm, hu.shengming@zte.com.cn wrote:
> From: Shengming Hu <hu.shengming@zte.com.cn>
> 
> vm_area_free_pages() clears freed entries in vm->pages[].
> This is needed by vrealloc() shrink, which retains the array,
> but not by vfree(), which immediately releases it with kvfree().
> 
> Add a clear_pages parameter to skip clearing when the page
> array will be freed. Pass false from vfree() and true
> from vrealloc() shrink.
> 
> On a 64-bit system with 4 KiB pages, this avoids 2 MiB of
> unnecessary writes when freeing a 1 GiB vmalloc allocation.
> 
You could run test_vmalloc.c and check whether you get an
improvement. I expect you get it because that benchmark is
very sensitive.

