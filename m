Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5161E606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 07:10:04 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 4499C6B00EF; Tue,  8 Dec 2026 02:10:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 421F16B05B0; Tue,  8 Dec 2026 02:10:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 310696B05B1; Tue,  8 Dec 2026 02:10:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0572A6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:10:01 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 67A5F1407B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:10:00 +0000 (UTC)
X-FDA: 85519941360.05.B66689C
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf29.hostedemail.com (Postfix) with ESMTP id 02C44120006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:09:56 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=none;
	spf=pass (imf29.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796713798;
	b=tqp4jVvCDHShPqZ9XTwBBJdTk2BTqzMcgZ95Trw6kTlGFzZ7mwf2zw9iuZy0/N4PI/iMQO
	OAIdZh1+bWpMoQ7H/QdBxwpgqF9pz+zk//PVlh6UoIdzNw66h2f5A1wc0cutkf70NeLP/f
	CT32Vj3ZlvHHA2yikk73wExjikq/bPQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796713798;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tDOC5ZNrYNFGppqz8edSl3o+ef8oWvFe4E+cL3tSrQA=;
	b=QvcS21A3XCSd77gPfxILUkyidUtQhmnMKT4jDNvLhGUi2W9VH/6mHfGWXJIMtqeFL+OwUZ
	v7hyoMTZmcMm3U7EmdjaBXrLQ554vaoJVOPROBxY021GjwLWl77qSnn3fkcBtgLk8sK1y4
	IXv5FKXVvDEG3u9ezjGRn1YYWbj6Cgw=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=none;
	spf=pass (imf29.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 5b0758e2f2d611f19a56ed5b684f684d-20261208
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:99d361a0-02ec-4ded-9fdf-3995de26517c,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:99d361a0-02ec-4ded-9fdf-3995de26517c,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:3a16600e709133fb50dfdeb52a903495,BulkI
	D:261208104147CH2NR8KD,BulkQuantity:2,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:
	nil,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:
	0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5b0758e2f2d611f19a56ed5b684f684d-20261208
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1811480652; Tue, 08 Dec 2026 15:09:48 +0800
Message-ID: <2428efea-59d9-4801-abee-a1d3cda6a354@kylinos.cn>
Date: Tue, 8 Dec 2026 15:09:46 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Enze Li <lienze@kylinos.cn>
Subject: Re: [PATCH v2 1/2] selftests/damon/wss_estimation: handle early
 access_memory exit
To: sashiko-reviews@lists.linux.dev, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261208022729.135613-1-lienze@kylinos.cn>
 <20261208022729.135613-2-lienze@kylinos.cn>
 <sashiko-outbox-255652@kernel.org>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-255652@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 02C44120006
X-Stat-Signature: 5hwpatkutopjj43mf94kn8swcy6o13rs
X-Rspam-User:
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796713796-631027
X-HE-Meta: U2FsdGVkX18JNm3cRhxqxIMaOOrgaa2NEIseCIgm6zQdqZ8dErcdqgyiGFQyT9l2CqXaq/UkJ4j7gg/l8TGS3HYcJlYWuWR35CJSzP8Bh78G0AD/gVjhTYxFd45cHCoET5hwVFCZqR+pk8kwlKhe1i3KSsIGBslkoxuNNoemOPyfaCuGussrF0r/REN8fg1UjtHt/Im/msSeKzXWPP6lPJKK0KIJTyMdfNc3W9dvOh4Aon3ai1ggKY/DQdPI+/X9HChHnp/CPqo6sr+Ry50eY/EgCmnZhwRJ/vGtQQ75E4+EYiF0ycF5JtTMayrnejCxIX8qLjgYrAyVI6EvcytJ6t2QSkU2HoWmGXzN3AF3J16fQBFonNCdB2Rci5qFa2Ro9CdEjMn0HD273o7sLx3pyvKOcURTFrKMHqLESncs1rPCr7Mn+5ShOTbly7HN3OGHwUyy5+Tm5rOEb9x741b3QK3ecy2R6M4eQxp8JINqmI271unC+C5r/C84r4hjjvtTs5xTPQ0brUPe44vdSBvQgOxKuDWf8jAAC4DxZlnKM57N5k61Ll37F8I7Xt/7rD+p3ki6YmZ4qjpEh83T/ecTLFkOeaT5kGiaccOAJOzQBh4aGGw7F8UKmMgcXlj9Cs/2b+C8gbSWWgGbx7qEGvG+2faGNFn5n3oWXj1AjNnPI5EvUat7fiUYC47wL2z4idOx+CVZEaIWvK9Zqci8Qz89/zlwMsa+QjIMOQc683Q7m1VxC+HqxVic9j7pHTaav/orZ5SxRkbrTqtfP+ObUdZrWu3BD115vR/SGU7P/Cu+lUiTAX+R7qE9qvIFQdN1E2+ahFEGT9etiF322YN9b5StI5wXMTTmIhnADutDPxzHj55Z2WoBIvnhoPKAdaB+ztDOz9G0ZKAc9DNzH8faHTkf5olSy6H6j9AK3L1TxZ9zmkCKu2iEoICXZF5kQCN7Rzc2/UBEA1dwjAqsNiLgN/w
 De86njXu
 OK+/FshIXJ5fVyu0nuBpfakJi//08AVvOeTD4vRnL+pHDPOjkixeGnXktZiUuZT7m2Gq3He9kWLwF85T7gWuXz6HOa5wPtmowinfpQp5isWwmmPn8LcERjQFtbNZVVZ4L9HloemWn3a8XrHVfzlXtVCMrcFcwNP54oS1g+hWlhFZoOlFEWjvfMxCdKg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi sashiko,

Thanks for the review.  My thoughts on the three points below.

On Tue, Dec 8 2026 at 2:41:38 AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] selftests/damon: pass_wss_estimation() masks crashes and
>   prior fails as skip
> - [Low] selftests/damon: pass_wss_estimation() swallows kdamonds.stop()
>   failure
> - [Low] selftests/damon: 40-snapshot skip check breaks stable backport
>   to b5906f5f7359
[...]
> 
> [Severity: Low]
> Will backporting this to stable trees without 57525e596bdb
> ("selftests/damon/wss_estimation: ensure number of collected wss") cause
> passing test runs to skip unconditionally?

Thanks for pointing it out.  The 40-snapshot invariant and the repeat
mode came with 57525e596bdb, so I'll retarget Fixes: to it in v3.

[...]

> [Severity: Medium]
> Should an early exit from repeat-mode access_memory fail the test rather
> than skip it?

I would like to keep the skip here, unless SJ prefers otherwise.  As he
pointed out on v1 [1], an early exit of the target does not mean DAMON
is broken, and he suggested skipping when fewer than 40 snapshots were
collected.  It is true that access_memory in repeat mode never exits on
its own, so an early exit is most likely an environment issue such as an
OOM kill rather than a DAMON failure, and reporting it as a test failure
would be misleading.

> In repeat mode, access_memory loops forever and never exits normally, so
> collecting fewer than 40 snapshots only happens on abnormal termination
> (such as an out-of-memory kill or a crash) rather than a missing
> prerequisite.  Exiting with ksft_skip here also masks earlier failures
> in main(): if estimation fails for 10 through 80 MiB and access_memory
> dies at 160 MiB, the whole test is reported as skipped instead of
> failed.

The masking of earlier failures in main() is a fair point.  I see it as
a design question rather than a bug, though: main() only fails when
every working set size fails, so a skip after earlier sizes have failed
does hide that.  I kept the skip as SJ suggested on v1, but I would
rather leave this to him.  I can make pass_wss_estimation() return a
third state so that main() can still fail in that case, if he thinks it
is worth it.

> [Severity: Low]
> Does the early-exit path swallow a kdamonds.stop() failure by still
> exiting with ksft_skip?
> 
> Stopping an already-stopped kdamond succeeds in
> damon_sysfs_turn_damon_off(), so a non-None error from kdamonds.stop()
> indicates a real failure.  Moving the len(wss_collected) < 40 check
> below proc.terminate() and the existing kdamonds.stop() check avoids
> both hiding stop errors and duplicating the cleanup code.

Agreed.  I'll move the len(wss_collected) < 40 check below
proc.terminate() and the existing kdamonds.stop() check, so a stop error
is still reported as a failure and the cleanup is not duplicated.

[1] https://lore.kernel.org/all/20261206185248.86941-1-sj@kernel.org/

Thanks,
Enze

