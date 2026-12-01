Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7ADE9606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 06:31:03 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 9A7CD6B05B3; Tue,  1 Dec 2026 01:31:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 97F246B05B5; Tue,  1 Dec 2026 01:31:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8944B6B05C2; Tue,  1 Dec 2026 01:31:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 682786B05B3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:31:02 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C3F8F80D45
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:31:01 +0000 (UTC)
X-FDA: 85494441522.18.788C544
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf02.hostedemail.com (Postfix) with ESMTP id 56D7A80009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:30:52 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf02.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796106658;
	b=Z2+YTjrdNREa9Z2hblOy/6AUeYx3CovHeUQQeMBzzPIlL3jHXwX6qQLYVyvXAfL0iDYjFe
	PXhzX3WHb4krUWwZLUAJByIeo3CLeP5BSqtOtfwNCwGPSMkl8V0ZbLK/I40aAg7cXH7UBI
	e/hKVpeaX4WPSXARagurrnADOuZsIvM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796106658;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1NsCUpW20xyoXBfGAmWFOY58aFqmCD90lroK20z3D4M=;
	b=g9BE1SjoSvIsrVNwdFQ8tJTAHugzgwJ0rLqRFNVcuFI8t9owZHrMOK38J8tF8XrbgtwQ8M
	w0tvB+zt9CMACkAjNcDPjWiRfQaV+F0Z7EwshfKR4hxQAGBBTMmRddMcN/QzdgU2hnZiUN
	WY85fYTCcCxSX87epridyvdooOTu9N4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf02.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
X-UUID: b9f504f2ed5011f19a56ed5b684f684d-20261201
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:fa2ca527-5907-44e7-8dac-6f06ede0805d,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:fa2ca527-5907-44e7-8dac-6f06ede0805d,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:f0883320ed94a3c9e18f1571f7a9c61a,BulkI
	D:2611301735206A8U937O,BulkQuantity:3,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:
	nil,RT:nil,Bulk:41,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:
	0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: b9f504f2ed5011f19a56ed5b684f684d-20261201
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1388023552; Tue, 01 Dec 2026 14:30:39 +0800
Message-ID: <65107f9c-04ef-4332-902b-0645f0727ab4@kylinos.cn>
Date: Tue, 1 Dec 2026 14:30:37 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/7] mm/damon/sysfs-schemes: drop redundant and racy zero
 target_value check
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261129191416.92575-1-sj@kernel.org>
 <20261129191416.92575-5-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261129191416.92575-5-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xmm35uwk93x84684eeoy8f755s7rwqcs
X-Rspamd-Queue-Id: 56D7A80009
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796106652-180759
X-HE-Meta: U2FsdGVkX1+J4Ye6B4FPrCc1yZ9HDZdyQ/mA0T+tMLTNRx6kJw5YnKOhhYgneoi2nzaToYnBhTepXFig5RXHlAoOanTExM7LFCfmnvMiX39eKEuBvX5Gvq0cIgwHFqXHtnh78qZJgLJfsf9m2j9C8ePS4r244dIWdYEjy6uU788K5K+1GAueA9vScBml6Wfr5MKrVID7WRGaBOxlGcexj6xvLFCF+gntHbi6+RYHCH/cuCQXy9jpOsmGHuhVF47koNK32HNI0I7nZTVfktJ9G+cFBYr704ltwuIaMMHdd+pYfD3+aGuzajcskY3BnwZWPVUntJrQshpAzLOWKBlT65I1xGB1qBdDccH2u30Q/J6K3qioXP7N3EZ+b0zhPxDIXfVyLBOXJanbACCyp4c/bHFVRlCkMSmRnGlyuRIPxd23h66yl6o7yq3M37n2tlngbcKBbeZNuRG4TQoeXI5Gd4UaHCogfGdLevPa7yBHE2dKodVqnhD9dpFLLJ7O5oQoV2fyyWuyXVbBURCYsG0bZmPpWwgfqEkA2LE5QB07DoqfLx8vEELeYLcz+V7jIQN+rKRp0Xk+P+G8PKE+h013Y8k8Zwxl9m2MzGsTN0F2/nXiE+kGlINs+rGqiMQbA608hcAnZ6DLCXvIr5Ol0zH2APWIQKZHwEqEdvp6s7puCJnLKznEtXcC/5Gd0rhH08sHMpcHbcDb60iuoSfTV9E4SDyXfvge5FG8yaI7QqzyFkwG2S72qW1Gkv+O63kR5X3puSE/awFRvvYO36P/Miyzv17ZIYqGNFOebS8/K5xgU1XDdpGGzVt6lgPQWiiW4GrCbJS0OlzIlVTVCEYBHBoaTlH/FtQnS8CI4jm4O1PDRW1ykl+XYWLgI9pZsDxR6PUtWZQa8JU05TrgkBvhsV2QKXEwKtMAkVCIYZ01rC2y0esmXPUlSo9dDKVes3k7LhZSJzzKe69vFk7xIDhiIfP
 bs5NSrxb
 T+qPqJCBqYQew6YvR+rW5Xg+dJSuBCpTumldTyGGqvFw04IRdQlhk3a4tfQoieZPZFbfitWl4qqh7M4EoROMrmm6GTkugFOW62fUdUmLoMC0xvrf9cVmH4M8GWUVL2So1Yz7DgkdfhVMTRk/jQfAAexDD7o7SgPC8TZ/TlL9Vtpyp1bWPddZOYMoujA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 03:14, SJ Park wrote:
> DAMON sysfs interface disallowed zero target_value because it could
> result in divide-by-zero in damos_quota_store().  Because similar checks
> were duplicated to other DAMON API callers, a patch series that starts
> with commit 610c4438fb66 ("mm/damon/core: error
> damos_commit_quota_goal() for zero target_value") added a same check in
> the core layer central parameters, and dropped redundant checks in
> DAMON_LRU_SORT and DAMON_SAMPLIE_MTIER.  It forgot to drop that in the
> DAMON sysfs interface.
> 
> Now the zero target_value check in DAMON sysfs interface is only
> redundant.  Further, it has a time-of-check to time-of-use (toctou) race
> with target_value_store().  It can confuse readers to believe [1] the
> division-by-zero can still happen.  Drop the redundant and racy check.
> 
> [1] https://lore.kernel.org/20261021005234.94107-1-sj@kernel.org
> 
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

