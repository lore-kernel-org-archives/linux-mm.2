Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE1DE606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 14:30:23 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id E096C6B05B1; Mon, 30 Nov 2026 09:30:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE60A6B05B3; Mon, 30 Nov 2026 09:30:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF6CE6B05B4; Mon, 30 Nov 2026 09:30:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B23096B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:30:22 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 47D6F1C44B9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:30:22 +0000 (UTC)
X-FDA: 85492020684.26.35F5C14
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf11.hostedemail.com (Postfix) with ESMTP id 3042C4000D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:30:18 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=none;
	spf=pass (imf11.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796049020;
	b=kRvq1oNey2uviYX67uWbvi16eUUhih7hQyBO8vNRuTqlkL+QIkx4R00kz8oDj6pEWGecPz
	X746VSPSmD/Cn+jcqDFq8VQcL8/kHERxnT6l5kcpBi8qxmEHR5Zusi9nwU1r5vNV+tNMB9
	DBFw8agH4pWi3906sH26SZUw5vYjZZE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796049020;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AjGhjr88kxZNxWDsMwS2HSjaT/mvZQO4L2pjpEnMEiU=;
	b=xW0HGfjz4zlZgzcegIjvRr2t4RuSqf2Acc1Cg9Nhgde0qqgasCyfFU1Cu7pHI8DsRobGg4
	uhvjuVx4CgHgTClAvNQkA2sDtPRGsicq8tQFsmP6x3cqpzv5X/N4bokOQZxtbVl9qOhjmI
	NWpTBbV2lW3jxPxMxoElRfw/Ve3ut5g=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=none;
	spf=pass (imf11.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 8a7d4ddcecca11f19a56ed5b684f684d-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:bedbb694-38cc-4ca5-991c-ca2c07ec251e,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:bedbb694-38cc-4ca5-991c-ca2c07ec251e,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:6aa1df78b5b07139e077b8a04c65f432,BulkI
	D:261130223011N9TEAN4N,BulkQuantity:0,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,
	DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 8a7d4ddcecca11f19a56ed5b684f684d-20261130
X-User: lienze@kylinos.cn
Received: from [192.168.3.106] [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 933363749; Mon, 30 Nov 2026 22:30:07 +0800
Message-ID: <05605ddc-1740-48af-b1df-6adf3a6d0b4f@kylinos.cn>
Date: Mon, 30 Nov 2026 22:30:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/7] selftests/damon: remove unused imports of sys and
 time modules
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, damon@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org
References: <20261129191416.92575-1-sj@kernel.org>
 <20261129191416.92575-7-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261129191416.92575-7-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 3042C4000D
X-Stat-Signature: 8pkm8pqmikia13tuex64i9388nof1f5q
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796049018-106809
X-HE-Meta: U2FsdGVkX19rzKjs4qDwtEdSnges8EEQNeQinbEm9hOiC0nOquXk0YzAQBjYQWI0Axc/p86+zgfUmfdVCKN+Yma+F/1N39wuDArDKhbcDt3uzCeUyd5cg0QsybN71psIDWdi0D+6bYyzSkBtA9b1fiew8ftq+arI9k7iHMrSeLmxZHL3KRb0eH6WXXMEgLKX+WHfvyQkuaGyuiV5IJStMWudk5hJOqGt6eNfesgky4qBKvSTPji2suuqGpvYeuZAwh7c9aJG6othS567geEr6moq57SJmEBY0/GJUA2uvPxChV9lhY6h/uPPg4lk3mkqLwzNop5lFsqj96CiUIE0A+sYJ1dLjP7do2406UG7c2DQ1yoIBZip/jmzn7XiCElYCC0fyHz9EOwUesBQH5+n+EdGaSJIpREfVxNIc/BphoT6/StmZaX1I3wCrQcfbfs/ZetE6OqX82YNReAhGNd1z7SW22v2Y5gxjGoM721vYfHaOv/SEL3dmFu39bGJMIpkclFIKz4SThNXK5ZpzoPMuzTu2iaSPcEAI/JrWWGgDk3avSe+CFAcFrMsCvh7tIPhfJEa3mtSwcQI1PN4oXX93uVOb8zC1fRUoNWKCVqSe6vWwl0f1T/yUQJqfrPHcbsD9nuL3q6WLicskpPpO4A/LW0TdU9qiH6CHCIm7jJKBSVVP+fJfxnsHJtukjhMN00eXZOBR+j+lRnG7bTFm3p0ZC2MOni+o0hfoSPCUTeoV2VXK8L8x39mlgoNAGOZ4CKQssr36vDbugdpPbg6uzGC0PCDmPeWEwxWuJ2q3csLKoqjpGDIaxpnzbinCnsuo8tluHJOVEhmirQH0jYQcvpLaIR23xPgxyDAMn/vJS0hvEDPMvth3hIxIZUXax+Lodq/GgnOQvmxw9EredlWxkIyAQ53pSxZjNgqhP9GpxCXPBfEwmFBT9KG3cyOJ9v+HHGKq2lU0zNyfRcHo4RH6CG
 rA3sYrcE
 YAxPf3VIjT+nL5xxaVtnqHO5F7O/ED80VWz2nrImNROFX7yxOy3sGHOZt5XDwZ32Jfp6ZMCYSG8O9/ipE0odESA83S5cH/OeBNMpotLmZf4VA99RQpf5DUFbfknqTJNJKQgkq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/30 03:14, SJ Park wrote:
> sysfs_no_op_commit_break.py imports 'sys' module but never uses it.
> sysfs_update_schemes_tried_regions_hang imports 'time' module but never
> uses it.  Remove the unnecessary imports.
> 
> The issue is found using flake8.
> 
> Signed-off-by: SJ Park <sj@kernel.org>

Tested on an x86_64 VM, no regression found.

Tested-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

