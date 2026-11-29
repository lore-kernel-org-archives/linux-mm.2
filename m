Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A286606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 01:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EYxcSUxJ
Received: by kanga.kvack.org (Postfix)
	id 9B9B36B05B0; Sat, 28 Nov 2026 20:05:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 96AE26B05B2; Sat, 28 Nov 2026 20:05:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8800E6B05B3; Sat, 28 Nov 2026 20:05:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 66E046B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:05:20 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F090FA07D1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:05:19 +0000 (UTC)
X-FDA: 85486363158.19.387DF67
Received: from mta1.migadu.com (out-243.mta1.migadu.com [95.215.58.243])
	by imf10.hostedemail.com (Postfix) with ESMTP id 30AC7C0008
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:05:16 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=EYxcSUxJ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of enze.li@linux.dev designates 95.215.58.243 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795914317;
	b=K+6QV8232K8l40JndVK6Jbh1I8CSxe412/FNuukHePbYbQEx4lVv17aTssGFq62FL/ZB52
	MNYqtQzoy/doHC/qw5QG6eh/UPa+hPA5pNNcIcKK3o01CGeNVa7MwR4RKKGJTfdqfNjLxi
	odDk51ZiUiJxKCLMPCDemmCTkz5w+oQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795914317;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dGwjMuz26r5V0yqqpFSc7jAMcGnZySPsSCVZtPFXuWI=;
	b=Elz+HVuux1Pz3i3P/RzuTU4aN+H2moFYx37bgPlvuik63KPtSBmQ3jkueMWCUipuBSJ0TT
	v8ep8VuIv+qPDdccJF+Tsexl6eT2XRpWNd2xoc9AsQln4Zz/elnEacOIhJR4dKfktRUcyu
	uJXGM6Yo2PCHMOe7YBda0meWg2kPO8Q=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=EYxcSUxJ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of enze.li@linux.dev designates 95.215.58.243 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=6u6F4y6Sx0faI/WKgDUzt8dUtNt26aZ1VDg7a5jSHug=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795914315; v=1; x=1796519115;
 b=EYxcSUxJwvr+6s688UEsCyB5IOkEm/CXZIBvzYQfdFZMEBfXIFpDW/vfLXphLd1yTVf8qaPK
 HYMNXmRyGyiuzHT2aCW9ZJbIOSoKF+/b5wuDqxZubrg/U4vdunoO3V43FLZZsl9zI77aLnc1esM
 Ktk/bKmtI5YjAaYmCaY4vc3U=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id a593a845cf2fe5cc;
	Sun, 29 Nov 2026 01:05:15 +0000
X-Mizu-Trace-ID: a593a845cf2fe5cc
X-Migadu-Flow: FLOW_OUT
Message-ID: <4df1f9a9-be82-4f7b-86a8-e75fcb82a27f@linux.dev>
Date: Sun, 29 Nov 2026 09:05:10 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 2/4] mm/damon/sysfs: use damon_sysfs_cmd_names in
 state_store()
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev,
 linux-mm@kvack.org, Lian Wang <lianux.mm@gmail.com>
References: <20261128222959.585723-1-sj@kernel.org>
 <20261128222959.585723-3-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261128222959.585723-3-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 3b17pbdbc6z8zxesjfbz6fi4uyj53i61
X-Rspamd-Queue-Id: 30AC7C0008
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795914316-460002
X-HE-Meta: U2FsdGVkX18rAKiMMVL0qfiS1MqFXdhDx7B+O/Uq0mXOWXokIYMuxWk0pKpYsJjBYVmAUnNZuE8hZ62R2krgWh5I8ObNw76fEcABKFyVqEdPZw0p7B474nkV9l4sEVwn53OJm87Xj4S5NUe6jYl6WYKORMy+cvFXADLmCqme5acOvHQv4U+MLdlqSS3NGyjrBE7rf0aRahODt3QLzKuEOLEauwnplOmNKEVX4E+m56DfnMAYgd6gbPGszpiuZo+MtZakvRyw6II5xS+l++gMeKxzItu3MDdHyZJWvV4cRcUP89fTAmce4NT780E2DJoTO+LFJHa3bYuKWv4ap7KtErbxGOI4dC95UcdSOK3a7seDc9AfX+A2wz/FHckyR76nm7qoDWoO+YGTFF4796eGucp1Qs3rq6uP846haTcxD1J32ZrRMmHNWYObkVIJqzXx/mwjMN9B/1nQdirLJFpHzxp3tlOWyBcU4nc57i06qF/UgMwowsXu1MTu0zz+2m1YztjR3RKxCEhfAxezWPxXuSJUC+wXRPrCcIclgsbHrOMPJDUN8OdK6p4z44i9QQWUkQ4tiRH/6zNfVglY7GZB+Ax2i0EK43yJ493tYVEZWR2vkQQtFSXyrPfHWO2mDOezGhtUBC3NEQwp9g8wEqYoS59DdexTQs50Mw6K/fCIerzWnpzGYE5wreP3Xgt8tid7Ghq5lXZId8e9T+H9G0YdJUQysY+WSFgCGGyxplbWKuU/OgwrSpE9JlKBcP+aIU4V6Tl7C9gK1WvgQ1In4okCw7AOaJ//QUN4sXvS/eaQszrNVTJu/qAL4azePN3zKF9pBAaqZ9hQ3TsZKxOtGkj3exA56lFw2Nl72Ynzq7HTDrUkZefkUWQZUmXLDOQqDr9yy/23/gUHQ31kgv4+8SiJgorehicztSp7t7J2WqrUwi2vG+4GJv7cDBqX5anucZorpEr8v6n9amBDi6c1BNu
 N086PIy1
 ZqLW+n41Pk/I7B7YJ6sqNBITQDhuQCF14mky6fS7SCQSpzCIZvjXzPQ+GvV0hHiwxqY/UcuMyC2KcUFF16N4GWFjWsBJsC9H0slOSTuWnvGiRLRJqMp5O1ZecmxDiNoXcyaEQpENxHnzBbBgQT42OKcnYMNS9iHd9V9RrjFvATxws7nlkY4ngxSY5qHZEtcDexkinp28PgKt4EKxUylNfTTCP32BJmujEuDCWkpTChaIV30lSV39ZsZegEE42phUtGX1/5fX/UvRYGOOFfhiP45UDTC/Xe9N1WDC+n1S6qiTr4gmBmvLxO7tNJDWEk0DleWJj2p+XEoxraRUsiqCAb5yrSCyQZ9mJzoYCG6sQsQBRBL+TRC2whxSz6s6UMtqsFERAGjP0ZJFO/Z59QInEjken1vJPlZvsU35CD9+IHQKhb6mnQJHSYLEzDrd21jL5lAO/BG6hSu6xXkAOzC3+PIM13u3gJk2QYhBXcLhptkOz7iZc8zzjNyTgPyWIM+r1P4MQ4sQ+IRvVciOLHekd4BsJw/Hem//tSXpP1ih2B03hJvSR2oDd9Wi33dVdnBhNnWhzO0fbCRNk0jMQ8iFBfe/T9SC+aZ3p7nEX9M2NRFDxddJXurdR3D31rJ/MAGUJ7diWQAwZeHrnNoTPuZlJhdD5RQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On 2026/11/29 06:29, SJ Park wrote:
> Update kdamond state file write handling function to use
> damon_sysfs_cmd_names instead of damon_sysfs_strs.
                                 ^^^^^^^^^^^^^^^^^^^^
One nit, the commit message here says "damon_sysfs_strs", but the
array being replaced is actually "damon_sysfs_cmd_strs".

> 
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

