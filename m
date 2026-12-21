Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0004606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 09:07:17 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 2F7C66B05B4; Mon, 21 Dec 2026 04:07:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A8716B05B5; Mon, 21 Dec 2026 04:07:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 16FAA6B05B6; Mon, 21 Dec 2026 04:07:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E3D336B05B4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 04:07:15 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A50BA161385
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:07:14 +0000 (UTC)
X-FDA: 85567411188.16.C419B9E
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf17.hostedemail.com (Postfix) with ESMTP id 4475E4000B
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:07:08 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf17.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797844032;
	b=sLQTrfLxXvWaYKRE7PS/Pd4DJr//7it72rrw+nXDBDXP5li6B/2AT2K+LzcrWznis1n36S
	B4dTm9IeOQhwnatPssdjxar6cgwRKn3wjOuDSsYCPmVnWEpMcTtqRSrHUkHIS2za2PEugm
	0/DlSwfBBVLU8UzoCnaBlCqxsrrPyi4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797844032;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CVV0+la3HsgQ7AjeONSE90WQOg+p2XbWG5EWXj4s/18=;
	b=vrzv6HHmpAyvIFnSGwuUL0fZ0/moPipygGYDPAV1/FQ7FSC0t+trEXVPv78OqAluKEwTCR
	QdP9yxdyqkneH+PDoGvsjV5k2roKITt0EBtypjrUDFnlHHHbre0g0mV0A7sPbjHAlo/lSR
	qWpOiqBcrI16jnYvyEBngtQwUmuehcc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf17.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
X-UUID: e10eba10fd1d11f19a56ed5b684f684d-20261221
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:52ddf222-a02b-42c0-99dd-a8b633affec3,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:52ddf222-a02b-42c0-99dd-a8b633affec3,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:9e3a61327fa7f3c7f80f37e8ea609efe,BulkI
	D:261221164458SIHU3DS2,BulkQuantity:2,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,D
	KP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e10eba10fd1d11f19a56ed5b684f684d-20261221
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 672364542; Mon, 21 Dec 2026 17:06:59 +0800
Message-ID: <e4f0099d-24d7-4162-8e1a-20f465d7c301@kylinos.cn>
Date: Mon, 21 Dec 2026 17:06:57 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] selftests/damon: skip drgn-dependent tests when drgn
 dump fails
To: sashiko-reviews@lists.linux.dev, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261221083400.629876-1-lienze@kylinos.cn>
 <sashiko-outbox-281258@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <sashiko-outbox-281258@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4475E4000B
X-Stat-Signature: iz5tcjgztdhwribkcuax6qxos4yafsku
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797844028-45997
X-HE-Meta: U2FsdGVkX197X7JF8Ik+izMtJtt0hdZ5kwsFHaPMmaQBu9OpFf0yaY6NN2Hqkc0vsaGq9xog7gu7NXBap1BKiPRhG6F68Ih56eArp2Fj0xrYIthl8olDGZ9TUIouX9QICTkRXwu5esHjrgEfTS3c6v4hpQ8SC2mRe5sJrFkBXRQSNLeIj4tDB+lsIPdxSuq29zS0R1jnmI6amXweZ+76fOlT9CjByhkpNaCgeJUfCy+myvG3Vk4/Tl/NAT/zCeMqyLp8QbX0sFf/CqHRHwk31vkuaeUF5A+RevGVvLR+N3Oqyoyo0c523NYJC+L7gaFEX9zLSS5bew+jT8bTkfoXCxJ8jXKwGv67jfKEpVK3Fx4Hn9XVOfigm4/Js0skF5yhzi/xEQ76IWUFhZPolSB8Ud8O5Vhu/6I0wKB++avJ3Yv5BA7/t38M37RK+yo+hcpdjPen9CdyC1w/I8Y05BzIzdaOkNPadWRrwI0hptSX71DFHxecM+xbGpsfNoZJQzdslX35ZRM3zMmVCmQUkN7ZfsiJlNa9UfuQXrm/WBw7xe0OGNyxyGYOsi12Mssp9t7QF2bIKyNXvRmRN32xrTrxQUeHWPQtEycpdAA2iP8WBZJaAQMMwGRN3rzlARBmIwNUDEe32CcIE4iItucB0fepMQ7XFdV8jq+x4kdA56D5neE9DLJyjZFSgY9q04CZ7Y2CUtAe/5w4nQD6WRcortglstMrok9YkZ5OdcOkn4aE3T6X9l0fNqMvDFDFhU8jakPhsK+utwdks/MXPItVlPXOVA06e3nkZBNIURXbk1KdBPDGVWas02AVBE0EbsHu1oGLND5Kks59+2aVVKt8kNdJ7A8mQKb1tuTX2oZjEFYBxrqIhKeMahBA7snRkrPCueZ9Hb9MzvrkgIeCzLefUvmPDcw/yTQdPyRazPx7wELsKq33cV19/s342K99Bt6WEJqp5zKpQytYdOiyfbCZB9k
 KLpI0a0B
 pSvgYzfyJTjIomLmhDnKe1Mfl0l0ce0YU5KKnbR0/J6Kb9O3lR333penq7vYOdLWE4oZwed83oPK28M6Ma5cPmlscoOFBMS4byRDVoQoAoW8IvQnCcDOAbJrgEmrvlovxuhDb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi sashiko,

On Mon, Dec 21 2026 at 8:44:45 AM +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Low]
> This fixes a selftest bug where missing drgn caused test failures instead
> of skips.  Should this include:
> 
>   Fixes: 4ece01897627 ("selftests/damon: add python and drgn-based DAMON sysfs test")
>   Fixes: 10725cd2b09a ("selftests/damon: test no-op commit broke DAMON status")

Oops... They were left out of v2 by mistake.  I'll add them in v3.

[...]
> [Severity: Medium]
> Does unconditionally exiting with _damon_sysfs.ksft_skip mask post-commit
> regressions and json.load() errors as skips?
> 
> In sysfs_no_op_commit_break.py, reaching the after-commit
> dump_damon_status_dict() call means the first dump succeeded, so drgn is
> working.  If commit() causes kdamond to exit or corrupts DAMON state,
> returning ksft_skip hides the regression as a skip.
> 
> The same applies in sysfs.py, where main() calls assert_ctxs_committed()
> multiple times after the first dump succeeds.  In both tests,
> dump_damon_status_dict() also conflates json.load() failures after drgn
> exits 0 with drgn unavailability.
> 
> Only the initial drgn execution failure should skip; subsequent
> post-commit dumps and json.load() failures should still exit with 1.

The unconditional skip is intentional, matching what SJ suggested in v1:
skip on any drgn execution failure.

Thanks,
Enze

