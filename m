Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0384606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 08:50:22 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 128126B05B1; Fri, 18 Dec 2026 03:50:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D86B6B05B2; Fri, 18 Dec 2026 03:50:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F2F146B05B3; Fri, 18 Dec 2026 03:50:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CF5E16B05B1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 03:50:20 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 49A2340628
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:50:20 +0000 (UTC)
X-FDA: 85556482200.26.25537BE
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf29.hostedemail.com (Postfix) with ESMTP id 83984120006
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:50:16 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=none;
	spf=pass (imf29.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797583818;
	b=r2uFHKV6RLj5Vi7PttxtxjzxDRjbTTynCwgngYbmUmXnTHO5LOF/oYTt8dnNaCZzX08DvB
	lvWvUgrmtIQbYFZRw66OBVC1yRacpyOCAbYdusxybg/sWrP1k3JG9vt1GjjVH758lpvPTg
	c9n8aVbDs5TGG6sjpNI1Hh1P2OHxIOo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797583818;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cgmX0x0nCEcVvMWRabrtdvug/mMezY/ydapkgDvPHek=;
	b=UgbYlUE5BsUAs/18SYV27WcidvnVrGLXy6LHiWsDIZWA3rzr8aniBPEuhqFXdxmGkFMRYU
	gW8oXzG3xyQkolPbX9vzZs9dKV4F1VKfMsIEA6EMGmDykwvnA2jXW699PJrC3cVXe8LrlF
	NUNC2H4jE0ZByUp/k0VZJipS8i/ARq8=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=none;
	spf=pass (imf29.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 0396c556fac011f19a56ed5b684f684d-20261218
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:5c243409-c3a9-4c56-bbaa-2ae60211d293,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:5c243409-c3a9-4c56-bbaa-2ae60211d293,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:adf614e8513113d62fdbd49f6ac8020a,BulkI
	D:261215171216SDZEQX7Z,BulkQuantity:12,SF:17|19|64|66|78|80|81|82|83|102|1
	27|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,R
	T:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP
	:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_OBB,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0396c556fac011f19a56ed5b684f684d-20261218
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 280328345; Fri, 18 Dec 2026 16:50:02 +0800
Message-ID: <abd1914a-afc8-4582-8c41-8d2dab62a396@kylinos.cn>
Date: Fri, 18 Dec 2026 16:49:48 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn is
 missing
To: SJ Park <sj@kernel.org>
Cc: shuah@kernel.org, damon@lists.linux.dev, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org
References: <20261217145457.170728-1-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261217145457.170728-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 83984120006
X-Rspamd-Server: rspam03
X-Stat-Signature: ja5jfh6xqeogeaccwhidgbzx1x16y8ht
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797583816-33428
X-HE-Meta: U2FsdGVkX1+4t84YMdIEJTxa2LMx4hn/dd1YtrGSrooyEfardqtoTSmWyiDy02JgRIMInyz2hhK6JrTsDJsADBTEijjAZxX9IwDoxT9+V/4IsBZzno+TiS7ChyK7AsdqJl9LrjPXUOYFsIFUpdP3ALbGNZXk9w/pCmXWMXArh8H9nA51yBwW31XZY/opBcuoJnNz3sBSRx/VRD6MBN1BjWJZ204IWQFsryON5G83BYciO0jr2Ne16ZDkE6Fg4jOk1WEQGR589eXqFqAPg2W1jJdMBkbT1FklVHofH8HhbkCNMgTCTF+0BLpddowAzQ3c1V3kBxVPWQEMI3Su1VZIF2Ue+UugMQTdoEAI3DED9nvSLRxje3XhMvDujeSrslUeglOMSjEb9HTTbooB5aNX0qE/EA4QDK17vy/88rreqiTJGnApge7B3xoJzqlMKaIyA6fbYqueuGvW0sNFsvU3W7TzcP2CVgzw5WXVqLCFhfE2HlB5PI9uejDz1qnqHBRI5vHbTi2fWPI+1eAHHLrzjSt1Vqx12VvW1sdYTF+OeSloW+sGjSqU2LnZ9ZbPeveTTmSiDpEYf/mfCQDHtgu5p1isjsaL1wtRjfJJeMmF97L0S85klmhXHQxTafGoiCkgrxrwABJB29PDJ6uaT/snoE06RZBEshwNj35FWdjm3YJudDfYsuAcJVjEjsQx0We+3jjE3uzSJ1X2zoWDypjv7QPaINJiYDPsPPO6jflVn22JYkMGzh9TjDQL2+5u8BjMem0/jP2MRAtMu8pc8QvkqSZSVa0FoXS4KuwBJkR6E9YFN8B5PvST8yT3fZ48OZanjImGKb2lvzi7MY5fsHaHAKMGEDrNY/0UdzjYq91ThIYpkvvMND1xsMSa0l2i708SIlM5TQjXi/SSC39tcSmS7bp8otLrn2vKzIpDljCOvx6AXGPboEYcwzABPkcfnKcd8DzLsbJxa70sMcPbvg2
 yPORbNb0
 B7deUPjb86IUPQ9TSRzOu/dQc9Nj9CS3TgirG5HlGc1m75hFu8iqsMiieMbYopD6FZCBRhTOegxgspzNk2WYr2WKoIGXIND9kf3v2Apj8yB6NIP8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17 2026 at 6:54:57 AM -0800, SJ Park wrote:
> On Thu, 17 Dec 2026 21:33:03 +0800 Enze Li <lienze@kylinos.cn> wrote:
> 
[...]
> 
> Thank you for clarifying, Enze.  But what I am suggesting is changing the drgn
> error handlings.  E.g.,
> 
> '''
> --- a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
> +++ b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
> @@ -51,7 +51,7 @@ def main():
>              dump_damon_status_dict(kdamonds.kdamonds[0].pid)
>          if err is not None:
>              print('before-commit status dump failed: %s' % err)
> -            exit(1)
> +            exit(_damon_sysfs.ksft_skip)
> 
>          kdamonds.kdamonds[0].commit()
> 
> @@ -59,7 +59,7 @@ def main():
>              dump_damon_status_dict(kdamonds.kdamonds[0].pid)
>          if err is not None:
>              print('after-commit status dump failed: %s' % err)
> -            exit(1)
> +            exit(_damon_sysfs.ksft_skip)
> 
>          if before_commit_status != after_commit_status:
>              print(f'before: {json.dumps(before_commit_status, indent=2)}')
> '''
> 
[...]

You're right, I tried your approach and it behaves the same, with a
small diff.  I'll use it in v2.

Regarding sashiko's point about 'which' being unavailable on minimal
systems, I'll fix that in a separate patch to keep this one focursed.

Thanks,
Enze

