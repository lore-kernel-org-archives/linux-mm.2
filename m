Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A6A5606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:27:23 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 886FE6B05B5; Mon, 30 Nov 2026 23:27:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8600A6B05B6; Mon, 30 Nov 2026 23:27:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74DB36B05B7; Mon, 30 Nov 2026 23:27:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5A91E6B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:27:21 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D958A1C47E8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:27:20 +0000 (UTC)
X-FDA: 85494129840.08.083AC29
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf22.hostedemail.com (Postfix) with ESMTP id D87F2C0007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:27:16 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796099238;
	b=dzAhdBVU5R42FnJzSw1+RLXndc0UzAIt36rY/aifr6esq8mpnmxTxAmOMf9w57A6I3Usdi
	MOC0I+kNe4ElhLeB5xIK8XricevaW/5O6m8EwosdzLE1UmqS4FqUssJ6Tdui8Rp6fKBiBl
	QHXSVBdxx6RCOTu3hSv156ONmlDSBOU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796099238;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GkDWlNPmYVMwmlEWO2u75lhXZ6aHol2027QpLnpyjcU=;
	b=z+G/HncHqAwYoBw7pknQ+gfkmqVojdToT9DTkwbGgVC8OqV4pW1dIj+ZVysNgeNqSxCqmr
	72nwLYAUisnt/i5I8dUU3pYlz6oAmmu3DdWDkmRsHKvRu8H82X63CiHrm/5KBK6bdeGGBv
	dH9oU3L+VWjC5wM85rbDG5RHyagJp6U=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
X-UUID: 773ddb4aed3f11f19a56ed5b684f684d-20261201
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:19644f38-19cd-4ff9-8b58-b241d8b1dab9,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:19644f38-19cd-4ff9-8b58-b241d8b1dab9,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:25355c08226c82c86b2111488da4e6b3,BulkI
	D:261201122708W5NTO68U,BulkQuantity:0,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,
	DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 773ddb4aed3f11f19a56ed5b684f684d-20261201
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 242450673; Tue, 01 Dec 2026 12:27:06 +0800
Message-ID: <4d5c39b5-0927-4e43-88d0-674de10b0356@kylinos.cn>
Date: Tue, 1 Dec 2026 12:27:03 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/7] selftests/damon/damos_apply_interval: remove unused
 variables
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, damon@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org
References: <20261129191416.92575-1-sj@kernel.org>
 <20261129191416.92575-6-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261129191416.92575-6-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: m6p67spatn4orjyjhtkpimri6rf3m6qn
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: D87F2C0007
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796099236-553478
X-HE-Meta: U2FsdGVkX1/oLuxQB803ha9FTMQg7ApJ6r2gc3WDVPabIza18FFYIGURIQG5c+sBGCJEvYxedYBbnB1l13It92OtxkkOhW5wraQa4dLZ02bqc4YJnz9EJvhJczrrhYLsx1sA0TMUKwDf+V0XzQGeZNzAUMDq841eJbEMzyPvLV2Rrg8LkIs6phFTKEXLKmkgFlf8xOj+F3Whlk6Ae2LilgGy0IV2Dl9S8s/UD13IO3zE1UEiBPZpfzBW15VDrkSyr6s3lmTvSZK+DFJDkqqcjyXyB1ZQmFcknFS3BjrPfAPWKioPeXsjRSvX/nNTu2oLvFt5npKS2xSM/AXBXfJ9tUYKjvvVKIMSJIKtycyVYCeBxPfySv5G6/4gZKmrtBW9gWSivSAmSPyj5EKB+PZB+/ubrYayYollAkKaneG/pwmhUw/ivXGfSm3Uf+SlBOtHoTFdfOAUu8famSxvXxwN8EIJcQtHwYko6he7vv6OLmYwuc/L55QJsZTlrKztk/CwVuq3AhTThAnTh+XLuSVpO6AsuoeyrYK9B9I91WSlKm86lRXdennctXUiQiFnuczMkETZd917TUR6cWL8GdUPgKwqpIZ+2XwpYM0OK+/IAUYou8y02mTDroIo8qmDr5knnwSbnrSMovA7RdT1N1Y4Yvnif/iCmo+UHLeof0ML0Abom9dijFoiv5s7hQtywkF+9nLli0786muXu8zlvg4M97pq3tfDRjaWt5N0rO8hdIIyf5ScuOEWZX95Ccbgwk7aZdfcDZTW2t3CqYys+G3tEG3l0fvlFFN6NgmZ2j7Tmz6MOY+s7iVK7zRXP8sWUBzZ8vh88freZPjCrJZ11KITPKJpSdjp2XquQ1fQxLAgwubH04wMnqH9Dk93ZC8I3p9ozOsRwX7u/ah7t2H+KXpxvIOigNk6eKDOPyGExdC7p52ud38zF7V5PyjzheSgWI+vB7XFrYnFVp6TuSZPAsK
 TMYV9zqy
 9QXCIqsrx3MIo9jY2GZCSLV1ZCDh9KbPVlj3zNrkDbKnrISSH64staWL3IFk2d6UEw+qE4W3vj+nl0ucrGOxoWZIkECgAg1/m3j1d2sWdpGmpVoQWMRLh2Zj5HOuuqfZPeowN15kNPJiu0iOlT0egUczVQ+hlwIQqKhCrepH/Nni2oM7A1L3s4pHsXg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

I reproduced the flake8 warnings.  Without this patch, running flake8 on
damos_apply_interval.py gives:

8<------------------------------------------------------
damos_apply_interval.py:45:5: F841 local variable 'wss_collected' is assigned to but never used
damos_apply_interval.py:46:5: F841 local variable 'nr_quota_exceeds' is assigned to but never used
----------------------------------------------------->8

On 11/30/26 03:14, SJ Park wrote:
> wss_collected and nr_quota_exceeds in damos_apply_interval.py are
> assigned to but never used.  Remove.
> 
> The issue is found using flake8.
> 
> Signed-off-by: SJ Park <sj@kernel.org>

I also ran the script with this patch applied and it works as expected.

8<------------------------------------------------------
ok 6 selftests: damon: damos_apply_interval.py
# timeout set to 45
# selftests: damon: damos_tried_regions.py
# 50-th percentile nr_regions: 33
----------------------------------------------------->8

LGTM, thank you for cleaning this up.

Tested-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

