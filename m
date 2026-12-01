Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84D2D606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:36:40 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id B782B6B05B2; Tue,  1 Dec 2026 11:36:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B28AC6B05DF; Tue,  1 Dec 2026 11:36:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A3E1D6B0621; Tue,  1 Dec 2026 11:36:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 37AFD6B05B2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:36:38 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AE740120F5F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:36:37 +0000 (UTC)
X-FDA: 85495967634.29.D02A033
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf16.hostedemail.com (Postfix) with ESMTP id 8E84E180019
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:36:33 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796142994;
	b=XNDGtqpWw4IfKQPgW5Xd2uDdr/Zq4jVs3KavUnMIC93a9aFLQxS7acYChXMlmyaKju30lx
	G96G4yQekXseF2rSBqN4uXwlUkD854tmWxX+Cv9G5qGv61q7xsJbnUVualo4QfBtXrVSuz
	ECDJkLxGbHO91xckb6jzC6uCfh+3HqM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796142994;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uBoJ59uhyAMjxbUeZK6xjZZPKBiMISIAiHRT3NZBJQw=;
	b=E5MRZ1Fg2fmC99c2GTsAq9dEH5CcYPvfMp7lSLdYpfElsHHjtY5p+JU7ZTtamh66KB8Wom
	TP40Hnb4em71nrH75isQ8etPaTap5hKQSu6OEr4ypXx6GECmP86UqUkfU+UpMUmWeC+oki
	BtAZXWj2cbqj4/QNkDZnDiJQxPEwTSE=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
X-UUID: a3b1e0c6eda411f19a56ed5b684f684d-20261202
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ce0e6439-acdf-4be9-96f7-597afa42433a,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:ce0e6439-acdf-4be9-96f7-597afa42433a,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:7ebd913cb6c8061dba0fe4158ff3034f,BulkI
	D:261130223011N9TEAN4N,BulkQuantity:2,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:41,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,D
	KP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a3b1e0c6eda411f19a56ed5b684f684d-20261202
X-User: lienze@kylinos.cn
Received: from [192.168.3.106] [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 124471328; Wed, 02 Dec 2026 00:31:20 +0800
Message-ID: <f59acfee-cbc2-4d1a-86ee-d87715a2f608@kylinos.cn>
Date: Wed, 2 Dec 2026 00:31:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/7] mm/damon/vaddr: use damos->last_applied for migrate
 action
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261129191416.92575-1-sj@kernel.org>
 <20261129191416.92575-3-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261129191416.92575-3-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 8E84E180019
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ziz3gbutjs4ekdtwed8hbzxwgdx8a574
X-HE-Tag: 1796142993-274451
X-HE-Meta: U2FsdGVkX18EuQ3gQE5AwpjJG9hr6rQ3nEiuhAXBoi0lfpqh1lXHzZ/1O/3NBqCsniTDq0EcKC1/ioyUwT2UYFWUW+eTmpvynkmpRwEy+aSr3IIrIFac4WlL3r5x1dIfho2Z5dpKJOVbtRV3OFnBKDyDI/PcfQqqHyeyNC3shWI/ePslW14k5ovkdEDTjKvxu4lsZLxuft8rYnhDX6OkzCHgAUG1ghPuzV/pAT1y2I2Q6Sn7I+etdyR0n1bUGG4mqCDB/rZs570ioVh/t5sMXLW8g4+PY0MpWitdQw/6yjRlo7XTsPVQuKlJZItIyctW+Rf44K7cSvPpP+UU6tKKuxwNf1OCwQY99zlxp9oOI1bFBsv+LjJZdvMCUEiKY594t0oXNC2So8OwRztWop0x3XgfX+DbsKQXGA0jUrH/eZ4UswVArdNQnIEAzTEY7IUdG4xdSeLw21/8aC/NXRrkB7M9kvMDFSJG2ZNqq9mUbV+YjKSQhw5QqXESp1cpuDY/4Nrl/xBP72Jn0vGRdrazM9CEGCXe0xVf88GpAnIw+wWTxRTLFFtUGfaOrEcWXQ8ZTKwDo0APuctaAfL+NKvAvo9kUvUaUsLUgN84c2XUcBIqBr8qc9zoEMiwd5/WwcCvCbvo+uJiNGA3U4fd5p2FKZnkeSXT1mfcPRXyqyTSjO4J64xH1+5RQ4cpX+3YLygMNPkDvht8yOf9gGU0Hd3DXKuED2ZTuEgj7zcwMwp5HpMmgM0TiscH8XOPKPBQtgTkdEBypq4Z42FJSYgColo3ck6PmV9qnYU7/QeZOOjQVl7iXJapJYqWeRFXiNsCS7/ChT7Bs485yLPTZlZ2v3EpshqMK1no88EPV0AC6PiL8O8Wj0SEQty2xs2QSx/LNLuyOvMWIsYVEMGEpgMokze36Onw29CZ51ioNftTpajJkwFhztr1KCMBNO73VIKXlf7QgmIfNbN+sJrFJglRUyk
 6w0JBTgh
 W904kV7Vcs2bL9JNJIt9U8F2/Z/JX0ODPP4vnPvHC7QNQ9uiCTs2pH0fv9hVj14snf6U43mLP9r2oEM81L2VU4cLXsUu1Lya487Z9GBWA1pvEFYicXSRpjUOlolmG4Ji2cyjxF182RT3oukNi7nNauZeGJ97xazq/dLeWTECBrURtkp6+1tHAIgyOb7sUF4eZpQEHh6v8fVndAAQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/30 03:14, SJ Park wrote:
> To avoid applying the same DAMOS action multiple times to folios that
> are located across adjacent regions, damos->last_applied was introduced.
> DAMOS_MIGRATE_{HOT,COLD} action support in vaddr is not utilizing it.
> Use it to avoid unnecessarily applying the same action to the same folio
> multiple times.
> 
> Signed-off-by: SJ Park <sj@kernel.org>

Nice work!  LGTM, thank you :)

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

