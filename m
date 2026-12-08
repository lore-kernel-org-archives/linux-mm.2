Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0745C606A33B
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 11:07:36 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id EC5F96B00EF; Tue,  8 Dec 2026 06:07:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E76706B05B0; Tue,  8 Dec 2026 06:07:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3EEB6B05B1; Tue,  8 Dec 2026 06:07:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AB9F06B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:07:33 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3B04FA8A6C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:07:33 +0000 (UTC)
X-FDA: 85520539986.22.082F7AB
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf16.hostedemail.com (Postfix) with ESMTP id EE944180017
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:07:28 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=none;
	spf=pass (imf16.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796728051;
	b=QPIgAfBiLqCkVNjojqfmEL/At7dP07i4IdHjJ8+shgc0cJmb9ORB50FmT4IP+NpQwS0JmW
	qXKkro9mG7ZtEoByypJrn6xQJffucg03okccdf5ue6BbGySr7jxOALv8V/EPcxLfukfCP5
	z7IWX+gsQARBNKE5JaMQNbEQGMPh1PM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796728051;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XN8eCYhKf0sfHxkM8icvXJGwP4L+oVmy2roR8sDmR/M=;
	b=TgHfx2Ql5u2iWTrnxuMBx97+tHtjuNLD1O+EPtC0SxmzOQbGbBnioedHgXHknbE7XmG9a4
	c7BJZRRno2sT7w6ww2NaDqDgGYS/zQDXl9l9yrnQ6vnQcfTlQssMNEvTgN/ApZar7qsQEa
	+VWlxxEETM+Dr8OD/JX6X2MYX4egbk8=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=none;
	spf=pass (imf16.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 873270caf2f711f19a56ed5b684f684d-20261208
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:38803a21-3e49-473b-85e9-d3aeacd16801,IP:20,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:15
X-CID-INFO: VERSION:1.3.19,REQID:38803a21-3e49-473b-85e9-d3aeacd16801,IP:20,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:15
X-CID-META: VersionHash:7db8b62,CLOUDID:c015e75c9de087ec1f0e6097c450eb41,BulkI
	D:261208103947H76UOEBI,BulkQuantity:2,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:
	nil,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:
	0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 873270caf2f711f19a56ed5b684f684d-20261208
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 946095038; Tue, 08 Dec 2026 19:07:16 +0800
Message-ID: <2f96f0ea-07db-4019-9107-cb278e2a4c5f@kylinos.cn>
Date: Tue, 8 Dec 2026 19:06:52 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] selftests/damon/damos_apply_interval: handle early
 access_memory exit
To: sashiko-reviews@lists.linux.dev, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261208022729.135613-1-lienze@kylinos.cn>
 <20261208022729.135613-3-lienze@kylinos.cn>
 <sashiko-outbox-255649@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <sashiko-outbox-255649@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: dctpgumdfiytjuyq47q5ihfib9pkkgq4
X-Rspam-User:
X-Rspamd-Queue-Id: EE944180017
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796728048-961919
X-HE-Meta: U2FsdGVkX18bc/LNAU+7YazqZJWPhEyfvRXaUswPezni0YBNLGAWQVs6tgrR+vQeeOMilsNkm4IkPEgvYsHc69xdWzyv05d3kVi4+19In2a8rMUK+oXNkg9rfTmcs1OHrVUt4yk1AjHdubHSK+zC6EO2sQRW2DZ0RA0BI3bB5IwFBpJ4HCsKBzvqcybBcWzDE+vf/a0Uj7gatbnOql1tDcg9kSniIMMeczifnTw5o0PLPLnRafGaBhSPRt0c6VNRf7vDmPPjLVXv5y9/7yh8PmgvswFoGqGAU+gA3C9rr1CN9tBM+KGEoeXAuxDPzOP0fvgOG3nGaQU2a1BC7KFYdEQGwTHrWss2hx4KAo4fvB/Hgr6tv/YtLJ2I8PZpLgeGayh8HP3GDFionkz614ZlPal7Bs6QzaJLy6hy/qLoQy3CeNLEaoDi8J7dmxMjzdNDO8+mmL5fr3snavYztWLk6pBjyJUcs50Hs+/Tey/ho83Nloq/OUHy9NfeI76vgyQk//wDXr9qybA3M9QxDW0pFRRSgD8een6pGQ/EuCBRLktBpMnfYV0z8Shv+fxSVTYpOHBxsWTxvNkNOSZ1xx0oY777EUZVlPPt/mWuuRqSvZHRo7zUQ+SLJ0FtY32/7tFEZwsOcl3jv3Hof1+FtQFKp2U41YexjprkDMaQ7DVj+87tpUNaenqNxrRtSm+S8H4qf4kF4YqrKfcRrDmkpfOHrpBV72k5BNGIIVc2xJfACYfswmG7kfZVS1dAszpdl5YHO8/RqiSAVfIpg6zdn614h/JY+PG9viLW6BBOKrwlOeCjdSwaKLliBGBBO4c7ct7i4g7Abh5iLnb82m03va3FYCPeyALOJMmUX9CMjvJOjGsxodWESigi0m8F5SF4W70ScrX2/H3CQzmNfV7MlTvhQxUCOFDwMZC5faD9fuJsmppByiF/aNuX1L3ngzNWJ9ghn/vyR62J3xo1QVO8iJG
 6XGuE5Q9
 U3rwW36sDThRwqyWKoRrwqMuhk5qbG6KGC1fzDW8zT1vXs3IYabPEDRFySEW6a/PN2l6uj4toXDpXVpWQ/8KjHiA8povL9hdbDJ2f75UgHFOdbIQ86nI/Qoa0/Rp7PguGXDEhPZtLTuZYMOqEzh6Wnaq3+aePCejhRQi4nkdXSewXryo/4DtStUu1eg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi sashiko,

On Tue, Dec 8 2026 at 2:39:33 AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] selftests/damon: missing kdamonds.stop() on skip exit path in
>   main()
> - [Low] selftests/damon: early exit during sleep bypasses stats None
>   skip in main()
[...]
> 
> [Severity: Low]
> Should this skip path call kdamonds.stop() before exiting?
> 
> Until proc.poll() reaps access_memory, damon_va_target_valid() still sees
> the zombie via get_pid_task(), so kdamond can still be sleeping in
> kdamond_usleep() when main() exits.  If the next test writes nr_kdamonds
> before teardown finishes, damon_sysfs_kdamonds_add_dirs() returns -EBUSY.
> 
> Calling kdamonds.stop() synchronously waits for kdamond via
> __damon_stop() -> kthread_stop_put() and is a safe no-op if kdamond has
> already exited.
> 
>>      nr_tried_stats = [s.stats.nr_tried for s in schemes]
>>      if nr_tried_stats[0] == 0 or nr_tried_stats[1] == 0:
>>          print('scheme(s) are not tried')

It seems to me that it is not needed.  The loop only exits once
proc.poll() has reaped access_memory, so kdamond stops on its own -- SJ
said as much on v1 [1], since this is vaddr mode.  This test never calls
kdamonds.stop() on any of its exit paths, so the skip path isn't doing
anything new here.

> 
> [Severity: Low]
> Can an early access_memory exit during time.sleep(0.1) still bypass the
> s.stats is None check and fail with exit(1)?
> 
> If access_memory is alive at the first proc.poll() and exits during the
> 100 ms sleep, it stays an unreaped zombie until the next iteration.
> kdamond remains running and update_schemes_stats() populates s.stats with
> nr_tried set to 0, since age=[2, 2**64 - 1] needs at least 200 ms.
> 
> On the next iteration proc.poll() exits the loop, s.stats is not None, and
> the nr_tried == 0 check fails the test instead of skipping.  Polling proc
> after time.sleep(0.1) before update_schemes_stats(), or checking
> proc.returncode != 0, would catch early exits during the sleep as well.
> 

You're right, that window exists.  If access_memory dies during the
first sleep, the zombie keeps the target valid, so
update_schemes_stats() still succeeds and fills s.stats with nr_tried ==
0 -- and the test fails instead of skipping.  That said, this patch is
only meant to fix the crash, and the nr_tried == 0 check was already
there and is a real failure signal. Checking proc.returncode would cover
this window, but that would tie the skip to access_memory again, which
SJ asked to avoid on v1.  SJ, WDYT?

[1] https://lore.kernel.org/all/20261206190025.87138-1-sj@kernel.org/

Thanks,
Enze

